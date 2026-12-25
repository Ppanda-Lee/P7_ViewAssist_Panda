package com.p7.addons;

/** Equidistant lens and virtual camera, in 640 x 360 quadrant coordinates.
 * The focal estimate is from garage markings, not a factory calibration. */
final class RoadLens {
    static final float F = 195f, APERTURE = 544f;
    // Ce2.1.8 left-only preview constants.  At 826x518 the left rear-view
    // mirror first widens to span420, then applies a 17-degree vertical-line
    // shear, crops the invalid side wedges and zooms both axes equally.
    // The affine below folds that final output back into virtual-camera
    // coordinates, so the shader keeps using the same uRoad matrix contract.
    private static final float WIDE_W = 826f, WIDE_H = 518f;
    private static final float WIDE_SHEAR = .305f;
    private static final float WIDE_CROP = 79f, WIDE_TOP = 61f;
    private static final float WIDE_ZOOM = WIDE_W / (WIDE_W - 2f * WIDE_CROP);
    final float[] rays = new float[9]; // column-major, shared with GLES
    final float span;
    final float rawX,rawY,rawSpan,rc,rs;

    RoadLens(ViewProfile p) { this(p,false); }
    RoadLens(ViewProfile p, boolean left) {
        double a=p.x/F, b=p.y/F, r=Math.toRadians(p.rotation/10.);
        double ca=Math.cos(a), sa=Math.sin(a), cb=Math.cos(b), sb=Math.sin(b);
        double cr=Math.cos(r), sr=Math.sin(r);
        // Right, down, forward in the physical lens frame.
        set(0,ca*cr+sa*sb*sr, -cb*sr, -sa*cr+ca*sb*sr);
        set(3,ca*sr-sa*sb*cr, cb*cr, -sa*sr-ca*sb*cr);
        set(6,sa*cb,sb,ca*cb);
        // Narrow only when an extreme adjustment would sample a neighbouring lens.
        double hi=p.span,lo=0;
        boolean wide = left && p.preset == ViewProfile.ROAD;
        // The widened left view intentionally uses more of the fisheye edge.
        // It is the same RoadLens formula, not a second lens algorithm.
        if (!wide && !fits(hi)) {
            for(int i=0;i<10;i++) {
                double mid=(lo+hi)/2;
                if (fits(mid)) lo=mid; else hi=mid;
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
        double sx=(316-Math.abs(rawX))/(.5*Math.abs(cr)+.315*Math.abs(sr));
        double sy=(176-Math.abs(rawY))/(.5*Math.abs(sr)+.315*Math.abs(cr));
        rawSpan=(float)Math.min(span,Math.min(sx,sy));
        rc=(float)(rawSpan*cr);
        rs=(float)(rawSpan*sr);
        if (wide) {
            // Source (final output) uv -> widened, vertically-sheared virtual
            // camera uv.  Values are derived at 826x518:
            //   xp = crop + (x+.5)/zoom - .5 - shear*(yp-cy)
            //   yp = (y+top+.5)/zoom - .5
            // then mirrored u_pre=.5-(xp+.5)/W, v_pre=(yp+.5-H/2)/W.
            // The same affine is valid for the shader because its d matches
            // the normalized SideView u,v coordinates after aspect scaling.
            final double[] affine = {
                    .808716707021792, .246658595641646, -7.7783770790707e-05,
                    0, .808716707021792, -0.00025502875669084,
                    0, 0, 1};
            final float[] old = rays.clone();
            for (int i=0;i<3;i++) {
                double x0=old[i], x1=old[i+3], x2=old[i+6];
                rays[i]   =(float)(x0*affine[0]+x1*affine[3]+x2*affine[6]);
                rays[i+3] =(float)(x0*affine[1]+x1*affine[4]+x2*affine[7]);
                rays[i+6] =(float)(x0*affine[2]+x1*affine[5]+x2*affine[8]);
            }
        }
    }

    private void set(int i,double a,double b,double c) {
        rays[i]=(float)a; rays[i+1]=(float)b; rays[i+2]=(float)c;
    }
    private boolean fits(double s) {
        for(int j=0;j<=32;j++) {
            double x=.5*s/F, y=.315*s/F, t=j/16.-1;
            if(!inside(x*t,y)||!inside(x*t,-y)||!inside(x,y*t)||!inside(-x,y*t)) return false;
        }
        return true;
    }
    private boolean inside(double u,double v) {
        double x=ray(0,u,v), y=ray(1,u,v), z=ray(2,u,v);
        double f=factor(x,y,z);
        return Math.abs(x*f)<=316 && Math.abs(y*f)<=176;
    }
    private double ray(int i,double u,double v) { return rays[i]*u+rays[i+3]*v+rays[i+6]; }
    private static double factor(double x,double y,double z) {
        double d=Math.sqrt(x*x+y*y);
        return d<1e-7 ? F : F*Math.atan2(d,z)/d;
    }
    int sample(int[] pixels,boolean left,double u,double v,double blend) {
        double x=ray(0,u,v),y=ray(1,u,v),f=factor(x,y,ray(2,u,v));
        double a=blend*x*f+(1-blend)*(rawX+rc*u+rs*v);
        double b=blend*y*f+(1-blend)*(rawY-rs*u+rc*v);
        // The relay uses GL_LINEAR. Interpolate the still frame at pixel
        // centres too, keeping all four taps within the same side camera.
        double px=319.5+Math.max(-317.5,Math.min(317.5,a));
        double py=179.5+Math.max(-177.5,Math.min(177.5,b));
        int sx=(int)px,sy=(int)py, i=(360+sy)*1280+(left?0:640)+sx;
        int k=(int)((px-sx)*256),l=(int)((py-sy)*256);
        return mix(mix(pixels[i],pixels[i+1],k),mix(pixels[i+1280],pixels[i+1281],k),l);
    }
    private static int mix(int x,int y,int k) {
        int rb=((x&0xff00ff)*(256-k)+(y&0xff00ff)*k+0x800080)>>>8;
        int g=((x&0xff00)*(256-k)+(y&0xff00)*k+0x8000)>>>8;
        return (x&0xff000000)|(rb&0xff00ff)|(g&0xff00);
    }
}
