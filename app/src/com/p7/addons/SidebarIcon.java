package com.p7.addons;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.view.View;

/** Icons keyed by the saved settings page ID, independent of menu order. */
final class SidebarIcon extends View {
    private final Paint pen = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path outline = new Path();
    private boolean badge;

    void setBadge(boolean visible) {
        if (badge==visible) return;
        badge=visible;
        invalidate();
    }

    SidebarIcon(Context context, int tab, int color) {
        super(context);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        pen.setColor(color);
        pen.setStrokeWidth(2.1f);
        pen.setStyle(Paint.Style.STROKE);
        pen.setStrokeCap(Paint.Cap.ROUND);
        pen.setStrokeJoin(Paint.Join.ROUND);
        switch (tab) {
            case 0:
                outline.addRoundRect(1.5f, 3.5f, 22.5f, 20.5f, 3.5f, 3.5f, Path.Direction.CW);
                outline.addCircle(16.5f, 9, 1.4f, Path.Direction.CW);
                outline.moveTo(2, 16); outline.lineTo(8, 10);
                outline.lineTo(14, 16); outline.lineTo(17, 13); outline.lineTo(22, 18);
                break;
            case 1:
                outline.moveTo(10, 5); outline.quadTo(12, 2, 14, 5);
                outline.lineTo(21.5f, 17); outline.quadTo(23, 20.5f, 20, 20.5f);
                outline.lineTo(4, 20.5f); outline.quadTo(1, 20.5f, 2.5f, 17); outline.close();
                outline.moveTo(12, 9); outline.lineTo(12, 13);
                outline.moveTo(12, 16.5f); outline.lineTo(12, 16.7f);
                break;
            case 2:
                outline.addCircle(12, 12, 3.5f, Path.Direction.CW);
                for (int i = 0; i < 32; i++) {
                    double a = (i - 0.5) * Math.PI / 16;
                    float r = i % 4 < 2 ? 10f : 8.15f;
                    float x = 12 + r * (float) Math.cos(a);
                    float y = 12 + r * (float) Math.sin(a);
                    if (i == 0) outline.moveTo(x, y);
                    else outline.lineTo(x, y);
                }
                outline.close();
                break;
            case 3:
                outline.addRoundRect(1.5f,3.5f,22.5f,20.5f,3,3,Path.Direction.CW);
                outline.moveTo(10,4); outline.lineTo(10,20);
                outline.moveTo(10,11); outline.lineTo(22,11);
                break;
            case SettingsLayout.UPDATE_TAB:
                outline.moveTo(12,2); outline.lineTo(12,15);
                outline.moveTo(6,10); outline.lineTo(12,16); outline.lineTo(18,10);
                outline.moveTo(2,16); outline.lineTo(2,19);
                outline.quadTo(2,22,5,22); outline.lineTo(19,22);
                outline.quadTo(22,22,22,19); outline.lineTo(22,16);
                break;
        }
    }

    @Override protected void onDraw(Canvas canvas) {
        int save = canvas.save();
        canvas.scale(getWidth() / 24f, getHeight() / 24f);
        canvas.drawPath(outline, pen);
        if (badge) {
            int old=pen.getColor();
            pen.setStyle(Paint.Style.FILL);
            pen.setColor(0xfffa4045);
            canvas.drawCircle(20.5f,3.5f,3.4f,pen);
            pen.setColor(old);
            pen.setStyle(Paint.Style.STROKE);
        }
        canvas.restoreToCount(save);
    }
}
