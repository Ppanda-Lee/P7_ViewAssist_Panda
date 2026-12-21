package com.p7.addons;

import android.graphics.Bitmap;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.TextureView;

import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;

/**
 * Android-side port of the 820A "画面提亮" feature.
 *
 * <p>The 820A app applied a ColorMatrix via {@code TextureView.setLayerPaint()}
 * and sampled a 120x68 bitmap of the current TextureView. This class does the
 * same thing, but supports multiple camera TextureViews so it can be used with
 * the two slots in P7_ViewAssist branch 5.5.
 *
 * <p>Usage (main thread):
 * <pre>
 *   BrightnessController brightness = new BrightnessController(mainHandler, "MyApp");
 *   brightness.attach(slotPTextureView);
 *   brightness.attach(slotSTextureView);
 *   brightness.setMode(BrightnessAlgorithm.MODE_SMART); // from prefs
 *   brightness.setNightMode(isNightUi());
 *   // from SurfaceTextureListener.onSurfaceTextureUpdated(...)
 *   brightness.onFrameUpdated();
 *   // from the service's 20~40ms main-loop tick (optional, matches the
 *   // original's first-three-samples logic)
 *   brightness.onServiceTick();
 * </pre>
 *
 * <p>Sampling automatically skips when no attached TextureView is shown and
 * available, and resets its sample counters when the overlay hides. No other
 * code needs to be notified on show/hide. Brightness is display-only; frames
 * recorded/sent to the instrument cluster or mirror output need a separate
 * shader-side implementation (the branch's GlCameraRelay shader is a passthrough).
 */
public final class BrightnessController {

    private static final int SAMPLE_W = 120;
    private static final int SAMPLE_H = 68;
    // The service hook ticks every 500 ms. A slightly shorter interval keeps
    // timing jitter from skipping every second tick and lets bright scenes
    // settle in well under a second.
    private static final long SAMPLE_INTERVAL_MS = 450L;
    private static final long GLARE_HOLD_MS = 2500L;
    private final int[] pixels = new int[SAMPLE_W * SAMPLE_H];
    private final int[] histogram = new int[256];
    private Bitmap thumbnail;
    private int lastP99;
    private int dayLevel = 2;

    void setDayLevel(int value) {
        int level = BrightnessAlgorithm.dayLevel(value);
        if (dayLevel == level) return;
        dayLevel = level;
        if (!nightMode && mode > 0 && briLuma >= 0) applyCached();
    }
    private long sampleAt;

    String recentMeter() {
        if (sampleAt == 0) return null;
        // Representative neutral pixel, from the requested curve, not a screen capture.
        int out = Math.round(1.1f * (briLuma * tgtGain + tgtLift) - 12.8f);
        return (nightMode ? "夜间" : "白天") + "  均值 " + briMean + "  暗部估算 " + briLuma
                + " → " + Math.max(0, Math.min(255, out));
    }

    long sampleTime() { return sampleAt; }
    private static final int INITIAL_SAMPLES = 3;
    // A short, intentionally conservative matrix while a freshly opened camera
    // settles.  The stream's AE can be brighter for a few frames, and sampling
    // an empty/black first frame used to select the strong night curve.
    private static final long STARTUP_GUARD_MS = 700L;
    private static final float STARTUP_GUARD_GAIN = 0.78f;
    private static final float STARTUP_GUARD_LIFT = 8.0f;
    private static final int MIN_VALID_MEAN = 3;
    private static final int MIN_VALID_P25 = 1;

    private final Handler ui;
    private final String tag;
    private final List<TextureView> targets = new CopyOnWriteArrayList<>();

    private int mode = BrightnessAlgorithm.MODE_SMART;
    private boolean nightMode = false;

    private int briLuma = -1;
    private int briMean = -1;
    private int lastDarkPercent = 0;
    private int briAppliedLv = -1;

    private float curGain = 1.0f;
    private float curLift = 0.0f;
    private float tgtGain = 1.0f;
    private float tgtLift = 0.0f;
    private boolean briFading = false;

    private long lastSampleAtUptime = 0L;
    private int initialSamples = 0;
    private boolean targetWasVisible = false;

