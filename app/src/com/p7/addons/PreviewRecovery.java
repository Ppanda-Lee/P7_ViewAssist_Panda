package com.p7.addons;

// A bounded recovery budget for one editor instance. Never spin on a missing camera.
final class PreviewRecovery {
    static final int WAIT=0, RETRY=1, STOP=2;
    private int attempts;
    private long lastAttempt;
    int tick(long now,long start,long last,boolean ready) {
        long gap=now-(last==0?start:last);
        if(gap>=(last==0?5500:2300)) return STOP;
        if(!ready || attempts>=2 || gap<(last==0?1100:PreviewStatus.STALE_MS)
                || attempts>0 && now-lastAttempt<1200) return WAIT;
        attempts++;
        lastAttempt=now;
        return RETRY;
    }
}
