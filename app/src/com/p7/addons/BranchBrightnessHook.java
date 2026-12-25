package com.p7.addons;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;
import android.view.TextureView;

import java.lang.reflect.Field;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * Hooks the extracted 820A "画面提亮" controller into P7_ViewAssist branch 5.5's
 * CameraOverlayService without adding any fields/methods to the branch class.
 *
 * The branch's mainTick (CameraOverlayService$7.run) calls tick() every 500ms.
 * The helper reflects the two private TextureView fields:
 *   - textureView          (primary slot P)
 *   - bsdRightTextureView  (secondary slot S)
 * and gives each its own metering history when automatic metering is used.
 *
 * Preference key: "bright" in "cameraassist" (1 = smart/on, 0 = off).
 */
public final class BranchBrightnessHook {

    private static final String TAG = "P7Addons";
    private static final String PREFS_NAME = "cameraassist";
    private static final String KEY_BRIGHT = "bright";
    private static final int BRIGHT_DEFAULT = 1;

    // The service and the settings page both run on the main thread. Retain
    // only numbers from the last valid frame of each side, never camera data.
    private static final String[] meters = new String[2];
    private static final long[] measuredAt = new long[2];
    private static String lightingReport;
    private static NightMode.Watcher watcher;

    static void reset() {
        if (watcher!=null) {
            watcher.close();
            watcher=null;
        }
        DewarpGles.night(false,false);
        clearReadings();
    }

    private static void clearReadings() {
        lightingReport=null;
        for(int i=0;i<2;i++) { meters[i]=null; measuredAt[i]=0; }
    }

    private static void remember(BrightnessController controller, String side) {
        int i = "LEFT".equals(side) ? 0 : "RIGHT".equals(side) ? 1 : -1;
        if (i < 0 || controller.sampleTime() <= measuredAt[i]) return;
        meters[i] = controller.recentMeter();
        measuredAt[i] = controller.sampleTime();
    }

    private static String lastReading(int i) {
        if (meters[i] == null) return "暂无有效采样";
        long seconds = (android.os.SystemClock.elapsedRealtime() - measuredAt[i]) / 1000;
        return meters[i] + "（" + seconds + " 秒前）";
    }

    static String report(SharedPreferences prefs) {
        if (prefs.getInt(KEY_BRIGHT, BRIGHT_DEFAULT) <= 0) return "画质增强已关闭";
        if (watcher==null) return "画质增强已开启 · 等待影像服务";
        if (!prefs.getBoolean(AdaptiveTone.LEGACY,false) && AdaptiveGles.failed()) return AdaptiveGles.status();
        if (lightingReport!=null) return lightingReport;
        return "自动提亮 · 最近测光（0–255）\n左侧  " + lastReading(0)
                + "\n右侧  " + lastReading(1);
    }

    private static final Map<Object, State> STATES =
            new WeakHashMap<Object, State>();

    private static final class State {
        final BrightnessController primary = new BrightnessController();
        final BrightnessController secondary = new BrightnessController();
        Field pField;
        Field sField;
        TextureView p;
        TextureView s;
        String primarySide, secondarySide;
        boolean night;
        boolean fieldErrorLogged;
        boolean errorLogged;
    }

    private BranchBrightnessHook() {
    }

    // Prepare the GL path before the first draw, even if openCamera has
    // not selected a relay yet. A direct camera never runs this shader.
    static void prepare(Context context) {
        try {
            SharedPreferences prefs=context.getSharedPreferences(PREFS_NAME,Context.MODE_PRIVATE);
            int mode=prefs.getInt(KEY_BRIGHT,BRIGHT_DEFAULT);
            boolean lock=prefs.getBoolean(BrightnessAlgorithm.NIGHT_LOCK,true);
            State state=stateFor(context);
            state.night=NightMode.isNight(context);
            DewarpGles.configureLight(NightTone.enabled(mode,state.night,lock),ParkingCapture.isRaw(),
                    preferred(prefs,mode),state.night);
            if (watcher!=null) watcher.close();
            watcher=new NightMode.Watcher(context, () -> {
                // Do not perform a second vehicle poll or touch camera ownership.
                try {
                    boolean night=NightMode.isNight(context);
                    if (night!=state.night) applyLighting(context,state,prefs,night);
                } catch (RuntimeException e) {
                    Log.w(TAG,"Lighting change deferred to next tick",e);
                }
            });
        } catch (RuntimeException failure) {
            Log.w(TAG,"Night filter initialization deferred",failure);
        }
    }


    private static State stateFor(Object service) {
        synchronized (STATES) {
            State state=STATES.get(service);
            if(state==null) STATES.put(service,state=new State());
            return state;
        }
    }

