package com.p7.addons;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.SurfaceTexture;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.TextureView;
import android.view.View;
import android.graphics.drawable.Drawable;
import android.widget.TextView;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/** Entry points called by the build-time overlay hooks. No new vehicle queries. */
public final class OverlayGuard {
    static final String ADB_ERROR = "ADB 读取异常";
    static final String STRICT = "guard_signal_fresh", FREEZE = "guard_freeze";
    static final String LIMIT = "guard_timeout";
    static final String FAST = "prompt_frames";
    static final FrameTiming timing = new FrameTiming();
    private static volatile boolean fast = true;
    private static volatile long narrowAt;
    private static volatile long queuedAt;
    private static volatile long lampPollAt;
    private static volatile long lampPollCost;

    public static void pollStart() {
        DisplayPolicy p=signals;
        if (p!=null) p.startLamps();
        lampPollAt=now();
    }
    public static void pollDone(String reply) {
        lampPollCost=now()-lampPollAt;
        DisplayPolicy p=signals;
        if (p!=null) {
            long t=now();
            p.lampReply(reply,t);
            if(p.lampGear==3 && DisplayPolicy.fresh(p.lampGearAt,t)) requestRImmediateHide();
        }
    }
    public static void pollFinish() {
        DisplayPolicy p=signals;
        if (p!=null) p.lampPoll.finish();
    }
    public static void vehicleStart() {
        DisplayPolicy p=signals;
        if (p!=null) p.vehicleStart(now());
    }
    public static void vehicleReply(String reply) {
        DisplayPolicy p=signals;
        if (p!=null) p.vehicleReply(reply,now());
    }
    public static void vehicleFinish() {
        DisplayPolicy p=signals;
        if (p!=null) p.vehicleFinish(now());
    }
    private static volatile boolean persistent;
    private static int warningMask;
    private static java.lang.ref.WeakReference<View> mainHost,otherHost;
    public static boolean persistentViews() { return persistent; }
    static boolean warningActive(boolean left) { return (warningMask & (left?1:2))!=0; }
    private static void setWarnings(int mask) {
        if(mask==warningMask) return;
        warningMask=mask;
        if(mainHost!=null) TurnArrow.refresh(mainHost.get());
        if(otherHost!=null) TurnArrow.refresh(otherHost.get());
    }

    public static int mergePassenger(Context service,boolean left,boolean right) {
        DisplayPolicy p=signals;
        int original=(left?1:0)|(right?2:0);
        if (p==null || serviceRef!=service) return original;
        SharedPreferences prefs=service.getSharedPreferences("cameraassist", Context.MODE_PRIVATE);
        long t=now();
        int raw=0;
        try {
            raw=(field(service,"rawBsdLeft").getBoolean(service)?1:0)
                    |(field(service,"rawBsdRight").getBoolean(service)?2:0);
        } catch(ReflectiveOperationException | RuntimeException ignored) {}
        boolean keep=prefs.getBoolean(DisplayPolicy.BlindWindows.KEEP,false);
        if(persistent!=keep) {
            persistent=keep;
            hiddenSide=hiddenType=null;
        }
        boolean blocked=!check(service).isEmpty();
        setWarnings(blocked?0:raw);
        int windows=p.blind.update(raw&original,prefs.getBoolean("bsd_auto_overlay",false),keep,blocked,t);
        int requested=p.mergePassenger(left,right,prefs.getBoolean(PassengerSeatPopup.KEY,false),t);
        // Synthetic visibility must never enter the raw warning, red edge or sound channels.
        return requested | windows;
    }

