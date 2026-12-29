package com.p7.addons;

import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.TextView;

/** Turns use a physical direction arrow. A warning slot only lights up on live BSD. */
public final class TurnArrow extends Drawable implements Runnable {
    private static final int HALF_PERIOD = 400;
    private final boolean left,warning;
    private boolean hazards, night, onLeft;
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path path = new Path();
    private int alpha = 255;

    private TurnArrow(boolean left,boolean warning) {
        this.warning=warning;
        this.left = left;
        path.moveTo(4, 22);
        path.lineTo(29, 3);
        path.lineTo(29, 13);
        path.lineTo(60, 13);
        path.lineTo(60, 31);
        path.lineTo(29, 31);
        path.lineTo(29, 41);
        path.close();
    }

    public static void bind(TextView label, String side, String type) {
        if (label == null) return;
        boolean isLeft = "LEFT".equals(side);
        boolean warning="WARN".equals(type);
        boolean visible = (warning || "TURN".equals(type)) && (isLeft || "RIGHT".equals(side));
        label.setText("");
        label.setPadding(0,0,0,0);
        label.setContentDescription(visible && !warning ? (isLeft ? "左转向" : "右转向") : null);
        if (!visible) {
            label.setBackground(null);
            placeControls((View)label.getParent(),false,false);
            label.setVisibility(View.GONE);
            return;
        }
        if (!(label.getBackground() instanceof TurnArrow)
                || ((TurnArrow)label.getBackground()).left != isLeft
                || ((TurnArrow)label.getBackground()).warning != warning) {
            label.setLayoutParams(new FrameLayout.LayoutParams(
                    ArrowStyle.WIDTH,ArrowStyle.HEIGHT,Gravity.BOTTOM|Gravity.LEFT));
            label.setBackground(new TurnArrow(isLeft,warning));
        }
        ((TurnArrow)label.getBackground()).setNight(NightMode.isNight(label.getContext()));
        label.setVisibility(View.VISIBLE);
        refresh((View)label.getParent());
    }

    // Keep the real close button, its touch target and its listener together.
    private static void placeControls(View host,boolean turn,boolean arrowOnLeft) {
        if (host==null) return;
        // The optional drag hint normally occupies the lower right corner.
        // Keep the editor's visibility/alpha, and free both corners during turns.
        align(host.findViewById(0x7f030038),turn?Gravity.CENTER_HORIZONTAL:Gravity.END);
        align(host.findViewById(0x7f030037),arrowOnLeft?Gravity.RIGHT:Gravity.LEFT);
    }

    private static void align(View control,int horizontal) {
        if (control==null || !(control.getLayoutParams() instanceof FrameLayout.LayoutParams)) return;
        FrameLayout.LayoutParams lp=(FrameLayout.LayoutParams)control.getLayoutParams();
        int gravity=Gravity.BOTTOM|horizontal;
        if (lp.gravity!=gravity) {
            lp.gravity=gravity;
            control.setLayoutParams(lp);
        }
    }

    static void refresh(View host) {
        if (host==null) return;
        View label=host.findViewById(0x7f030039);
        if (label==null || !(label.getBackground() instanceof TurnArrow)) return;
        TurnArrow arrow=(TurnArrow)label.getBackground();
        SharedPreferences prefs=host.getContext().getSharedPreferences("cameraassist",0);
        arrow.onLeft=ArrowStyle.onLeft(arrow.left,
                prefs.getBoolean(BranchFisheyeHook.KEY_FISHEYE_SIDE,false),
                ProfileStore.mirror(prefs,arrow.left));
        boolean lit=!arrow.warning || OverlayGuard.warningActive(arrow.left);
        if(arrow.warning) {
            label.setVisibility(lit?View.VISIBLE:View.GONE);
            label.setContentDescription(lit?(arrow.left?"左侧盲区预警":"右侧盲区预警"):null);
        }
        // Keep the close target stable throughout warning changes and the off delay.
        placeControls(host,true,arrow.onLeft);
        position(host,label);
    }

    static void position(View host,View label) {
        if (!(label.getBackground() instanceof TurnArrow)) return;
        TurnArrow arrow=(TurnArrow)label.getBackground();
        label.setTranslationX(ArrowStyle.center(host.getWidth(),arrow.onLeft)-ArrowStyle.WIDTH*.5f);
        label.setTranslationY(ArrowStyle.HEIGHT*.5f-ArrowStyle.fromBottom(host.getHeight()));
    }

    private void setNight(boolean value) {
        if (night!=value) { night=value; invalidateSelf(); }
    }

    static void updateTheme(View texture,boolean night) {
        if(texture==null) return;
        View label=texture.getRootView().findViewById(0x7f030039);
        if(label!=null && label.getBackground() instanceof TurnArrow)
            ((TurnArrow)label.getBackground()).setNight(night);
    }

    // Also runs for retained windows when only the opposite slot changes.
    public static void sync(View host, String primaryType, String secondaryType) {
        if (host == null) return;
        View label = host.findViewById(0x7f030039);
        if (label == null || !(label.getBackground() instanceof TurnArrow)) return;
        TurnArrow arrow = (TurnArrow)label.getBackground();
        boolean flash = !arrow.warning && "TURN".equals(primaryType) && "TURN".equals(secondaryType);
        if (flash == arrow.hazards) return;
        arrow.hazards = flash;
        arrow.unscheduleSelf(arrow);
        arrow.invalidateSelf();
    }

    @Override public void draw(Canvas c) {
        Rect r = getBounds();
        int save = c.save();
        c.translate(r.exactCenterX(),r.exactCenterY());
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(warning?0xb315161a:ArrowStyle.background(night));
        paint.setAlpha((paint.getAlpha()*alpha+127)/255);
        float w=ArrowStyle.WIDTH/2f,h=ArrowStyle.HEIGHT/2f;
        c.drawRoundRect(-w,-h,w,h,13,13,paint);
        c.scale(left?1:-1,1);
        c.translate(-32,-22);
        if(warning) {
            // A pair of offset cars with two radar arcs between them.
            paint.setColor(night?0xffffaf34:0xffffbf37);
            paint.setAlpha(alpha);
            paint.setStrokeCap(Paint.Cap.ROUND);
            car(c,14,28);
            car(c,50,16);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(3);
            c.rotate(-28,23,25);
            c.drawArc(15,17,31,33,-45,90,false,paint);
            c.drawArc(9,11,37,39,-45,90,false,paint);
            c.restoreToCount(save);
            return;
        }
        // Shared time base keeps the two arrows in phase during hazards.
        long t = hazards ? SystemClock.uptimeMillis() : 0;
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(ArrowStyle.color(night,(t / HALF_PERIOD) % 2 != 0));
        paint.setAlpha(alpha);
        c.drawPath(path,paint);
        c.restoreToCount(save);
        if (hazards && isVisible()) {
            unscheduleSelf(this);
            scheduleSelf(this,t + HALF_PERIOD - t % HALF_PERIOD);
        }
    }

    private void car(Canvas c,float x,float y) {
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(3);
        c.drawRoundRect(x-7,y-10,x+7,y+10,4,4,paint);
        c.drawLine(x-6,y-4,x+6,y-4,paint);
        c.drawLine(x-6,y+5,x+6,y+5,paint);
    }

    @Override public void run() { invalidateSelf(); }
    @Override public void setAlpha(int value) { alpha=value; invalidateSelf(); }
    @Override public void setColorFilter(ColorFilter value) { paint.setColorFilter(value); invalidateSelf(); }
    @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
}