    /** Called from CameraOverlayService$7.run() on the main thread. */
    public static void tick(Object service) {
        if (!(service instanceof Context)) {
            return;
        }
        Context context = (Context) service;
        State state=stateFor(service);
        try {
            TextureView primary = readTexture(service, state, true);
            TextureView secondary = readTexture(service, state, false);

            if (primary != state.p) {
                if (state.p != null) {
                    state.primary.detach(state.p);
                }
                if (primary != null) {
                    state.primary.attach(primary);
                }
                state.p = primary;
            }
            if (secondary != state.s) {
                if (state.s != null) {
                    state.secondary.detach(state.s);
                }
                if (secondary != null) {
                    state.secondary.attach(secondary);
                }
                state.s = secondary;
            }

            SharedPreferences prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            OverlayGuard.tick(service, prefs, primary, secondary);
            BranchFisheyeHook.refresh(service);
            BranchFisheyeHook.refreshDewarp(service);
            ParkingCapture.onTick(service, primary, secondary, prefs);
            applyLighting(context,state,prefs,NightMode.isNight(context));
            state.errorLogged = false;
        } catch (Throwable t) {
            if (!state.errorLogged) {
                state.errorLogged = true;
                Log.w(TAG, "brightness hook tick failed", t);
            }
        }
    }

    static int preferred(SharedPreferences prefs,int mode) {
        return AdaptiveTone.selected(mode,prefs.getBoolean(AdaptiveTone.LEGACY,false) || AdaptiveGles.failed(),
                prefs.getInt(AdaptiveTone.LEVEL,2));
    }

    private static void applyLighting(Context service, State state, SharedPreferences prefs, boolean night) {
        if (night!=state.night) {
            clearReadings();
            TurnArrow.updateTheme(state.p,night);
            TurnArrow.updateTheme(state.s,night);
        }
        state.night=night;
        TextureView primary=state.p, secondary=state.s;
        int mode = prefs.getInt(KEY_BRIGHT, BRIGHT_DEFAULT);
        int daylight = prefs.getInt(BrightnessAlgorithm.DAY_LEVEL,2);
        boolean lock=prefs.getBoolean(BrightnessAlgorithm.NIGHT_LOCK,true);
        boolean fixed=NightTone.enabled(mode,night,lock);
        boolean relay=LivePreview.relayAvailable(service);
        int quality=preferred(prefs,mode);
        DewarpGles.configureLight(fixed,ParkingCapture.isRaw(),quality,night);
        // The relay flag can still be false before camera startup. Keep the
        // GL preference primed but retain the legacy path for direct video.
        if (quality>0 && relay) mode=0;
        if (ParkingCapture.isRaw()) lightingReport="停车采集 · 原始画面";
        else if(quality>0 && relay) lightingReport="GPU 智能增强 · "+AdaptiveTone.label(quality)+" · "+AdaptiveGles.status();
        else if(quality>0) lightingReport="视频中转未启用 · 直连使用兼容模式 · "+AdaptiveGles.status();
        else if (fixed) lightingReport=relay ? "夜间亮度锁定 · 高光压制与细节增强"
                : "夜间亮度锁定 · 固定提亮（视频中转不可用）";
        else lightingReport=null;
        // The editor always uses the relay. During raw captures bypass
        // TextureView paint as well as the shader, including on direct video.
        LivePreview.meter(service,quality>0?0:mode,night,daylight,lock);
        if(ParkingCapture.isRaw()) mode=0;
        String p = primary == null ? null : BranchFisheyeHook.sideForMeter(service, "P");
        String s = secondary == null ? null : BranchFisheyeHook.sideForMeter(service, "S");
        if (primary != null) {
            if (p != null && !p.equals(state.primarySide)) state.primary.resetScene();
            state.primary.setDayLevel(daylight);
            state.primary.render(mode,night,lock,relay);
            remember(state.primary, p);
        }
        if (secondary != null) {
            if (s != null && !s.equals(state.secondarySide)) state.secondary.resetScene();
            state.secondary.setDayLevel(daylight);
            state.secondary.render(mode,night,lock,relay);
            remember(state.secondary, s);
        }
        state.primarySide = p;
        state.secondarySide = s;
    }

    private static TextureView readTexture(Object service, State state, boolean primary) {
        try {
            Field field = primary ? state.pField : state.sField;
            if (field == null) {
                field = service.getClass().getDeclaredField(
                        primary ? "textureView" : "bsdRightTextureView");
                field.setAccessible(true);
                if (primary) {
                    state.pField = field;
                } else {
                    state.sField = field;
                }
            }
            Object value = field.get(service);
            return value instanceof TextureView ? (TextureView) value : null;
        } catch (Throwable t) {
            if (!state.fieldErrorLogged) {
                state.fieldErrorLogged = true;
                Log.w(TAG, "brightness hook field lookup failed", t);
            }
            return null;
        }
    }
}
