package com.p7.addons;

/** Physical pixels relative to the live window, independent of the camera crop. */
final class ArrowStyle {
    static final int WIDTH=70, HEIGHT=46, TOP=11;
    static float center(int width, boolean left) {
        float inset=Math.min(width*.5f,Math.max(WIDTH*.5f+8,Math.round(width*.22f)));
        return left?inset:width-inset;
    }
    static int background(boolean night) { return night?0x4d0a1114:0x990a1114; }
    static int color(boolean night,boolean dim) {
        if(dim) return 0xff086b4a;
        return night?0xff00ae73:0xff22e699;
    }
}
