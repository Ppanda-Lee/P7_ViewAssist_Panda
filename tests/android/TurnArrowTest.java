package com.p7.addons;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.TextView;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
@Config(sdk=31,manifest=Config.NONE)
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class TurnArrowTest {
    private static void layout(FrameLayout host,int w,int h) {
        host.measure(View.MeasureSpec.makeMeasureSpec(w,View.MeasureSpec.EXACTLY),
                View.MeasureSpec.makeMeasureSpec(h,View.MeasureSpec.EXACTLY));
        host.layout(0,0,w,h);
    }

    @Test public void retainedWindowsFollowMirrorAndResizeWithoutReversingSignals() {
        Context context=RuntimeEnvironment.getApplication();
        SharedPreferences prefs=context.getSharedPreferences("cameraassist",0);
        for (boolean primary:new boolean[]{true,false}) {
            FrameLayout host=new FrameLayout(context);
            TextView arrow=new TextView(context),close=new TextView(context);
            arrow.setId(0x7f030039);
            close.setId(0x7f030037);
            host.addView(arrow);host.addView(close);
            TextView hint=new TextView(context);
            hint.setId(0x7f030038);
            host.addView(hint,80,32);
            if (primary) OverlayGuard.primaryAdded(host);
            else OverlayGuard.secondaryAdded(null,host);
            for (boolean fish:new boolean[]{true,false}) for (boolean left:new boolean[]{true,false}) {
                TurnArrow.bind(arrow,left?"LEFT":"RIGHT","TURN");
                for (boolean mirrored:new boolean[]{true,false,true}) {
                    prefs.edit().putBoolean("fisheye_side",fish).putBoolean("mirror_fisheye",mirrored).apply();
                    TurnArrow.refresh(host);
                    boolean onLeft=left^(fish && mirrored);
                    for (int width:new int[]{826,440,1000}) {
                        int height=Math.round(width*.627f);
                        layout(host,width,height);
                        int x=54;
                        assertEquals(onLeft?x:width-x,arrow.getX()+35,.1f);
                        assertEquals(height-54,arrow.getY()+23,.1f);
                        assertEquals(close.getTop()+34f,arrow.getY()+23f,.1f);
                        assertEquals(onLeft?width-88:20,close.getLeft());
                        assertEquals(height-88,close.getTop());
                        assertEquals((width-80)/2,hint.getLeft());
                        assertTrue(close.getVisibility()==View.VISIBLE && !arrow.isClickable());
                    }
                    Bitmap bitmap=Bitmap.createBitmap(70,46,Bitmap.Config.ARGB_8888);
                    arrow.draw(new Canvas(bitmap));
                    // The arrowhead is wider vertically than the tail.
                    assertTrue(Color.green(bitmap.getPixel(left?27:43,10))>80);
                    assertTrue(Color.green(bitmap.getPixel(left?43:27,10))<80);
                    bitmap.recycle();
                    TurnArrow.sync(host,"TURN","TURN");
                    TurnArrow.sync(host,"TURN",null);
                }
                TurnArrow.bind(arrow,left?"LEFT":"RIGHT","WARN");
                layout(host,826,518);
                assertEquals(View.GONE,arrow.getVisibility());
                assertEquals((left ^ fish)?826-88:20,close.getLeft());
                assertEquals((826-80)/2,hint.getLeft());
            }
        }
    }
    @Test public void separateHoldTimersAndImmediateYield() {
        DisplayPolicy.BlindWindows b=new DisplayPolicy.BlindWindows();
        assertEquals(1,b.update(1,true,false,false,1));
        assertEquals(1,b.update(0,true,false,false,10));
        assertEquals(3,b.update(2,true,false,false,410));
        assertEquals(3,b.update(2,true,false,false,1209));
        assertEquals(2,b.update(2,true,false,false,1210));
        assertEquals(2,b.update(0,true,false,false,1300));
        assertEquals(2,b.update(0,true,false,false,1800));
        assertEquals(2,b.update(2,true,false,false,2000));
        assertEquals(2,b.update(0,true,false,false,2600));
        assertEquals(0,b.update(0,true,false,true,2700));
        assertEquals(0,b.update(0,true,false,false,2800));
        assertEquals(3,b.update(0,false,true,false,2900));
        assertEquals(0,b.update(3,false,true,true,3000));
        assertEquals(3,b.update(0,false,true,false,3100));
        assertEquals(0,b.update(0,true,false,false,3200));
    }

    static class Service extends android.content.ContextWrapper {
        boolean rawBsdLeft,rawBsdRight,factoryCameraActive,narrowActive;
        long rExitSuppressUntilMs;
        Service(){super(RuntimeEnvironment.getApplication());}
        boolean closedPair;
        private void closeOverlayFromButton(){closedPair=OverlayGuard.dismissPassenger();}
    }
    @Test public void continuousViewsUseRealWarningOnlyAndYield() throws Exception {
        Service app=new Service();
        java.lang.reflect.Field ref=OverlayGuard.class.getDeclaredField("serviceRef");
        ref.setAccessible(true); ref.set(null,app);
        DisplayPolicy d=OverlayGuard.signals=new DisplayPolicy(0);
        long time=Math.max(1,OverlayGuard.now());
        d.gear=1;d.gearAt=d.focusAt=time;
        SharedPreferences prefs=app.getSharedPreferences("cameraassist",0);
        prefs.edit().putBoolean(DisplayPolicy.BlindWindows.KEEP,true).putBoolean("fisheye_side",true).apply();
        try {
            FrameLayout host=new FrameLayout(app);
            TextView marker=new TextView(app),close=new TextView(app);
            marker.setId(0x7f030039);close.setId(0x7f030037);
            host.addView(marker);host.addView(close);OverlayGuard.primaryAdded(host);
            assertEquals(3,OverlayGuard.mergePassenger(app,false,false));
            TurnArrow.bind(marker,"LEFT","WARN");
            assertEquals(View.GONE,marker.getVisibility());
            app.rawBsdLeft=true;
            assertEquals(3,OverlayGuard.mergePassenger(app,true,false));
            assertEquals(View.VISIBLE,marker.getVisibility());
            for(boolean mirror:new boolean[]{true,false}) {
                prefs.edit().putBoolean("mirror_fisheye",mirror).apply();
                TurnArrow.refresh(host);layout(host,826,518);
                assertEquals(mirror?20:826-88,close.getLeft());
                assertEquals(mirror?772:54,Math.round(marker.getX()+35));
            }
            app.rawBsdLeft=false;
            assertEquals(3,OverlayGuard.mergePassenger(app,false,false));
            assertEquals(View.GONE,marker.getVisibility());
            layout(host,826,518);
            assertEquals(826-88,close.getLeft());
            app.factoryCameraActive=true;
            assertTrue(OverlayGuard.blocked(app));
            assertEquals(0,OverlayGuard.mergePassenger(app,false,false));
            app.factoryCameraActive=false;app.narrowActive=true;
            assertEquals(0,OverlayGuard.mergePassenger(app,false,false));
            app.narrowActive=false;
            assertEquals(3,OverlayGuard.mergePassenger(app,false,false));
            assertTrue(OverlayGuard.dismissPassenger());
            d.lamp(true,true,OverlayGuard.now());
            assertTrue(OverlayGuard.allowTurn("LEFT"));
            d.lamp(true,false,OverlayGuard.now());
            assertFalse(OverlayGuard.dismissPassenger()); // next ordinary X takes stock path
            assertFalse(prefs.getBoolean(DisplayPolicy.BlindWindows.KEEP,true));
            assertEquals(0,OverlayGuard.mergePassenger(app,false,false));

            prefs.edit().putBoolean(DisplayPolicy.BlindWindows.KEEP,true).apply();
            assertEquals(3,OverlayGuard.mergePassenger(app,false,false));
            FrameLayout other=new FrameLayout(app);
            TextView secondaryClose=new TextView(app);
            secondaryClose.setId(0x7f030037);
            other.addView(secondaryClose);
            OverlayGuard.secondaryAdded(app,other);
            assertTrue(secondaryClose.performClick());
            assertTrue(app.closedPair);
            d.lamp(false,true,OverlayGuard.now());
            assertTrue(OverlayGuard.allowTurn("RIGHT"));
            assertFalse(OverlayGuard.persistentViews());
            assertFalse(prefs.getBoolean(DisplayPolicy.BlindWindows.KEEP,true));
            assertEquals(0,OverlayGuard.mergePassenger(app,false,false));
        } finally {OverlayGuard.end();}
    }
    @Test public void bothOffByDefaultAndMutuallyExclusive() throws Exception {
        var ctrl=org.robolectric.Robolectric.buildActivity(SettingsActivity.class).setup();
        SettingsActivity a=ctrl.get();
        try {
            var tab=SettingsActivity.class.getDeclaredMethod("switchTab",int.class);
            tab.setAccessible(true);tab.invoke(a,1);
            var fa=SettingsActivity.class.getDeclaredField("swBsdAuto");
            var fk=SettingsActivity.class.getDeclaredField("swBsdKeep");
            fa.setAccessible(true);fk.setAccessible(true);
            var auto=(android.widget.Switch)fa.get(a);
            var keep=(android.widget.Switch)fk.get(a);
            var prefs=a.getSharedPreferences("cameraassist",0);
            assertFalse(auto.isChecked() || keep.isChecked());
            assertFalse(prefs.getBoolean("bsd_auto_overlay",true));
            auto.performClick();
            assertTrue(auto.isChecked() && !keep.isChecked());
            keep.performClick();
            assertTrue(!auto.isChecked() && keep.isChecked());
            assertFalse(prefs.getBoolean("bsd_auto_overlay",true));
            auto.performClick();
            assertTrue(auto.isChecked() && !keep.isChecked());
            assertFalse(prefs.getBoolean(DisplayPolicy.BlindWindows.KEEP,true));
            auto.performClick();
            assertFalse(auto.isChecked() || keep.isChecked());
        } finally {ctrl.pause().stop().destroy();}
    }
}
