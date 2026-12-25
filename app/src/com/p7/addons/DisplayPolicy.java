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
    private boolean factoryInReply, gotGear, gotFocus;
    private long waitingForGearAt, gearWaitDeadline, vehicleStartedAt;
    private boolean lampGearDecoded, gearWaitExpired;
    private long reconnectAfter;

    // The lamp grep also returns metadata and history for GEARLEV. Only a
    // current event can release a reverse hold. Handle both dump encodings.
    private static final String EVENT="lastEvent:\\s*Property=";
    private static final String FIELD="\\b(?![^\\r\\n]*\\b(?:UNAVAILABLE|ERROR)\\b)[^\\r\\n]*?"
            + "(?:\\bvalue=\\s*|\\bint32Values:\\s*\\[\\s*)";
    private static final String END="(?=[\\s,}\\]]|$)";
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

    synchronized void lampReply(String reply, long now) {
        lampPoll.reply(reply);
        if (reply == null) return;
        Matcher current = CURRENT_GEAR.matcher(reply);
        int value = -1;
        while (current.find()) {
            value = current.group(1).charAt(0) - '0';
            if (value == 3) break;
        }
        if (value > 0) {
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
        gotGear=gotFocus=factoryInReply=false;
        parking.start();
        vehiclePoll.start();
    }

    synchronized void vehicleReply(String reply, long now) {
        vehiclePoll.reply(reply);
        parking.reply(reply,now);
        // The stock parser stops at the first focused window. In split
        // screen another activity can own focus while 360 is still resumed.
        factoryInReply = reply!=null && CAMERA_ACTIVITY.matcher(reply).find();
        if (factoryInReply) visibility(true,true,now);
    }

    synchronized void focusSample(boolean on, boolean parsed, long now) {
        if (!parsed && !factoryInReply) return;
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
    }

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
    synchronized void resumeReverse(long now) { parking.arm(now); }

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
    private boolean verifiedOff;

    synchronized void startLamps() {
        lampGearDecoded=false;
        sampled = active = 0;
        lampPoll.start();
    }

    void lamp(boolean left, boolean on, long now) {
        int bit = left ? 1 : 2;
        sampled |= bit;
        if (left) leftAt=now; else rightAt=now;
        if (on) {
            active |= bit;
            verifiedOff = false;
        }
    }

    // Called only in the monitor's all-off path. A new turn (including a
    // change of side) cancels the pending close in the monitor itself.
    boolean confirmOff(long elapsed) {
        if (elapsed < 400 || active != 0) verifiedOff=false;
        else if (sampled != 0) {
            // The pinned monitor already checked both cached levels. Some
            // cars only publish the lamp that changed.
            if (verifiedOff && elapsed >= 1200) return true;
            verifiedOff = true;
        }
        return false;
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
        if (value==3) parking.arm(now);
        int previous = fromLamps ? lampGear : gear;
        if (previous == 3 && value != 3) confirmExitAt=now+350;
        if (fromLamps) { lampGear=value; lampGearAt=now; }
        else {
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
