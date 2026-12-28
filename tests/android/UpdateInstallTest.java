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
            UpdateInstaller.authorizeLocal(RuntimeEnvironment.getApplication(),"192.0.2.10",5050);
            fail("remote ADB");
        } catch(java.io.IOException refused) {assertTrue(refused.getMessage().contains("本机"));}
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
            Button grant=(Button)field("updateInstall").get(a);
            assertEquals("系统授权",grant.getText().toString());
            assertTrue(grant.performClick());
            assertTrue(field("installMessage").get(a).toString().contains("授权页"));
            assertNull(org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog());
            ctrl.pause().resume();loop.idle();
            assertTrue(field("installMessage").get(a).toString().contains("未获得"));
            LinearLayout options=(LinearLayout)field("installOptions").get(a);
            assertEquals(View.VISIBLE,options.getVisibility());
            assertTrue(((LinearLayout)options.getChildAt(1)).getChildAt(0).performClick());
            for(int i=0;i<100 && field("updateBusy").getBoolean(a);i++){Thread.sleep(10);loop.idle();}
            assertTrue(field("updateError").get(a).toString().contains("校验失败"));
            assertNull(field("updateDownload").get(a));
        } finally {tmp.delete();ctrl.pause().stop().destroy();}
    }
}
