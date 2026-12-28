package com.p7.addons;

import android.app.Activity;
import android.content.*;
import android.net.Uri;
import android.os.Environment;
import android.provider.MediaStore;
import android.provider.Settings;
import java.io.*;
import java.util.Arrays;

final class UpdateInstaller {
    static final int SYSTEM=0, ADB=1, HELPER=2, SAVE=3;
    static final String MIME="application/vnd.android.package-archive";
    static final String XP="com.Sora.XPHelper";

    static boolean allowed(Context c) {
        try { return c.getPackageManager().canRequestPackageInstalls(); }
        catch (RuntimeException unavailable) { return false; }
    }

    static boolean usable(String name) {
        return name!=null && !name.isEmpty() && !name.endsWith("SettingsStub")
                && !name.endsWith("NotFoundActivity");
    }

    static boolean openSettings(Activity a) {
        Uri pkg=Uri.fromParts("package",a.getPackageName(),null);
        for (Intent i:new Intent[]{new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,pkg),
                new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES),
                new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS,pkg)}) {
            try {
                ComponentName target=i.resolveActivity(a.getPackageManager());
                if(target!=null && !usable(target.getClassName())) continue;
                // Package visibility can hide an otherwise launchable settings page.
                a.startActivity(i);
                return true;
            } catch (RuntimeException ignored) {}
        }
        return false;
    }

    // Explicit user action only. Never use the configured remote host, a
    // bundled credential or an alternate port. No shell installation.
    static void authorizeLocal(Context c,String host,int port) throws Exception {
        if (allowed(c)) return;
        if (!("127.0.0.1".equals(host) || "localhost".equalsIgnoreCase(host)) || port<1 || port>65535)
            throw new IOException("请在系统页确认本机 ADB 地址和端口");
        Object client=null;
        try {
            Class<?> type=Class.forName("com.xiaopeng.qa.camera.AdbClient");
            byte[] key=InstallationKey.load(c);
            try {
                client=type.getConstructor(String.class,int.class,byte[].class)
                        .newInstance("127.0.0.1",port,key);
            } finally { Arrays.fill(key,(byte)0); }
            type.getMethod("exec",String.class).invoke(client,
                    "appops set com.xiaopeng.qa.camera REQUEST_INSTALL_PACKAGES allow");
        } catch (Exception e) {
            throw new IOException("本机 ADB 连接或授权失败，请检查端口和车机授权");
        } finally {
            if(client!=null) try { client.getClass().getMethod("close").invoke(client); }
            catch (Exception ignored) {}
        }
        if(!allowed(c)) throw new IOException("车机未开放安装权限，请尝试系统设置或手动安装");
    }

    static Intent installer(Uri uri,boolean helper) {
        Intent i=new Intent(Intent.ACTION_VIEW).setDataAndType(uri,MIME);
        i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
        i.setClipData(ClipData.newRawUri("更新安装包",uri));
        if(helper) i.setClassName(XP,XP+".InstallRequest");
        else i.setPackage("com.android.packageinstaller");
        return i;
    }

    static boolean launch(Activity a,File file,boolean helper) {
        Intent i=installer(UpdateFileProvider.uriFor(a,file),helper);
        try { a.startActivity(i); return true; }
        catch (RuntimeException first) {
            if(helper) return false;
            try { a.startActivity(i.setPackage(null)); return true; }
            catch (RuntimeException ignored) { return false; }
        }
    }

    // Export only on request. Don't expose partial downloads or overwrite files.
    static String save(Context c,File file,AppUpdater.Release release) throws Exception {
        ContentResolver cr=c.getContentResolver();
        ContentValues v=new ContentValues();
        v.put(MediaStore.MediaColumns.DISPLAY_NAME,release.apkName);
        v.put(MediaStore.MediaColumns.MIME_TYPE,MIME);
        v.put(MediaStore.MediaColumns.RELATIVE_PATH,Environment.DIRECTORY_DOWNLOADS);
        v.put(MediaStore.MediaColumns.IS_PENDING,1);
        Uri dest=cr.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI,v);
        if(dest==null) throw new IOException("无法写入下载目录");
        try {
            try(InputStream input=new FileInputStream(file);OutputStream out=cr.openOutputStream(dest)) {
                if(out==null) throw new IOException("无法创建安装包");
                byte[] buf=new byte[16384];
                int n;
                while((n=input.read(buf))!=-1) out.write(buf,0,n);
            }
            v.clear();v.put(MediaStore.MediaColumns.IS_PENDING,0);
            if(cr.update(dest,v,null,null)!=1) throw new IOException("无法完成保存");
        } catch(Exception e) {
            try {cr.delete(dest,null,null);} catch(RuntimeException ignored) {}
            throw e;
        }
        return "已保存到 Download，请在文件管理器中打开 "+release.apkName+" 安装。删除应用内缓存不会删除此副本。";
    }
}
