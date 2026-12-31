package com.p7.addons;

import android.graphics.Bitmap;
import android.graphics.Matrix;
import android.graphics.SurfaceTexture;
import android.os.Handler;
import android.os.Looper;
import android.view.PixelCopy;
import android.view.Surface;
import android.view.TextureView;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;

/** Owner of temporary GL outputs. Uses the existing P7 editor camera lifecycle.
 * All view mutations run on main. Relay threads only read published targets. */
public final class LivePreview {
    interface Listener { void ended(String reason); }
    interface StatusListener { void changed(int index,PreviewStatus status); }
    interface Frozen { void ready(Bitmap raw); }
    private static final Handler UI=new Handler(Looper.getMainLooper());
    private static volatile Object bound;
    private static volatile LivePreview current;
    private static volatile java.lang.ref.WeakReference<Object> cancelledOpen;
    private static final java.util.concurrent.atomic.AtomicLong sequence=new java.util.concurrent.atomic.AtomicLong();
    private final long generation=sequence.incrementAndGet();
    private final PreviewRecovery recovery=new PreviewRecovery();
    private final Object service;
    private final Listener listener;
    private StatusListener statusListener;
    private final Feed[] feeds;
    private final long start=OverlayGuard.now();
    private volatile boolean opening, attached;
    private boolean ownsEditor;
    private volatile boolean raw;
    private int skip;
    private Frozen frozen;
    private final Runnable lost=()->stop("车辆信号中断，已退出预览");
    private final Runnable copyTimeout=()->{ if(raw) stop("冻结超时，已释放预览，请重新打开"); };

    private static boolean flag(Object o,String key) throws ReflectiveOperationException {
        Field f=o.getClass().getDeclaredField(key);
        f.setAccessible(true);
        return f.getBoolean(o);
    }

    static boolean relayAvailable(Object s) {
        try {return s!=null && flag(s,"glRelayMode") && !flag(s,"glRelayDisabled");}
        catch(ReflectiveOperationException | RuntimeException e) {return false;}
    }

    static boolean manualEditorOpen() {
        Object s=bound;
        try { return s!=null && current==null && flag(s,"slotEditActive"); }
        catch(ReflectiveOperationException | RuntimeException e) {return false;}
    }

    static String unavailable() {
        Object s=bound;
        if(s==null) return "请先开启浮窗总开关，等待连接完成";
        try {
            if(OverlayGuard.signals==null || OverlayGuard.blocked(s) || !ParkingCapture.cameraFree(s,false))
                return "倒车、原厂影像或窄路辅助占用，或车辆信号不可用";
            if(!relayAvailable(s)) return "视频中转不可用，请使用停车静帧";
            if(flag(s,"slotPShown") || flag(s,"slotSShown") || flag(s,"evtTurnLeft") ||
                    flag(s,"evtTurnRight") || flag(s,"evtWarnLeft") || flag(s,"evtWarnRight"))
                return "打灯或预警正在使用影像，已让出预览";
            if(flag(s,"slotEditActive") && !active(s)) return "请先结束其他窗口编辑";
        } catch(ReflectiveOperationException | RuntimeException e) {
            return "无法确认车辆状态，已停止预览";
        }
        return null;
    }

    static void bind(Object service) {
        LivePreview old=current;
        if(old!=null && Looper.myLooper()==Looper.getMainLooper()) old.stop("连接已结束");
        else if(old!=null) UI.post(()->old.stop("连接已结束"));
        bound=service;
    }

    // Called when the service receives an event. Exit through the editor's
    // normal close path, which immediately re-evaluates both real slots.
    public static void events(Object s) {
        LivePreview p=current;
        if(p==null || p.service!=s) return;
        UI.post(()->{
            if(current!=p) return;
            String why=unavailable();
            if(why!=null) p.stop(why);
        });
    }

