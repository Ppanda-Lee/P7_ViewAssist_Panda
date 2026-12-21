package com.p7.addons;

/** One decoded poll. A cached value from a missing side is not a new reading. */
final class BsdReading {
    static final long TIMEOUT_MS = 3000;
    enum State {
        UNKNOWN("信号未确认"), IDLE("暂无预警"), ALERT("盲区有车");

        final String label;
        State(String label) { this.label = label; }

        boolean visible(boolean always) { return always || this == ALERT; }
    }
    final long at;
    private final boolean leftValid, rightValid, leftAlert, rightAlert;

    BsdReading(long at, boolean leftValid, boolean rightValid, boolean leftAlert, boolean rightAlert) {
        this.at = at;
        this.leftValid = leftValid;
        this.rightValid = rightValid;
        this.leftAlert = leftAlert;
        this.rightAlert = rightAlert;
    }

    State state(boolean left, long now) {
        if (!(left ? leftValid : rightValid) || now < at || now - at >= TIMEOUT_MS)
            return State.UNKNOWN;
        return (left ? leftAlert : rightAlert) ? State.ALERT : State.IDLE;
    }

    String report(long now) {
        return "BSD 盲区信号    左侧 " + state(true, now).label + "    右侧 " + state(false, now).label;
    }
}
