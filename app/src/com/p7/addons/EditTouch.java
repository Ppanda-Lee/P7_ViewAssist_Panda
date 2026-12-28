package com.p7.addons;

import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;

/** Re-anchor when a pointer is added or lifted, including in a moving overlay. */
abstract class EditTouch implements View.OnTouchListener {
    private float x,y,span;
    private int fingers;
    final boolean singleFinger() { return fingers==1; }
    private long tap,down;
    private float tapX,tapY;
    private boolean moved;
    abstract void begin(float x,float y);
    abstract void change(float dx,float dy,float scale);
    void startGesture() {}
    void reset() {}
    void tap() {}
    void finish(boolean cancel) {}
    public boolean onTouch(View v,MotionEvent e) {
        int action=e.getActionMasked();
        if(action==MotionEvent.ACTION_CANCEL) { finish(true); fingers=0;tap=0;return true; }
        if(action==MotionEvent.ACTION_UP) {
            finish(false);
            if(!moved && e.getEventTime()-down<250) {
                tap();
                if(tap!=0 && e.getEventTime()-tap<ViewConfiguration.getDoubleTapTimeout()
                        && Math.hypot(x-tapX,y-tapY)<ViewConfiguration.get(v.getContext()).getScaledDoubleTapSlop()) {
                    tap=0; reset();
                } else { tap=e.getEventTime(); tapX=x; tapY=y; }
            } else tap=0;
            fingers=0;
            return true;
        }
        boolean up=action==MotionEvent.ACTION_POINTER_UP;
        int n=e.getPointerCount()-(up?1:0), skip=up?e.getActionIndex():-1;
        if(n>2 || n<1) {finish(true);moved=true;tap=0;fingers=0;return true;}
        int a=skip==0?1:0,b=skip==0||skip==1?2:1;
        float ax=e.getRawX(a),ay=e.getRawY(a);
        float bx=n==1?ax:e.getRawX(b),by=n==1?ay:e.getRawY(b);
        float px=(ax+bx)/2,py=(ay+by)/2;
        float length=Math.max(12f,(float)Math.hypot(bx-ax,by-ay));
        if(action==MotionEvent.ACTION_DOWN) {startGesture();down=e.getEventTime();moved=false;}
        if(action==MotionEvent.ACTION_DOWN || n!=fingers || up) {
            fingers=n;
            if(n>1) moved=true;
            x=px;y=py;span=length;
            begin(x,y);
        } else if(action==MotionEvent.ACTION_MOVE) {
            if(!moved && Math.hypot(px-x,py-y)<ViewConfiguration.get(v.getContext()).getScaledTouchSlop()) return true;
            moved=true;
            change(px-x,py-y,length/span);
        }
        return true;
    }
}
