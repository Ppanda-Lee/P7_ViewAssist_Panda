package com.p7.addons;

import android.content.SharedPreferences;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
@Config(sdk=31,manifest=Config.NONE)
public class MainViewTest {
    @Test public void independentFamilyEditsSurviveFreeLayout() {
        SharedPreferences p=RuntimeEnvironment.getApplication().getSharedPreferences("view-test",0);
        ProfileStore.initialize(p,true);
        ViewProfile a=ViewProfile.preset(ViewProfile.ROAD,true).edited(-90,6,200,400,79);
        ViewProfile b=ViewProfile.preset(ViewProfile.REAR,true).edited(-80,5,137,370,30);
        SharedPreferences.Editor e=p.edit();
        ProfileStore.putFamily(e,true,a,a,false);
        ProfileStore.putFamily(e,true,b,b,true);
        assertEquals(ViewProfile.ROAD,ProfileStore.load(p,true).family());
        e.apply();
        assertTrue(ProfileStore.load(p,true).sameView(b));
        assertEquals(ViewProfile.ROAD,ProfileStore.load(p,false).family());
        ProfileStore.setFree(p,true);
        assertEquals(ProfileStore.FREE,ProfileStore.mode(p));
        ProfileStore.setFree(p,false);
        assertTrue(ProfileStore.familyView(p,true,ViewProfile.ROAD,false).sameView(a));
        assertTrue(ProfileStore.familyView(p,true,ViewProfile.REAR,false).sameView(b));
        assertTrue(ProfileStore.load(p,true).sameView(b));
    }
}
