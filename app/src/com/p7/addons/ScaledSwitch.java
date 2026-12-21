package com.p7.addons;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.widget.Switch;

/**
 * Switch with pixel-exact track/thumb sizes so it follows the settings page's
 * uiScale.  Android's stock switch drawables stay at the system density (and
 * on the Android 12 head unit were only ~29px wide); the surrounding dp layout
 * was scaled but the toggle itself was not.
 */
final class ScaledSwitch extends Switch {

    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final int trackWidth;
    private final int trackHeight;
    private final int thumbSize;
    private final int thumbInset;
    private final int onColor;
    private final int offColor;
    private final int thumbOn;
    private final int thumbOff;

    ScaledSwitch(Context context, int trackWidth, int trackHeight,
                 int thumbSize, int thumbInset, int onColor, int offColor,
                 int thumbOn, int thumbOff) {
        super(context);
        this.trackWidth = trackWidth;
        this.trackHeight = trackHeight;
        this.thumbSize = thumbSize;
        this.thumbInset = thumbInset;
        this.onColor = onColor;
        this.offColor = offColor;
        this.thumbOn = thumbOn;
        this.thumbOff = thumbOff;
        setShowText(false);
        setText("");
        setSingleLine(true);
        // Do not let the theme's small stock track/thumb drive measurement.
        setTrackDrawable(null);
        setThumbDrawable(null);
        setBackground(null);
        setPadding(0, 0, 0, 0);
    }

    @Override
    public void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        setMeasuredDimension(resolveSize(trackWidth, widthMeasureSpec),
                resolveSize(trackHeight, heightMeasureSpec));
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        float w = getWidth();
        float h = getHeight();
        if (w <= 0f || h <= 0f) {
            return;
        }
        paint.setColor(isChecked() ? onColor : offColor);
        canvas.drawRoundRect(0f, 0f, w, h, h / 2f, h / 2f, paint);
        float top = (h - thumbSize) / 2f;
        float left = isChecked() ? w - thumbInset - thumbSize : thumbInset;
        paint.setColor(isChecked() ? thumbOn : thumbOff);
        canvas.drawOval(left, top, left + thumbSize, top + thumbSize, paint);
    }
}
