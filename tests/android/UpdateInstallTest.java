package com.p7.addons;

import android.content.*;
import android.net.Uri;
import android.view.View;
import android.widget.*;
import java.io.File;
import java.lang.reflect.*;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.*;
import org.robolectric.annotation.*;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
@Config(sdk=31,manifest=Config.NONE,qualifiers="zh-rCN-w1200dp-h900dp-land-192dpi")
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class UpdateInstallTest {
    static Field field(String name) throws Exception {
        Field f=SettingsActivity.class.getDeclaredField(name); f.setAccessible(true);return f;
    }

    @Test public void fallbackIntentsAndHostRestrictions() throws Exception {
        assertFalse(UpdateInstaller.usable("android.settings.SettingsStub"));
        assertFalse(UpdateInstaller.usable("NotFoundActivity"));
        assertTrue(UpdateInstaller.usable("com.android.settings.ManageApplications"));
        Uri uri=Uri.parse("content://com.xiaopeng.qa.camera.update/test.apk");
        Intent helper=UpdateInstaller.installer(uri,true);
        assertEquals("com.Sora.XPHelper.InstallRequest",helper.getComponent().getClassName());
        assertEquals(uri,helper.getClipData().getItemAt(0).getUri());
        assertEquals(Intent.FLAG_GRANT_READ_URI_PERMISSION,helper.getFlags());
        assertEquals("com.android.packageinstaller",UpdateInstaller.installer(uri,false).getPackage());
        try {
            UpdateInstaller.requireLocal("192.0.2.10",5050);
            fail("remote ADB");
        } catch(java.io.IOException refused) {assertTrue(refused.getMessage().contains("本机"));}
    }

    @Test public void localAdbLaunchUsesReadOnlyViewerAndRejectsErrors() throws Exception {
        Uri uri=Uri.parse("content://com.xiaopeng.qa.camera.update/"
                +new String(new char[64]).replace('\0','b')+"-P7_VA_P2.2.5.apk");
        String start=UpdateInstaller.viewCommand(uri);
        assertTrue(start.startsWith("am start --user current -a android.intent.action.VIEW -p com.android.packageinstaller "));
        assertTrue(start.endsWith(" -d '"+uri+"'"));
        assertFalse(start.contains("appops"));
        assertFalse(start.contains("pm install"));
        for (String reply:new String[]{null,"","Starting: intent\nError type 3",
                "Starting: intent\nPermission Denial","Starting: intent\nException","Activity not started"})
            assertFalse(UpdateInstaller.launchAccepted(reply));
        try {UpdateInstaller.viewCommand(Uri.parse(uri+";bad"));fail("unexpected command");}
        catch (java.io.IOException expected) {}
        class Grants extends ContextWrapper {
            int reads;
            Grants(){super(RuntimeEnvironment.getApplication());}
            @Override public void grantUriPermission(String pkg,Uri u,int mode) {
                assertEquals("com.android.packageinstaller",pkg);
                assertEquals(uri,u);assertEquals(Intent.FLAG_GRANT_READ_URI_PERMISSION,mode);reads++;
            }
            @Override public void revokeUriPermission(String pkg,Uri u,int mode) {reads--;}
        }
        Grants c=new Grants();
        java.util.List<String> calls=new java.util.ArrayList<>();
        UpdateInstaller.Shell shell=cmd->{calls.add(cmd);return cmd.equals("echo ready")?"ready\n":"Starting: Intent";};
        UpdateInstaller.launchChecked(c,uri,shell,()->false);
        assertEquals(1,calls.size());assertEquals(0,c.reads);
        calls.clear();
        UpdateInstaller.launchChecked(c,uri,shell,()->true);
        assertEquals(java.util.Arrays.asList("echo ready",start),calls);
        assertEquals(1,c.reads);
        Shadows.shadowOf(android.os.Looper.getMainLooper()).idleFor(121,java.util.concurrent.TimeUnit.SECONDS);
        assertEquals(0,c.reads);
        try {
            UpdateInstaller.launchChecked(c,uri,cmd->cmd.equals("echo ready")?"ready":"Starting: Intent\nError",()->true);
            fail("failed launch");
        } catch(java.io.IOException expected) { assertEquals(0,c.reads); }
    }

    @Test public void cleanupOnlyRemovesInstalledPrivatePackages() throws Exception {
        File dir = java.nio.file.Files.createTempDirectory("update-cache").toFile();
        String prefix = new String(new char[64]).replace('\0','f')+"-P7_VA_";
        String[] files = {prefix+"P2.2.3.apk", prefix+"P2.2.4.apk", prefix+"P2.2.5.apk",
                "P7_VA_P2.2.4.apk", "p7-1.part", prefix+"P2.99.111.apk"};
        for (String name:files) assertTrue(new File(dir,name).createNewFile());
        AppUpdater.clearInstalledUpdates(dir,20204);
        for (int i=0;i<files.length;i++) assertEquals(files[i],i>=2,new File(dir,files[i]).exists());
    }

    @Test public void authorizationStaysInPageAndCorruptFileCannotLaunch() throws Exception {
        var ctrl=Robolectric.buildActivity(SettingsActivity.class).setup();
        SettingsActivity a=ctrl.get();
        String sha=new String(new char[64]).replace('\0','a');
        File tmp=File.createTempFile("invalid",".apk",a.getCacheDir());
        try {
            field("updateLatest").set(a,new AppUpdater.Release("P9.9.9","title","notes","page","P7_VA_P9.9.9.apk","",sha,10,90909,true));
            field("updateDownload").set(a,new AppUpdater.Download(tmp,false));
            field("updateState").setInt(a,6);
            Method tab=SettingsActivity.class.getDeclaredMethod("switchTab",int.class);
            tab.setAccessible(true);tab.invoke(a,SettingsLayout.UPDATE_TAB);
            var loop=Shadows.shadowOf(android.os.Looper.getMainLooper());loop.idle();
            Button grant=(Button)field("updateAction").get(a);
            assertEquals("立即安装",grant.getText().toString());
            LinearLayout options=(LinearLayout)field("installOptions").get(a);
            assertEquals(View.GONE,options.getVisibility());
            assertEquals(View.GONE,((View)field("verifyDetails").get(a)).getVisibility());
            assertEquals(View.GONE,((View)field("sourceOptions").get(a)).getVisibility());
            assertTrue(((View)field("moreVerify").get(a)).performClick());
            assertTrue(((TextView)field("verifyDetails").get(a)).getText().toString().contains(sha));
            View more=(View)field("moreInstall").get(a);
            more.performClick();
            assertEquals(View.VISIBLE,options.getVisibility());
            Button system=(Button)field("systemInstall").get(a);
            assertEquals("系统授权",system.getText().toString());
            assertTrue(system.performClick());
            assertTrue(field("installMessage").get(a).toString().contains("授权页"));
            assertNull(org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog());
            ctrl.pause().resume();loop.idle();
            assertTrue(field("installMessage").get(a).toString().contains("未获得"));
            assertEquals(View.VISIBLE,options.getVisibility());
            more.performClick();
            assertEquals(View.GONE,options.getVisibility());
            assertTrue(grant.performClick());
            assertFalse(field("openedSettings").getBoolean(a));
            assertTrue(field("updateBusy").getBoolean(a));
            for(int i=0;i<100 && field("updateBusy").getBoolean(a);i++){Thread.sleep(10);loop.idle();}
            assertTrue(field("updateError").get(a).toString().contains("校验失败"));
            assertNull(field("updateDownload").get(a));
        } finally {tmp.delete();ctrl.pause().stop().destroy();}
    }
}
