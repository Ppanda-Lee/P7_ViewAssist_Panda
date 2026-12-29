package com.p7.addons;

/** Pan in both axes, pinch to zoom. Roll belongs to advanced settings. */
final class ViewGesture {
    static final int[] MODES={ViewProfile.ROAD,ViewProfile.REAR};
    static String label(int tab) { return ViewProfile.NAMES[MODES[tab]]; }
    static int tab(int preset) {
        for(int i=0;i<MODES.length;i++) if(MODES[i]==preset) return i;
        return -1; // Custom and older profiles are not a selected preset.
    }
    static boolean distinctCustom(ViewProfile value,boolean left) {
        for(int preset:MODES) if(value.sameView(ViewProfile.preset(preset,left))) return false;
        return true;
    }
    static ViewProfile adjust(ViewProfile p,boolean mirror,double dx,double scale) {
        return adjust(p,mirror,dx,0,scale,ViewProfile.MIN_SPAN,p.raw()?ViewProfile.RAW_SPAN:ViewProfile.MAX_SPAN);
    }
    private static ViewProfile adjust(ViewProfile p,boolean mirror,double dx,double dy,double scale,int low,int high) {
        int x=ViewProfile.clamp(p.x+(int)Math.round(p.span*(mirror?dx:-dx)),-200,200);
        int span=ViewProfile.clamp((int)Math.round(p.span/Math.max(.1,scale)),low,high);
        int y=ViewProfile.clamp(p.y-(int)Math.round(p.span*dy),-110,110);
        if(x==p.x && y==p.y && span==p.span) return p;
        return p.edited(x,y,p.rotation,span,p.correction);
    }

    static final class Limits {
        final int x,y,width,minWidth;
        Limits(ViewProfile p,boolean left,int w,int h,int strength) {
            if(p.road) {
                x=200; y=110;
                width=RoadLens.widthLimit(p,left,strength==0);
            } else {
                double angle=Math.toRadians(p.degrees(left));
                SideView.Footprint f=new SideView.Footprint(Math.cos(angle),Math.sin(angle),w,h);
                width=Math.min(p.raw()?ViewProfile.RAW_SPAN:ViewProfile.MAX_SPAN,(int)f.limit);
                int span=Math.min(width,p.span);
                x=Math.min(200,(int)f.maxX(span));
                y=Math.min(110,(int)f.maxY(span));
            }
            // Preserve the standard range at normal framing. Allow a 1.5x
            // zoom at narrow edges without unlocking extreme zoom everywhere.
            minWidth=p.road?Math.min(ViewProfile.MIN_SPAN,Math.max(ViewProfile.MIN_ROAD_STORAGE,
                    (2*width+2)/3)):ViewProfile.MIN_SPAN;
        }
        ViewProfile fit(ViewProfile p) {
            return new ViewProfile(p.preset,ViewProfile.clamp(p.x,-x,x),ViewProfile.clamp(p.y,-y,y),
                    p.rotation,ViewProfile.clamp(p.span,minWidth,width),p.correction,p.road,p.presetRoll,p.rearFit);
        }
        ViewProfile drag(ViewProfile start,boolean mirror,double dx,double scale) {
            return drag(start,mirror,dx,0,scale);
        }
        ViewProfile drag(ViewProfile start,boolean mirror,double dx,double dy,double scale) {
            ViewProfile base=fit(start);
            ViewProfile next=adjust(base,mirror,dx,dy,scale,minWidth,width);
            return next==base?start:next;
        }
    }
}
