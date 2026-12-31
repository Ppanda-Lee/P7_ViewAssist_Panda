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
    @Test @Config(qualifiers="zh-rCN-w2000dp-h1000dp-land-192dpi")
    public void returningFromSplitClearsInheritedImmersiveMode() {
        var ctrl=org.robolectric.Robolectric.buildActivity(SettingsActivity.class).setup();
        try {
            SettingsActivity a=ctrl.get();
            android.view.Window w=a.getWindow();
            android.view.View decor=w.getDecorView();
            int hidden=android.view.View.SYSTEM_UI_FLAG_FULLSCREEN
                    | android.view.View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                    | android.view.View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
                    | android.view.View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
                    | android.view.View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN;
            int flag=android.view.WindowManager.LayoutParams.FLAG_FULLSCREEN;
            for(boolean focus:new boolean[]{false,true}) {
                w.addFlags(flag);
                decor.setSystemUiVisibility(decor.getSystemUiVisibility()|hidden);
                if(focus) a.onWindowFocusChanged(true);
                else a.onMultiWindowModeChanged(false,a.getResources().getConfiguration());
                assertEquals(0,decor.getSystemUiVisibility() & hidden);
                assertEquals(0,w.getAttributes().flags & flag);
            }
        } finally { ctrl.pause().stop().destroy(); }
    }
    @Test public void sideRowSurvivesModeChangesAndRefreshesBothLenses() throws Exception {
        SharedPreferences p=RuntimeEnvironment.getApplication().getSharedPreferences("side-row-test",0);
        ProfileStore.initialize(p,true);
        assertEquals(SideRow.LOWER,ProfileStore.sideRow(p));
        ViewProfile custom=ViewProfile.preset(ViewProfile.ROAD,true).edited(-90,6,200,400,79);
        ProfileStore.save(p,true,custom,custom);
        int rev=p.getInt(ProfileStore.REVISION,0);
        DewarpGles.resetSlots();
        DewarpGles.configure(true,1,"LEFT","RIGHT",p,true);
        ProfileStore.setSideRow(p,true);
        assertEquals(rev+1,p.getInt(ProfileStore.REVISION,0));
        DewarpGles.configure(true,1,null,null,p,true);
        for(String name:new String[]{"primary","secondary"}){
            java.lang.reflect.Field f=DewarpGles.class.getDeclaredField(name);
            f.setAccessible(true);
            assertEquals(SideRow.UPPER,((DewarpGles.Lens)f.get(null)).row);
        }
        ProfileStore.setFree(p,true);
        ProfileStore.setFree(p,false);
        assertEquals(SideRow.UPPER,ProfileStore.sideRow(p));
        ProfileStore.setSideRow(p,false);
        assertEquals(SideRow.LOWER,ProfileStore.sideRow(p));
        assertTrue(ProfileStore.load(p,true).sameView(custom));
        DewarpGles.resetSlots();
    }

    private static android.view.View find(android.view.View view,String description) {
        if(description.equals(view.getContentDescription())) return view;
        if(view instanceof android.view.ViewGroup){
            android.view.ViewGroup group=(android.view.ViewGroup)view;
            for(int i=0;i<group.getChildCount();i++){
                android.view.View match=find(group.getChildAt(i),description);
                if(match!=null) return match;
            }
        }
        return null;
    }

    @Test @Config(qualifiers="zh-rCN-w1200dp-h900dp-land-192dpi")
    public void pictureSwitchPersistsAndCanRevert() {
        SharedPreferences p=RuntimeEnvironment.getApplication().getSharedPreferences("cameraassist",0);
        ProfileStore.initialize(p,true);
        for(boolean expected:new boolean[]{false,true}){
            var ctrl=org.robolectric.Robolectric.buildActivity(SettingsActivity.class).setup();
            try {
                android.view.View root=ctrl.get().getWindow().getDecorView();
                android.view.View expand=find(root,"展开高级画面设置");
                assertNotNull(expand);
                expand.performClick();
                android.widget.Switch toggle=(android.widget.Switch)find(root,"镜头错位");
                assertNotNull(toggle);
                assertEquals(expected,toggle.isChecked());
                java.util.Map<String,?> before=new java.util.HashMap<>(p.getAll());
                toggle.performClick();
                java.util.Map<String,?> after=new java.util.HashMap<>(p.getAll());
                for(String key:new String[]{"avm_sides_upper",ProfileStore.REVISION}){
                    before.remove(key);
                    after.remove(key);
                }
                assertEquals(before,after);
                assertEquals(expected?SideRow.LOWER:SideRow.UPPER,ProfileStore.sideRow(p));
            } finally { ctrl.pause().stop().destroy(); }
        }
    }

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
