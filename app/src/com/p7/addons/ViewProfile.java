package com.p7.addons;

/** Coordinates use source pixels relative to the centre of a physical quadrant. */
final class ViewProfile {
    // Preserve historical IDs for upgrades without offering those presets again.
    static final String[] NAMES = {"原有取景","原有取景","原有取景","原有取景","已微调","中后视野","后视镜视野","原生鱼眼"};
    static final int RAW = 7; // Independent warning window only, no roll or lens correction.
    static final int RAW_SPAN = 625; // 16:9 with a 4 px guard inside the quadrant.
    boolean raw() { return preset==RAW; }
    static ViewProfile raw(int x,int span) {
        return raw(x,0,span);
    }
    static ViewProfile raw(int x,int y,int span) {
        return new ViewProfile(RAW,x,y,0,span,0,false,false);
    }
    static final int ROAD = 6;
    static final int CUSTOM = 4;
    static final int REAR = 5;
    static final int NEAR = 3;
    static final int MIN_SPAN=200, MIN_ROAD_STORAGE=32, MAX_SPAN=520;
    int family() {
        if(raw()) return RAW;
        if(road) return ROAD;
        return preset==REAR || preset==CUSTOM ? REAR : -1;
    }
    final int preset, x, y, rotation, span, correction;
    final boolean road, presetRoll, rearFit;
    // Axis-specific reference radii squared, in 360px units. A rotated
    // 640x360 quadrant can afford more expansion along X than Y.
    static final float REAR_X=.62f, REAR_Y=.20f;

    ViewProfile(int preset, int x, int y, int rotation, int span, int correction) {
        this(preset,x,y,rotation,span,correction,preset==ROAD);
    }

    ViewProfile(int preset, int x, int y, int rotation, int span, int correction, boolean road) {
        this(preset,x,y,rotation,span,correction,road,preset==0);
    }

    ViewProfile(int preset,int x,int y,int rotation,int span,int correction,boolean road,boolean presetRoll) {
        this(preset,x,y,rotation,span,correction,road,presetRoll,preset==REAR);
    }

    ViewProfile(int preset,int x,int y,int rotation,int span,int correction,boolean road,boolean presetRoll,boolean rearFit) {
        this.rearFit=rearFit && !road && (preset==REAR || preset==CUSTOM);
        this.road = road;
        // The legacy rear calibration has a half-tenth that the rotation slider
        // cannot represent. Never infer it from a saved custom slider value.
        this.presetRoll = !road && presetRoll;
        this.preset = clamp(preset, 0, NAMES.length - 1);
        this.x = clamp(x, -200, 200);
        this.y = clamp(y, -110, 110);
        this.rotation = clamp(rotation, -350, 350);
        // Preserve valid narrow edge edits when reloading either window.
        this.span = clamp(span, road?MIN_ROAD_STORAGE:MIN_SPAN, raw()?RAW_SPAN:MAX_SPAN);
        this.correction = clamp(correction, -1, 100);
    }

    static int clamp(int n, int lo, int hi) { return Math.max(lo, Math.min(hi, n)); }

    static ViewProfile preset(int index, boolean left) {
        int sign = left ? -1 : 1;
        // Calibrate before mirroring. A -1.5 degree camera roll is clockwise
        // on the mirrored left display. Saved custom angles bypass presets.
        int trim = left ? -15 : 0;
        switch (index) {
            case RAW: return raw(0,RAW_SPAN);
            case 0: return new ViewProfile(0, sign*119, -8, -sign*162+trim, 350, -1);
            case 2: return new ViewProfile(2, sign*138, -23, -sign*125+trim, 302, -1);
            case NEAR: return new ViewProfile(NEAR, sign*56, 48, -sign*100+trim, 316, -1);
            // Shift toward the tail before the optional final display flip.
            case REAR: return left ? new ViewProfile(REAR,-107,18,61,392,78)
                                   : new ViewProfile(REAR,109,4,-48,392,56);
            // Ce2.1.8: the left rear-view mirror uses the wider lens region and
            // a left-only vertical-line correction in RoadLens.  Keep the
            // accepted right-hand view exactly as it was.
            case ROAD: return new ViewProfile(ROAD,left?-144:173,6,left?160:-220,left?420:305,100);
            // Trial framing for both near traffic and the adjacent lane.
            default: return new ViewProfile(1, sign*86, -14, (left ? 90 : -100)+trim, 388, -1);
        }
    }

    ViewProfile asCustom() {
        return edited(x,y,rotation,span,correction);
    }

    ViewProfile edited(int x,int y,int rotation,int span,int correction) {
        if(raw()) return raw(x,y,span);
        return new ViewProfile(CUSTOM,x,y,rotation,span,correction,road,
                presetRoll && rotation==this.rotation,rearFit);
    }

    boolean sameView(ViewProfile other) {
        return raw()==other.raw() && x==other.x && y==other.y && rotation==other.rotation &&
                span==other.span && correction==other.correction && road==other.road
                && presetRoll==other.presetRoll && rearFit==other.rearFit && wide()==other.wide();
    }

    double degrees(boolean left) {
        return presetRoll ? (left ? 14.65 : -16.15) : rotation / 10.0;
    }

    double aspect() { return raw()?16.0/9.0:SideView.aspect(wide()); }
    boolean wide() { return preset != 0; }

    // Without the projection shader keep the chosen rearward crop in the
    // TextureView instead of displaying the centred shader input aperture.
    ViewProfile forDisplay(int strength) {
        return road && strength==0 ? new ViewProfile(CUSTOM,x,y,rotation,span,0,true) : this;
    }

    // Soften the outer edge at the three automatic levels. Explicit per-side
    // percentages keep their old scale, including full correction at 100%.
    int strength(int level) {
        if (level <= 0) return 0;
        return correction < 0 ? clamp(level, 1, 3)*70 : Math.round(correction*2.4f);
    }
}
