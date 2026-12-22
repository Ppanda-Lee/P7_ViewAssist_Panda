package com.p7.addons;

public final class ParkingChecks {
    static final String NAV="Window #0 Window{a u0 nav/.Map}\nisOnScreen=true\n";
    static final String AVM="Window #1 Window{b u0 com.xiaopeng.xmart.camera/.Avm}\nisOnScreen=";
    static final String MODE="lastEvent: Property=AVM_DISPLAY_MODE int32Values: [";
    static String speed(String v,long stamp) {
        StringBuilder line=new StringBuilder("lastEvent: Property=IMU_SCULOCAT_CARSPEED ");
        if(stamp>0) line.append("timestamp=").append(stamp).append(' ');
        line.append("floatValues: [");
        for(int i=0;i<36;i++) line.append("124.5,");
        return line.append(v).append(", 95.0]").toString();
    }
    final DisplayPolicy p=new DisplayPolicy(0);
    long t=10;
    void poll(int gear,String raw,String windows,boolean focus) {
        t+=500;
        p.vehicleStart(t-100);
        p.vehicleReply(raw,t-70);
        if(gear>0) p.gearSample(gear,false,t-60);
        p.focusSample(false,focus,t-50);
        p.windows(windows,t-30);
        p.visibility(false,false,t-25);
        p.vehicleFinish(t);
    }
    void drive(String speed) {poll(1,speed(speed,t),NAV,true);}
    void check(boolean allow,String label) {
        for(boolean strict:new boolean[]{false,true})
            if(p.reason(t,strict).isEmpty()!=allow)throw new AssertionError(label+" "+p.reason(t,strict));
    }
    void run() {
        poll(3,null,NAV,true);
        poll(1,speed("13",0),NAV,true);
        poll(1,speed("14",0),NAV,true);
        poll(1,speed("14",0),NAV,true);check(false,"cached vector");
        poll(1,speed("15",0),NAV,true);check(false,"restart streak");
        poll(1,speed("16",0),NAV,true);check(true,"different IMU events");
        poll(4,null,NAV,true);
        drive("0");check(true,"P to D");
        poll(3,speed("16",t),NAV,true);check(false,"R");
        poll(2,speed("18",t),NAV,true);check(false,"R via N");
        for(int i=0;i<120;i++){drive("0");check(false,"stopped");}
        drive("11.0");drive("11");check(false,"exact threshold");
        for(String invalid:new String[]{"NaN","Infinity","-1","999","", "11", "12x"}) {
            drive("12");check(false,"one high");
            drive(invalid);check(false,"bad or low speed "+invalid);
        }
        drive("14");poll(1,null,NAV,true);check(false,"missing");
        drive("15");poll(1,speed("17",t-500),NAV,true);check(false,"repeated timestamp");
        drive("16");poll(1,speed("17",t),NAV,false);check(false,"no focus");
        drive("16");poll(0,speed("17",t),NAV,true);check(false,"cached D");
        drive("16");poll(1,speed("17",t),null,true);check(false,"missing windows");
        drive("16");poll(1,speed("17",t),NAV+AVM,true);check(false,"incomplete camera window");
        drive("16");poll(1,speed("17",t),AVM+"true\n"+NAV,true);check(false,"visible overlay");
        poll(1,speed("17",t),AVM+"false\n"+NAV,true);check(false,"settling");
        drive("12");check(false,"first clear");
        drive("12.1");check(true,"second clear");
        drive("0");check(true,"not a global limit");
        poll(1,MODE+"21]",NAV,true);check(false,"narrow mode");
        poll(1,null,NAV,true);check(false,"stale mode after disappearing window");
        poll(1,MODE+"8]",NAV,true);check(false,"mode settling");
        poll(1,MODE+"8]",NAV,true);check(true,"mode clear");
        p.startLamps();
        p.lampReply("lastEvent: Property=VCU_CURRENT_GEARLEV value=3",t);
        drive("14");check(false,"lamp R veto");
        p.startLamps();p.lampReply("lastEvent: Property=VCU_CURRENT_GEARLEV value=1",t);
        drive("0");check(false,"lamp R to D");
        poll(4,null,NAV,true);check(false,"conflicting parking gear");
        p.startLamps();p.lampReply("lastEvent: Property=VCU_CURRENT_GEARLEV value=4",t);
        poll(4,null,NAV,true);poll(4,null,NAV,true);
        p.startLamps();p.lampReply("lastEvent: Property=VCU_CURRENT_GEARLEV value=1",t);
        drive("0");check(true,"park reset");
        poll(3,null,NAV,true);drive("5");drive("13");check(false,"rearm");
        p.vehicleStart(t+50);p.vehicleFinish(t+100);check(false,"query threw");
        drive("14");check(false,"after failure");
        drive("14");check(true,"verified recovery");
        System.out.println("ParkingChecks OK: R, N, P, 60s standstill, missing/conflicting samples, AVM, speed and recovery");
    }
    public static void main(String[] args) { new ParkingChecks().run(); }
}