    private int glareLv = 0;
    private final BrightnessAlgorithm.NightMeter nightMeter = new BrightnessAlgorithm.NightMeter();
    void setNightLock(boolean enabled) { nightMeter.setLocked(enabled); }
    private long glareUntil = 0L;
    private long guardUntilUptime = 0L;

    // Locked night frames have already been toned by the GL relay. Keep
    // the TextureView paint and the 700 ms startup guard out of that path.
    // Direct-camera fallback has no shader, so use one mild fixed matrix.
    private boolean directNight;
    void render(int setting,boolean night,boolean lock,boolean relay) {
        boolean fixed=NightTone.enabled(setting,night,lock);
        boolean direct=fixed && !relay;
        if(directNight!=direct) {
            directNight=direct;
            removeLayerPaints();
            briAppliedLv=0;
        }
        if(fixed) {
            setMode(BrightnessAlgorithm.MODE_OFF);
            if(directNight && !targets.isEmpty() && briAppliedLv!=1) {
                // Direct camera has only a linear matrix. Keep grey near
                // neutral and retain a small shadow lift without a white veil.
                curGain=.85f;
                curLift=21f;
                applyMatrix(curGain,curLift);
                briAppliedLv=1;
            }
            return;
        }
        setNightLock(lock);
        setNightMode(night);
        setMode(setting);
        onFrameUpdated();
    }

    private final Runnable fadeStep = new Runnable() {
        @Override
        public void run() {
            if (targets.isEmpty()) {
                curGain = tgtGain;
                curLift = tgtLift;
                applyMatrix(curGain, curLift);
                briFading = false;
                return;
            }
            float dg = tgtGain - curGain;
            float dl = tgtLift - curLift;
            if (Math.abs(dg) >= 0.01f || Math.abs(dl) >= 0.6f) {
                curGain += dg * 0.28f;
                curLift += dl * 0.28f;
                applyMatrix(curGain, curLift);
                ui.postDelayed(this, 45L);
                return;
            }
            curGain = tgtGain;
            curLift = tgtLift;
            applyMatrix(curGain, curLift);
            briFading = false;
        }
    };

    /** Uses a main-looper Handler and the default log tag. */
    public BrightnessController() {
        this(new Handler(Looper.getMainLooper()), "P7Addons");
    }

    public BrightnessController(Handler mainHandler, String logTag) {
        this.ui = mainHandler != null ? mainHandler : new Handler(Looper.getMainLooper());
        this.tag = logTag != null ? logTag : "P7Addons";
        // Keep daylight unfiltered until the first usable sample.
        invalidateSample();
    }

    /**
     * Attach a camera TextureView. Attach the primary slot first so it is used
     * for sampling while visible; the controller fails over to another attached
     * visible view when the primary is hidden.
     */
    public void attach(TextureView view) {
        if (view == null || targets.contains(view)) {
            return;
        }
        if (targets.isEmpty()) invalidateSample();
        targets.add(view);
        if (mode <= BrightnessAlgorithm.MODE_OFF) {
            view.setLayerPaint(null);
        } else if (briAppliedLv == 1) {
            applyMatrixToView(view, curGain, curLift);
        }
    }

    public void detach(TextureView view) {
        if (view == null || !targets.remove(view)) {
            return;
        }
        if (targets.isEmpty()) {
            ui.removeCallbacks(fadeStep);
            targetWasVisible = false;
            thumbnail = null;
        }
        try {
            view.setLayerPaint(null);
        } catch (Throwable ignored) {
        }
    }

    /** 0 = off, 1 = smart. Caller reads/persists the preference. */
    public void setMode(int newMode) {
        newMode = newMode <= 0 ? BrightnessAlgorithm.MODE_OFF : BrightnessAlgorithm.MODE_SMART;
        if (newMode == mode) {
            return;
        }
        mode = newMode;
        if (mode == BrightnessAlgorithm.MODE_OFF) {
            invalidateSample();
            Log.i(tag, "画面提亮：关");
            return;
        }
        // Do not paint the previous scene's gain when the feature is enabled
        // in bright sunlight; the startup guard protects the new scene until
        // a fresh sample is available.
        invalidateSample();
        Log.i(tag, "画面提亮：开（等待新采样）");
    }

