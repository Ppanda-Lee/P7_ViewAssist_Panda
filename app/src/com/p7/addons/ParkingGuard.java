package com.p7.addons;

import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Owned by DisplayPolicy. All calls are made under that policy's lock. */
final class ParkingGuard {
    private static final Pattern SPEED = Pattern.compile(
            "lastEvent:\\s*Property=IMU_SCULOCAT_CARSPEED\\b[^\\r\\n]*");
    private static final Pattern VECTOR = Pattern.compile("floatValues:\\s*\\[([^\\]]*)\\]");
    private static final Pattern STAMP = Pattern.compile("(?i)\\btimestamp\\s*[:=]\\s*(\\d+)");
    private static final Pattern MODE = Pattern.compile("lastEvent:\\s*Property=AVM_DISPLAY_MODE\\b[^\\r\\n]*?"
            + "(?:\\bvalue=\\s*|\\bint32Values:\\s*\\[\\s*)(\\d{1,5})(?=[\\s,}\\]]|$)");
    private static final Pattern HEADER = Pattern.compile("Window #\\d+ Window\\{");
    private static final Pattern CAMERA = Pattern.compile("\\bcom\\.xiaopeng\\.xmart\\.camera(?=[/\\s}]|$)");
    private static final Pattern NARROW = Pattern.compile("\\scom\\.xiaopeng\\.xmart\\.camera\\}");
    private static final Pattern SCREEN = Pattern.compile("\\bisOnScreen=(true|false)\\b");
    private static final long SETTLE = 350, MAX_GAP = 1500;
    private static final float LIMIT = 11f;
    private boolean armed, visible, mode21, windowUnknown, incompleteCamera;
    private long lastR, highAt, clearAt, windowAt, speedAt, modeAt;
    private int mode = -1;
    private float speed = Float.NaN;
    private long lastStamp = -1;
    private String lastVector;
    private boolean newSpeed, newWindow;

    void arm(long now) {
        armed=true;
        lastR=now;
        highAt=0;
    }
    boolean armed() { return armed; }

    void start() { newSpeed=newWindow=false; }

    void reply(String raw,long now) {
        if (raw==null) return;
        Matcher avm=MODE.matcher(raw);
        if (avm.find()) {
            mode=Integer.parseInt(avm.group(1));
            modeAt=now;
            mode21=mode==21;
        }
        Matcher record=SPEED.matcher(raw);
        if (!record.find()) return;
        String event=record.group();
        if (record.find() || event.contains("UNAVAILABLE") || event.contains("ERROR")) return;
        Matcher vector=VECTOR.matcher(event);
        if (!vector.find()) return;
        // 8295P signal layout also used by branch 7.0.168. Do not substitute a
        // wheel speed, a different array element or a stale previous reply.
        String[] values=vector.group(1).split(",",38);
        if (values.length<37) return;
        try {
            float kmh=Float.parseFloat(values[36].trim());
            if (!(kmh>=0 && kmh<=300)) return;
            Matcher stamp=STAMP.matcher(event);
            if (stamp.find()) {
                long value=Long.parseLong(stamp.group(1));
                if (value<=0 || value<=lastStamp) return;
                lastStamp=value;
            } else if (lastStamp>=0 || vector.group(1).equals(lastVector)) {
                // Without a timestamp two identical full IMU vectors can be
                // the same cached lastEvent, even across a change of gear.
                return;
            }
            lastVector=vector.group(1);
            speed=kmh;
            speedAt=now;
            newSpeed=true;
        } catch (NumberFormatException ignored) { /* Invalid sample breaks the streak. */ }
    }

    // Use only the screen state belonging to the exact camera window. A hidden
    // activity can remain in WindowManager long after its surface disappears.
    // -1 unknown, 0 no visible narrow window, 1 visible narrow window.
    // Do not let a navigation window's visibility qualify a camera header.
    int windows(String dump,long now) {
        boolean any=false, camera=false, onScreen=false, incomplete=false;
        boolean narrowHeader=false, narrowVisible=false;
        if (dump!=null) for (String line:dump.split("\\r?\\n")) {
            if (HEADER.matcher(line).find()) {
                if (camera) incomplete=true;
                any=true;
                camera=CAMERA.matcher(line).find();
                narrowHeader=camera && NARROW.matcher(line).find();
            } else if (camera) {
                Matcher status=SCREEN.matcher(line);
                if(!status.find()) continue;
                if("true".equals(status.group(1))) {
                    onScreen=true;
                    narrowVisible|=narrowHeader;
                }
                camera=false;
            }
        }
        if (!any || (!onScreen && (camera || incomplete))) {
            windowUnknown=true;
            newWindow=false;
            highAt=0;
            if(camera || incomplete) incompleteCamera=true;
            return -1;
        }
        if (visible && !onScreen) clearAt=now+SETTLE;
        visible=onScreen;
        incompleteCamera=windowUnknown=false;
        newWindow=true;
        windowAt=now;
        if (!visible && now>=clearAt) clearAt=0;
        return narrowVisible?1:0;
    }

    void finish(long start,long now,int gear,boolean clear) {
        if (!newSpeed) speed=Float.NaN;
        boolean complete=newWindow && now>=start && now-start<=MAX_GAP;
        if (!complete) windowUnknown=true;
        if (!armed) return;
        // Never release on an in-flight poll predating R, a cached gear or a
        // single speed spike. Require clear focus and a window check in each poll.
        if (start<=lastR || !complete || !clear || visible || clearAt!=0) {
            highAt=0;
        } else if (gear==4) {
            armed=false;
            highAt=0;
        } else if (gear!=1 || !newSpeed || !(speed>LIMIT)) {
            highAt=0;
        } else if (highAt==0 || now-highAt>MAX_GAP) {
            highAt=now;
        } else if (now-highAt>=SETTLE) {
            armed=false;
            highAt=0;
        }
    }

    boolean needsWindow() { return windowUnknown || incompleteCamera; }

    String reason(long now) {
        if (visible) return DisplayPolicy.FACTORY;
        // Only a recent clear snapshot can bridge a missing query. An
        // explicit camera header without visibility never qualifies.
        if (incompleteCamera || !DisplayPolicy.fresh(windowAt,now)
                || (armed && windowUnknown)) return "窗口待确认";
        if (clearAt!=0) return DisplayPolicy.HOLD;
        if (!armed) return "";
        if (!(speed>=0) || !DisplayPolicy.fresh(speedAt,now)) return "车速待确认";
        return "退挡保护";
    }

    String report(long now) {
        String kmh=DisplayPolicy.fresh(speedAt,now) && speed>=0
                ? String.format(Locale.ROOT,"%.1f km/h",speed) : "无有效数据";
        String state=visible?"在屏":windowUnknown || !DisplayPolicy.fresh(windowAt,now)?"未知":"未检测到";
        return "车速 "+kmh+"    全景模式 "+(DisplayPolicy.fresh(modeAt,now)?String.valueOf(mode):"未知")
                +(mode21 && DisplayPolicy.fresh(modeAt,now)?"（仅诊断）":"")
                +"\n原厂窗口 "+state+"    倒车结束保护 "+(!armed?"未启用":highAt==0?"等待 D 挡车速连续超过 11 km/h":"等待再次确认");
    }
}
