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
    public static void main(String[] args) {
        garage();
        int[] colors=new int[1280*720];
        for(int i=360*1280;i<colors.length;i++) colors[i]=i%1280<640?0xff205588:0xffdd7722;
        for(boolean left:new boolean[]{true,false}) {
            ViewProfile p=ViewProfile.preset(6,left);
            // Ce2.1.8: only the left ROAD preset is widened to span420 and
            // receives the 17-degree vertical-line correction.  The accepted
            // right ROAD view keeps its original span305 and ray matrix.
            check(p.span==(left?420:305),"left-only default span");
            check(p.x==(left?-150:173),"left-only horizontal framing");
            check(new RoadLens(p,left).span==(left?420f:305f),"left-only fit bypass");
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
                    for(int i=0;i<=20;i++) for(int j=0;j<=12;j++) for(int k=0;k<=240;k+=60) {
                        int color=view.sample(colors,left,true,k,i/20.,j/12.);
                        check(color==(left?0xff205588:0xffdd7722),"quadrant bleed");
                    }
                }
        }
        System.out.println("PASS: road projection, custom profile, disabled fallback and quadrant bounds");
    }
}
