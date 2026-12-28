package com.p7.addons;
public class PreviewRecoveryChecks {
    static void check(boolean b){ if(!b) throw new AssertionError(); }
    public static void main(String[] args){
        for(int i=0;i<100;i++){
            PreviewRecovery r=new PreviewRecovery();
            check(r.tick(1200,0,0,false)==0);
            check(r.tick(1201,0,0,true)==1);
            check(r.tick(1700,0,0,true)==0);
            check(r.tick(2460,0,0,true)==1);
            check(r.tick(4200,0,0,true)==0);
            check(r.tick(5600,0,0,true)==2);
            r=new PreviewRecovery();
            check(r.tick(8400,0,8000,true)==0);
            check(r.tick(8800,0,8000,true)==1);
            check(r.tick(10000,0,9999,true)==0);
            check(r.tick(12500,0,9999,true)==2);
            check(NightTone.useShader("CE_EDIT_0_"+i,true,false,true));
            check(!NightTone.useShader("CE_EDIT_1_"+i,true,false,false));
        }
        System.out.println("PASS: preview retry budget, stall, timeout, editor lighting");
    }
}
