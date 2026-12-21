package com.p7.addons;

/** Screen deltas in display widths. Roll is already applied before mirroring. */
final class ViewGesture {
    static final int[] MODES={ViewProfile.ROAD,ViewProfile.REAR,ViewProfile.NEAR};
    static String label(int tab) { return ViewProfile.NAMES[MODES[tab]]; }
    static int tab(int preset) {
        for(int i=0;i<MODES.length;i++) if(MODES[i]==preset) return i;
        return -1; // Custom and older profiles are not a selected preset.
    }
    static boolean distinctCustom(ViewProfile value,boolean left) {
        for(int preset:MODES) if(value.sameView(ViewProfile.preset(preset,left))) return false;
        return true;
    }
    static ViewProfile adjust(ViewProfile p,boolean mirror,double dx,double dy,double scale,double degrees) {
        double angle=Math.toRadians(p.rotation/10.);
        double c=Math.cos(angle),s=Math.sin(angle);
        double u=mirror?dx:-dx, v=-dy;
        double x=p.span*(c*u+s*v),y=p.span*(-s*u+c*v);
        int roll=p.rotation+(int)Math.round((mirror?1:-1)*degrees*10);
        return new ViewProfile(ViewProfile.CUSTOM,p.x+(int)Math.round(x),p.y+(int)Math.round(y),roll,
                (int)Math.round(p.span/Math.max(.1,scale)),p.correction,p.road);
    }
}
