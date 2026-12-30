package com.p7.addons;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Time base is elapsedRealtime throughout, including suspension. */
final class DisplayPolicy {
    static final long FRESH_MS = 3000, GEAR_WAIT_MS = 1000;
    static final String OK = "", R = "倒车让位", FACTORY = "原厂让位", NARROW = "窄路让位",
            WAIT = "等待信号", STALE = "信号超时", HOLD = "等待恢复";
    volatile boolean factory, narrow;
    volatile int gear = -1, lampGear = -1;
    volatile long gearAt, lampGearAt, focusAt, leftAt, rightAt, resumeAt;
    final long start;
    private volatile long confirmExitAt;
    private final ParkingGuard parking = new ParkingGuard();
    private final PassengerSeatPopup passenger = new PassengerSeatPopup();
    private int passengerGear;
    private long passengerPollAt;
    private boolean factoryInReply, gotGear, gotVehicleGear, gotFocus;
    private String focusFallback, focusSource="未采到";
    private long waitingForGearAt, gearWaitDeadline, vehicleStartedAt;
    private boolean lampGearDecoded, gearWaitExpired;
    // Only a verified current gear from the same query can confirm a live
    // channel without lamp records. Neither turn gets a synthetic OFF sample.
    private long gearOnlyAt;
    synchronized boolean awaitingFirstLamps(long now) {
        return leftAt==0 && rightAt==0 && fresh(gearOnlyAt,now);
    }
    private long reconnectAfter;

    // The lamp grep also returns metadata and history for GEARLEV. Only a
    // current event can release a reverse hold. Handle both dump encodings.
    // Whitespace inside a field must not consume a new dump record.
    static final String EVENT="lastEvent:[ \\t]*Property[ \\t]*=[ \\t]*";
    static final String FIELD="\\b(?![^\\r\\n]*\\b(?:UNAVAILABLE|ERROR)\\b)[^\\r\\n]*?"
            + "(?:\\bvalue[ \\t]*=[ \\t]*|\\bint32Values:[ \\t]*\\[[ \\t]*)";
    static final String END="(?=[\\s,}\\]]|$)";
    static final Pattern CURRENT_GEAR = Pattern.compile(EVENT+"VCU_CURRENT_GEARLEV"+FIELD+"([1-4])"+END);
    // The stock overlay keys BSD/DOW suppression off snapshot.gearLevel. It
    // must still receive 0 when the vehicle reports no gear, otherwise the old
    // value (for example P or R) would remain latched forever in that layer.
    static final Pattern STOCK_GEAR = Pattern.compile(EVENT+"VCU_CURRENT_GEARLEV"+FIELD+"([0-4])"+END);
    // Keep the pinned monitor's capture groups (property, integer). Never
    // parse historical entries returned by a broad GEARLEV grep as current.
    static final Pattern CURRENT_SIGNAL = Pattern.compile(EVENT+
            "(BCM_[LR]TURNLAMP_ST|VCU_CURRENT_GEARLEV)"+FIELD+"([0-9]{1,5})"+END);
    private static final Pattern CAMERA_ACTIVITY = Pattern.compile(
            "\\b(?:mCurrentFocus|mResumedActivity)\\b[^\\r\\n]*?\\bcom\\.xiaopeng\\.xmart\\.camera(?=[/\\s}]|$)");
    // A partial dump, a null focus or multiple resumed windows cannot prove
    // which activity is foreground. Never reuse a previous reply.
    private static final String COMPONENT="[0-9a-fA-F]+[ \\t]+u\\d+[ \\t]+[a-zA-Z_][\\w.]*"
            +"/\\.?[a-zA-Z_$][\\w.$]*(?:[ \\t]+[^}\\r\\n]*)?\\}[ \\t]*$";
    private static final Pattern WINDOW_RECORD=Pattern.compile(
            "(?m)^[ \\t]*mCurrentFocus[ \\t]*=[ \\t]*Window\\{"+COMPONENT);
    private static final Pattern ACTIVITY_RECORD=Pattern.compile(
            "(?m)^[ \\t]*mResumedActivity[ \\t]*[:=][ \\t]*ActivityRecord\\{"+COMPONENT);
    private static String alternateFocus(String text) {
        if(text==null) return null;
        boolean window=text.contains("mCurrentFocus");
        String key=window?"mCurrentFocus":"mResumedActivity";
        if(text.indexOf(key)!=text.lastIndexOf(key)) return null;
        if(!(window?WINDOW_RECORD:ACTIVITY_RECORD).matcher(text).find()) return null;
        return window?"窗口":"活动记录";
    }