    public void setNightMode(boolean night) {
        if (nightMode == night) {
            return;
        }
        nightMode = night;
        if (mode > BrightnessAlgorithm.MODE_OFF) {
            // A theme transition on an already visible stream is not a camera
            // startup. Re-meter without inserting a dark 700 ms overlay.
            invalidateSample(!targetWasVisible);
        }
    }

    /** Reapply the current preference/configuration after a settings change. */
    public void refresh() {
        if (mode <= BrightnessAlgorithm.MODE_OFF) {
            removeLayerPaints();
            briAppliedLv = 0;
            return;
        }
        applyCached();
    }

    /**
     * Call from TextureView.SurfaceTextureListener.onSurfaceTextureUpdated().
     * The 820A app sampled at most once every 2 seconds while visible. This
     * port samples on the service tick (450 ms) so sunlight and auto-exposure
     * changes settle quickly; the histogram work is still tiny.
     */
    public void onFrameUpdated() {
        if (mode <= BrightnessAlgorithm.MODE_OFF) {
            return;
        }
        if (!hasVisibleTarget()) {
            resetSamplingIfHidden();
            return;
        }
        long now = SystemClock.uptimeMillis();
        markVisibleIfNeeded(now);
        if (lastSampleAtUptime == 0L || now - lastSampleAtUptime >= SAMPLE_INTERVAL_MS) {
            lastSampleAtUptime = now;
            sampleOnce();
        }
    }

    /**
     * Call from the service's main-loop tick (the 820A app's tick ran every
     * ~40ms). It only implements the first-three-samples behavior; the regular
     * sampling cadence comes from onFrameUpdated().
     */
    public void onServiceTick() {
        if (mode <= BrightnessAlgorithm.MODE_OFF) {
            return;
        }
        if (!hasVisibleTarget()) {
            resetSamplingIfHidden();
            return;
        }
        long now = SystemClock.uptimeMillis();
        markVisibleIfNeeded(now);
        if (initialSamples < INITIAL_SAMPLES
                && (lastSampleAtUptime == 0L || now - lastSampleAtUptime >= SAMPLE_INTERVAL_MS)) {
            lastSampleAtUptime = now;
            initialSamples++;
            sampleOnce();
        }
    }

    void resetScene() {
        targetWasVisible = false;
        invalidateSample();
    }

    private void resetSamplingIfHidden() {
        if (targetWasVisible) {
            targetWasVisible = false;
            // The overlay may have been hidden while the scene changed. Drop
            // the old scene so the next appearance starts with a fresh sample
            // instead of briefly showing a stale over-bright matrix.
            invalidateSample();
        }
    }

    private void markVisibleIfNeeded(long now) {
        if (targetWasVisible) {
            return;
        }
        targetWasVisible = true;
        armStartupGuard(now);
    }

    /** A new scene must not retain the previous camera's applied matrix. */
    private void invalidateSample() {
        invalidateSample(true);
    }

    private void invalidateSample(boolean startup) {
        nightMeter.reset();
        ui.removeCallbacks(fadeStep);
        briFading = false;
        // For a theme-only change, fade from the last visible gain once the
        // first usable sample arrives, without a frame at neutral brightness.
        if (startup) {
            removeLayerPaints();
            briAppliedLv = 0;
            curGain = 1.0f;
            curLift = 0.0f;
        }
        briLuma = -1;
        briMean = -1;
        lastDarkPercent = 0;
        lastP99 = 0;
        sampleAt = 0;
        glareLv = 0;
        glareUntil = 0L;
        tgtGain = curGain;
        tgtLift = curLift;
        lastSampleAtUptime = 0L;
        initialSamples = 0;
        guardUntilUptime = 0L;

        if (startup && mode > BrightnessAlgorithm.MODE_OFF) {
            armStartupGuard(SystemClock.uptimeMillis());
        }
    }

    /** Put a deliberately conservative startup matrix on the visible views. */
    private void armStartupGuard(long now) {
        if (mode <= BrightnessAlgorithm.MODE_OFF) {
            return;
        }
        guardUntilUptime = now + STARTUP_GUARD_MS;
        if (!nightMode) return;
        curGain = STARTUP_GUARD_GAIN;
        curLift = STARTUP_GUARD_LIFT;
        tgtGain = curGain;
        tgtLift = curLift;
        briAppliedLv = 1;
        ui.removeCallbacks(fadeStep);
        briFading = false;
        applyMatrix(curGain, curLift);
    }

