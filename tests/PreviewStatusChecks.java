package com.p7.addons;

/** Editor status must agree with the age of the displayed texture. */
public class PreviewStatusChecks {
    static String label(long now,long last,boolean copying,boolean captured) {
        return PreviewStatus.frame(now,last).editor(copying,captured).title;
    }
    static void expect(String expected,long now,long last,boolean copying,boolean captured) {
        String actual=label(now,last,copying,captured);
        if(!actual.contains(expected)) throw new AssertionError("expected "+expected+" at "+now+
                " last="+last+" but saw "+actual);
    }
    public static void main(String[] args) {
        expect("连接",10000,0,false,false);
        expect("实时",10100,10100,false,false);
        expect("实时",10849,10100,false,false);
        expect("停更",10850,10100,false,false);
        expect("实时",11200,11200,false,false);
        expect("冻结中",11201,11200,true,false);
        expect("冻结",12500,11200,false,true);
        expect("停更",12500,11200,false,false);
        System.out.println("PASS: editor first frame, stale cover, recovery, freeze and resume");
    }
}