    synchronized void lampReply(String reply, long now) {
        lampPoll.reply(reply);
        gearOnlyAt=0;
        if (reply == null) return;
        Matcher current = CURRENT_GEAR.matcher(reply);
        int value = -1;
        while (current.find()) {
            value = current.group(1).charAt(0) - '0';
            if (value == 3) break;
        }
        if (value > 0) {
            if (leftAt==0 && rightAt==0 && !reply.contains("TURNLAMP_ST")) gearOnlyAt=now;
            lampGearDecoded = true;
            gearSample(value,true,now);
        }
    }

    synchronized void turnStarted(long now) {
        if (lampGearDecoded || gearWaitExpired) return;
        if (waitingForGearAt==0) gearWaitDeadline=now+GEAR_WAIT_MS;
        // Each rising edge is a new gear epoch. The deadline stays tied to
        // the first wait so a blinking lamp cannot postpone timeout forever.
        waitingForGearAt=now;
    }

    synchronized void vehicleStart(long now) {
        vehicleStartedAt=now;
        gotGear=gotVehicleGear=gotFocus=factoryInReply=false;
        focusFallback=null;
        parking.start();
        vehiclePoll.start();
    }

    synchronized void vehicleReply(String reply, long now) {
        passenger.observeDump(reply,now);
        vehiclePoll.reply(reply);
        parking.reply(reply,now);
        // The stock parser stops at the first focused window. In split
        // screen another activity can own focus while 360 is still resumed.
        factoryInReply = reply!=null && CAMERA_ACTIVITY.matcher(reply).find();
        focusFallback=alternateFocus(reply);
        if (factoryInReply) visibility(true,true,now);
    }

    synchronized void focusSample(boolean on, boolean parsed, long now) {
        if (!parsed && !factoryInReply && focusFallback==null) return;
        focusSource=factoryInReply?"原厂影像":parsed?"窗口":focusFallback;
        focusFallback=null;
        visibility(true,on || factoryInReply,now);
        gotFocus=true;
        focusAt=now;
    }

    synchronized boolean windows(String dump, long now) {
        int result=parking.windows(dump,now);
        if(result>=0) visibility(false,result==1,now);
        return narrow;
    }

    synchronized void vehicleFinish(long now) {
        vehiclePoll.finish();
        int g=effectiveGear(now);
        boolean clear=gotGear && g>0 && gotFocus && !factory && !narrow
                && confirmExitAt==0
                && resumeAt==0 && waitingForGearAt==0;
        parking.finish(vehicleStartedAt,now,g,clear);
        if (!parking.armed() && g==1) {
            leavingReverse=false;
            reverseHeld=0;
        }
        // Lamp replies may release the turn guard. They must never qualify a
        // cached vehicle gear as part of the current occupancy snapshot.
        passengerGear=gotVehicleGear && gotFocus && now-vehicleStartedAt<=FRESH_MS ? gear : 0;
        passengerPollAt=now;
    }

    synchronized int mergePassenger(boolean left, boolean right, boolean enabled, long now) {
        int confirmed=fresh(passengerPollAt,now) ? passengerGear : 0;
        if (confirmed==4 && (gear!=4 || !fresh(gearAt,now)
                || (fresh(lampGearAt,now) && lampGear!=4) || !reason(now,true).isEmpty()))
            confirmed=0;
        return passenger.merge(left,right,confirmed,enabled,now);
    }

    synchronized void dismissPassenger() { passenger.dismiss(); }
    synchronized String passengerStatus(long now) { return passenger.status(now); }

    synchronized long vehicleDelay(long original,long now) {
        boolean missing=waitingForGearAt!=0 || !gotFocus || parking.needsWindow()
                || (!gotGear && (parking.armed() || !fresh(lampGearAt,now)));
        return vehiclePoll.delay(original,now,missing);
    }

    synchronized long lampDelay(long original,long now) {
        return lampPoll.delay(original,now,sampled==0 || waitingForGearAt!=0);
    }

    // Only recycle a silent transport. IO exceptions already invalidate the
    // socket in AdbClient. Never disconnect for a parse error or one bad feed.
    synchronized boolean reconnect(long now) {
        if(now<reconnectAfter || lampPoll.empty<3 || vehiclePoll.empty<3) return false;
        reconnectAfter=now+60000;
        lampPoll.empty=vehiclePoll.empty=0;
        return true;
    }

    synchronized boolean canCapture(long now) {
        return effectiveGear(now)==4 && reason(now,true).isEmpty();
    }

