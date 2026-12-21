package com.p7.addons;

public class WarningBarLayoutChecks {
    static void check(boolean ok, String message) {
        if (!ok) throw new AssertionError(message);
    }
    public static void main(String[] args) {
        check(WarningBarLayout.ALERT_COLOR == 0xffff0000, "opaque red");
        int total=0;
        int[] positions={Integer.MIN_VALUE,-300,-1,0,8,12,120,132,210,600,1080,2400,Integer.MAX_VALUE};
        for (boolean left:new boolean[]{true,false}) {
            WarningBarLayout initial=new WarningBarLayout(2400,1200,330,36,left,12,135);
            check(initial.x==(left?132:12) && initial.y==135,"default");
            for(int dx:new int[]{-50,50}) {
                int newX=600+WarningBarLayout.dragDelta(left,dx);
                check((left?newX-600:600-newX)==dx,"drag direction");
            }
            for(int sw:new int[]{300,826,1440,2400}) for(int w:new int[]{220,330,440})
                for(int x:positions) for(int y:positions) {
                    int sh=sw==2400?1200:1080, inset=sw==2400?120:0, gap=sw==2400?12:0;
                    WarningBarLayout box=new WarningBarLayout(sw,sh,w,36,left,x,y);
                    int physical=left?box.x:sw-box.x-box.width;
                    check(physical>=inset+gap && physical+box.width<=sw-gap,"left/right clipping");
                    check(box.y>=gap && box.y+box.height<=sh-inset-gap,"top/bottom clipping");
                    if(x>=gap+(left?inset:0) && x<=sw-gap-(left?0:inset)-w
                            && y>=gap && y<=sh-inset-gap-36)
                        check(box.x==x && box.y==y,"valid position changed");
                    WarningBarLayout again=new WarningBarLayout(sw,sh,w,36,left,box.x,box.y);
                    check(again.x==box.x && again.y==box.y,"drift on reload");
                    total++;
                }
        }
        System.out.println("PASS: "+total+" BSD bar placements, edge offsets, drag direction and color");
    }
}
