package com.p7.addons;

import java.util.Locale;

class RoadLensChecks {
    static void check(boolean ok,String message) {
        if(!ok) throw new AssertionError(message);
    }

    // Reproject the same edge into both 826 x 518 windows. Positive x here
    // is unmirrored. The final mirror does not affect chord distance.
    static double bow(double[][] xy,int n) {
        double dx=xy[n-1][0]-xy[0][0],dy=xy[n-1][1]-xy[0][1],peak=0;
        for(int i=1;i<n-1;i++)
            peak=Math.max(peak,Math.abs(dx*(xy[i][1]-xy[0][1])-dy*(xy[i][0]-xy[0][0])));
        return peak/Math.hypot(dx,dy);
    }
    static void garage() {
        // 18:15 right quadrant, x=330..540 at 10 px intervals.
        int[] edge={279,279,278,278,277,276,275,274,272,271,269,267,265,262,260,257,254,251,247,244,240,235};
        SideView old=new SideView(ViewProfile.preset(5,false),false,826,518);
        RoadLens road=new RoadLens(ViewProfile.preset(6,false));
        double[][] before=new double[edge.length][2],after=new double[edge.length][2];
        int n=0;
        for(int i=0;i<edge.length;i++) {
            double x=330+i*10,y=edge[i],dx=x-320,dy=y-180;
            double r=Math.hypot(dx,dy),theta=r/RoadLens.F;
            double[] ray={dx*Math.sin(theta)/r,dy*Math.sin(theta)/r,Math.cos(theta)};
            double[] dot=new double[3];
            for(int j=0;j<9;j++) dot[j/3]+=ray[j%3]*road.rays[j];
            double scale=826*Math.pow(RoadLens.F/road.span,2)/dot[2];
            double u=dot[0]*scale,v=dot[1]*scale;
            double a=((x+640-old.cx)*old.cos-(y+360-old.cy)*old.sin)*old.scale;
            double b=((x+640-old.cx)*old.sin+(y+360-old.cy)*old.cos)*old.scale;
            if(Math.max(Math.abs(u),Math.abs(a))>413 || Math.max(Math.abs(v),Math.abs(b))>259) continue;
            before[n]=new double[]{a,b};
            after[n++]=new double[]{u,v};
        }
        check(n>=10,"insufficient common coverage");
        double raw=bow(before,n),rect=bow(after,n);
        System.out.printf(Locale.ROOT,"Right garage edge: %d common samples, peak chord error %.2f -> %.2f px%n",n,raw,rect);
        check(rect<raw && rect<3,"parking line regression");
    }
    // Check the source coordinate before either the shader or CPU clamps it.
    // A uniform-colour quadrant alone cannot reveal repeated edge pixels.
    static void checkFootprint(RoadLens l) {
        for (int i=0;i<=512;i++) {
            double t=i/256.-1;
            for (int edge=0;edge<4;edge++) {
                double u=.5*(edge<2?t:edge==2?1:-1);
                double v=.315*(edge>=2?t:edge==0?1:-1);
                float[] m=l.rays;
                double x=m[0]*u+m[3]*v+m[6], y=m[1]*u+m[4]*v+m[7], z=m[2]*u+m[5]*v+m[8];
                double d=Math.hypot(x,y), k=d<1e-7?RoadLens.F:RoadLens.F*Math.atan2(d,z)/d;
                check(Math.abs(x*k)<317.5 && Math.abs(y*k)<177.5,"projected edge clamp");
                check(Math.abs(l.rawX+l.rc*u+l.rs*v)<317.5 && Math.abs(l.rawY-l.rs*u+l.rc*v)<177.5,"raw edge clamp");
            }
        }
    }

