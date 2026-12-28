package com.p7.addons;

/** Physical screen coordinates, shared by the editor and the overlay. */
final class WarningPlacement {
    static final String PREFIX = "fisheye_bsd_";
    static final String SMART = PREFIX+"smart";
    static String key(boolean left) { return PREFIX + (left ? "left_" : "right_"); }

    static boolean swap(String primary, String secondary) {
        return "WARN".equals(primary) && "TURN".equals(secondary);
    }

    static final class Box {
        final int x, y, w, h;
        Box(int x, int y, int w, int h) {
            this.x=x; this.y=y; this.w=w; this.h=h;
        }
    }

    final int width, height, inset;
    final Box main;
    final boolean wide;
    final int preferred;
    final double aspect;

    WarningPlacement(int width, int height, Box main, boolean wide) {
        this(width,height,main,wide,0);
    }
    WarningPlacement(int width, int height, Box main, boolean wide,int requested) {
        this(width,height,main,wide,requested,SideView.aspect(wide));
    }
    WarningPlacement(int width,int height,Box main,ViewProfile profile,int requested) {
        this(width,height,main,profile.wide(),requested,profile.aspect());
    }
    private WarningPlacement(int width,int height,Box main,boolean wide,int requested,double aspect) {
        this.aspect=aspect;
        preferred=new WindowBounds(width,height).width(requested,wide,false,aspect);
        this.width=width;
        this.height=height;
        this.main=main;
        this.wide=wide;
        // Keep the P7 launcher rail and climate bar accessible.
        inset = width == 2400 && height == 1200 ? 120 : 0;
    }

    static boolean overlaps(Box a,Box b) {
        return a.x<b.x+b.w && b.x<a.x+a.w && a.y<b.y+b.h && b.y<a.y+a.h;
    }

    Box place(int x,int y,boolean smart) {
        int w=preferred;
        int h=(int)Math.round(w/aspect);
        if(x<0 || y<0) {
            x=main.x+main.w/2<(width+inset)/2 ? width-w:inset;
            y=SideView.TOP;
        }
        x=ViewProfile.clamp(x,inset,width-w);
        y=ViewProfile.clamp(y,0,height-inset-h);
        if(!smart) return new Box(x,y,w,h);
        // Prefer the requested side even when only a reduced window fits.
        // Full width above or below the main is preferred to a reduction.
        boolean right=x+w/2>main.x+main.w/2;
        int room=right?width-main.x-main.w-SideView.GAP:main.x-inset-SideView.GAP;
        if(room<w && room>=w*.55 && main.y<y+h+SideView.GAP && y<main.y+main.h+SideView.GAP) {
            if(main.y>=h+SideView.GAP || height-inset-main.y-main.h>=h+SideView.GAP){
                int top=main.y-h-SideView.GAP,bottom=main.y+main.h+SideView.GAP;
                int py=top>=0 && (bottom+h>height-inset || y-top<=bottom-y)?top:bottom;
                return new Box(x,py,w,h);
            }
            h=(int)Math.round(room/aspect);
            return new Box(right?width-room:inset,y,room,h);
        }
        return place(x,y);
    }

    Box place(int x, int y) {
        int w = preferred;
        int h = (int)Math.round(w / aspect);
        int left = main.x - SideView.GAP - inset;
        int right = width - main.x - main.w - SideView.GAP;
        int top = main.y - SideView.GAP;
        int bottom = height - inset - main.y - main.h - SideView.GAP;
        boolean automatic = x < 0 || y < 0;
        if (automatic) {
            x = right >= left ? width - SideView.MARGIN - w : SideView.MARGIN;
            y = SideView.TOP;
        }
        // Use a full-size window if any edge can fit it. Otherwise shrink
        // just the warning, preserving aspect and leaving the main untouched.
        int capacity = Math.max(Math.max(left,right), (int)(Math.max(top,bottom)*aspect));
        w = Math.max(1,Math.min(w,capacity));
        h = Math.max(1,(int)Math.round(w / aspect));
        x = ViewProfile.clamp(x,inset,width-w);
        y = ViewProfile.clamp(y,0,height-inset-h);
        int bx=x, by=y, best=Integer.MAX_VALUE;
        if (left >= w) {
            bx=Math.min(x,main.x-SideView.GAP-w);
            best=x-bx;
        }
        if (right >= w) {
            int rx=Math.max(x,width-right);
            if (rx-x < best) { bx=rx; best=rx-x; }
        }
        if (top >= h) {
            int ty=Math.min(y,top-h);
            if (y-ty < best) { bx=x; by=ty; best=y-ty; }
        }
        if (bottom >= h) {
            int dy=Math.max(y,height-inset-bottom);
            if (dy-y < best) { bx=x; by=dy; }
        }
        return new Box(bx,by,w,h);
    }
}