    private static boolean exitPersistent() {
        if(!persistent || !(serviceRef instanceof Context)) return false;
        ((Context)serviceRef).getSharedPreferences("cameraassist",0).edit()
                .putBoolean(DisplayPolicy.BlindWindows.KEEP,false).apply();
        persistent=false;
        hiddenSide=hiddenType=null;
        return true;
    }
    // Return the mode before the close, so the service only suppresses ordinary turns.
    public static boolean dismissPassenger() {
        boolean wasPersistent=exitPersistent();
        cancelPassengerPopup();
        return wasPersistent;
    }
    static void cancelPassengerPopup() {
        DisplayPolicy p=signals;
        if (p!=null) p.dismissPassenger();
    }
    static String passengerStatus() {
        DisplayPolicy p=signals;
        return p==null ? "未连接" : p.passengerStatus(now());
    }
    public static long vehicleDelay(long normal) {
        DisplayPolicy p=signals;
        return p==null?normal:p.vehicleDelay(normal,now());
    }
    public static long lampDelay(long normal) {
        DisplayPolicy p=signals;
        return p==null?normal:p.lampDelay(interval(normal),now());
    }
    public static boolean reconnect(String command) {
        DisplayPolicy p=signals;
        return p!=null && command!=null && command.startsWith("dumpsys car_service | grep -E 'lastEvent:")
                && p.reconnect(now());
    }
    public static boolean confirmOff(long elapsed) {
        DisplayPolicy p=signals;
        return p==null ? elapsed>=1200 : p.confirmOff(elapsed);
    }
    public static long interval(long original) {
        // Keep the baseline cadence under load, during signal loss and on reversal.
        DisplayPolicy p=signals;
        long t=now();
        if (!fast || p==null || !p.reason(t,true).isEmpty()
                || !DisplayPolicy.fresh(p.leftAt,t) || !DisplayPolicy.fresh(p.rightAt,t)) return original;
        return lampPollCost>=0 && lampPollCost<100 ? Math.min(220,original) : original;
    }
    public static void signal(String side,boolean on) {
        long t=now();
        DisplayPolicy p=signals;
        if (p!=null) p.turnEvent(side,on,t);
        timing.signal(side,on,t);
    }
    public static int invalidTurns() {
        DisplayPolicy p=signals;
        return p==null ? 0 : p.invalidTurns();
    }
    public static void dequeue(String side) {
        timing.dequeue(side,now());
    }
    public static void opening() { timing.opening(now()); }
    public static void opened() {
        long t=now();
        timing.opened(t);
        queuedAt=t;
    }
    public static long sessionDelay() {
        long t=now(), at=queuedAt;
        queuedAt=0;
        return fast && at>0 && t-at<100 && timing.active(t) ? 24L : 60L;
    }
    public static boolean reuseNarrow() {
        long t=now();
        DisplayPolicy p=signals;
        return fast && p!=null && narrowAt>0 && t-narrowAt<=80 && p.reason(t,true).isEmpty();
    }
    private static void prepareLabel(View host) {
        TextView label=host.findViewById(0x7f030039);
        if (label==null) return;
        if (!(label.getBackground() instanceof TurnArrow)) TurnArrow.bind(label,null,null);
        host.addOnLayoutChangeListener((v,l,t,r,b,ol,ot,or,ob)->TurnArrow.position(v,label));
    }

    // Only the underlying panel is dimmed. Camera, warning, close button and
    // watchdog are on separate layers and never wait for this timeout.
    private static final Panel primaryPanel=new Panel(), secondaryPanel=new Panel();
    private static final class Panel implements Runnable {
        private View view;
        private Drawable background;
        private int alpha;

        void prepare(View host) {
            run();
            if (host==null || host.getBackground()==null ||
                    !host.getContext().getSharedPreferences("cameraassist",0)
                            .getBoolean(BranchFisheyeHook.KEY_FISHEYE_SIDE,false)) return;
            view=host;
            background=host.getBackground().mutate();
            alpha=background.getAlpha();
            background.setAlpha(alpha/8);
            if (!host.postDelayed(this,150)) run();
        }

