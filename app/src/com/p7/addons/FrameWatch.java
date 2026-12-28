package com.p7.addons;

import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.SurfaceTexture;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.view.TextureView;
import android.view.View;
import java.lang.ref.WeakReference;

/** Main-thread watchdog. A static scene still has advancing timestamps. */
final class FrameWatch {
    private static final Handler UI = new Handler(Looper.getMainLooper());
    private static final Slot P = new Slot(), S = new Slot();
    private static boolean running, enabled, relay;
    private static int limit;

    private static final Runnable TIMER = new Runnable() {
        public void run() {
            long t = OverlayGuard.now();
            P.poll(t,OverlayGuard.primaryAt);
            S.poll(t,OverlayGuard.secondaryAt);
            running = P.active() || S.active();
            if (running) UI.postDelayed(this,100);
        }
    };

    static void update(SharedPreferences prefs, TextureView p, TextureView s, boolean gl) {
        enabled=prefs.getBoolean(OverlayGuard.FREEZE,true);
        limit=ViewProfile.clamp(prefs.getInt(OverlayGuard.LIMIT,700),400,1500);
        relay=gl;
        P.bind(p);
        S.bind(s);
        if (!running && (P.active() || S.active())) {
            running=true;
            UI.post(TIMER);
        }
    }

    static void stop() {
        UI.removeCallbacks(TIMER);
        running=false;
        P.bind(null);
        S.bind(null);
    }

    static String report() { return P.describe()+" / "+S.describe(); }

    private static final class Slot {
        WeakReference<TextureView> view = new WeakReference<>(null);
        WeakReference<View> covered = new WeakReference<>(null);
        final Shield shield=new Shield();
        long since, stamp, last;
        boolean stalled;
        int failures;

        void bind(TextureView next) {
            if (next == null || next != view.get() || !next.isShown() || !next.isAttachedToWindow()) {
                reveal();
                view=new WeakReference<>(next!=null && next.isShown() && next.isAttachedToWindow() ? next : null);
                since=OverlayGuard.now();
                stamp=last=0;
                stalled=false;
            }
        }

        boolean active() { return view.get()!=null; }
        String describe() { return (stalled ? "中断 " : "")+OverlayGuard.age(last)+" ("+failures+"次)"; }

        void poll(long t,long swap) {
            TextureView v=view.get();
            if (v==null || !v.isShown() || !v.isAttachedToWindow()) { bind(null); return; }
            long current=0;
            try {
                SurfaceTexture texture=v.getSurfaceTexture();
                if (texture!=null && !texture.isReleased()) current=texture.getTimestamp();
            } catch (RuntimeException unavailable) {
                // A surface can disappear between isReleased and getTimestamp.
                // An unreadable frame must still age toward the freeze limit.
                if (!v.isAttachedToWindow()) { bind(null); return; }
            }
            try {
                if (current!=0 && current!=stamp) {
                    stamp=current;
                    last=t;
                }
                boolean stale=DisplayPolicy.stalled(t,since,last,limit);
                if (relay && swap>=since && OverlayGuard.inputAt>0) {
                    stale |= t-swap>=limit || t-OverlayGuard.inputAt>=limit;
                }
                if (stale && !stalled) failures++;
                stalled=stale;
                if (enabled && stalled) {
                    View root=v.getRootView();
                    if (root != covered.get()) {
                        reveal();
                        root.getOverlay().add(shield);
                        covered=new WeakReference<>(root);
                    }
                    shield.setBounds(0,0,root.getWidth(),root.getHeight());
                } else reveal();
            } catch (RuntimeException unavailable) {
                if (!v.isAttachedToWindow()) bind(null);
            }
        }

        void reveal() {
            View owner=covered.get();
            if (owner!=null) owner.getOverlay().remove(shield);
            covered.clear();
        }
    }

    private static final class Shield extends Drawable {
        private final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
        public void draw(Canvas canvas) {
            float x=getBounds().exactCenterX(), y=getBounds().exactCenterY();
            paint.setColor(0xff141b22);
            canvas.drawRect(getBounds(),paint);
            paint.setTextAlign(Paint.Align.CENTER);
            paint.setColor(0xffffce85);
            paint.setTextSize(Math.min(36,x/7));
            canvas.drawText("影像中断",x,y-6,paint);
            paint.setTextSize(Math.min(26,x/9));
            paint.setColor(0xffeef3f6);
            canvas.drawText("等待新画面",x,y+36,paint);
        }
        public void setAlpha(int alpha) {}
        public void setColorFilter(ColorFilter filter) {}
        public int getOpacity() { return PixelFormat.OPAQUE; }
    }
}
