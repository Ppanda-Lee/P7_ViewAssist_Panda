package com.p7.addons;

/** Only a fresh display frame may uncover a live editor texture. */
enum PreviewStatus {
    PAUSED("预览暂停",""),
    CONNECTING("正在连接","正在连接摄像头…"),
    LIVE("●  实时预览",""),
    STALLED("画面停更","画面停更，正在恢复…"),
    FREEZING("冻结中","正在冻结画面…"),
    FROZEN("已冻结","");

    static final long STALE_MS=750;
    final String title,message;
    PreviewStatus(String title,String message) { this.title=title; this.message=message; }

    static PreviewStatus frame(long now,long last) {
        if(last==0) return CONNECTING;
        return now-last>=STALE_MS ? STALLED : LIVE;
    }
    PreviewStatus editor(boolean copying,boolean captured) {
        return copying ? FREEZING : captured ? FROZEN : this;
    }
}
