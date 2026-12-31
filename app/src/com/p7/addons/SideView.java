package com.p7.addons;

/** Pixel geometry independent of Android, shared by rendering and host tests. */
final class SideView {
    static final String WIDE = "fisheye_wide";
    static final String COMPACT = "fisheye_compact";
    static final String SYNC = "fisheye_sync_position";
    static final int FRAME_W = 1280, FRAME_H = 720;
    static final int MARGIN = 132, TOP = 180;
    static final int GAP = 12;
    final int width, height;
    final double cx, cy, cos, sin, scale;
    final RoadLens road;
    final SideRow row;
    // Keep local sampling independent of the row origin, even for fractional offsets.
    private final double offsetY;
    final boolean rearFit;

    SideView(boolean wide, boolean left, int width, int height) {
        this(ViewProfile.preset(wide ? 1 : 0, left), left, width, height);
    }

    SideView(ViewProfile profile, boolean left, int width, int height) {
        this(profile,left,width,height,SideRow.LOWER);
    }

    SideView(ViewProfile profile,boolean left,int width,int height,SideRow row) {
        this.row=row;
        rearFit=profile.rearFit;
        this.width = width;
        this.height = height;
        RoadLens lens = RoadLens.forView(profile,left);
        road = profile.correction==0 ? null : lens;
        if(lens!=null && road==null) {
            cx=(left?320:960)+lens.rawX; offsetY=lens.rawY; cy=row.center+offsetY;
            cos=lens.rc/lens.rawSpan; sin=lens.rs/lens.rawSpan;
            scale=width/(double)lens.rawSpan;
            return;
        }
        if (road != null) {
            cx=left?320:960; offsetY=0; cy=row.center; cos=1; sin=0;
            scale=width/(double)RoadLens.APERTURE;
            return;
        }
        boolean classic = profile.preset == 0;
        double angle = Math.toRadians(profile.degrees(left));
        cos = Math.cos(angle);
        sin = Math.sin(angle);
        if (classic) {
            double offset = 112.25 * cos + 41.25 * Math.abs(sin);
            cx = left ? 320 - offset : 960 + offset;
            offsetY = 112.25 * Math.abs(sin) - 41.25 * cos;
            cy = row.center + offsetY;
            scale = width / (715.0 / 2.04);
            return;
        }
        // Keep the entire rotated footprint in one quadrant, with 4px to spare.
        Footprint f=new Footprint(cos,sin,width,height);
        double span=Math.min(profile.span,f.limit);
        double dx=f.maxX(span), dy=f.maxY(span);
        cx = (left ? 320 : 960) + Math.max(-dx, Math.min(dx, profile.x));
        offsetY = Math.max(-dy, Math.min(dy, profile.y));
        cy = row.center + offsetY;
        scale = width / span;
    }

    static final class Footprint {
        final double rx,ry,limit;
        Footprint(double cos,double sin,int width,int height) {
            double h=(double)height/width;
            rx=(Math.abs(cos)+h*Math.abs(sin))/2;
            ry=(Math.abs(sin)+h*Math.abs(cos))/2;
            limit=Math.min(316/rx,176/ry);
        }
        double maxX(double span) { return 316-span*rx; }
        double maxY(double span) { return 176-span*ry; }
    }

    // The stock shader occupies 11% of its canvas. Preserve its opaque edge.
    static float warningScale(boolean fish, boolean mirror) {
        return !fish ? 1f : (mirror ? -8f : 8f) / 11f;
    }

    static float warningOffset(boolean originallyLeft, float scale) {
        return (originallyLeft == (scale > 0) ? 0f : 1f) - (originallyLeft ? 0f : scale);
    }

    // TextureView has already stretched the 1280x720 buffer to its view size.
    // Undo that stretch, rotate around the physical crop centre, then use one
    // uniform scale on both axes. Mirror only the final display coordinates.
    float[] matrix(boolean mirror) {
        double a = scale * cos, b = -scale * sin, c = -b, d = a;
        if (mirror) { a = -a; b = -b; }
        return new float[] {
            (float) (a * FRAME_W / width), (float) (b * FRAME_H / height),
            (float) (width * .5 - a * cx - b * cy),
            (float) (c * FRAME_W / width), (float) (d * FRAME_H / height),
            (float) (height * .5 - c * cx - d * cy),
            0, 0, 1
        };
    }

    // Inverse of the live matrix, plus Android 12's radial sampling model.
    int sample(int[] pixels, boolean left, boolean mirror, int strength, double x, double y) {
        if (road!=null) return road.sample(pixels,left,row,mirror?.5-x:x-.5,(y-.5)*height/width,strength/240.);
        double u = (mirror ? .5-x : x-.5)*width/scale, v = (y-.5)*height/scale;
        double lens = left ? 320 : 960;
        double dx = cx + u*cos + v*sin - lens, dy = offsetY - u*sin + v*cos;
        double k = 1 - strength*.001*(dx*dx+dy*dy)/(360*360);
        double a=rearFit?strength*.001:0;
        return RoadLens.sampleQuadrant(pixels,left,row,dx*(k+a*ViewProfile.REAR_X),dy*(k+a*ViewProfile.REAR_Y));
    }

    static int width(boolean wide, int screenW, int screenH, boolean dual) {
        int preferred = wide ? 826 : 1000;
        int limit = Math.min(screenW - 2 * MARGIN,
                (int) ((screenH - TOP) * aspect(wide)));
        if (dual) limit = Math.min(limit, (screenW - GAP) / 2);
        return Math.max(1, Math.min(preferred, limit));
    }

    static double aspect(boolean wide) {
        return wide ? 748.0 / 469 : 715.0 / 451;
    }

    static int clampX(int x, int screenW, int width, boolean left, boolean dual) {
        int min = dual && !left ? (screenW + GAP) / 2 : 0;
        int max = dual && left ? (screenW - GAP) / 2 - width : screenW - width;
        return Math.max(min, Math.min(x, max));
    }

    static boolean separatePosition(boolean dual, String slot) {
        return dual && "S".equals(slot);
    }

    static String position(boolean sync, boolean dual, boolean left) {
        if (dual) return left ? "fisheye_dual_left_" : "fisheye_dual_right_";
        if (sync) return "fisheye_shared_";
        return left ? "fisheye_left_" : "fisheye_right_";
    }
}