    synchronized boolean reversePending() { return parking.armed(); }
    synchronized void resumeReverse(long now) { enterReverse(now); }

    synchronized int effectiveGear(long now) {
        int g=gear>=1 && gear<=4 && fresh(gearAt,now)?gear:-1;
        if (lampGear>=1 && lampGear<=4 && fresh(lampGearAt,now)
                && (lampGear==3 || (g!=3 && lampGearAt>gearAt))) g=lampGear;
        return g;
    }

    synchronized String vehicleReport(long now) {
        int g=effectiveGear(now);
        return "挡位 "+(g==1?"D":g==2?"N":g==3?"R":g==4?"P":"未知")+"    "+parking.report(now)
                +"\n原厂前台 "+(factory?"是":fresh(focusAt,now)?"否":"未知")+"    窄路窗口 "+(narrow?"是":"未检测到");
    }

    synchronized String sampleReport(long now) {
        boolean gearMissing=effectiveGear(now)<=0, focusMissing=!fresh(focusAt,now);
        String missing=gearMissing?(focusMissing?"挡位和前台窗口":"挡位"):"前台窗口";
        return (now-start>FRESH_MS && (gearMissing || focusMissing)?"超时来源  "+missing+"\n":"")
                +"最近有效采样距今   挡位 "+age(gearAt,now)+"    灯路挡位 "+age(lampGearAt,now)
                +"    前台 "+age(focusAt,now)+"（"+focusSource+"）";
    }
    private static String age(long at,long now) { return at==0?"—":Math.max(0,now-at)+" ms"; }

    // One writer per existing worker. An empty reply or a thrown query counts
    // only once. A valid transport reply does not imply fresh vehicle data.
    static final class Poll {
        private boolean answered, blank;
        private int retries;
        private long retryAfter;
        volatile int empty;
        volatile int failures;
        void start() { answered=blank=false; }
        void reply(String value) {
            answered=value!=null && !value.trim().isEmpty();
            blank=value!=null && !answered;
        }
        void finish() {
            failures=answered?0:Math.min(3,failures+1);
            empty=blank?Math.min(3,empty+1):0;
        }
        // Use the existing worker. At most two early polls per 30 s per
        // channel, even when good and bad responses alternate.
        long delay(long normal,long now,boolean missing) {
            if(!missing && failures==0) return normal;
            if(now>=retryAfter) { retries=0; retryAfter=now+30000; }
            if(retries>=2) return normal;
            return Math.min(normal,++retries==1?200L:250L);
        }
        boolean failed() { return failures >= 3; }
    }

    final Poll lampPoll = new Poll(), vehiclePoll = new Poll();
    private int sampled, active;
    private final OffConfirmation turnOff=new OffConfirmation();
    final BlindWindows blind=new BlindWindows();
    // The monitor cancels its pending OFF timer on R. Invalidate the service's
    // cached TURN bits even when that timer never delivers the falling edge.
    private int invalidTurns, reverseHeld, levels;
    private final long[] darkSince = new long[2];
    private boolean leavingReverse;

    private void enterReverse(long now) {
        parking.arm(now);
        invalidTurns=3;
        reverseHeld|=levels;
        leavingReverse=true;
    }

    synchronized void turnEvent(String side, boolean on, long now) {
        if (!on) {
            invalidTurns=3;
            return;
        }
        int mask="LEFT".equals(side)?1:"RIGHT".equals(side)?2:"BOTH".equals(side)?3:0;
        int g=effectiveGear(now);
        if (g==3) reverseHeld|=mask;
        // D can receive a new turn while the independent speed guard still
        // holds the camera. A fresh P turn is allowed after verified darkness.
        if (g==1 || g==2) reverseHeld&=~mask;
        if (g==3 || (reverseHeld&mask)!=0) {
            invalidTurns=3;
            return;
        }
        invalidTurns=3 & ~mask;
        turnStarted(now);
    }

    synchronized int invalidTurns() { return invalidTurns; }

    synchronized void startLamps() {
        lampGearDecoded=false;
        sampled = active = 0;
        lampPoll.start();
    }

    synchronized void lamp(boolean left, boolean on, long now) {
        int bit = left ? 1 : 2;
        int index=left?0:1;
        long previous=left?leftAt:rightAt;
        sampled |= bit;
        if (left) leftAt=now; else rightAt=now;
        if (on) {
            levels|=bit;
            darkSince[index]=0;
            if (effectiveGear(now)==3) reverseHeld|=bit;
            active |= bit;
            turnOff.reset();
        } else {
            levels&=~bit;
            if (darkSince[index]==0 || now-previous>GEAR_WAIT_MS) darkSince[index]=now;
            if (now-darkSince[index]>=1200) reverseHeld&=~bit;
        }
    }

