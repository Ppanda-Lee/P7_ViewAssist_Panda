package com.p7.addons;

public final class ParkingChecks {
    static final String NAV="Window #0 Window{a u0 nav/.Map}\nisOnScreen=true\n";
    static final String AVM="Window #1 Window{b u0 com.xiaopeng.xmart.camera/.Avm}\nisOnScreen=";
    static final String NARROW="Window #2 Window{c u0 com.xiaopeng.xmart.camera}\nisOnScreen=";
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
        p.vehicleFinish(t);
    }
    void drive(String speed) {poll(1,speed(speed,t),NAV,true);}
    void check(boolean allow,String label) {
        for(boolean strict:new boolean[]{false,true})
            if(p.reason(t,strict).isEmpty()!=allow)throw new AssertionError(label+" "+p.reason(t,strict));
    }
    void run() {
        poll(4,MODE+"21]",null,true);
        check(true,"startup without a window snapshot is not blocked outside reverse");
        poll(4,MODE+"0]",NARROW+"\n"+NAV,true);
        check(true,"truncated window record no longer globally blocks ordinary turns");
        poll(4,MODE+"21]",NARROW+"false\n"+NAV,true);
        check(true,"hidden bare camera title and leftover mode 21");
        if(p.narrow) throw new AssertionError("hidden window leaked into snapshot");
        poll(4,MODE+"21]",NARROW+"\n"+NAV,true);
        if(p.narrow) throw new AssertionError("unpaired window leaked into narrow");
        check(true,"truncated camera record must not inherit navigation visibility or block turns");
        poll(4,null,NAV+NARROW+"true\n",true);
        if(!p.narrow || !p.reason(t,true).equals(DisplayPolicy.NARROW)) throw new AssertionError("visible narrow view");
        poll(4,null,null,true);check(false,"unknown cannot clear narrow");
        poll(4,null,NARROW+"false\n"+NAV,true);check(false,"narrow exit settling");
        poll(4,null,NAV,true);check(true,"confirmed exit");
        poll(4,null,AVM+"true\n"+NARROW+"false\n"+NAV,true);
        check(false,"360 still visible alongside hidden narrow");
        poll(4,null,NAV,true);check(false,"factory exit settling even outside R");
        poll(4,null,NAV,true);check(true,"confirmed 360 exit");
        for(int i=0;i<7;i++)poll(4,null,null,true);
        check(true,"missing window data no longer blocks ordinary turns");
        poll(4,null,NAV,true);check(true,"fresh window recovery");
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
        drive("14");
        poll(1,speed("15",t).replace("lastEvent: ","lastEvent:\r\n"),NAV,true);
        check(false,"split event cannot count as a second high speed");
        for(String invalid:new String[]{"NaN","Infinity","-1","999","", "11", "12x"}) {
            drive("12");check(false,"one high");
            drive(invalid);check(false,"bad or low speed "+invalid);
        }
        drive("14");poll(1,null,NAV,true);check(false,"missing");
        drive("15");poll(1,speed("17",t-500),NAV,true);check(false,"repeated timestamp");
        drive("16");poll(1,speed("17",t),NAV,false);check(false,"no focus");
        drive("16");poll(0,speed("17",t),NAV,true);check(false,"cached D");
        // A missing or truncated window dump no longer resets the reverse
        // speed streak. Both valid >11 samples are enough on their own.
        drive("16");poll(1,speed("17",t),null,true);check(true,"missing windows does not hold speed release");
        drive("16");poll(1,speed("17",t),NAV+AVM,true);check(true,"incomplete camera record does not hold speed release");
        drive("16");poll(1,speed("17",t),AVM+"true\n"+NAV,true);check(false,"visible overlay");
        poll(1,speed("17",t),AVM+"false\n"+NAV,true);check(false,"settling");
        drive("12");check(true,"released by prior two valid high-speed samples");
        drive("12.1");check(true,"second clear");
        drive("0");check(true,"not a global limit");
        poll(1,MODE+"21]",NAV,true);check(true,"stale mode21 without camera window");
        poll(1,MODE+"21]",null,true);check(true,"missing window data during normal driving");
        poll(1,MODE+"8]",NAV,true);check(true,"mode changes without blocking");
        poll(3,null,NAV,true);check(false,"R arms again");
        poll(1,MODE+"21]",NAV,true);check(false,"armed reverse hold");
        drive("12");check(false,"first high speed with mode21");
        drive("12.1");check(true,"mode21 must not hold reverse lock");
        p.startLamps();
        p.lampReply("lastEvent: Property=VCU_CURRENT_GEARLEV value=3",t);
        drive("14");check(false,"lamp R veto");
        p.startLamps();p.lampReply("lastEvent: Property=VCU_CURRENT_GEARLEV value=1",t);
        drive("0");check(false,"lamp R to D");
        poll(4,null,NAV,true);check(true,"latest effective gear clears reverse hold");
        p.startLamps();p.lampReply("lastEvent: Property=VCU_CURRENT_GEARLEV value=4",t);
        poll(4,null,NAV,true);poll(4,null,NAV,true);
        p.startLamps();p.lampReply("lastEvent: Property=VCU_CURRENT_GEARLEV value=1",t);
        drive("0");check(true,"park reset");
        poll(3,null,NAV,true);drive("5");drive("13");check(false,"rearm");
        p.vehicleStart(t+50);p.vehicleFinish(t+100);check(false,"query threw");
        drive("14");check(false,"after failure");
        drive("14");check(true,"verified recovery");
        poll(3,null,NAV,true);check(false,"R arms before direct P");
        poll(4,null,NAV,true);check(false,"R to P still settling");
        poll(4,null,NAV,true);check(true,"R to P clears without forward speed");
        System.out.println("ParkingChecks OK: R, N, P, 60s standstill, missing/conflicting samples, AVM, speed and recovery");
    }
    public static void main(String[] args) { new ParkingChecks().run(); }
}