    // Opening the camera is asynchronous. A quick cancellation can precede
    // onOpened, leaving the stock no-target path with an unused open device.
    public static void idleOpened(Object s) {
        java.lang.ref.WeakReference<Object> token=cancelledOpen;
        if(token==null || token.get()!=s) return;
        UI.post(()->{
            if(cancelledOpen!=token) return;
            cancelledOpen=null;
            try {
                Method has=s.getClass().getDeclaredMethod("hasAnyPreviewTarget");
                has.setAccessible(true);
                if(active(s) || flag(s,"slotEditActive") || flag(s,"slotPShown") ||
                        flag(s,"slotSShown") || Boolean.TRUE.equals(has.invoke(s))) return;
                Method close=s.getClass().getDeclaredMethod("closeCameraOnly");
                close.setAccessible(true);
                close.invoke(s);
            } catch(ReflectiveOperationException | RuntimeException e) {
                android.util.Log.w("P7Addons","idle camera close",e);
            }
        });
    }

    static void check(Object service) {
        LivePreview p=current;
        if(p==null || service!=p.service) return;
        UI.removeCallbacks(p.lost);
        UI.postDelayed(p.lost,3000);
        String why=unavailable();
        if(why!=null) { p.stop(why); return; }
        try {
            if(p.attached && !flag(service,"slotEditActive")) { p.stop("编辑已结束"); return; }
        } catch(ReflectiveOperationException | RuntimeException e) { p.stop("无法确认预览状态"); return; }
        if(!p.attached) p.connect();
        if(current!=p) return;
        long last=Long.MAX_VALUE;
        for(Feed f:p.feeds) last=Math.min(last,f.last);
        int action=p.recovery.tick(OverlayGuard.now(),p.start,last,p.attached && p.ownsEditor && !p.raw);
        if(action==PreviewRecovery.STOP) p.stop("预览未收到画面，请点实时预览重试");
        else if(action==PreviewRecovery.RETRY) p.recover();
    }

    private Object read(String name) throws ReflectiveOperationException {
        Field f=service.getClass().getDeclaredField(name);
        f.setAccessible(true);
        return f.get(service);
    }
    private void call(String name) throws ReflectiveOperationException {
        Method m=service.getClass().getDeclaredMethod(name);
        m.setAccessible(true);
        m.invoke(service);
    }
    private void recover() {
        try {
            if(current!=this || bound!=service || unavailable()!=null || !flag(service,"slotEditActive")) return;
            for(Feed f:feeds) if(!f.view.isAvailable() || f.view.getSurfaceTexture()!=f.texture) {
                stop("预览窗口已更换，请重新打开"); return;
            }
            call("refreshRelayOutputs");
            if(flag(service,"cameraOpening")) return;
            if(read("cameraDevice")==null) {
                if(!flag(service,"cameraReopenPending")) call("openCamera");
            } else {
                Field sig=service.getClass().getDeclaredField("sessionTargetSig");
                sig.setAccessible(true);
                sig.set(service,"");
                call("createPreviewSession");
            }
        } catch(ReflectiveOperationException | RuntimeException e) {
            android.util.Log.w("P7Addons","preview retry",e);
        }
    }

    public static boolean active(Object s) {
        LivePreview p=current;
        return p!=null && p.service==s && p.attached;
    }
    public static boolean opening(Object s) {
        LivePreview p=current;
        return p!=null && p.service==s && p.opening;
    }
    public static void addOutputs(Object s,ArrayList<Object> outputs) {
        LivePreview p=current;
        if(p==null || p.service!=s || !p.attached) return;
        for(Feed f:p.feeds) outputs.add(f.target);
    }
    static DewarpGles.Lens lens(String key) {
        LivePreview p=current;
        if(p!=null && !p.raw) for(Feed f:p.feeds) if(f.key.equals(key)) return f.lens;
        return null;
    }

    // Use exactly the same cadence, guard and filter as a real slot. Never
    // meter the temporary raw four-camera buffer during an explicit freeze.
    static void meter(Object service,int mode,boolean night,int day,boolean lock) {
        LivePreview p=current;
        if(p==null || p.service!=service || !p.attached || p.raw) return;
        for(Feed f:p.feeds) if(f.last>0) {
            f.light.setDayLevel(day);
            f.light.render(mode,night,lock,true);
        }
    }

    void onStatus(StatusListener listener) { statusListener=listener; }
    PreviewStatus status(int index) { return feeds[index].announced; }

