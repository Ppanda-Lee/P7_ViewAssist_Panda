package com.p7.addons;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Time base is elapsedRealtime throughout, including suspension. */
final class DisplayPolicy {
    static final long FRESH_MS = 3000;
    static final String OK = "", R = "倒车让位", FACTORY = "原厂让位", NARROW = "窄路让位",
            WAIT = "等待信号", STALE = "信号超时", HOLD = "等待恢复";
    volatile boolean factory, narrow;
    volatile int gear = -1, lampGear = -1;
    volatile long gearAt, lampGearAt, focusAt, leftAt, rightAt, resumeAt;
    final long start;
    private volatile long confirmExitAt;
    private final ParkingGuard parking = new ParkingGuard();
    private boolean factoryInReply, gotGear, gotFocus;
    private long waitingForGearAt, vehicleStartedAt;
    private boolean lampGearDecoded;

    // The lamp grep also returns metadata and history for GEARLEV. Only a
    // current event can release a reverse hold. Handle both dump encodings.
    private static final Pattern CURRENT_GEAR = Pattern.compile(
            "lastEvent:\\s*Property=VCU_CURRENT_GEARLEV\\b[^\\r\\n]*?"
            + "(?:\\bvalue=\\s*|\\bint32Values:\\s*\\[\\s*)([1-4])(?=[\\s,}\\]]|$)");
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
        if (!lampGearDecoded) waitingForGearAt=now;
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

    synchronized void windows(String dump, long now) { parking.windows(dump,now); }

    synchronized void vehicleFinish(long now) {
        vehiclePoll.finish();
        boolean clear=gotGear && gotFocus && !factory && !narrow && confirmExitAt==0
                && resumeAt==0 && waitingForGearAt==0
                && (lampGear<0 || lampGear==gear || !fresh(lampGearAt,now));
        parking.finish(vehicleStartedAt,now,gear,clear);
    }

    synchronized boolean reversePending() { return parking.armed(); }
    synchronized void resumeReverse(long now) { parking.arm(now); }

    synchronized String vehicleReport(long now) {
        int g=fresh(gearAt,now)?gear:-1;
        if (fresh(lampGearAt,now) && (lampGear==3 || (g!=3 && lampGearAt>gearAt))) g=lampGear;
        return "挡位 "+(g==1?"D":g==2?"N":g==3?"R":g==4?"P":"未知")+"    "+parking.report(now)
                +"\n原厂前台 "+(factory?"是":fresh(focusAt,now)?"否":"未知")+"    窄路窗口 "+(narrow?"是":"未检测到");
    }

    // One writer per existing worker. An empty reply or a thrown query counts
    // only once. A valid transport reply does not imply fresh vehicle data.
    static final class Poll {
        private boolean answered;
        volatile int failures;
        void start() { answered = false; }
        void reply(String value) { answered = value != null && !value.trim().isEmpty(); }
        void finish() { failures = answered ? 0 : Math.min(3,failures+1); }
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
        if (fromLamps || vehicleStartedAt > waitingForGearAt) waitingForGearAt=0;
        if (value==3) parking.arm(now);
        if (!fromLamps) gotGear=true;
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
        if (gear == 3 || lampGear == 3) return R;
        if (factory) return FACTORY;
        if (narrow) return NARROW;
        if (waitingForGearAt!=0) return WAIT;
        if (resumeAt!=0) return HOLD;
        if (strict && (gear < 0 || !fresh(gearAt,now) || !fresh(focusAt,now))) {
            return now-start > FRESH_MS ? STALE : WAIT;
        }
        if (confirmExitAt!=0) return HOLD;
        return parking.reason(now);
    }

    static boolean stalled(long now, long start, long lastFrame, int limit) {
        return lastFrame == 0 ? now-start >= Math.max(1500,limit) : now-lastFrame >= limit;
    }
}
