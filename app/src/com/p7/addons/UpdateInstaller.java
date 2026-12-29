package com.p7.addons;

import android.app.Activity;
import android.content.*;
import android.content.pm.*;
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

    private static final String INSTALLER = "com.android.packageinstaller";
    private static final String CONFIRM = INSTALLER+".PackageInstallerActivity";
    // Signer of the reviewed XPHelper 2.9.2. Never auto-forward to a namesake.
    private static final String XP_CERT =
            "5e4e96af9538c25ad6591b6e56a9baaf61169791528dd61645ab4d80eedc4cdb";

    static boolean available(ActivityInfo info) {
        return info!=null && info.enabled && info.exported && info.applicationInfo!=null
                && info.applicationInfo.enabled && (info.permission==null || info.permission.isEmpty());
    }

    static boolean trustedHelper(PackageManager pm) {
        try {
            ActivityInfo info=pm.getActivityInfo(new ComponentName(XP,XP+".InstallRequest"),0);
            if(!available(info)) return false;
            byte[] digest=new byte[32];
            for(int i=0;i<digest.length;i++)
                digest[i]=(byte)Integer.parseInt(XP_CERT.substring(i*2,i*2+2),16);
            return pm.hasSigningCertificate(XP,digest,PackageManager.CERT_INPUT_SHA256);
        } catch (PackageManager.NameNotFoundException | RuntimeException e) { return false; }
    }

    private static boolean directConfirmation(Context app) {
        try {
            ActivityInfo info=app.getPackageManager().getActivityInfo(new ComponentName(INSTALLER,CONFIRM),0);
            return available(info) && (info.applicationInfo.flags & ApplicationInfo.FLAG_SYSTEM)!=0;
        } catch (PackageManager.NameNotFoundException | RuntimeException e) { return false; }
    }

    static final class NotStarted extends IOException {
        NotStarted(String reason) { super(reason); }
    }

    static void requireLocal(String host,int port) throws IOException {
        if (!("127.0.0.1".equals(host) || "localhost".equalsIgnoreCase(host)) || port<1 || port>65535)
            throw new IOException("请在系统页确认本机 ADB 地址和端口");
    }

    // Resolve the APK handler inside the system installer package. The app grants
    // read access itself; neither shell nor any file manager needs the private file.
    static String viewCommand(Uri uri,boolean direct) throws IOException {
        if (!uri.toString().matches("content://com\\.xiaopeng\\.qa\\.camera\\.update/"
                +"[a-f0-9]{64}-P7_VA_P[0-9]+\\.[0-9]+\\.[0-9]+\\.apk"))
            throw new IOException("更新包地址无效");
        return "am start -W --user current -a android.intent.action.VIEW "
                +(direct?"-n "+INSTALLER+"/.PackageInstallerActivity":"-p "+INSTALLER)
                +" -t "+MIME+" -d '"+uri+"'";
    }

    // Only definitive failures before a UI could open may trigger a second route.
    static void checkReply(String reply) throws IOException {
        String text=reply==null?"":reply.toLowerCase(java.util.Locale.ROOT);
        if(text.contains("status: ok")) return;
        if(text.contains("permission denial") || text.contains("securityexception")
                || text.contains("permission denied"))
            throw new NotStarted("系统拒绝启动安装器");
        if(text.contains("error type 3") || text.contains("unable to resolve intent")
                || text.contains("does not exist") || text.contains("unknown option: -w"))
            throw new NotStarted("系统安装入口不可用");
        throw new IOException("未确认安装界面是否打开，请检查车机提示");
    }

    interface Shell { String exec(String command) throws Exception; }

    static void launchChecked(Context app, Uri uri, Shell shell,
                              java.util.function.BooleanSupplier active) throws Exception {
        String command=viewCommand(uri,directConfirmation(app));
        // Pairing may outlive this screen. Connect first without launching anything.
        try {
            if(!"ready".equals(String.valueOf(shell.exec("echo ready")).trim()))
                throw new IOException();
        } catch(Exception offline) { throw new NotStarted("本机 ADB 未就绪"); }
        if(!active.getAsBoolean()) return;
        int read=Intent.FLAG_GRANT_READ_URI_PERMISSION;
        try { app.grantUriPermission(INSTALLER,uri,read); }
        catch(RuntimeException e) { throw new NotStarted("无法向系统安装器授权读取"); }
        Runnable revoke=()->{
            try { app.revokeUriPermission(INSTALLER,uri,read); }
            catch (RuntimeException ignored) {}
        };
        boolean sent=false;
        try {
            if(!active.getAsBoolean()) return;
            sent=true;
            checkReply(shell.exec(command));
        } catch(NotStarted e) {
            sent=false;
            throw e;
        } finally {
            if(sent) new android.os.Handler(android.os.Looper.getMainLooper()).postDelayed(revoke,120000L);
            else revoke.run();
        }
    }

    static void launchLocal(Context app, File apk, String host, int port,
                            java.util.function.BooleanSupplier active) throws IOException {
        Object client=null;
        boolean connected=false;
        try {
            requireLocal(host,port);
            Class<?> type=Class.forName("com.xiaopeng.qa.camera.AdbClient");
            byte[] key=InstallationKey.load(app);
            try {
                client=type.getConstructor(String.class,int.class,byte[].class)
                        .newInstance("127.0.0.1",port,key);
            } finally { Arrays.fill(key,(byte)0); }
            Object connection=client;
            java.lang.reflect.Method exec=type.getMethod("exec",String.class);
            connected=true;
            launchChecked(app,UpdateFileProvider.uriFor(app,apk),
                    cmd->(String)exec.invoke(connection,cmd),active);
        } catch (Exception e) {
            if(!connected) throw new NotStarted("无法连接本机 ADB");
            if(e instanceof IOException) throw (IOException)e;
            throw new IOException("本机 ADB 应答中断，请检查车机提示");
        } finally {
            if(client!=null) try { client.getClass().getMethod("close").invoke(client); }
            catch (Exception ignored) {}
        }
    }

    static Intent installer(Uri uri,boolean helper) {
        Intent i=new Intent(Intent.ACTION_VIEW).setDataAndType(uri,MIME);
        i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
        i.setClipData(ClipData.newRawUri("更新安装包",uri));
        if(helper) i.setClassName(XP,XP+".InstallRequest");
        else i.setPackage(INSTALLER);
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
