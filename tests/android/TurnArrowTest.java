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
                assertEquals(20,close.getLeft());
                assertEquals(826-80,hint.getLeft());
            }
        }
    }
}
