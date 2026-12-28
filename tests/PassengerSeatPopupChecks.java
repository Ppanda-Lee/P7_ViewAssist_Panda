package com.p7.addons;

public class PassengerSeatPopupChecks {
    private static final String EVENT="lastEvent: Property=SRS_PSNGR_OCCUPANCY_ST ";
    private static final String ON=EVENT+"int32Values: [1]";
    private static final String OFF=EVENT+"value=false, status=AVAILABLE";
    private static void check(boolean ok,String message) {
        if (!ok) throw new AssertionError(message);
    }
    static void poll(DisplayPolicy p,long t,int gear,String raw) {
        p.vehicleStart(t);
        p.vehicleReply(raw,t+10);
        if (gear>0) p.gearSample(gear,false,t+20);
        p.focusSample(false,true,t+30);
        p.windows("Window #0 Window{a u0 nav/.Map}\nisOnScreen=true",t+40);
        p.vehicleFinish(t+50);
    }
    public static void main(String[] args) {
        for(String s:new String[]{null,"","Property=SRS_PSNGR_OCCUPANCY_ST value=1",
                "lastEvent:\r\nProperty=SRS_PSNGR_OCCUPANCY_ST value=1",
                ON+"\n"+OFF,EVENT+"value=10",EVENT+"value=true ERROR",
                EVENT+"status=UNAVAILABLE int32Values: [1]",EVENT+"int32Values: [1,0]"})
            check(PassengerSeatPopup.parse(s)==-1,"invalid record "+s);
        check(PassengerSeatPopup.parse(EVENT+"value=1, status=AVAILABLE")==1,"trailing comma");
        check(PassengerSeatPopup.parse(EVENT+"value=true")==1,"boolean");
        PassengerSeatPopup p=new PassengerSeatPopup();
        p.observeDump(ON,100);
        check(p.merge(false,true,4,true,110)==2,"single sample");
        p.observeDump(ON,600);
        check(p.merge(true,false,4,false,605)==1,"off preserves warning");
        check(p.merge(false,false,4,true,610)==3,"both sides");
        p.observeDump(null,1000);
        check(p.merge(false,false,4,true,1010)==3,"brief gap");
        p.dismiss();
        p.observeDump(ON,1300);p.observeDump(ON,1800);
        check(p.merge(false,false,4,true,1900)==0,"manual dismissal");
        p.observeDump(OFF,2000);p.observeDump(ON,2500);p.observeDump(ON,3000);
        check(p.merge(true,false,4,true,3010)==1,"single false cannot rearm");
        p.observeDump(OFF,3500);p.observeDump(OFF,4000);
        p.observeDump(ON,4500);p.observeDump(ON,5000);
        check(p.merge(false,false,4,true,5010)==3,"confirmed reentry");
        for(int t=5500;t<=20000;t+=500) {
            p.observeDump(ON,t);
            check(p.merge(false,true,4,true,t)==3,"within hold");
        }
        check(p.merge(false,true,4,true,20010)==2,"timeout preserves right");
        check(p.merge(false,false,4,true,20100)==0,"no repeat");
        p.merge(false,false,1,true,20500);
        check(p.merge(false,false,4,true,21000)==3,"new parking cycle");
        check(p.merge(false,false,4,true,22001)==0,"stale seat");
        DisplayPolicy policy=new DisplayPolicy(0);
        poll(policy,100,4,ON);poll(policy,600,0,ON);
        check(policy.mergePassenger(false,false,true,660)==0,"cached P must not trigger");
        // The lamp worker can complete between vehicleStart and vehicleFinish.
        // Its P is allowed to restore turn processing, but is not a new gear
        // in the vehicle/occupancy snapshot.
        policy.vehicleStart(700);
        policy.vehicleReply(ON,710);
        policy.startLamps();
        policy.lampReply("lastEvent: Property=VCU_CURRENT_GEARLEV value=4",720);
        policy.focusSample(false,true,730);
        policy.vehicleFinish(740);
        check(policy.canCapture(750),"preserve lamp-carried gear fallback");
        check(policy.mergePassenger(true,false,true,750)==1,"interleaved poll reused cached P");
        poll(policy,1100,4,ON);
        policy.gearSample(1,true,1160);
        check(policy.mergePassenger(false,false,true,1170)==0,"D conflict");
        policy.gearSample(4,true,1180);
        check(policy.mergePassenger(false,false,true,1190)==3,"confirmed P");
        policy.gearSample(3,true,1200);
        check(policy.mergePassenger(false,false,true,1210)==0,"immediate R veto");
        System.out.println("PassengerSeatPopupChecks OK");
    }
}