    static void continuity(boolean left, ViewProfile p) {
        RoadLens lens=RoadLens.forView(p,left);
        float[] reference=left
            ? p.rotation==160 ? new float[]{1.2282659f,-.47989208f,1.1380303f,.76434654f,1.5272155f,.63219935f,-.6730734f,.03028277f,.7389556f}
            : p.rotation==168 ? new float[]{1.2227048f,-.50321215f,1.1339387f,.7797617f,1.5132394f,.646813f,-.67307824f,.030287176f,.738951f}
            : new float[]{1.198088f,-.5954663f,1.1153705f,.8398724f,1.454413f,.7039786f,-.67309725f,.030305728f,.73893297f}
            : new float[]{.90197974f,.5856458f,-1.1357237f,-.40465936f,1.4495242f,.42608356f,.7749264f,.030764377f,.6313023f};
        for(int i=0;i<9;i++) check(Math.abs(lens.rays[i]-reference[i])<1e-6,"default ray changed");
        checkFootprint(lens);
        check(RoadLens.forView(p.asCustom(),left)==lens,"custom lost cached geometry");
        check(RoadLens.forView(p,!left)!=lens,"cross-side cache");
        check(RoadLens.forView(ViewProfile.preset(5,left),left)==null,"unexpected projection");
        for(int percent=-1;percent<=100;percent++) {
            ViewProfile q=new ViewProfile(4,p.x,p.y,p.rotation,p.span,percent,true);
            check(RoadLens.forView(q,left)==lens,"strength must only affect blend");
            check(java.util.Arrays.equals(new RoadLens(q,left).rays,lens.rays),"cold custom projection");
        }
        ViewProfile moved=ViewGesture.adjust(p,true,16./826,1);
        RoadLens after=RoadLens.forView(moved,left);
        check(after!=lens && Math.abs(after.rays[3]-lens.rays[3])<.12,"lost shear while dragging");
        RoadLens max=RoadLens.forView(new ViewProfile(4,p.x,p.y,p.rotation,520,100,true),left);
        check(max.span>=p.span && max.span<520,"fit widened view only at edge");
        checkFootprint(max);
    }

    static void pixelCentres() {
        int[] raw=new int[1280*720];
        for(int y=360;y<720;y++) for(int x=0;x<1280;x++)
            raw[y*1280+x]=0xff000000 | ((x&1)*255<<16) | ((y&1)*255<<8) | (x<640?21:98);
        for(boolean left:new boolean[]{true,false}) for(boolean mirror:new boolean[]{true,false})
        for(boolean road:new boolean[]{true,false}) for(int strength:new int[]{0,120,240}) {
            ViewProfile p=new ViewProfile(4,0,0,0,300,100,road).forDisplay(strength);
            SideView v=new SideView(p,left,826,518);
            if(road && left && strength>0) continue; // the left projection has a calibrated crop offset
            int mid=v.sample(raw,left,mirror,strength,.5,.5);
            check(mid==(0xff808000|(left?21:98)),"four-tap centre mismatch: "+Integer.toHexString(mid));
            if(strength==0) {
                double x=.5+(mirror?-1:1)*.5/300;
                double y=.5+.5/300*826/518;
                check(v.sample(raw,left,mirror,0,x,y)==(0xff000000|(left?21:98)),"exact pixel centre");
            }
        }
    }
    public static void main(String[] args) {
        pixelCentres();
        garage();
        int[] colors=new int[1280*720];
        for(int i=360*1280;i<colors.length;i++) colors[i]=i%1280<640?0xff205588:0xffdd7722;
        for(boolean left:new boolean[]{true,false}) {
            ViewProfile p=ViewProfile.preset(6,left);
            check(p.rotation==(left?160:-220),"pre-mirror default angle");
            if(left) for(int angle:new int[]{168,200})
                continuity(true,p.edited(p.x,p.y,angle,p.span,p.correction));
            continuity(left,p);
            check(p.span==(left?420:305),"left-only default span");
            check(p.x==(left?-144:173),"left-only horizontal framing");
            check(new RoadLens(p,left).span==(left?420f:305f),"default framing");
            SideView off=new SideView(p.forDisplay(0),left,826,518);
            check(p.road && p.asCustom().road && off.road==null && p.strength(1)==240,"profile state");
            int[] ramp=new int[1280*720];
            for(int i=0;i<ramp.length;i++) ramp[i]=0xff000000|((i%640)/3<<8)|(i/1280/3);
            int center=off.sample(ramp,left,true,0,.5,.5);
            for(int k=1;k<=240;k++) {
                SideView on=new SideView(p.forDisplay(k),left,826,518);
                int px=on.sample(ramp,left,true,k,.5,.5);
                check(Math.abs((px&255)-(center&255))<=1 && Math.abs((px>>8)-(center>>8))<=1,"crop jump");
            }
            for(int x=-200;x<=200;x+=100) for(int y=-110;y<=110;y+=55)
                for(int rot=-350;rot<=350;rot+=175) {
                    ViewProfile q=new ViewProfile(4,x,y,rot,520,100,true);
                    SideView view=new SideView(q,left,826,518);
                    check(view.road.span>0 && view.road.span<=520,"invalid span");
                    checkFootprint(view.road);
                    for(int i=0;i<=20;i++) for(int j=0;j<=12;j++) for(int k=0;k<=240;k+=60) {
                        int color=view.sample(colors,left,true,k,i/20.,j/12.);
                        check(color==(left?0xff205588:0xffdd7722),"quadrant bleed");
                    }
                }
        }
        System.out.println("PASS: road projection, custom profile, disabled fallback and quadrant bounds");
    }
}