        public void run() {
            if (view==null) return;
            view.removeCallbacks(this);
            if (view.getBackground()==background) background.setAlpha(alpha);
            background=null;
            view=null;
        }
    }
    private static String hiddenSide,hiddenType;
    public static boolean skipSecondary(String side,String type) {
        if(side!=null && side.equals(hiddenSide) && type!=null && type.equals(hiddenType)) return true;
        hiddenSide=hiddenType=null;
        return false;
    }
    private static void corner(View v,boolean done) {
        if(v==null || !(v.getLayoutParams() instanceof android.widget.FrameLayout.LayoutParams)) return;
        android.widget.FrameLayout.LayoutParams lp=(android.widget.FrameLayout.LayoutParams)v.getLayoutParams();
        lp.gravity=android.view.Gravity.BOTTOM|(done?android.view.Gravity.RIGHT:android.view.Gravity.LEFT);
        lp.setMarginStart(20);
        lp.setMarginEnd(20);
        lp.setMargins(20,0,20,20);
        lp.width=done?116:68;
        lp.height=68;
        v.setLayoutParams(lp);
        v.setPadding(0,0,0,0);
        android.graphics.drawable.GradientDrawable bg=new android.graphics.drawable.GradientDrawable();
        bg.setColor(0xb315161a);
        bg.setCornerRadius(done?18:34);
        bg.setStroke(1,0x66ffffff);
        v.setBackground(bg);
        if(v instanceof TextView) {
            TextView t=(TextView)v;
            t.setGravity(android.view.Gravity.CENTER);
            t.setText(done?"完成":"×");
            t.setTextColor(0xffffffff);
            t.setTextSize(android.util.TypedValue.COMPLEX_UNIT_PX,done?26:44);
        }
        v.setContentDescription(done?"完成并保存":"关闭影像");
        v.bringToFront();
    }
    public static void editorDone(View view) { corner(view,true); }
    public static void primaryAdded(View host) {
        mainHost=new java.lang.ref.WeakReference<>(host);
        OverlayCorners.applyWindow(host);
        prepareLabel(host);
        primaryPanel.prepare(host);
        corner(host.findViewById(0x7f030037),false);
        TurnArrow.refresh(host);
    }
    public static void secondaryAdded(Object service,View host) {
        otherHost=new java.lang.ref.WeakReference<>(host);
        OverlayCorners.applyWindow(host);
        prepareLabel(host);
        secondaryPanel.prepare(host);
        View close=host.findViewById(0x7f030037);
        if(close==null) return;
        corner(close,false);
        TurnArrow.refresh(host);
        close.setVisibility(View.VISIBLE);
        close.setContentDescription("关闭副窗");
        close.setOnClickListener(v->{
            try {
                if(persistent) {
                    // Both X buttons must retire the pair before the next lamp callback.
                    invoke(service,"closeOverlayFromButton");
                    return;
                }
                hiddenSide=(String)field(service,"slotSSide").get(service);
                hiddenType=(String)field(service,"slotSType").get(service);
                invoke(service,"evaluateSlots","secondary_close");
            } catch(ReflectiveOperationException | RuntimeException error) {
                hiddenSide=hiddenType=null;
                Log.w("P7Addons","secondary close",error);
            }
        });
    }
    public static void primaryFrame() { primaryPanel.run(); timing.frame("P",now()); }
    public static void secondaryFrame() { secondaryPanel.run(); timing.frame("S",now()); }
    static String timeReport() {
        return "最近灯光查询 "+(lampPollAt==0?"—":lampPollCost+" ms")+"    等待间隔 "+interval(300)+" ms\n"
                +timing.report();
    }
    static volatile DisplayPolicy signals;
    private static volatile Object serviceRef;
    private static volatile boolean carryReverse;
    static volatile long inputAt, inputTimestamp, primaryAt, secondaryAt;
    private static volatile boolean strict = true;
    private static volatile String reason = "";
    private static volatile boolean needReview;
    private static volatile String lastModeBlock;
    private static int lampMask;
    private static boolean reportedError;
    static long now() { return SystemClock.elapsedRealtime(); }

    public static void begin(Object service) {
        end();
        serviceRef=service;
        ProfileStore.initialize((Context)service);
        LivePreview.bind(service);
        BranchBrightnessHook.prepare((Context)service);
        DisplayPolicy policy=new DisplayPolicy(now());
        if (carryReverse) policy.resumeReverse(now());
        signals=policy;
        fast = ((Context)service).getSharedPreferences("cameraassist",0).getBoolean(FAST,true);
        strict = ((Context)service).getSharedPreferences("cameraassist",0).getBoolean(STRICT,true);
    }