    private boolean hasVisibleTarget() {
        for (TextureView view : targets) {
            if (isUsable(view)) {
                return true;
            }
        }
        return false;
    }

    private static boolean isUsable(TextureView view) {
        return view != null && view.isShown() && view.isAvailable()
                && view.getWidth() > 0 && view.getHeight() > 0;
    }

    private TextureView pickSampleView() {
        for (TextureView view : targets) {
            if (isUsable(view)) {
                return view;
            }
        }
        return null;
    }

    /**
     * Sample the current frame, update p25/mean and the glare state. The math is
     * identical to the 820A sample runnable.
     */
    private void sampleOnce() {
        if (mode <= BrightnessAlgorithm.MODE_OFF) {
            return;
        }
        TextureView view = pickSampleView();
        if (view == null) {
            return;
        }
        try {
            if (thumbnail == null) {
                thumbnail = Bitmap.createBitmap(SAMPLE_W, SAMPLE_H, Bitmap.Config.ARGB_8888);
            }
            thumbnail.eraseColor(0);
            Bitmap bitmap = view.getBitmap(thumbnail);
            if (bitmap == null) {
                Log.w(tag, "提亮采样 取帧为空");
                return;
            }
            java.util.Arrays.fill(histogram, 0);
            bitmap.getPixels(pixels, 0, SAMPLE_W, 0, 0, SAMPLE_W, SAMPLE_H);
            int count = 0;
            int w = bitmap.getWidth();
            int h = bitmap.getHeight();
            for (int y = 0; y < h; y += 2) {
                for (int x = 0; x < w; x += 2) {
                    int pixel = pixels[y * w + x];
                    int r = (pixel >> 16) & 0xFF;
                    int g = (pixel >> 8) & 0xFF;
                    int b = pixel & 0xFF;
                    int luma = (int) ((r * 0.299f) + (g * 0.587f) + (b * 0.114f));
                    if (luma < 0) {
                        luma = 0;
                    } else if (luma > 255) {
                        luma = 255;
                    }
                    histogram[luma]++;
                    count++;
                }
            }
            if (count == 0) {
                return;
            }
            BrightnessAlgorithm.Sample sample =
                    BrightnessAlgorithm.analyze(histogram, count, nightMode);
            if (sample.mean <= MIN_VALID_MEAN && sample.p25 <= MIN_VALID_P25) {
                Log.i(tag, "提亮采样 跳过空白帧 " + sample);
                return;
            }
            long now = SystemClock.uptimeMillis();
            // During AE startup only defer night and very dark samples. A
            // normal daylight frame can start fading in on the first tick.
            if (now < guardUntilUptime && (nightMode || sample.mean <= 40)) {
                Log.i(tag, "提亮采样 开局保护中 " + sample);
                return;
            }
            guardUntilUptime = 0L;
            if (nightMode) sample = nightMeter.update(sample);
            sampleAt = SystemClock.elapsedRealtime();
            boolean brightnessChanged = briLuma < 0 || Math.abs(sample.p25 - briLuma) >= 5
                    || Math.abs(sample.mean - briMean) >= 8
                    || Math.abs(sample.p99 - lastP99) >= 6
                    || briAppliedLv != 1;
            // Update the glare state before computing the matrix so the first
            // sunny sample already carries the new highlight guard.
            boolean glareChanged = updateGlare(sample.highPercent);
            if (brightnessChanged || glareChanged) {
                // Compare against the last applied scene so gradual changes accumulate.
                briLuma = sample.p25;
                briMean = sample.mean;
                lastDarkPercent = sample.darkPercent;
                lastP99 = sample.p99;
                applyBright(sample);
            }
        } catch (Throwable t) {
            Log.w(tag, "提亮采样 取帧异常", t);
        }
    }

    private void applyCached() {
        if (mode <= BrightnessAlgorithm.MODE_OFF) {
            return;
        }
        if (briLuma < 0 || briMean < 0) {
            // No fresh sample yet. Keep the view unfiltered rather than
            // painting the old fallback curve over a sunny frame.
            return;
        }
        BrightnessAlgorithm.Sample sample =
                new BrightnessAlgorithm.Sample(briLuma, briMean, lastDarkPercent, 0, lastP99);
        applyBright(sample);
    }