    // Called only in the monitor's all-off path. A new turn (including a
    // change of side) cancels the pending close in the monitor itself.
    boolean confirmOff(long elapsed) {
        return turnOff.confirm(elapsed,active!=0,sampled!=0);
    }

    // Do not let a lamp sample confirm a warning, or one side confirm the other.
    static final class OffConfirmation {
        private boolean verified;
        void reset() { verified=false; }
        boolean confirm(long elapsed,boolean active,boolean sampled) {
            if(elapsed<400 || active) reset();
            else if(sampled) {
                if(verified && elapsed>=1200) return true;
                verified=true;
            }
            return false;
        }
    }

    static final class BlindWindows {
        static final String KEEP="bsd_video_persistent";
        private final OffConfirmation[] off={new OffConfirmation(),new OffConfirmation()};
        private final long[] since={-1,-1};
        private int shown;

        // Only genuine BSD edges are debounced. DOW and passenger timers stay independent.
        int update(int raw,boolean auto,boolean keep,boolean blocked,long now) {
            for(int i=0;i<2;i++) {
                int bit=1<<i;
                if(blocked || !auto || keep || (raw&bit)!=0) {
                    since[i]=-1;
                    off[i].reset();
                    shown&=~bit;
                    if(!blocked && auto && !keep) shown|=raw&bit;
                } else if((shown&bit)!=0) {
                    if(since[i]<0) since[i]=now;
                    if(off[i].confirm(now-since[i],false,true)) shown&=~bit;
                }
            }
            return blocked?0:keep?3:shown;
        }
    }

    synchronized void gearSample(int value, boolean fromLamps, long now) {
        if (value < 1 || value > 4) return;
        // A vehicle query already in flight when the lamp changed can still
        // describe the preceding gear. Only a later query may clear WAIT.
        if (fromLamps || vehicleStartedAt > waitingForGearAt) {
            waitingForGearAt=0;
            gearWaitDeadline=0;
            gearWaitExpired=false;
        }
        gotGear=true;
        if (value==3) enterReverse(now);
        else if (value==4 && leavingReverse) {
            invalidTurns=3;
            reverseHeld|=levels;
            leavingReverse=false;
        }
        int previous = fromLamps ? lampGear : gear;
        if (previous == 3 && value != 3) confirmExitAt=now+350;
        if (fromLamps) { lampGear=value; lampGearAt=now; }
        else {
            gotVehicleGear=true;
            gear=value; gearAt=now;
            // Missing lamp data must never release R on a timer alone.
            if (lampGear==3 && value!=3 && vehicleStartedAt>lampGearAt && !fresh(lampGearAt,now)) {
                lampGear=-1;
                confirmExitAt=now+350;
            }
        }
    }

    DisplayPolicy(long start) { this.start = start; }

    synchronized void visibility(boolean isFactory, boolean value, long now) {
        if (isFactory) {
            // Require a second valid foreground sample after the settling time.
            if (factory && !value) confirmExitAt=now+350;
            else if (!value && now>=confirmExitAt) confirmExitAt=0;
            factory = value;
        } else {
            if (narrow && !value) resumeAt = now + 350;
            else if (!value && now>=resumeAt) resumeAt=0;
            narrow = value;
        }
    }

    static boolean fresh(long at, long now) { return at > 0 && now - at <= FRESH_MS; }

    synchronized String reason(long now, boolean strict) {
        if (effectiveGear(now) == 3) return R;
        if (factory) return FACTORY;
        if (narrow) return NARROW;
        if (waitingForGearAt!=0) {
            if (now < gearWaitDeadline) return WAIT;
            // A transient gear-wait guard must not become a permanent lock.
            // After its deadline rely on the normal freshness check. Blink
            // edges cannot re-arm it until a valid gear sample arrives.
            waitingForGearAt=0;
            gearWaitDeadline=0;
            gearWaitExpired=true;
        }
        if (resumeAt!=0) return HOLD;
        if (strict && (effectiveGear(now)<=0 || !fresh(focusAt,now))) {
            return now-start > FRESH_MS ? STALE : WAIT;
        }
        if (confirmExitAt!=0) return HOLD;
        return parking.reason(now);
    }

    static boolean stalled(long now, long start, long lastFrame, int limit) {
        return lastFrame == 0 ? now-start >= Math.max(1500,limit) : now-lastFrame >= limit;
    }
}
