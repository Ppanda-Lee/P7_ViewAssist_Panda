package com.p7.addons;

import android.app.Dialog;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Outline;
import android.graphics.Rect;
import android.graphics.drawable.GradientDrawable;
import android.view.TextureView;
import android.view.View;
import android.widget.FrameLayout;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.android.controller.ActivityController;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
@Config(sdk=31,manifest=Config.NONE,qualifiers="zh-rCN-w1200dp-h900dp-land-192dpi")
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class OverlayCornersTest {
    private static void checkOutline(View host, int w, int h) {
        host.measure(View.MeasureSpec.makeMeasureSpec(w, View.MeasureSpec.EXACTLY),
                View.MeasureSpec.makeMeasureSpec(h, View.MeasureSpec.EXACTLY));
        host.layout(0, 0, w, h);
        assertTrue(host.getClipToOutline());
        Outline outline = new Outline();
        host.getOutlineProvider().getOutline(host, outline);
        Rect bounds = new Rect();
        assertTrue(outline.getRect(bounds));
        assertEquals(new Rect(0, 0, w, h), bounds);
        assertEquals(16f, outline.getRadius(), 0f);
    }

    @Test public void bothSlotsKeepClipAcrossReplacementAndResize() {
        Context ctx = RuntimeEnvironment.getApplication();
        for (boolean left : new boolean[]{true, false}) {
            FrameLayout host = new FrameLayout(ctx);
            GradientDrawable panel = new GradientDrawable();
            panel.setCornerRadius(24f);
            host.setBackground(panel);
            TextureView old = new TextureView(ctx);
            old.setId(0x7f03003a);
            old.setClipToOutline(true);
            host.addView(old);
            if (left) OverlayGuard.primaryAdded(host);
            else OverlayGuard.secondaryAdded(null, host);
            assertFalse(old.getClipToOutline());
            assertEquals(16f, panel.getCornerRadius(), 0f);
            checkOutline(host, 1000, 631);
            host.removeView(old);
            host.addView(new TextureView(ctx));
            host.addView(new View(ctx));
            checkOutline(host, 826, 518);
            checkOutline(host, 440, 278);
        }
    }

    private static Object field(Object owner, String name) throws Exception {
        Field f = owner.getClass().getDeclaredField(name);
        f.setAccessible(true);
        return f.get(owner);
    }

    @Test public void customStillAndVideoUseTheSameFittedFrame() throws Exception {
        ActivityController<SettingsActivity> ctrl = Robolectric.buildActivity(SettingsActivity.class).setup();
        SettingsActivity activity = ctrl.get();
        Method open = SettingsActivity.class.getDeclaredMethod("editProfiles", Bitmap.class, boolean.class);
        open.setAccessible(true);
        open.invoke(activity, null, true);
        Object editor = field(activity, "activeProfile");
        try {
            Dialog modal=(Dialog)field(editor,"dialog");
            assertEquals(0,modal.getWindow().getAttributes().flags & android.view.WindowManager.LayoutParams.FLAG_FULLSCREEN);
            ViewProfile[] draft = (ViewProfile[])field(editor, "draft");
            draft[0] = new ViewProfile(ViewProfile.CUSTOM, 10, 12, 70, 400, -1);
            FrameLayout viewport = (FrameLayout)field(editor, "viewport");
            FrameLayout picture = (FrameLayout)field(editor, "picture");
            assertSame(picture, ((View)field(editor,"video")).getParent());
            assertSame(picture, ((View)field(editor,"image")).getParent());
            for (int w : new int[]{620, 830}) {
                viewport.layout(0, 0, w, 450);
                int width = Math.min(w, (int)(450 * SideView.aspect(true)));
                int height = (int)Math.round(width / SideView.aspect(true));
                assertEquals(width, picture.getLayoutParams().width);
                assertEquals(height, picture.getLayoutParams().height);
                checkOutline(picture, width, height);
            }
        } finally {
            ((Dialog)field(editor, "dialog")).dismiss();
            ctrl.pause().stop().destroy();
        }
    }
}