    private final class Feed implements TextureView.SurfaceTextureListener,Runnable {
        final TextureView view;
        final BrightnessController light=new BrightnessController(UI,"P7Edit");
        final String key;
        volatile DewarpGles.Lens lens;
        Object target;
        SurfaceTexture texture;
        final int index;
        long last,displayedAt,stamp;
        PreviewStatus announced=PreviewStatus.CONNECTING;
        ViewProfile profile;
        boolean left,mirror;
        int strength;
        Feed(TextureView view,int index) {
            this.view=view; this.index=index; key="CE_EDIT_"+index+"_"+generation;
        }
        void announce(PreviewStatus next) {
            if(next==announced) return;
            announced=next;
            if(statusListener!=null) statusListener.changed(index,next);
        }
        // A single pending check per feed, even when other slots continue rendering.
        @Override public void run() {
            if(current!=LivePreview.this || !attached || raw || displayedAt==0) return;
            long now=OverlayGuard.now();
            if(PreviewStatus.frame(now,displayedAt)==PreviewStatus.STALLED) announce(PreviewStatus.STALLED);
            else UI.postDelayed(this,displayedAt+PreviewStatus.STALE_MS-now);
        }
        void frame() {
            if(profile==null || view.getWidth()<1 || view.getHeight()<1) return;
            SideView crop=new SideView(profile.forDisplay(strength),left,view.getWidth(),view.getHeight(),row);
            Matrix m=new Matrix();
            m.setValues(crop.matrix(mirror));
            view.setTransform(m);
            lens=new DewarpGles.Lens(left,strength,crop.road,crop.rearFit,row);
        }
        @Override public void onSurfaceTextureAvailable(SurfaceTexture texture,int w,int h) {
            frame();
            connect();
        }
        @Override public void onSurfaceTextureSizeChanged(SurfaceTexture texture,int w,int h) {
            texture.setDefaultBufferSize(SideView.FRAME_W,SideView.FRAME_H);
            frame();
        }
        @Override public boolean onSurfaceTextureDestroyed(SurfaceTexture texture) {
            stop("预览窗口已关闭");
            return true;
        }
        @Override public void onSurfaceTextureUpdated(SurfaceTexture texture) {
            if(current!=LivePreview.this || !attached || texture==null || this.texture!=texture) return;
            // A repeated redraw of the previous camera frame is not recovery.
            long timestamp;
            try { timestamp=texture.getTimestamp(); }
            catch(RuntimeException released) { return; }
            if(timestamp==0 || timestamp==stamp) return;
            stamp=timestamp;
            last=OverlayGuard.now();
            if(raw) {
                if(skip>0 && --skip==0) copy(texture);
                return;
            }
            displayedAt=last;
            if(announced!=PreviewStatus.LIVE) {
                UI.postDelayed(this,PreviewStatus.STALE_MS);
                announce(PreviewStatus.LIVE);
            }
        }
    }

    private final SideRow row;
    LivePreview(Listener listener,TextureView... views) {
        this(SideRow.LOWER,listener,views);
    }
    LivePreview(SideRow row,Listener listener,TextureView... views) {
        this.row=row;
        service=bound;
        this.listener=listener;
        feeds=new Feed[views.length];
        for(int i=0;i<views.length;i++) feeds[i]=new Feed(views[i],i);
    }
    void frame(int i,ViewProfile profile,boolean left,boolean mirror,int strength) {
        Feed feed=feeds[i];
        if(feed.profile!=null && feed.left!=left) feed.light.resetScene();
        feed.profile=profile; feed.left=left; feed.mirror=mirror; feed.strength=strength;
        feed.frame();
    }
    void start() {
        String why=unavailable();
        if(why!=null || service!=bound || current!=null) {
            listener.ended(why!=null?why:"已有预览，请稍后再试");
            return;
        }
        current=this;
        for(Feed f:feeds) {
            f.light.attach(f.view);
            f.view.setSurfaceTextureListener(f);
        }
        // Keep a healthy feed for the editor lifetime. Signal and frame watchdogs still apply.
        UI.postDelayed(lost,3000);
        connect();
    }
    private void connect() {
        if(current!=this || attached) return;
        for(Feed f:feeds) if(!f.view.isAvailable() || f.view.getSurfaceTexture()==null) return;
        String why=unavailable();
        if(why!=null || bound!=service) { stop(why==null?"连接已切换":why); return; }
        try {
            Class<?> target=Class.forName("com.xiaopeng.qa.camera.GlCameraRelay$Target");
            Method of=target.getDeclaredMethod("ofTexture",String.class,SurfaceTexture.class);
            of.setAccessible(true);
            for(Feed f:feeds) {
                f.frame();
                f.texture=f.view.getSurfaceTexture();
                f.texture.setDefaultBufferSize(SideView.FRAME_W,SideView.FRAME_H);
                f.target=of.invoke(null,f.key,f.texture);
                if(f.target==null) throw new IllegalStateException("missing texture");
            }
            Method open=service.getClass().getDeclaredMethod("openSlotEditor",String.class,String.class,boolean.class);
            open.setAccessible(true);
            cancelledOpen=null;
            attached=true;
            ownsEditor=true;
            opening=true;
            call("cancelCameraLinger");
            open.invoke(service,null,feeds[0].left?"LEFT":"RIGHT",true);
            if(!flag(service,"slotEditActive")) stop("原车正在使用影像，未进入预览");
            else if(current==this) call("refreshRelayOutputs");
        } catch(ReflectiveOperationException | RuntimeException e) {
            android.util.Log.w("P7Addons","live edit",e);
            stop("无法开启视频，请使用停车静帧");
        } finally { opening=false; }
    }

