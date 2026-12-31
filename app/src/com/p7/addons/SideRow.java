package com.p7.addons;

/** Physical row of the two side cameras in the AVM buffer, before mirroring. */
enum SideRow {
    LOWER(360), UPPER(0);
    final int top, center;
    SideRow(int top) {
        this.top=top;
        center=top+180;
    }
    int offset(boolean left) {
        return top*SideView.FRAME_W+(left?0:640);
    }
}