    private void applyBright(BrightnessAlgorithm.Sample sample) {
        if (mode <= BrightnessAlgorithm.MODE_OFF) {
            removeLayerPaints();
            briAppliedLv = 0;
            return;
        }
        BrightnessAlgorithm.GainLift gl =
                BrightnessAlgorithm.compute(sample, nightMode, glareLv, dayLevel);
        Log.i(tag, "画面提亮 " + (nightMode ? "夜间" : "白天")
                + " " + sample + " glare=" + glareLv
                + " -> gain=" + String.format(java.util.Locale.US, "%.2f", gl.gain)
                + " lift=" + String.format(java.util.Locale.US, "%.1f", gl.lift));
        fadeTo(gl.gain, gl.lift);
    }

    private void fadeTo(float gain, float lift) {
        tgtGain = gain;
        tgtLift = lift;
        briAppliedLv = 1;

        if (targets.isEmpty()) {
            // Nothing to paint yet. Keep the target so a later attach() applies it.
            curGain = gain;
            curLift = lift;
            return;
        }
        if (Math.abs(gain - curGain) < 0.02f && Math.abs(lift - curLift) < 1.5f) {
            curGain = gain;
            curLift = lift;
            applyMatrix(gain, lift);
            return;
        }
        if (briFading) {
            return;
        }
        briFading = true;
        ui.removeCallbacks(fadeStep);
        ui.post(fadeStep);
    }

    private void applyMatrix(float gain, float lift) {
        if (targets.isEmpty()) {
            return;
        }
        float[] matrix = BrightnessAlgorithm.colorMatrix(
                new BrightnessAlgorithm.GainLift(gain, lift));
        ColorMatrixColorFilter filter =
                new ColorMatrixColorFilter(new ColorMatrix(matrix));
        for (TextureView view : targets) {
            Paint paint = new Paint();
            paint.setColorFilter(filter);
            try {
                view.setLayerPaint(paint);
            } catch (Throwable ignored) {
            }
        }
    }

    private void applyMatrixToView(TextureView view, float gain, float lift) {
        float[] matrix = BrightnessAlgorithm.colorMatrix(
                new BrightnessAlgorithm.GainLift(gain, lift));
        Paint paint = new Paint();
        paint.setColorFilter(new ColorMatrixColorFilter(new ColorMatrix(matrix)));
        try {
            view.setLayerPaint(paint);
        } catch (Throwable ignored) {
        }
    }

    private void removeLayerPaints() {
        for (TextureView view : targets) {
            try {
                view.setLayerPaint(null);
            } catch (Throwable ignored) {
            }
        }
    }

    private boolean updateGlare(int highPercent) {
        long now = SystemClock.uptimeMillis();
        int newLevel;
        if (highPercent >= 12) {
            newLevel = 2;
        } else if (highPercent >= 6) {
            newLevel = 1;
        } else {
            newLevel = 0;
        }
        if (newLevel <= glareLv) {
            if (newLevel == glareLv) {
                if (newLevel > 0) glareUntil = now + GLARE_HOLD_MS;
                return false;
            }
            if (now <= glareUntil) {
                return false;
            }
            glareLv = newLevel;
            glareUntil = now + GLARE_HOLD_MS;
            Log.i(tag, "高光减少，提亮恢复");
            return true;
        }
        glareLv = newLevel;
        glareUntil = now + GLARE_HOLD_MS;
        Log.i(tag, "高光多 high=" + highPercent + "% → 降提亮到 " + glareLv + " 档（保持 2.5 秒）");
        return true;
    }

    /** Cancel timers and remove layer paints. Called when the service is destroyed. */
    public void destroy() {
        ui.removeCallbacks(fadeStep);
        briFading = false;
        removeLayerPaints();
        targets.clear();
    }

    public int getMode() {
        return mode;
    }

    public boolean isNightMode() {
        return nightMode;
    }

    public float getCurrentGain() {
        return curGain;
    }

    public float getCurrentLift() {
        return curLift;
    }

    public int getGlareLevel() {
        return glareLv;
    }
}
