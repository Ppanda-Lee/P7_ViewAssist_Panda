package com.p7.addons;
public final class PolicyChecks {
    private static final String NAV="Window #0 Window{a u0 nav/.Map}\nisOnScreen=true\n";
    static void expect(boolean condition) { if (!condition) throw new AssertionError(); }
    private static void reverseFreshness() {
        DisplayPolicy p=new DisplayPolicy(0);
        p.vehicleStart(10);
        p.windows(NAV,11);
        p.gearSample(3,false,20);
        p.focusSample(false,true,21);
        p.vehicleFinish(22);
        expect(p.reason(3020,true).equals(DisplayPolicy.R)); // exactly 3 s old is still fresh
        expect(p.reason(3021,true).equals(DisplayPolicy.STALE)); // stale R must not stick forever
        p.vehicleStart(4000);
        p.gearSample(1,false,4010);
        p.focusSample(false,true,4011);
        p.vehicleFinish(4012);
        expect(p.reason(4012,true).equals(DisplayPolicy.HOLD));
        p.focusSample(false,true,4361);
        p.vehicleFinish(4362);
        expect(p.reason(4362,true).equals("车速待确认"));
    }
    private static void reversePriority() {
        DisplayPolicy p=new DisplayPolicy(0);
        String event="lastEvent: Property=VCU_CURRENT_GEARLEV ";
        String lamp="lastEvent: Property=BCM_LTURNLAMP_ST int32Values: [1]";
        String nav="mCurrentFocus=Window{a u0 nav.pkg/.Map}";
        String camera="mResumedActivity: ActivityRecord{b u0 com.xiaopeng.xmart.camera/.Avm t2}";
        p.vehicleStart(10);
        p.windows(NAV,11);
        p.gearSample(1,false,60);
        p.focusSample(false,true,61);
        p.startLamps();
        p.lampReply(lamp+"\n"+event+"int32Values: [1]",90);
        p.turnStarted(91);
        expect(p.reason(92,true).isEmpty());
        // A new R sample after the initial slot decision must veto the setter.
        p.startLamps();
        p.lampReply(event+"value=3\n"+lamp+"\nProperty=VCU_CURRENT_GEARLEV int32Values: [1]",100);
        expect(p.reason(100,false).equals(DisplayPolicy.R));
        p.startLamps();
        p.lampReply(event+"int32Values: []",200);
        p.gearSample(0,false,220);
        // A 3.1 s old R no longer claims the car is still reversing. The
        // parking latch still blocks, now reporting that speed is unknown.
        expect(p.reason(3200,true).equals(DisplayPolicy.STALE));
        expect(p.reason(3200,false).equals("车速待确认"));
        p.vehicleStart(3201);
        p.windows(NAV,3202);
        p.gearSample(1,false,3250);
        p.focusSample(false,true,3251);
        expect(p.reason(3600,true).equals(DisplayPolicy.HOLD));
        p.focusSample(false,true,3610);
        expect(p.reason(3611,true).equals("车速待确认"));
        p.vehicleStart(3700);
        p.startLamps();
        p.lampReply(lamp,3710);
        p.turnStarted(3711);
        p.gearSample(1,false,3720);
        expect(p.reason(3722,false).equals(DisplayPolicy.WAIT));
        p.startLamps();
        p.lampReply(event+"int32Values: [ 3 ]\n"+event+"value=1",3900);
        expect(p.reason(3901,false).equals(DisplayPolicy.R));
        p.gearSample(3,false,3902);
        p.startLamps();
        p.lampReply(event+"value=1",3910);
        expect(p.reason(3920,true).equals(DisplayPolicy.R));
        p.gearSample(1,false,4000);
        p.vehicleReply(nav+"\n"+camera,4500);
        p.focusSample(false,true,4501);
        expect(p.reason(4502,false).equals(DisplayPolicy.FACTORY));
        p.vehicleReply(null,4600);
        p.focusSample(false,false,4601);
        expect(p.reason(4602,false).equals(DisplayPolicy.FACTORY));
        p.vehicleReply(nav,4700);
        p.focusSample(false,true,4701);
        expect(p.reason(5100,false).equals(DisplayPolicy.HOLD));
        p.vehicleReply(nav,5110);
        p.focusSample(false,true,5111);
        expect(p.reason(5112,true).equals("车速待确认"));
        p.startLamps();
        p.lampReply(lamp+"\n"+event+"value=30",5200);
        p.turnStarted(5201);
        expect(p.reason(5202,true).equals(DisplayPolicy.WAIT));
        p.vehicleStart(5300);
        p.gearSample(1,false,5380);
        expect(p.reason(5381,true).equals("车速待确认"));
        DisplayPolicy bounded = new DisplayPolicy(0);
        bounded.vehicleStart(10);
        bounded.windows(NAV,11);
        bounded.gearSample(1,false,20);
        bounded.focusSample(false,true,21);
        bounded.startLamps();
        bounded.turnStarted(100);
        expect(bounded.reason(1099,true).equals(DisplayPolicy.WAIT));
        // The wait is a short best-effort guard. Once its deadline passes,
        // ordinary gear freshness decides; it must not stay a permanent latch.
        expect(bounded.reason(1100,true).isEmpty());
        bounded.turnStarted(1101);
        expect(bounded.reason(1102,false).isEmpty()); // expiry is not re-armed until valid gear arrives
        bounded.gearSample(1,false,1150);
        bounded.turnStarted(1160);
        expect(bounded.reason(1161,true).equals(DisplayPolicy.WAIT));
        bounded.gearSample(1,false,1170); // query started before this turn epoch
        expect(bounded.reason(1171,true).equals(DisplayPolicy.WAIT));
        bounded.vehicleStart(1180);
        bounded.gearSample(1,false,1200);
        expect(bounded.reason(1201,true).isEmpty());
        bounded.turnStarted(1300);
        expect(bounded.reason(1301,true).equals(DisplayPolicy.WAIT));
        DisplayPolicy multi = new DisplayPolicy(0);
        multi.vehicleStart(10);
        multi.windows(NAV,11);
        multi.gearSample(1,false,20);
        multi.focusSample(false,true,21);
        multi.startLamps();
        multi.turnStarted(100);
        multi.vehicleStart(150);
        multi.turnStarted(160); // latest epoch must require a query started after 160
        multi.gearSample(1,false,170);
        expect(multi.reason(171,true).equals(DisplayPolicy.WAIT));
        multi.vehicleStart(180);
        multi.gearSample(1,false,190);
        expect(multi.reason(191,true).isEmpty());
        DisplayPolicy stale = new DisplayPolicy(0);
        stale.vehicleStart(10);
        stale.gearSample(1,false,20);
        stale.focusSample(false,true,21);
        stale.turnStarted(100);
        expect(stale.reason(3101,true).equals(DisplayPolicy.STALE));
        stale.focusSample(false,true,3200);
        stale.windows(NAV,3201);
        stale.startLamps();
        stale.lampReply(event+"value= 4, status=AVAILABLE",3210);
        expect(stale.reason(3211,true).isEmpty());
        stale.startLamps();
        stale.lampReply(event+"int32Values: [3]",3220);
        expect(stale.reason(3221,false).equals(DisplayPolicy.R));
        DisplayPolicy conflict = new DisplayPolicy(0);
        conflict.vehicleStart(10);
        conflict.windows(NAV,11);
        conflict.gearSample(4,false,20);
        conflict.focusSample(false,true,21);
        conflict.startLamps();
        conflict.lampReply(event+"value=1",30);
        expect(conflict.effectiveGear(31)==1);
        expect(conflict.vehicleReport(31).contains("挡位 D"));
        expect(conflict.reason(31,true).isEmpty());
        expect(!conflict.canCapture(31));
        conflict.gearSample(4,false,32);
        // The conflicting two-source gate is intentionally gone: the most
        // recent effective gear (P here) is used consistently by capture too.
        expect(conflict.canCapture(33));
        conflict.gearSample(4,true,34);
        expect(conflict.canCapture(35));
        expect(!DisplayPolicy.STOCK_GEAR.matcher(event+"value=30").find());
        for(String line:new String[]{event+"value=30", event+"value=4 UNAVAILABLE",
                event+"value=\r\n4",event+"int32Values: [\n3]",
                "lastEvent:\nProperty=VCU_CURRENT_GEARLEV value=4",
                event+"status=ERROR int32Values: [3]", "history: Property=VCU_CURRENT_GEARLEV value=1"})
            expect(!DisplayPolicy.CURRENT_GEAR.matcher(line).find());
        for(String line:new String[]{event+"value=\n4",event+"int32Values:\r\n[3]"}) {
            expect(!DisplayPolicy.CURRENT_SIGNAL.matcher(line).find());
            expect(!DisplayPolicy.STOCK_GEAR.matcher(line).find());
        }
        expect(DisplayPolicy.CURRENT_GEAR.matcher("lastEvent:\tProperty=VCU_CURRENT_GEARLEV value=\t4").find());
        for(String field:new String[]{"value=0", "int32Values: [0]"}) {
            expect(!DisplayPolicy.CURRENT_GEAR.matcher(event+field).find());
            java.util.regex.Matcher stock=DisplayPolicy.STOCK_GEAR.matcher(event+field);
            expect(stock.find() && "0".equals(stock.group(1)));
        }
        expect(!DisplayPolicy.STOCK_GEAR.matcher(event+"value=4 UNAVAILABLE").find());
        for(String name:new String[]{"BCM_LTURNLAMP_ST","BCM_RTURNLAMP_ST","VCU_CURRENT_GEARLEV"}) {
            for(String field:new String[]{"int32Values: [ 1 ]","value= 1, status=AVAILABLE"}) {
                java.util.regex.Matcher m=DisplayPolicy.CURRENT_SIGNAL.matcher("lastEvent:Property="+name+" "+field);
                expect(m.find() && m.group(1).equals(name) && m.group(2).equals("1"));
            }
            expect(!DisplayPolicy.CURRENT_SIGNAL.matcher("Property="+name+" value=1").find());
        }
        System.out.println("PASS: late reverse, missing/conflicting gear, split 360, verified return");
    }
    static void recovery() {
        DisplayPolicy p=new DisplayPolicy(0);
        p.resumeReverse(100);
        p.vehicleStart(500);
        p.startLamps();
        p.lampReply("lastEvent: Property=VCU_CURRENT_GEARLEV value=4",530);
        p.focusSample(false,true,540);
        p.windows(NAV,550);
        p.vehicleFinish(560);
        // Restored improved behavior: a fresh gear carried by the lamp reply
        // is sufficient, even if the primary vehicle query has not replied yet.
        expect(!p.reversePending() && p.canCapture(561));
        expect(p.vehicleDelay(500,562)==200);
        p.vehicleStart(770);
        p.vehicleReply("ok",780);
        p.gearSample(4,false,790);
        p.focusSample(false,true,800);
        p.windows(NAV,810);
        p.vehicleFinish(820);
        expect(!p.reversePending() && p.canCapture(821));
        expect(p.vehicleDelay(500,822)==500);
        p.turnStarted(830); // current lamp gear already available
        p.startLamps();
        p.turnStarted(840);
        expect(p.vehicleDelay(500,850)==250);
        expect(p.vehicleDelay(500,1500)==500);
        expect(p.vehicleDelay(500,31000)==200);
        expect(p.lampDelay(300,31000)==200);
        p.lamp(true,false,31100);
        expect(p.lampDelay(300,31101)==250);
        p.lampReply("lastEvent: Property=VCU_CURRENT_GEARLEV value=4",31102);
        expect(p.lampDelay(300,31103)==300);
        expect(p.lampDelay(300,62000)==300);
        for(int i=0;i<3;i++) {
            p.lampPoll.start();p.lampPoll.reply(" ");p.lampPoll.finish();
            expect(!p.reconnect(31200+i));
            p.vehiclePoll.start();p.vehiclePoll.reply("");p.vehiclePoll.finish();
        }
        expect(p.reconnect(31500) && !p.reconnect(31501));
        for(int i=0;i<3;i++) for(DisplayPolicy.Poll poll:new DisplayPolicy.Poll[]{p.vehiclePoll,p.lampPoll}) {
            poll.start();poll.reply("");poll.finish();
        }
        expect(!p.reconnect(91000));
        p.vehiclePoll.start();p.vehiclePoll.reply("good");p.vehiclePoll.finish();
        expect(!p.reconnect(92000));
        System.out.println("PASS: lamp-carried gear fallback, bounded retries, silent transport recovery");
    }
    static void reverseTurnReplay() {
        for (boolean left:new boolean[]{true,false}) {
            String side=left?"LEFT":"RIGHT";
            int bit=left?1:2;
            DisplayPolicy p=new DisplayPolicy(10);
            p.gearSample(1,true,100);
            p.lamp(left,true,105);
            p.turnEvent(side,true,106);
            expect((p.invalidTurns()&bit)==0);
            // An unfinished OFF debounce is cancelled by R, no OFF callback.
            p.lamp(left,false,200);
            p.gearSample(3,false,280);
            expect(p.invalidTurns()==3);
            p.lamp(left,true,300);
            p.turnEvent(side,true,310);
            p.gearSample(4,true,390); // newer lamp query cannot outrank R
            expect(p.reason(400,false).equals(DisplayPolicy.R));
            p.gearSample(4,false,480);
            p.visibility(true,false,900);
            p.vehicleStart(1000);
            p.gearSample(4,false,1020);
            p.focusSample(false,true,1030);
            p.vehicleFinish(1040);
            expect(p.reason(1050,true).isEmpty() && p.invalidTurns()==3);
            // A blink, a gap and a late same-side callback must not re-open.
            p.lamp(left,false,1100);
            p.lamp(left,true,1450);
            p.turnEvent(side,true,1451);
            expect(p.invalidTurns()==3);
            p.lamp(left,false,1500);
            p.lamp(left,false,3100);
            p.turnEvent(side,true,3101);
            expect(p.invalidTurns()==3);
            for(long t=3400;t<=4600;t+=300) p.lamp(left,false,t);
            expect(p.invalidTurns()==3);
            p.gearSample(4,true,4800);
            p.lamp(left,true,4801);
            p.turnEvent(side,true,4802);
            expect((p.invalidTurns()&bit)==0);
            p.turnEvent(null,false,6200);
            expect(p.invalidTurns()==3);
            p.turnEvent("BOTH",true,6500);
            expect(p.invalidTurns()==0);
            p.gearSample(3,true,6600);
            p.gearSample(1,true,6800);
            p.turnEvent(side,true,6900);
            expect((p.invalidTurns()&bit)==0 && p.reversePending());
        }
        System.out.println("PASS: R -> P cancels old turns on either side, rearm, hazard and D");
    }
    public static void main(String[] args) {
        reverseTurnReplay();
        recovery();
        reverseFreshness();
        reversePriority();
        DisplayPolicy p = new DisplayPolicy(100);
        expect(p.reason(200,true).equals(DisplayPolicy.WAIT));
        p.gear=4; p.gearAt=p.focusAt=500;
        p.windows(NAV,500);
        expect(p.reason(600,true).isEmpty());
        p.visibility(true,true,700);
        expect(p.reason(750,false).equals(DisplayPolicy.FACTORY));
        p.visibility(false,true,850);
        p.visibility(true,false,900);
        expect(p.reason(1000,true).equals(DisplayPolicy.NARROW));
        p.visibility(false,false,1100);
        expect(p.reason(1449,true).equals(DisplayPolicy.HOLD));
        expect(p.reason(1450,true).equals(DisplayPolicy.HOLD));
        p.visibility(true,false,1451);
        expect(p.reason(1451,true).equals(DisplayPolicy.HOLD));
        p.visibility(false,false,1452);
        expect(p.reason(1452,true).isEmpty());
        p.gear=3;
        expect(p.reason(1500,false).equals(DisplayPolicy.R));
        p.gear=2; p.lampGear=3; p.lampGearAt=1550;
        expect(p.reason(1600,true).equals(DisplayPolicy.R));
        p.lampGear=2;
        expect(p.reason(3600,true).equals(DisplayPolicy.STALE));
        p.windows(NAV,3600);
        expect(p.reason(3600,false).isEmpty());
        expect(!DisplayPolicy.stalled(1499,0,0,700));
        expect(DisplayPolicy.stalled(1500,0,0,700));
        expect(DisplayPolicy.stalled(3000,0,2300,700));
        expect(!DisplayPolicy.stalled(3000,0,2999,700));
        DisplayPolicy r=new DisplayPolicy(0);
        r.windows(NAV,10);
        r.gearSample(3,false,50);
        r.gearSample(1,false,100);
        r.visibility(true,false,180);
        expect(r.reason(510,false).equals(DisplayPolicy.HOLD));
        r.visibility(true,true,550);
        expect(r.reason(700,false).equals(DisplayPolicy.FACTORY));
        r.visibility(true,false,800);
        r.visibility(true,false,1149);
        expect(r.reason(1200,false).equals(DisplayPolicy.HOLD));
        r.visibility(true,false,1210);
        expect(r.reason(1210,false).equals("车速待确认"));
        r.gearSample(3,true,1220);
        expect(r.reason(1220,false).equals(DisplayPolicy.R));
        r.gearSample(1,true,1250);
        expect(r.reason(1250,false).equals(DisplayPolicy.HOLD));
        for(int i=0;i<3;i++) {
            r.vehiclePoll.start();
            if(i!=2) r.vehiclePoll.reply(i==0?null:"  ");
            r.vehiclePoll.finish();
            expect(r.vehiclePoll.failed()==(i==2));
            expect(!r.lampPoll.failed());
        }
        r.vehiclePoll.start(); r.vehiclePoll.reply("ok"); r.vehiclePoll.finish();
        expect(!r.vehiclePoll.failed());
        for (int ms : new int[]{220,440,880,1199,1200}) {
            r.startLamps(); r.lamp(true,false,ms); r.lamp(false,false,ms);
            expect(r.confirmOff(ms)==(ms>=1200));
        }
        r.startLamps(); r.lamp(false,true,1250);
        expect(!r.confirmOff(1250));
        r.startLamps(); r.lamp(false,false,1600);
        expect(!r.confirmOff(400));
        r.startLamps();
        expect(!r.confirmOff(1200));
        r.startLamps(); r.lamp(false,false,2410);
        expect(r.confirmOff(1210));
        System.out.println("PASS: off confirmation, switch side, R exit, stable foreground, ADB recovery");
        FrameTiming trace = new FrameTiming();
        trace.signal("RIGHT",true,20);
        trace.dequeue("RIGHT",30);
        trace.assign("S","LEFT",32);
        trace.frame("S",35);
        expect(trace.report().contains("尚无"));
        trace.assign("P","RIGHT",40);
        trace.opening(45);
        trace.opened(65);
        trace.input(85);
        trace.swap("P",92);
        trace.frame("S",94);
        trace.frame("P",100);
        expect(trace.report().contains("80 ms    10 / 20 / 45 / 65 / 72"));
        trace.clear();
        trace.signal("LEFT",true,100);
        trace.dequeue("LEFT",120);
        trace.assign("P","LEFT",150);
        trace.signal("RIGHT",true,160);
        trace.frame("P",165);
        expect(trace.report().contains("尚无"));
        trace.dequeue("RIGHT",180);
        trace.assign("S","RIGHT",200);
        trace.frame("S",6000);
        expect(trace.report().contains("尚无"));
        System.out.println("PASS: frame timing, cancellation and wrong-slot callbacks");
        System.out.println("PASS: priority / recovery / stale samples / stall thresholds");
    }
}
