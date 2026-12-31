package com.p7.addons;

/** Equidistant lens and virtual camera, in 640 x 360 quadrant coordinates.
 * The focal estimate is from garage markings, not a factory calibration. */
final class RoadLens {
    static final float F = 195f, APERTURE = 544f;
    // The left virtual camera was framed on a mirrored 826 x 518 display.
    // Inverse warp in display-width units; preserve the original pixel rounding.
    private static final double WIDTH=826, HEIGHT=518, SHEAR=.305;
    private static final double CROP=Math.round(HEIGHT*.5*SHEAR);
    private static final double SCALE=(WIDTH-2*CROP)/WIDTH;
    private static final double TOP=Math.round((1/SCALE-1)*HEIGHT*.5);
    private static final double DY=((HEIGHT*.5+TOP)*SCALE-HEIGHT*.5)/WIDTH;
    private static final double HALF_H=.315; // includes window height rounding

    // One immutable geometry per side, shared by the editor, relay and stills.
    // Editing a percentage changes the blend uniform only. Never cache the
    // display transform (its dimensions and final mirror can change separately).
    private static volatile RoadLens cachedLeft, cachedRight;
    private final ViewProfile profile;
    static RoadLens forView(ViewProfile p, boolean left) {
        if (!p.road) return null;
        RoadLens hit=left?cachedLeft:cachedRight;
        if (hit!=null) {
            ViewProfile q=hit.profile;
            if (p.x==q.x && p.y==q.y && p.span==q.span && p.rotation==q.rotation) return hit;
        }
        RoadLens lens=new RoadLens(p,left);
        if (left) cachedLeft=lens; else cachedRight=lens;
        return lens;
    }

    final float[] rays = new float[9]; // column-major, shared with GLES
    final float span;
    final float rawX,rawY,rawSpan,rc,rs;

    RoadLens(ViewProfile p) { this(p,false); }
    RoadLens(ViewProfile p, boolean left) { this(p,left,false); }
    // Find the largest selectable whole pixel using the exact renderer's edge test.
    static int widthLimit(ViewProfile p,boolean left,boolean raw) {
        RoadLens l=new RoadLens(p,left,true);
        return (int)(raw?l.rawSpan:l.span);
    }
    private RoadLens(ViewProfile p,boolean left,boolean measuring) {
        profile=p;
        double a=p.x/F, b=p.y/F, r=Math.toRadians(p.rotation/10.);
        double ca=Math.cos(a), sa=Math.sin(a), cb=Math.cos(b), sb=Math.sin(b);
        double cr=Math.cos(r), sr=Math.sin(r);
        // Right, down, forward in the physical lens frame.
        set(0,ca*cr+sa*sb*sr, -cb*sr, -sa*cr+ca*sb*sr);
        set(3,ca*sr-sa*sb*cr, cb*cr, -sa*sr-ca*sb*cr);
        set(6,sa*cb,sb,ca*cb);
        // Narrow only when an extreme adjustment would sample a neighbouring lens.
        double hi=p.span,lo=0;
        // A custom edit retains the projection family through p.road. Fit the
        // actual sheared footprint, including the crop offset, before blending.
        boolean wide=left && p.road;
        if(measuring) {
            hi=521;
            while(hi-lo>1) {
                double mid=Math.floor((lo+hi)/2);
                if(fits(mid,wide)) lo=mid; else hi=mid;
            }
            hi=lo;
        } else if (!fits(hi,wide)) {
            for(int i=0;i<10;i++) {
                double mid=(lo+hi)/2;
                if (fits(mid,wide)) lo=mid; else hi=mid;
            }
            hi=lo;
        }
        span=(float)hi;
        for(int i=0;i<6;i++) rays[i]*=span/F;
        // The linear and projected images share the same centre and roll.
        // Fit the rotated source rectangle within the camera, just as for
        // the projected rays. The master-off path uses this exact transform.
        double k=factor(rays[6],rays[7],rays[8]);
        rawX=(float)(rays[6]*k);
        rawY=(float)(rays[7]*k);
        double sx=(316-Math.abs(rawX))/(.5*Math.abs(cr)+HALF_H*Math.abs(sr));
        double sy=(176-Math.abs(rawY))/(.5*Math.abs(sr)+HALF_H*Math.abs(cr));
        rawSpan=(float)Math.min(span,Math.min(sx,sy));
        rc=(float)(rawSpan*cr);
        rs=(float)(rawSpan*sr);
        if (wide) {
            for (int i=0;i<3;i++) {
                double u=rays[i], v=rays[i+3];
                rays[i]=(float)(u*SCALE);
                rays[i+3]=(float)((v+SHEAR*u)*SCALE);
                rays[i+6]=(float)(rays[i+6]+(v+SHEAR*u)*DY);
            }
        }
    }

