package com.p7.addons;

import android.content.Context;
import android.content.SharedPreferences;
import java.io.File;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
@Config(sdk=31, manifest=Config.NONE)
public class Reset231Test {
    @Test public void oneResetAndNoFurtherChanges() throws Exception {
        Context c=RuntimeEnvironment.getApplication();
        SharedPreferences p=c.getSharedPreferences("cameraassist",0);
        p.edit().putBoolean("ce36_initialized",true).putInt("lens_l_preset",4)
                .putInt("lens_l_rotation",248).putBoolean("guard_freeze",false)
                .putBoolean(DisplayPolicy.BlindWindows.KEEP,true).putString("old_setting","old").commit();
        c.getSharedPreferences("p7_update_handoff",0).edit().putString("old","data").commit();
        File apk=new File(UpdateFileProvider.directory(c),"old.apk");
        File id=new File(c.getNoBackupFilesDir(),"connection.v1");
        File outside=new File(c.getFilesDir(),"unrelated");
        assertTrue(apk.createNewFile() && id.createNewFile() && outside.createNewFile());
        PandaApplication.resetFor231(c,20301);
        assertFalse(apk.exists() || id.exists());
        assertTrue(outside.exists());
        assertTrue(c.getSharedPreferences("p7_update_handoff",0).getAll().isEmpty());
        assertFalse(p.contains("old_setting") || p.contains("lens_l_rotation"));
        assertFalse(p.getBoolean(DisplayPolicy.BlindWindows.KEEP,false));
        assertFalse(p.getBoolean("bsd_auto_overlay",true));
        assertTrue(p.getBoolean("guard_freeze",true));
        ProfileStore.initialize(c);
        ViewProfile left=ProfileStore.load(p,true);
        assertTrue(left.road && ProfileStore.mirror(p,true));
        assertEquals(160,left.rotation);
        assertEquals(-220,ProfileStore.load(p,false).rotation);
        ViewProfile custom=left.edited(left.x,left.y,173,left.span,left.correction);
        ProfileStore.save(p,true,custom,custom);
        assertTrue(apk.createNewFile() && id.createNewFile());
        for(int code:new int[]{20301,20302,20400}) {
            PandaApplication.resetFor231(c,code);
            assertEquals(173,ProfileStore.load(p,true).rotation);
            assertTrue(apk.exists() && id.exists());
        }
    }

    @Test public void skipping231PreservesExistingSettings() {
        Context c=RuntimeEnvironment.getApplication();
        SharedPreferences p=c.getSharedPreferences("cameraassist",0);
        p.edit().putInt("lens_l_rotation",177).commit();
        PandaApplication.resetFor231(c,20302);
        assertEquals(177,p.getInt("lens_l_rotation",0));
    }
}