    public static void end() {
        mainHost=otherHost=null;
        warningMask=0;
        persistent=false;
        hiddenSide=hiddenType=null;
        LivePreview.bind(null);
        primaryPanel.run();
        secondaryPanel.run();
        WarningBars.clear();
        BranchBrightnessHook.reset();
        DewarpGles.resetSlots();
        if (signals!=null) carryReverse=signals.reversePending();
        signals = null;
        serviceRef = null;
        reason = "";
        lastModeBlock = null;
        needReview = false;
        lampMask = 0;
        inputAt = inputTimestamp = primaryAt = secondaryAt = 0;
        narrowAt=queuedAt=lampPollAt=lampPollCost=0;
        timing.signal(null,false,now());
        FrameWatch.stop();
    }

    public static void gear(int value) {
        DisplayPolicy p=signals;
        if (p!=null) {
            p.gearSample(value,false,now());
            if (value==3) requestRImmediateHide();
        }
    }
    public static void left(boolean on) { DisplayPolicy p=signals; if (p!=null) p.lamp(true,on,now()); }
    public static void right(boolean on) { DisplayPolicy p=signals; if (p!=null) p.lamp(false,on,now()); }
    public static void factory(boolean on, boolean parsed) {
        DisplayPolicy p=signals;
        if (p!=null) p.focusSample(on,parsed,now());
    }
    public static boolean allowTurn(String side) {
        DisplayPolicy p=signals;
        boolean left="LEFT".equals(side);
        return p==null || ((p.invalidTurns() & (left?1:2))==0
                && (!strict || DisplayPolicy.fresh(left?p.leftAt:p.rightAt,now())));
    }
    public static java.util.regex.Pattern gearPattern() { return DisplayPolicy.STOCK_GEAR; }
    public static java.util.regex.Pattern signalPattern() { return DisplayPolicy.CURRENT_SIGNAL; }
    public static boolean windows(String dump) {
        DisplayPolicy p=signals;
        if (p==null) return false;
        long t=now();
        boolean narrow=p.windows(dump,t);
        narrowAt=t;
        return narrow;
    }

    public static void input(SurfaceTexture texture) {
        try {
            long stamp=texture.getTimestamp();
            if (stamp != inputTimestamp) { inputTimestamp=stamp; inputAt=now(); timing.input(inputAt); }
        } catch (RuntimeException ignored) { }
    }
    public static void output(String slot,boolean success) {
        if (!success) return;
        timing.swap(slot,now());
        if ("P".equals(slot)) primaryAt=now();
        if ("S".equals(slot)) secondaryAt=now();
    }

    private static Field field(Object service, String name) throws ReflectiveOperationException {
        Field f=service.getClass().getDeclaredField(name);
        f.setAccessible(true);
        return f;
    }

    private static String check(Object service) {
        DisplayPolicy p=signals;
        if (p==null) return DisplayPolicy.WAIT;
        String why=p.reason(now(),strict);
        if (!why.isEmpty()) return why;
        try {
            if (field(service,"factoryCameraActive").getBoolean(service)) return DisplayPolicy.FACTORY;
            if (field(service,"narrowActive").getBoolean(service)) return DisplayPolicy.NARROW;
            if (field(service,"rExitSuppressUntilMs").getLong(service)>System.currentTimeMillis())
                return DisplayPolicy.HOLD;
        } catch (ReflectiveOperationException | RuntimeException e) { return DisplayPolicy.WAIT; }
        return "";
    }

    public static boolean blocked(Object service) {
        return blocked(service,false);
    }

    private static boolean blocked(Object service, boolean writingMode) {
        String why=check(service);
        if (!why.isEmpty()) {
            if (writingMode) lastModeBlock=why;
            reason=why;
            needReview=true;
            return true;
        }
        return false;
    }

    // Last check at the shared AVM setter, after the potentially slow
    // narrow-window query and parameter conversion.
    public static boolean blockModeWrite(Object service) {
        return blocked(service,true);
    }

    private static void invoke(Object service, String method, String... args) throws ReflectiveOperationException {
        Method m=service.getClass().getDeclaredMethod(method,
                args.length==0 ? new Class<?>[0] : new Class<?>[]{String.class});
        m.setAccessible(true);
        m.invoke(service,(Object[]) args);
    }

    private static void hideNow(Object service) throws ReflectiveOperationException {
        if (field(service,"slotPShown").getBoolean(service)
                || field(service,"slotSShown").getBoolean(service)) invoke(service,"hideAllSlots");
        if (field(service,"cameraDevice").get(service)!=null) invoke(service,"closeCameraOnly");
        FrameWatch.stop();
    }