    private void set(int i,double a,double b,double c) {
        rays[i]=(float)a; rays[i+1]=(float)b; rays[i+2]=(float)c;
    }
    private boolean fits(double span,boolean wide) {
        double k=span/F;
        for(int j=0;j<=32;j++) {
            double t=j/16.-1;
            if (!inside(.5*t,HALF_H,k,wide) || !inside(.5*t,-HALF_H,k,wide)
                    || !inside(.5,HALF_H*t,k,wide) || !inside(-.5,HALF_H*t,k,wide)) return false;
        }
        return true;
    }
    private boolean inside(double u,double v,double k,boolean wide) {
        if (wide) {
            v=SCALE*v+DY;
            u=SCALE*u+SHEAR*v;
        }
        u*=k;
        v*=k;
        double x=ray(0,u,v), y=ray(1,u,v), z=ray(2,u,v);
        double f=factor(x,y,z);
        // Keep a margin before the shader's final 317.5 / 177.5 pixel clamp.
        return Math.abs(x*f)<=(wide?316.75:316) && Math.abs(y*f)<=176;
    }
    private double ray(int i,double u,double v) { return rays[i]*u+rays[i+3]*v+rays[i+6]; }
    private static double factor(double x,double y,double z) {
        double d=Math.sqrt(x*x+y*y);
        return d<1e-7 ? F : F*Math.atan2(d,z)/d;
    }
    int sample(int[] pixels,boolean left,double u,double v,double blend) {
        return sample(pixels,left,SideRow.LOWER,u,v,blend);
    }
    int sample(int[] pixels,boolean left,SideRow row,double u,double v,double blend) {
        double t=left ? MirrorCurve.project(u,v) : v;
        double x=ray(0,u,t),y=ray(1,u,t),f=factor(x,y,ray(2,u,t));
        double a=blend*x*f+(1-blend)*(rawX+rc*u+rs*v);
        double b=blend*y*f+(1-blend)*(rawY-rs*u+rc*v);
        return sampleQuadrant(pixels,left,row,a,b);
    }

    static int sampleQuadrant(int[] pixels,boolean left,double a,double b) {
        return sampleQuadrant(pixels,left,SideRow.LOWER,a,b);
    }
    static int sampleQuadrant(int[] pixels,boolean left,SideRow row,double a,double b) {
        // The relay uses GL_LINEAR. Interpolate the still frame at pixel
        // centres too, keeping all four taps within the same side camera.
        double px=319.5+Math.max(-317.5,Math.min(317.5,a));
        double py=179.5+Math.max(-177.5,Math.min(177.5,b));
        int sx=(int)px,sy=(int)py, i=row.offset(left)+sy*SideView.FRAME_W+sx;
        int k=(int)((px-sx)*256),l=(int)((py-sy)*256);
        return mix(mix(pixels[i],pixels[i+1],k),mix(pixels[i+1280],pixels[i+1281],k),l);
    }
    private static int mix(int x,int y,int k) {
        int rb=((x&0xff00ff)*(256-k)+(y&0xff00ff)*k+0x800080)>>>8;
        int g=((x&0xff00)*(256-k)+(y&0xff00)*k+0x8000)>>>8;
        return (x&0xff000000)|(rb&0xff00ff)|(g&0xff00);
    }
}
