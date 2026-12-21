package com.p7.addons;

/** Physical screen bounds for the two BSD text bars. X is relative to the
 * bar's own edge, preserving the original left and right position keys. */
final class WarningBarLayout {
    static final int ALERT_COLOR = 0xffff0000;
    final int x, y, width, height;

    WarningBarLayout(int sw, int sh, int w, int h, boolean left, int x, int y) {
        boolean p7 = sw == 2400 && sh == 1200;
        int controls = p7 ? 120 : 0;
        int margin = p7 ? 12 : 0;
        width = Math.min(w, sw - controls - 2 * margin);
        height = Math.min(h, sh - controls - 2 * margin);
        int minX = margin + (left ? controls : 0);
        int maxX = sw - width - margin - (left ? 0 : controls);
        this.x = Math.max(minX, Math.min(maxX, x));
        this.y = Math.max(margin, Math.min(sh - controls - height - margin, y));
    }

    static int dragDelta(boolean left, int dx) {
        return left ? dx : -dx;
    }
}
