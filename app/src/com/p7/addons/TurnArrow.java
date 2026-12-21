package com.p7.addons;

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

/** Only TURN slots carry an indicator. Never derive the direction from video mirroring. */
public final class TurnArrow extends Drawable implements Runnable {
    private static final int SIGNAL_GREEN = 0xff00ae73;
    private static final int DIM_GREEN = 0xff086b4a;
    private static final int HALF_PERIOD = 400;
    private final boolean left;
    private boolean hazards;
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path path = new Path();
    private int alpha = 255;

    private TurnArrow(boolean left) {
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
        boolean visible = "TURN".equals(type) && (isLeft || "RIGHT".equals(side));
        label.setText("");
        label.setPadding(0,0,0,0);
        label.setContentDescription(visible ? (isLeft ? "左转向" : "右转向") : null);
        if (!visible) {
            label.setBackground(null);
            label.setVisibility(View.GONE);
            return;
        }
        if (!(label.getBackground() instanceof TurnArrow)
                || ((TurnArrow)label.getBackground()).left != isLeft) {
            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(64,44,
                    Gravity.TOP | Gravity.CENTER_HORIZONTAL);
            lp.topMargin = 12;
            label.setLayoutParams(lp);
            label.setBackground(new TurnArrow(isLeft));
        }
        label.setVisibility(View.VISIBLE);
    }

    // Also runs for retained windows when only the opposite slot changes.
    public static void sync(View host, String primaryType, String secondaryType) {
        if (host == null) return;
        View label = host.findViewById(0x7f030039);
        if (label == null || !(label.getBackground() instanceof TurnArrow)) return;
        TurnArrow arrow = (TurnArrow)label.getBackground();
        boolean flash = "TURN".equals(primaryType) && "TURN".equals(secondaryType);
        if (flash == arrow.hazards) return;
        arrow.hazards = flash;
        arrow.unscheduleSelf(arrow);
        arrow.invalidateSelf();
    }

    @Override public void draw(Canvas c) {
        Rect r = getBounds();
        int save = c.save();
        c.translate(left ? r.left : r.right, r.top);
        c.scale((left ? 1 : -1) * r.width()/64f, r.height()/44f);
        // Shared time base keeps the two arrows in phase during hazards.
        long t = hazards ? SystemClock.uptimeMillis() : 0;
        paint.setStyle(Paint.Style.FILL);
        paint.setColor((t / HALF_PERIOD) % 2 == 0 ? SIGNAL_GREEN : DIM_GREEN);
        paint.setAlpha(alpha);
        c.drawPath(path,paint);
        c.restoreToCount(save);
        if (hazards && isVisible()) {
            unscheduleSelf(this);
            scheduleSelf(this,t + HALF_PERIOD - t % HALF_PERIOD);
        }
    }

    @Override public void run() { invalidateSelf(); }
    @Override public void setAlpha(int value) { alpha=value; invalidateSelf(); }
    @Override public void setColorFilter(ColorFilter value) { paint.setColorFilter(value); invalidateSelf(); }
    @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
}
