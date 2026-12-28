package com.p7.addons;

import static com.p7.addons.WarningPlacement.Box;

public class TurnViewChecks {
    static void check(boolean ok,String what) { if (!ok) throw new AssertionError(what); }

    static BrightnessAlgorithm.Sample scene(int illuminated,boolean night) {
        int[] hist=new int[256];
        hist[8]=900; hist[60]=1140-illuminated; hist[230]=illuminated;
        return BrightnessAlgorithm.analyze(hist,2040,night);
    }
    static float gray(BrightnessAlgorithm.Sample s) {
        float[] m=BrightnessAlgorithm.colorMatrix(BrightnessAlgorithm.compute(s,true,0));
        return (m[0]+m[1]+m[2])*60 + m[4];
    }
    static void meter() {
        check(scene(20,false).p99==60 && scene(21,false).p99==230,"day P99");
        BrightnessAlgorithm.NightMeter meter=new BrightnessAlgorithm.NightMeter();
        float base=gray(meter.update(scene(0,true)));
        for(int i=0;i<32;i++) check(gray(meter.update(scene(i%4<2?65:0,true)))==base,"two-tick pulse");
        for(int i=0;i<9;i++) meter.update(scene(65,true));
        check(gray(meter.update(scene(65,true)))<base-15,"locked sustained change");
        for(int i=0;i<18;i++) meter.update(scene(0,true));
        check(Math.abs(gray(meter.update(scene(0,true)))-base)<1,"locked recovery");
        check(meter.update(scene(130,true)).p99==230,"urgent glare");
        meter.reset();
        check(gray(meter.update(scene(0,true)))==base,"locked reset");
        meter.setLocked(false);
        float a=gray(meter.update(scene(20,true)));
        float b=gray(meter.update(scene(21,true)));
        System.out.printf("Gray 60, 20/21 lights: before %.1f/%.1f, now %.1f/%.1f%n",
                gray(scene(20,false)),gray(scene(21,false)),a,b);
        check(Math.abs(a-b)<1,"threshold flicker");
        float bright=gray(meter.update(scene(65,true)));
        check(bright<a-15,"sustained highlight not protected");
        for(int i=0;i<12;i++) check(gray(meter.update(scene(i%2==0?0:65,true)))==bright,"pulse");
        check(gray(meter.update(scene(0,true)))==bright,"early release");
        check(gray(meter.update(scene(0,true)))==a,"stale guard");
        meter.update(scene(65,true));
        meter.reset();
        check(gray(meter.update(scene(0,true)))==a,"cross-side bleed");
    }
    static void layout() {
        check(WarningPlacement.swap("WARN","TURN") && !WarningPlacement.swap("TURN","WARN")
                && !WarningPlacement.swap("TURN","TURN") && !WarningPlacement.swap("WARN","WARN")
                && !WarningPlacement.swap("TURN",null),"turn priority");
        check(!WarningPlacement.key(true).equals(WarningPlacement.key(false)),"direction");
        int total=0;
        for (int sw:new int[]{826,1280,1440,2400}) for (boolean wide:new boolean[]{true,false})
            for(boolean other:new boolean[]{true,false}) {
                int sh=sw==2400?1200:1080;
                int w=SideView.width(wide,sw,sh,false),h=(int)Math.round(w/SideView.aspect(wide));
                for(int x:new int[]{0,132,(sw-w)/2,sw-w}) for(int y:new int[]{0,88,(sh-h)/2,sh-h}) {
                    Box p=new Box(x,y,w,h);
                    WarningPlacement layout=new WarningPlacement(sw,sh,p,other);
                    for(int tx:new int[]{-1,0,132,x,sw-1}) for(int ty:new int[]{-1,0,88,y,sh-1}) {
                        Box anchor=layout.place(tx,ty,false);
                        check(anchor.w==SideView.width(other,sw,sh,false),"fixed size");
                        if(tx>=0 && ty>=0) check(anchor.x==ViewProfile.clamp(tx,layout.inset,sw-anchor.w)
                                && anchor.y==ViewProfile.clamp(ty,0,sh-layout.inset-anchor.h),"fixed moved");
                        Box s=layout.place(tx,ty,true);
                        check(s.x>=layout.inset && s.y>=0 && s.x+s.w<=sw && s.y+s.h<=sh-layout.inset,"bounds");
                        check(s.x+s.w+12<=x || s.x>=x+w+12 || s.y+s.h+12<=y || s.y>=y+h+12,"overlap");
                        check(Math.abs(s.w/SideView.aspect(other)-s.h)<=0.501,"stretch");
                        check(p.x==x && p.y==y,"primary moved");
                        total++;
                    }
                }
            }
        WarningPlacement left=new WarningPlacement(2400,1200,new Box(132,88,826,518),true);
        Box fixed=left.place(1450,440);
        check(fixed.x==1450 && fixed.y==440 && fixed.w==826,"fixed");
        check(left.place(-1,-1).x==1442,"auto");
        WarningPlacement middle=new WarningPlacement(2400,1200,new Box(950,280,826,518),true);
        Box saved=middle.place(1574,280,false), auto=middle.place(1574,280,true);
        check(saved.x==1574 && WarningPlacement.overlaps(middle.main,saved),"fixed overlap hint");
        check(auto.x==1788 && auto.w==612 && !WarningPlacement.overlaps(middle.main,auto),"prefer right");
        System.out.println(total+" layout cases");
    }
    public static void main(String[] args) {
        meter(); layout();
        for(boolean left:new boolean[]{true,false}) {
            ViewProfile p=ViewProfile.preset(ViewProfile.REAR,left);
            SideView v=new SideView(p,left,826,518);
            check(ViewProfile.CUSTOM==4 && p.span==(left?400:403) && p.y==(left?23:4) &&
                    v.cy==(left?563:544) && v.cx==(left?220:1062) &&
                    p.degrees(left)==(left?8.0:-6.1) && !p.presetRoll,"rear crop");
            check(p.correction==(left?73:-1) && p.strength(0)==0,"rear correction");
            for(int level=1;level<=3;level++)
                check(p.strength(level)==(left?175:level*70),"rear correction level");
            ViewProfile dec23=new ViewProfile(ViewProfile.CUSTOM,left?-154:125,left?31:4,
                    left?80:-61,left?400:403,left?73:-1);
            for(int w=440;w<=1722;w++) {
                int h=(int)Math.round(w/p.aspect());
                ViewGesture.Limits limits=new ViewGesture.Limits(p,left,w,h,p.strength(1));
                check(p.sameView(limits.fit(p)),"preset outside sliders at "+w);
                SideView old=new SideView(dec23,left,w,h), now=new SideView(p,left,w,h);
                check(Math.abs(old.cx-now.cx)<1 && Math.abs(old.cy-now.cy)<1.25
                        && old.scale==now.scale,"changed December framing");
            }
        }
    }
}
