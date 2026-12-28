package com.p7.addons;

import com.p7.addons.WarningPlacement.Box;

/** Shared by the live windows and both layout editors. All units are physical pixels. */
final class WindowBounds {
    final int sw, sh, rail;
    WindowBounds(int w,int h) {
        sw=w; sh=h; rail=w==2400 && h==1200?120:0;
    }
    int width(int requested,boolean wide,boolean dual) {
        return width(requested,wide,dual,SideView.aspect(wide));
    }
    int width(int requested,boolean wide,boolean dual,double aspect) {
        int max=Math.min(sw-rail,(int)((sh-rail)*aspect));
        if(dual) max=Math.min(max,(sw-SideView.GAP)/2-rail);
        int fallback=SideView.width(wide,sw,sh,dual);
        return ViewProfile.clamp(requested<=0?fallback:requested,Math.min(440,max),max);
    }
    static int snap(int value,int edge) {
        return Math.abs(value-edge)<=18?edge:value;
    }
    Box fit(int x,int y,int requested,boolean wide,boolean left,boolean dual,boolean magnet) {
        return fit(x,y,requested,wide,left,dual,magnet,SideView.aspect(wide));
    }
    Box fit(int x,int y,int requested,boolean wide,boolean left,boolean dual,boolean magnet,double aspect) {
        int w=width(requested,wide,dual,aspect), h=(int)Math.round(w/aspect);
        int min=dual&&!left?(sw+SideView.GAP)/2:rail;
        int max=(dual&&left?(sw-SideView.GAP)/2:sw)-w, bottom=sh-rail-h;
        if(magnet) {
            if(rail>0) {
                x=snap(x,1574);
                x=snap(x,1560-w);
            }
            x=snap(snap(x,min),max);
            y=snap(snap(y,0),bottom);
        }
        return new Box(ViewProfile.clamp(x,min,max),ViewProfile.clamp(y,0,bottom),w,h);
    }
}
