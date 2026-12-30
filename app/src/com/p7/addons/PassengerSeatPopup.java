package com.p7.addons;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** One instance per active link. All operations under the owning DisplayPolicy lock. */
final class PassengerSeatPopup {
    static final String KEY = "passenger_park_popup";
    static final long HOLD_MS = 15000L;
    private static final long SAMPLE_MS = 2000;
    private static final Pattern EVENT = Pattern.compile(
            DisplayPolicy.EVENT+"SRS_PSNGR_OCCUPANCY_ST\\b[^\\r\\n]*");
    private static final Pattern VALUE = Pattern.compile(
            "(?:\\bint32Values:\\s*\\[\\s*(1|0|true|false)\\s*\\]|\\bvalue[ \\t]*=[ \\t]*(1|0|true|false)"+DisplayPolicy.END+")",
            Pattern.CASE_INSENSITIVE);
    private int sample = -1, count;
    private boolean fired;
    private long sampledAt, hideAt;

    static int parse(String dump) {
        if (dump == null) return -1;
        Matcher event = EVENT.matcher(dump);
        if (!event.find()) return -1;
        String row = event.group();
        if (event.find() || row.contains("UNAVAILABLE") || row.contains("ERROR")) return -1;
        Matcher m = VALUE.matcher(row);
        if (!m.find()) return -1;
        String value = m.group(1) == null ? m.group(2) : m.group(1);
        return "1".equals(value) || "true".equalsIgnoreCase(value) ? 1 : 0;
    }

    void observeDump(String dump, long now) {
        int next = parse(dump);
        // A lost sample is not an empty seat and must never re-arm the latch.
        if (next < 0) { count = 0; return; }
        count = next == sample && now - sampledAt <= SAMPLE_MS ? Math.min(2, count + 1) : 1;
        sampledAt = now;
        sample = next;
        if (next == 0 && count >= 2) resetCycle();
    }

    private void resetCycle() { fired = false; hideAt = 0; }
    void dismiss() { hideAt = 0; }

    // gear 0 means unknown/conflicting. Only a confirmed exit from P resets.
    int merge(boolean left, boolean right, int gear, boolean enabled, long now) {
        int original = (left ? 1 : 0) | (right ? 2 : 0);
        if (gear >= 1 && gear <= 3) resetCycle();
        if (!enabled || gear != 4 || now - sampledAt > SAMPLE_MS) {
            dismiss();
            return original;
        }
        if (!fired && sample == 1 && count == 2) {
            fired = true;
            hideAt = now + HOLD_MS;
        }
        return now < hideAt ? original | 3 : original;
    }

    String status(long now) {
        if (sample < 0 || now - sampledAt > SAMPLE_MS) return "信号未知";
        if (count < 2) return "确认中";
        return sample == 1 ? "有人" : "无人";
    }
}
