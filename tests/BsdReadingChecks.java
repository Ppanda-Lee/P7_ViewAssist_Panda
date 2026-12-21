package com.p7.addons;

import static com.p7.addons.BsdReading.State.*;

public final class BsdReadingChecks {
    public static void main(String[] args) {
        int cases = 0;
        for (int mask = 0; mask < 32; mask++) {
            boolean always = (mask & 16) != 0;
            BsdReading sample = new BsdReading(100, (mask & 1) != 0, (mask & 2) != 0,
                    (mask & 4) != 0, (mask & 8) != 0);
            for (int side = 0; side < 2; side++) {
                int bit = 1 << side;
                BsdReading.State expected = (mask & bit) == 0 ? UNKNOWN :
                        (mask & (bit << 2)) != 0 ? ALERT : IDLE;
                for (long time : new long[]{99,100,3099,3100,5000}) {
                    BsdReading.State state = sample.state(side == 0, time);
                    BsdReading.State diagnostic = time < 100 || time >= 3100 ? UNKNOWN : expected;
                    if (state != diagnostic || state.visible(always) != (always || diagnostic == ALERT))
                        throw new AssertionError("mask="+mask+" side="+side+" time="+time);
                    cases++;
                }
            }
        }
        BsdReading partial = new BsdReading(100, true,false,true,true);
        if (!partial.report(101).contains("左侧 盲区有车    右侧 信号未确认")
                || !partial.report(3100).contains("左侧 信号未确认    右侧 信号未确认"))
            throw new AssertionError("diagnostics must not hide missing or expired signals");
        if (UNKNOWN.visible(false) || IDLE.visible(false) || !ALERT.visible(false))
            throw new AssertionError("default mode must only show alerts");
        System.out.println("PASS: "+cases+" BSD cases, alert-only visibility and independent diagnostics");
    }
}