    // R arrives on the signal worker thread. Do not wait for the 500 ms
    // brightness tick to remove an already visible turn overlay.
    private static void requestRImmediateHide() {
        final Object service=serviceRef;
        if (service==null) return;
        try {
            new Handler(Looper.getMainLooper()).post(new Runnable() {
                @Override public void run() {
                    if(signals==null || serviceRef!=service) return;
                    try {
                        if(!DisplayPolicy.R.equals(check(service))) return;
                        hideNow(service);
                    } catch (ReflectiveOperationException | RuntimeException ignored) { }
                }
            });
        } catch (RuntimeException ignored) { }
    }

    static void tick(Object service, SharedPreferences prefs, TextureView primary, TextureView secondary) {
        LivePreview.check(service);
        strict=prefs.getBoolean(STRICT,true);
        fast=prefs.getBoolean(FAST,true);
        if (signals==null) return;
        try {
            reason=check(service);
            if (!reason.isEmpty()) {
                needReview=true;
                hideNow(service);
                return;
            }
            DisplayPolicy p=signals;
            long t=now();
            int fresh=(DisplayPolicy.fresh(p.leftAt,t)?1:0) | (DisplayPolicy.fresh(p.rightAt,t)?2:0);
            if (strict && fresh!=lampMask) needReview=true;
            lampMask=fresh;
            if (needReview) {
                needReview=false;
                if (!field(service,"slotPShown").getBoolean(service)
                        && !field(service,"slotSShown").getBoolean(service)) invoke(service,"resetAvmSendMemo");
                invoke(service,"evaluateSlots","重新核对当前需求");
            }
            FrameWatch.update(prefs,primary,secondary,field(service,"glRelayMode").getBoolean(service));
        } catch (ReflectiveOperationException | RuntimeException e) {
            if (!reportedError) Log.w("P7Addons","overlay state unavailable",e);
            reportedError=true;
        }
    }

    static String status() {
        DisplayPolicy p=signals;
        if (p==null) return "已启动";
        long t=now();
        if (p.lampPoll.failed() || p.vehiclePoll.failed()) return ADB_ERROR;
        String state=p.reason(t,true);
        if (!state.isEmpty()) return state;
        if (!reason.isEmpty()) return reason;
        boolean left=DisplayPolicy.fresh(p.leftAt,t), right=DisplayPolicy.fresh(p.rightAt,t);
        if(!left || !right) {
            if(t-p.start<=DisplayPolicy.FRESH_MS) return "等待灯光";
            if(left || right) return left?"右灯待确认":"左灯待确认";
            return p.awaitingFirstLamps(t) ? "灯光待确认" : "灯光异常";
        }
        return "信号正常";
    }

    static boolean canCapture() {
        DisplayPolicy p=signals;
        return p!=null && p.canCapture(now());
    }

    static String age(long at) { return at==0 ? "—" : Math.max(0, now()-at)+" ms"; }
    static String report() {
        DisplayPolicy p=signals;
        if (p==null) return "监听未启动";
        String channel = p.lampPoll.failed() ? (p.vehiclePoll.failed() ? "灯光和车辆" : "灯光")
                : p.vehiclePoll.failed() ? "车辆" : "";
        String warning = channel.isEmpty() ? "" : channel+"查询已连续失败至少 3 次，请检查 ADB 地址、端口和授权。\n";
        long t=now();
        return warning+status()+"\n"+p.vehicleReport(t)+"\n"+p.sampleReport(t)
                +"\n左灯 "+age(p.leftAt)+"    右灯 "+age(p.rightAt)
                +(p.awaitingFirstLamps(now())?"    查询有挡位，未返回左右灯记录":"")
                +"\n全景模式写入前拦截 · 本次连接最近原因  "+(lastModeBlock==null?"—":lastModeBlock)
                +"\n相机输入 "+age(inputAt)+"    GL 主 / 副 "+age(primaryAt)+" / "+age(secondaryAt)
                +"\n窗口主 / 副 "+FrameWatch.report()
                +"\n方向缺失时保留取景   主窗 / 副窗  "+DewarpGles.holds();
    }
}
