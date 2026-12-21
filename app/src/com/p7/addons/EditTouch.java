package com.p7.addons;

import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;

/** Re-anchor when a pointer is added or lifted, including in a moving overlay. */
abstract class EditTouch implements View.OnTouchListener {
    private float x,y,span,angle;
    private int fingers;
    final boolean singleFinger() { return fingers==1; }
    private long tap,down;
    private float tapX,tapY;
    private boolean moved;
    abstract void begin(float x,float y);
    abstract void change(float dx,float dy,float scale,float degrees);
    void reset() {}
    public boolean onTouch(View v,MotionEvent e) {
        int action=e.getActionMasked();
        if(action==MotionEvent.ACTION_CANCEL) { fingers=0;tap=0;return true; }
        if(action==MotionEvent.ACTION_UP) {
            if(!moved && e.getEventTime()-down<250) {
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
        if(n>2 || n<1) {fingers=0;return true;}
        int a=skip==0?1:0,b=skip==0||skip==1?2:1;
        float ax=e.getRawX(a),ay=e.getRawY(a);
        float bx=n==1?ax:e.getRawX(b),by=n==1?ay:e.getRawY(b);
        float px=(ax+bx)/2,py=(ay+by)/2;
        float length=Math.max(12f,(float)Math.hypot(bx-ax,by-ay));
        float theta=(float)Math.toDegrees(Math.atan2(by-ay,bx-ax));
        if(action==MotionEvent.ACTION_DOWN) {down=e.getEventTime();moved=false;}
        if(action==MotionEvent.ACTION_DOWN || n!=fingers || up) {
            fingers=n;
            if(n>1) moved=true;
            x=px;y=py;span=length;angle=theta;
            begin(x,y);
        } else if(action==MotionEvent.ACTION_MOVE) {
            if(!moved && Math.hypot(px-x,py-y)<ViewConfiguration.get(v.getContext()).getScaledTouchSlop()) return true;
            moved=true;
            float degrees=(theta-angle+540)%360-180;
            // Avoid accidental roll from a small finger drift while zooming.
            degrees=Math.copySign(Math.max(0,Math.abs(degrees)-3),degrees);
            change(px-x,py-y,length/span,degrees);
        }
        return true;
    }
}
