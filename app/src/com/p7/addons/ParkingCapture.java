package com.p7.addons;

import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.SurfaceTexture;
import android.os.Handler;
import android.os.Looper;
import android.view.PixelCopy;
import android.view.Surface;
import android.view.TextureView;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

/**
 * One foreground request. Read the queued buffer before TextureView's crop
 * and Paint, never open a camera, switch AVM modes or write a media file.
 * The service tick and the activity both run on the main looper.
 */
final class ParkingCapture {
    interface Callback {
        void complete(Bitmap frame, String error);
    }

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static ParkingCapture pending;
    private Callback owner;
    private boolean copying;
    private boolean reviewing;
    private boolean raw;

    // Main looper only. Never overwrite the user's correction settings.
    static int level(int configured) {
        return isRaw() ? 0 : configured;
    }
    static boolean isRaw() { return pending != null && pending.raw && !pending.reviewing; }
    private Runnable closeReview;
    private final Runnable expireReview = () -> cancel();
    private final Runnable lostService = () -> finish(null, "取帧服务已中断，请稍后再试。");
    private SurfaceTexture source;
    private long timestamp;
    private final Runnable timeout = () -> finish(null,
            "未取得更新的画面。请检查浮窗是否持续出图，也可直接用 P7Snap 截取打灯画面。");

    static ParkingCapture arm(Callback callback) {
        if (pending != null) pending.cancel();
        pending = new ParkingCapture(callback);
        MAIN.postDelayed(pending.timeout, 25000);
        return pending;
    }

    private ParkingCapture(Callback callback) {
        owner = callback;
    }

    void endReview() { closeReview=null; cancel(); }

    void cancel() {
        MAIN.removeCallbacks(timeout);
        MAIN.removeCallbacks(expireReview);
        MAIN.removeCallbacks(lostService);
        if (pending == this) pending = null;
        owner = null;
        source = null;
        Runnable close = closeReview;
        closeReview = null;
        if (close != null) close.run();
    }

    void reviewUntilDismissed(Runnable dismiss) {
        reviewing = true;
        source = null;
        owner = null;
        closeReview = dismiss;
        MAIN.removeCallbacks(timeout);
        MAIN.postDelayed(expireReview, 90000);
    }

    private void finish(Bitmap frame, String error) {
        Callback callback = owner;
        if (frame == null) cancel();
        if (callback != null) callback.complete(frame, error);
        if (!reviewing) cancel();
    }

    // Read only the service's existing snapshot. Never issue a new vehicle query.
    static boolean canReview(Object service) {
        return cameraFree(service,true);
    }

    static boolean cameraFree(Object service, boolean parkedOnly) {
        try {
            Field field = service.getClass().getDeclaredField("signalGate");
            field.setAccessible(true);
            Object gate = field.get(service);
            if (gate == null) return false;
            Method snapshot = gate.getClass().getDeclaredMethod("snapshot");
            snapshot.setAccessible(true);
            Object state = snapshot.invoke(gate);
            if(state==null) return false;
            Class<?> type = state.getClass();
            return (!parkedOnly || type.getField("gearLevel").getInt(state) == 4)
                    && !type.getField("factoryCameraForeground").getBoolean(state)
                    && !type.getField("narrowAssistActive").getBoolean(state);
        } catch (ReflectiveOperationException | RuntimeException e) {
            return false;
        }
    }

    static void onTick(Object service, TextureView primary, TextureView secondary, SharedPreferences prefs) {
        ParkingCapture request = pending;
        if (request == null) return;
        if (!OverlayGuard.canCapture() || !canReview(service)) {
            request.finish(null, "未确认 P 挡或原厂影像正在使用，已退出采集。");
            return;
        }
        MAIN.removeCallbacks(request.lostService);
        MAIN.postDelayed(request.lostService, 3000);
        if (request.copying || request.reviewing) return;
        // PixelCopy sees GL colour processing too, even at zero dewarp.
        if (!request.raw && (LivePreview.relayAvailable(service) ||
                (prefs.getBoolean(BranchFisheyeHook.KEY_FISHEYE_SIDE, false)
                && prefs.getInt(BranchFisheyeHook.KEY_DEWARP, 0) != 0))) {
            request.raw = true;
            BranchFisheyeHook.refreshDewarp(service);
            // Require a new timestamp on two subsequent ticks before PixelCopy.
            request.source = null;
            return;
        }
        try {
            TextureView view = usable(primary) ? primary : usable(secondary) ? secondary : null;
            SurfaceTexture texture = view == null ? null : view.getSurfaceTexture();
            if (texture == null || texture.isReleased()) {
                request.source = null;
                return;
            }
            long now = texture.getTimestamp();
            if (texture != request.source || now <= request.timestamp) {
                request.source = texture;
                request.timestamp = now;
                return;
            }
            request.copying = true;
            Surface surface = new Surface(texture);
            new Thread(() -> request.copy(surface), "P7FrameCopy").start();
        } catch (RuntimeException e) {
            request.finish(null, "画面已关闭，请保持浮窗可见后重试。");
        }
    }

    private static boolean usable(TextureView view) {
        return view != null && view.isShown() && view.isAvailable();
    }

    private void copy(Surface surface) {
        try {
            Bitmap frame = Bitmap.createBitmap(SideView.FRAME_W, SideView.FRAME_H, Bitmap.Config.ARGB_8888);
            PixelCopy.request(surface, frame, result -> {
                surface.release();
                if (result == PixelCopy.SUCCESS) {
                    finish(frame, null);
                } else {
                    finish(null, "车机未提供缓冲帧（" + result + "），请用 P7Snap 直接截取打灯浮窗。");
                }
            }, MAIN);
        } catch (RuntimeException | OutOfMemoryError failure) {
            surface.release();
            MAIN.post(() -> finish(null, "无法复制画面，请用 P7Snap 直接截取打灯浮窗。"));
        }
    }
}