    // Only for an explicit freeze. Wait for fresh uncorrected frames so
    // slider changes on the still do not apply the lens mapping twice.
    void freeze(Frozen callback) {
        if(current!=this || feeds.length!=1 || raw
                || PreviewStatus.frame(OverlayGuard.now(),feeds[0].displayedAt)!=PreviewStatus.LIVE) {
            callback.ready(null); return;
        }
        frozen=callback; skip=3; raw=true;
        // Raw four-camera frames must never unblock the display on resume.
        UI.removeCallbacks(feeds[0]);
        feeds[0].displayedAt=0;
        feeds[0].announced=PreviewStatus.CONNECTING;
        UI.postDelayed(copyTimeout,2500);
    }
    private void copy(SurfaceTexture texture) {
        final Surface surface;
        try {surface=new Surface(texture);}
        catch(RuntimeException e){finishCopy(null);return;}
        try {
            Bitmap b=Bitmap.createBitmap(1280,720,Bitmap.Config.ARGB_8888);
            PixelCopy.request(surface,b,result->{
                surface.release();
                finishCopy(result==PixelCopy.SUCCESS?b:null);
            },UI);
        } catch(RuntimeException | OutOfMemoryError e) {
            surface.release();
            finishCopy(null);
        }
    }
    private void finishCopy(Bitmap b) {
        UI.removeCallbacks(copyTimeout);
        Frozen callback=frozen;
        frozen=null; raw=false;
        if(current==this && callback!=null) callback.ready(b);
        else if(b!=null) b.recycle();
    }
    void stop(String reason) {
        if(current!=this) return;
        try {
            if(ownsEditor && flag(service,"cameraOpening")) cancelledOpen=new java.lang.ref.WeakReference<>(service);
        } catch(ReflectiveOperationException | RuntimeException ignored) {}
        current=null; attached=false; raw=false; frozen=null;
        UI.removeCallbacks(lost);
        UI.removeCallbacks(copyTimeout);
        for(Feed f:feeds) {
            UI.removeCallbacks(f);
            f.view.setSurfaceTextureListener(null);
            f.light.destroy();
            if(f.texture!=null) try {
                Object relay=read("glRelay");
                if(relay!=null) {
                    Method detach=relay.getClass().getDeclaredMethod("detachOutput",String.class,SurfaceTexture.class);
                    detach.setAccessible(true);
                    detach.invoke(relay,f.key,f.texture);
                }
            } catch(ReflectiveOperationException | RuntimeException e) {
                android.util.Log.w("P7Addons","preview detach",e);
            }
        }
        if(ownsEditor) {
            try {
                Method close=service.getClass().getDeclaredMethod("closeSlotEditInternal");
                close.setAccessible(true);
                close.invoke(service);
                call("refreshRelayOutputs");
            } catch(ReflectiveOperationException | RuntimeException e) {
                android.util.Log.e("P7Addons","live close",e);
            }
        }
        listener.ended(reason);
    }
}
