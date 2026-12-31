package com.p7.addons;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Matrix;
import android.os.Build;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.MotionEvent;
import android.view.TextureView;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.Toast;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Map;
import java.util.WeakHashMap;

/** Side crops and saved window bounds. Normal turn windows only allow dragging. */
public final class BranchFisheyeHook {

    private static final String TAG = "P7Addons";
    private static final String PREFS_NAME = "cameraassist";

    public static final String KEY_FISHEYE_SIDE = "fisheye_side";
    public static final String KEY_MIRROR = "mirror_fisheye";
    public static final String KEY_DEWARP = "dewarp_fisheye";
    private static final boolean DEFAULT_FISHEYE_SIDE = false;



    private static final Map<Object, State> STATES = new WeakHashMap<Object, State>();

    private static final class State {
        Field pField;
        Field sField;
        Field pHostField;
        Field sHostField;
        Field pSideField;
        Field sSideField;
        Field slotEditActiveField;
        Method applySlotTransform;
        Method applySlotGeometry;
        Method closeSlotEditInternal;
        Method setupSlotPInteraction;
        Method setupSlotSInteraction;
        View pDragHost;
        View sDragHost;
        View.OnTouchListener pDragListener;
        View.OnTouchListener sDragListener;
        String draggingSlot;
        boolean initialized;
        boolean lastFisheye;
        int lastMirrors;
        boolean correctionEnabled;
        int revision;
        boolean dual;
        boolean turnWithWarning;
        String warningSide;
        boolean lastMixed;
        boolean errorLogged;
    }

    private static final class Geometry {
        WindowManager.LayoutParams lp;
        boolean changed;
    }

    private BranchFisheyeHook() {
    }

    /** Called before slot comparison. Do not reorder hazards or two warnings. */
    public static boolean assignPair(Object service, String side, String primary, String other, String secondary) {
        State state=stateOf(service);
        if(OverlayGuard.persistentViews()) {
            state.warningSide=null;
            state.turnWithWarning=false;
            // Keep the same surface for each camera even if event order changes.
            return "RIGHT".equals(side) && "LEFT".equals(other);
        }
        boolean swap=WarningPlacement.swap(primary,secondary);
        boolean mixed=swap || WarningPlacement.swap(secondary,primary);
        // A surviving warning keeps S, its crop and its location until it clears.
        if(state.warningSide!=null && "WARN".equals(primary)
                && (secondary==null || "WARN".equals(secondary))) {
            if(state.warningSide.equals(side)) return true;
            if("WARN".equals(secondary) && state.warningSide.equals(other)) return false;
        }
        state.warningSide=mixed?(swap?side:other):null;
        state.turnWithWarning=mixed;
        return swap;
    }

    static WarningPlacement warningLayout(SharedPreferences prefs, int sw, int sh, boolean warningLeft) {
        return new WarningPlacement(sw,sh,primaryPosition(prefs,sw,sh,!warningLeft),
                ProfileStore.forSlot(prefs,warningLeft,true),prefs.getInt(WarningPlacement.key(warningLeft)+"w",0));
    }

    static WarningPlacement.Box primaryPosition(SharedPreferences prefs, int sw, int sh, boolean left) {
        return primaryPosition(prefs,sw,sh,left,prefs.getBoolean(SideView.SYNC,false));
    }

    static WarningPlacement.Box primaryPosition(SharedPreferences prefs, int sw, int sh, boolean left, boolean sync) {
        boolean wide = ProfileStore.load(prefs,left).wide();
        String key = SideView.position(sync,false,left);
        WindowBounds bounds=new WindowBounds(sw,sh);
        int w=bounds.width(prefs.getInt(key+"w",0),wide,false);
        String side = left ? "LEFT" : "RIGHT";
        int x = left || sync ? SideView.MARGIN : sw-SideView.MARGIN-w;
        int y = SideView.TOP;
        if (sync) {
            x = prefs.getInt("fisheye_last_x",prefs.getInt("fisheye_pos_p_left_x",x));
            y = prefs.getInt("fisheye_last_y",prefs.getInt("fisheye_pos_p_left_y",y));
        } else {
            x = prefs.getInt(positionKey("P",side,"x"),x);
            y = prefs.getInt(positionKey("P",side,"y"),y);
        }
        return bounds.fit(prefs.getInt(key+"x",x),prefs.getInt(key+"y",y),w,wide,left,false,false);
    }

    static WarningPlacement.Box dualPosition(SharedPreferences prefs,int sw,int sh,boolean left) {
        boolean wide=ProfileStore.load(prefs,left).wide();
        WindowBounds bounds=new WindowBounds(sw,sh);
        String key=SideView.position(false,true,left);
        int w=bounds.width(prefs.getInt(key+"w",0),wide,true);
        String side=left?"LEFT":"RIGHT";
        int x=prefs.getInt(key+"x",prefs.getInt(positionKey("S",side,"x"),left?SideView.MARGIN:sw-SideView.MARGIN-w));
        int y=prefs.getInt(key+"y",prefs.getInt(positionKey("S",side,"y"),SideView.TOP));
        return bounds.fit(x,y,w,wide,left,true,false);
    }

    /** Called at the end of CameraOverlayService.applySlotTransform(). */
    public static void apply(Object service, String slot, String side) {
        if (!(service instanceof Context) || slot == null) {
            return;
        }
        try {
            OverlayGuard.timing.assign(slot,side,OverlayGuard.now());
            Context context = (Context) service;
            SharedPreferences prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            State state = stateOf(service);
            if (!prefs.getBoolean(KEY_FISHEYE_SIDE, DEFAULT_FISHEYE_SIDE)) {
                DewarpGles.configure(false, 0, null, null, prefs,false);
                restoreTouchListeners(service, state);
                return;
            }
            ensureDragListeners(service, state);
            String primary = readSide(service, state, "P");
            String secondary = readSide(service, state, "S");
            boolean wasDual = state.dual;
            state.dual = isSide(secondary) && (isSide(primary) || state.turnWithWarning);
            if (state.dual && !wasDual) {
                // Recheck bounds even when only the new slot is rendered.
                String other = "P".equals(slot) ? "S" : "P";
                if (!other.equals(state.draggingSlot)) {
                    boolean isP = "P".equals(other);
                    updateGeometry(context, readHost(service, state, isP), other,
                            isP ? primary : secondary, true);
                }
            }
            // Publish both lens centres at assignment time, not only on the 500ms tick.
            int level = ParkingCapture.level(prefs.getInt(KEY_DEWARP, 0));
            DewarpGles.configure(true, level, "P".equals(slot) ? side : primary,
                    "S".equals(slot) ? side : secondary, prefs,state.turnWithWarning);
            TextureView view = readTexture(service, state, "P".equals(slot));
            if (view == null) {
                return;
            }
            View host = readHost(service, state, "P".equals(slot));
            WindowManager.LayoutParams lp = null;
            if (host != null) {
                if (slot.equals(state.draggingSlot)) {
                    // Do not fight the user's finger while a drag is active.
                    lp = windowParamsOf(host);
                } else {
                    Geometry geometry = updateGeometry(context, host, slot, side, state.dual);
                    if (geometry != null) {
                        lp = geometry.lp;
                    }
                }
            }
            int width = lp != null ? lp.width : view.getWidth();
            int height = lp != null ? lp.height : view.getHeight();
            if (width <= 0 || height <= 0) {
                return;
            }
            if (!isSide(side)) return;
            boolean mirror = ProfileStore.mirror(prefs,"LEFT".equalsIgnoreCase(side));
            ViewProfile profile = ProfileStore.forSlot(prefs, "LEFT".equalsIgnoreCase(side),
                    state.turnWithWarning && "S".equals(slot));
            SideRow row=ProfileStore.sideRow(prefs);
            Matrix transform = buildMatrix(width, height, mirror, side, row,
                    profile.forDisplay(profile.road && !LivePreview.relayAvailable(service)?0:profile.strength(level)));
            view.setTransform(transform);
            if (Build.VERSION.SDK_INT >= 33) {
                if (profile.road || profile.rearFit) FisheyeDewarp.clear(view);
                else FisheyeDewarp.apply(view, transform, side, mirror, profile.strength(level),row);
            }
        } catch (Throwable t) {
            logOnce(service, "fish-eye apply failed", t);
        }
    }

    /**
     * Called from BranchBrightnessHook.tick() every 500ms.
     *
     * While 鱼眼侧后 is on, the slot windows use the selected aspect ratio
     * and the last dragged position for their side.  When the option is turned
     * off, the branch's own slot geometry and touch listeners are restored.
     */
    public static void refresh(Object service) {
        if (!(service instanceof Context)) {
            return;
        }
        try {
            Context context = (Context) service;
            SharedPreferences prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            boolean fisheye = prefs.getBoolean(KEY_FISHEYE_SIDE, DEFAULT_FISHEYE_SIDE);
            int mirrors = (ProfileStore.mirror(prefs,true)?1:0) | (ProfileStore.mirror(prefs,false)?2:0);
            State state = stateOf(service);

            int revision = prefs.getInt(ProfileStore.REVISION, 0);
            boolean enabled = ParkingCapture.level(prefs.getInt(KEY_DEWARP,0))>0 && LivePreview.relayAvailable(service);
            boolean profileChanged = state.revision != revision || enabled!=state.correctionEnabled
                    || state.lastMixed!=state.turnWithWarning;
            state.lastMixed=state.turnWithWarning;
            state.correctionEnabled=enabled;
            state.revision = revision;
            if (!state.initialized) {
                state.initialized = true;
                state.lastFisheye = fisheye;
                state.lastMirrors = mirrors;
                if (fisheye) {
                    closeEditorIfOpen(service, state);
                    ensureDragListeners(service, state);
                    enforceGeometryForSlots(context, service, state);
                    refreshTransforms(service, state);
                }
                return;
            }

            if (state.lastFisheye != fisheye || state.lastMirrors != mirrors || (fisheye && profileChanged)) {
                refreshDecorations(readHost(service, state, true));
                refreshDecorations(readHost(service, state, false));
                boolean wasFisheye = state.lastFisheye;
                state.lastFisheye = fisheye;
                state.lastMirrors = mirrors;
                if (wasFisheye && !fisheye) {
                    restoreGeometry(service, state);
                    restoreTouchListeners(service, state);
                }
                if (fisheye) {
                    closeEditorIfOpen(service, state);
                    ensureDragListeners(service, state);
                    enforceGeometryForSlots(context, service, state);
                }
                refreshTransforms(service, state);
            } else if (fisheye) {
                ensureDragListeners(service, state);
                // Keep the selected size enforced while allowing dragged positions.
                if (enforceGeometryForSlots(context, service, state)) {
                    refreshTransforms(service, state);
                }
            } else {
                restoreTouchListeners(service, state);
            }
        } catch (Throwable t) {
            logOnce(service, "fish-eye refresh failed", t);
        }
    }

    /**
     * Called from BranchBrightnessHook.tick() every 500ms after refresh().
     *
     * Optional experimental GPU fisheye undistortion.  Android 13+ uses an
     * AGSL RuntimeShader RenderEffect.  On older car ROMs the same radial
     * model is applied by the existing GL camera relay instead.  The relay
     * path is driven through {@link DewarpGles}.
     */
    public static void refreshDewarp(Object service) {
        if (!(service instanceof Context)) {
            return;
        }
        try {
            Context context = (Context) service;
            SharedPreferences prefs =
                    context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            boolean fisheye = prefs.getBoolean(KEY_FISHEYE_SIDE, DEFAULT_FISHEYE_SIDE);
            int level = ParkingCapture.level(prefs.getInt(KEY_DEWARP, 0));
            State state = stateOf(service);
            DewarpGles.configure(fisheye, level,
                    readSide(service, state, "P"),
                    readSide(service, state, "S"), prefs,state.turnWithWarning);
            if (Build.VERSION.SDK_INT < 33) {
                return;
            }
            updateDewarpForSlot(service, state,
                    readTexture(service, state, true), "P", fisheye, level);
            updateDewarpForSlot(service, state,
                    readTexture(service, state, false), "S", fisheye, level);
        } catch (Throwable t) {
            logOnce(service, "fish-eye dewarp refresh failed", t);
        }
    }

    private static void updateDewarpForSlot(Object service, State state,
                                             TextureView view, String slot,
                                             boolean fisheye, int level) {
        if (view == null) {
            return;
        }
        if (!fisheye || level <= 0) {
            FisheyeDewarp.clear(view);
            return;
        }
        String side = readSide(service, state, slot);
        int width = view.getWidth();
        int height = view.getHeight();
        if (side == null || width <= 0 || height <= 0) {
            FisheyeDewarp.clear(view);
            return;
        }
        SharedPreferences prefs = ((Context) service).getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
        ViewProfile profile = ProfileStore.forSlot(prefs, "LEFT".equalsIgnoreCase(side),
                state.turnWithWarning && "S".equals(slot));
        if (profile.road || profile.rearFit) { FisheyeDewarp.clear(view); return; }
        boolean mirror=ProfileStore.mirror(prefs,"LEFT".equalsIgnoreCase(side));
        SideRow row=ProfileStore.sideRow(prefs);
        Matrix transform = buildMatrix(width, height, mirror, side, row, profile);
        FisheyeDewarp.apply(view, transform, side, mirror, profile.strength(level),row);
    }

    /**
     * Called at the start of CameraOverlayService.openSlotEditor().  While
     * 鱼眼侧后 is on the size/aspect is automatic, so the manual resize/zoom
     * editor is not used; the window itself can be dragged directly instead.
     */
    public static boolean blockSlotEditor(Object service) {
        if (LivePreview.opening(service)) return false;
        if (!(service instanceof Context)) {
            return false;
        }
        Context context = (Context) service;
        if (!isFishEyeEnabled(context)) {
            return false;
        }
        try {
            Toast.makeText(context, "拖动窗口可移位。如需拖边改变形状，请在「画面」选择「自由布局」",
                    Toast.LENGTH_SHORT).show();
        } catch (Throwable ignored) {
        }
        return true;
    }

    private static boolean enforceGeometryForSlots(Context context, Object service, State state) throws Exception {
        ensureHostFields(service, state);
        ensureSideFields(service, state);
        boolean changed = false;
        Object pSide = state.pSideField.get(service);
        Object sSide = state.sSideField.get(service);
        state.dual = isSide(sSide) && (isSide(pSide) || state.turnWithWarning);
        View pHost = readHost(service, state, true);
        View sHost = readHost(service, state, false);
        if (pHost != null && pSide instanceof String && !"P".equals(state.draggingSlot)) {
            Geometry geometry = updateGeometry(context, pHost, "P", (String) pSide, state.dual);
            if (geometry != null && geometry.changed) {
                changed = true;
            }
        }
        if (sHost != null && sSide instanceof String && !"S".equals(state.draggingSlot)) {
            Geometry geometry = updateGeometry(context, sHost, "S", (String) sSide, state.dual);
            if (geometry != null && geometry.changed) {
                changed = true;
            }
        }
        return changed;
    }

    private static void restoreGeometry(Object service, State state) throws Exception {
        ensureGeometryMethod(service, state);
        View pHost = readHost(service, state, true);
        View sHost = readHost(service, state, false);
        if (pHost != null) {
            state.applySlotGeometry.invoke(service, "P", pHost);
        }
        if (sHost != null) {
            state.applySlotGeometry.invoke(service, "S", sHost);
        }
    }

    private static void refreshTransforms(Object service, State state) throws Exception {
        ensureTransformFields(service, state);
        Object pSide = state.pSideField.get(service);
        Object sSide = state.sSideField.get(service);
        if (pSide instanceof String) {
            state.applySlotTransform.invoke(service, "P", pSide);
        }
        if (sSide instanceof String) {
            state.applySlotTransform.invoke(service, "S", sSide);
        }
    }

    private static void closeEditorIfOpen(Object service, State state) throws Exception {
        if (LivePreview.active(service)) return;
        if (state.slotEditActiveField == null) {
            state.slotEditActiveField = service.getClass().getDeclaredField("slotEditActive");
            state.slotEditActiveField.setAccessible(true);
        }
        Object active = state.slotEditActiveField.get(service);
        if (!(active instanceof Boolean) || !((Boolean) active)) {
            return;
        }
        if (state.closeSlotEditInternal == null) {
            state.closeSlotEditInternal = service.getClass().getDeclaredMethod("closeSlotEditInternal");
            state.closeSlotEditInternal.setAccessible(true);
        }
        state.closeSlotEditInternal.invoke(service);
    }

    private static void ensureDragListeners(Object service, State state) {
        if (!(service instanceof Context)) {
            return;
        }
        try {
            Context context = (Context) service;
            if (!isFishEyeEnabled(context)) {
                return;
            }
            View pHost = readHost(service, state, true);
            if (pHost != null) {
                // Stock overlay_edit_hint. Keep visibility under the editor's control.
                View hint = pHost.findViewById(0x7f030038);
                if (hint != null) hint.setAlpha(context.getSharedPreferences(PREFS_NAME,0)
                        .getBoolean(SideView.COMPACT,true) ? 0f : 1f);
            }
            if (pHost != null && pHost != state.pDragHost) {
                View.OnTouchListener listener = new DragListener(service, "P");
                pHost.setOnTouchListener(listener);
                state.pDragHost = pHost;
                state.pDragListener = listener;
            }
            View sHost = readHost(service, state, false);
            if (sHost != null && sHost != state.sDragHost) {
                View.OnTouchListener listener = new DragListener(service, "S");
                sHost.setOnTouchListener(listener);
                state.sDragHost = sHost;
                state.sDragListener = listener;
            }
        } catch (Throwable t) {
            logOnce(service, "fish-eye drag install failed", t);
        }
    }

    /**
     * Restore the branch's own double-tap listener after fish-eye mode is turned
     * off.  If a window was destroyed already, this is a harmless no-op.
     */
    private static void restoreTouchListeners(Object service, State state) {
        try {
            if (state.pDragHost != null) {
                View hint = state.pDragHost.findViewById(0x7f030038);
                if (hint!=null) hint.setAlpha(1f);
                ensureTouchSetupMethods(service, state);
                state.setupSlotPInteraction.invoke(service, state.pDragHost);
            }
        } catch (Throwable t) {
            Log.w(TAG, "fish-eye touch restore P failed", t);
        } finally {
            state.pDragHost = null;
            state.pDragListener = null;
        }
        try {
            if (state.sDragHost != null) {
                ensureTouchSetupMethods(service, state);
                state.setupSlotSInteraction.invoke(service, state.sDragHost);
            }
        } catch (Throwable t) {
            Log.w(TAG, "fish-eye touch restore S failed", t);
        } finally {
            state.sDragHost = null;
            state.sDragListener = null;
        }
        if ("P".equals(state.draggingSlot) || "S".equals(state.draggingSlot)) {
            state.draggingSlot = null;
        }
    }

    private static void ensureTouchSetupMethods(Object service, State state) throws Exception {
        if (state.setupSlotPInteraction == null) {
            state.setupSlotPInteraction = service.getClass().getDeclaredMethod(
                    "setupSlotPInteraction", View.class);
            state.setupSlotPInteraction.setAccessible(true);
        }
        if (state.setupSlotSInteraction == null) {
            state.setupSlotSInteraction = service.getClass().getDeclaredMethod(
                    "setupSlotSInteraction", View.class);
            state.setupSlotSInteraction.setAccessible(true);
        }
    }

    private static Geometry updateGeometry(Context context, View host, String slot, String side, boolean dual) {
        if (host == null) {
            return null;
        }
        try {
            ViewGroup.LayoutParams raw = host.getLayoutParams();
            if (!(raw instanceof WindowManager.LayoutParams)) {
                return null;
            }
            WindowManager.LayoutParams lp = (WindowManager.LayoutParams) raw;
            Geometry result = new Geometry();
            result.lp = lp;
            if (side == null) {
                return result;
            }
            boolean left = "LEFT".equalsIgnoreCase(side);
            boolean right = "RIGHT".equalsIgnoreCase(side);
            if (!left && !right) {
                return result;
            }
            WindowManager wm = (WindowManager) context.getSystemService(Context.WINDOW_SERVICE);
            if (wm == null) {
                return result;
            }
            DisplayMetrics metrics = new DisplayMetrics();
            wm.getDefaultDisplay().getRealMetrics(metrics);

            SharedPreferences prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            int sw = metrics.widthPixels, sh = metrics.heightPixels;
            boolean mixed = dual && stateOf(context).turnWithWarning;
            boolean secondary = SideView.separatePosition(dual,slot);
            int width, height, x, y;
            if (!dual || mixed) {
                WarningPlacement.Box box;
                if (secondary) {
                    String key = WarningPlacement.key(left);
                    boolean smart=prefs.getBoolean(WarningPlacement.SMART,false);
                    int px=prefs.getInt(key+"x",-1),py=prefs.getInt(key+"y",-1);
                    box = warningLayout(prefs,sw,sh,left).place(px,py,smart);
                    if(!smart && (px<0 || py<0))
                        prefs.edit().putInt(key+"x",box.x).putInt(key+"y",box.y).apply();
                } else box = primaryPosition(prefs,sw,sh,left);
                width=box.w; height=box.h; x=box.x; y=box.y;
            } else {
                WarningPlacement.Box box=dualPosition(prefs,sw,sh,left);
                width=box.w; height=box.h; x=box.x; y=box.y;
            }

            if (lp.width != width || lp.height != height || lp.x != x || lp.y != y) {
                lp.width = width;
                lp.height = height;
                lp.x = x;
                lp.y = y;
                wm.updateViewLayout(host, lp);
                result.changed = true;
            }
            return result;
        } catch (Throwable t) {
            Log.w(TAG, "fish-eye geometry update failed", t);
            return null;
        }
    }

    public static boolean isSide(Object side) {
        return side instanceof String && ("LEFT".equalsIgnoreCase((String) side)
                || "RIGHT".equalsIgnoreCase((String) side));
    }

    private static void refreshDecorations(View host) {
        TurnArrow.refresh(host);
        View glow = host == null ? null : host.findViewWithTag("bsd_red_overlay");
        if (glow != null) glow.invalidate();
    }

    /** Transform only the glow. Slot identity, BSD signals and audio stay physical. */
    public static void drawWarning(View view, android.graphics.Canvas canvas,
                                   android.graphics.Paint paint, boolean originallyLeft) {
        SharedPreferences prefs = view.getContext().getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
        // The stock glow is on the left edge for the RIGHT camera.
        Object physical=view.getTag(0x7f03003a);
        boolean left=isSide(physical)?"LEFT".equalsIgnoreCase((String)physical):!originallyLeft;
        float scale = SideView.warningScale(prefs.getBoolean(KEY_FISHEYE_SIDE, false),
                ProfileStore.mirror(prefs,left));
        int saved = canvas.save();
        try {
            canvas.translate(view.getWidth() * SideView.warningOffset(originallyLeft, scale), 0);
            canvas.scale(scale, 1);
            canvas.drawRect(0, 0, view.getWidth(), view.getHeight(), paint);
        } finally {
            canvas.restoreToCount(saved);
        }
    }

    private static Matrix buildMatrix(int width, int height, boolean mirror, String side, SideRow row,
                                      ViewProfile profile) {
        Matrix matrix = new Matrix();
        matrix.setValues(new SideView(profile, "LEFT".equalsIgnoreCase(side), width, height,row).matrix(mirror));
        return matrix;
    }

    private static String positionKey(String slot, String side, String xy) {
        String sSlot = "P".equals(slot) ? "p" : "s";
        String sSide = "RIGHT".equalsIgnoreCase(side) ? "right" : "left";
        return "fisheye_pos_" + sSlot + "_" + sSide + "_" + xy;
    }

    static void resetPositions(SharedPreferences prefs) {
        SharedPreferences.Editor editor = prefs.edit();
        for (String key : prefs.getAll().keySet()) {
            if (key.startsWith(WarningPlacement.PREFIX) || key.startsWith("fisheye_pos_") || key.startsWith("fisheye_dual_")
                    || key.startsWith("fisheye_shared_") || key.startsWith("fisheye_last_")
                    || key.startsWith("fisheye_left_") || key.startsWith("fisheye_right_")) {
                editor.remove(key);
            }
        }
        editor.apply();
    }

    private static void savePosition(Context context, boolean dual, String side, int x, int y) {
        SharedPreferences prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
        String key = SideView.position(prefs.getBoolean(SideView.SYNC, false), dual,
                "LEFT".equalsIgnoreCase(side));
        SharedPreferences.Editor edit = prefs.edit().putInt(key + "x", x).putInt(key + "y", y);
        if (!dual) edit.putInt("fisheye_last_x", x).putInt("fisheye_last_y", y);
        edit.apply();
    }

    private static WindowManager.LayoutParams windowParamsOf(View host) {
        if (host == null) {
            return null;
        }
        ViewGroup.LayoutParams raw = host.getLayoutParams();
        return raw instanceof WindowManager.LayoutParams ? (WindowManager.LayoutParams) raw : null;
    }

    private static boolean isFishEyeEnabled(Context context) {
        return context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
                .getBoolean(KEY_FISHEYE_SIDE, DEFAULT_FISHEYE_SIDE);
    }

    private static TextureView readTexture(Object service, State state, boolean primary) throws Exception {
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
    }

    private static View readHost(Object service, State state, boolean primary) throws Exception {
        ensureHostFields(service, state);
        Field field = primary ? state.pHostField : state.sHostField;
        Object value = field.get(service);
        return value instanceof View ? (View) value : null;
    }

    private static void ensureHostFields(Object service, State state) throws Exception {
        if (state.pHostField == null) {
            state.pHostField = service.getClass().getDeclaredField("overlayView");
            state.pHostField.setAccessible(true);
        }
        if (state.sHostField == null) {
            state.sHostField = service.getClass().getDeclaredField("bsdRightOverlayView");
            state.sHostField.setAccessible(true);
        }
    }

    private static void ensureSideFields(Object service, State state) throws Exception {
        if (state.pSideField == null) {
            state.pSideField = service.getClass().getDeclaredField("slotPSide");
            state.pSideField.setAccessible(true);
        }
        if (state.sSideField == null) {
            state.sSideField = service.getClass().getDeclaredField("slotSSide");
            state.sSideField.setAccessible(true);
        }
    }

    private static void ensureTransformFields(Object service, State state) throws Exception {
        ensureSideFields(service, state);
        if (state.applySlotTransform == null) {
            state.applySlotTransform = service.getClass().getDeclaredMethod(
                    "applySlotTransform", String.class, String.class);
            state.applySlotTransform.setAccessible(true);
        }
    }

    private static void ensureGeometryMethod(Object service, State state) throws Exception {
        if (state.applySlotGeometry == null) {
            state.applySlotGeometry = service.getClass().getDeclaredMethod(
                    "applySlotGeometry", String.class, View.class);
            state.applySlotGeometry.setAccessible(true);
        }
    }

    // DragListener and View both reference the service. A weak key alone
    // cannot release that cycle while its State is retained in this map.
    public static void releaseService(Object service) {
        synchronized (STATES) { STATES.remove(service); }
    }

    private static State stateOf(Object service) {
        synchronized (STATES) {
            State state = STATES.get(service);
            if (state == null) {
                state = new State();
                STATES.put(service, state);
            }
            return state;
        }
    }

    private static void logOnce(Object service, String message, Throwable t) {
        State state = stateOf(service);
        if (!state.errorLogged) {
            state.errorLogged = true;
            Log.w(TAG, message, t);
        }
    }

    /**
     * Direct position-only drag for a fish-eye slot window.  The size is kept at
     * the saved geometry; only lp.x/lp.y change.  The final position is stored
     * under the active position profile.
     */
    private static final class DragListener implements View.OnTouchListener {

        private final Object service;
        private final String slot;
        private int downRawX;
        private int downRawY;
        private int startX;
        private int startY;
        private int dragWidth;
        private int dragHeight;
        private String side;
        private boolean moved;
        private boolean active;
        private boolean dual;
        private boolean mixed;

        DragListener(Object service, String slot) {
            this.service = service;
            this.slot = slot;
        }

        @Override
        public boolean onTouch(View view, MotionEvent event) {
            if (!(service instanceof Context)) {
                return false;
            }
            Context context = (Context) service;
            State state = stateOf(service);
            switch (event.getActionMasked()) {
                case MotionEvent.ACTION_DOWN: {
                    if (!isFishEyeEnabled(context)) {
                        return false;
                    }
                    WindowManager.LayoutParams lp = windowParamsOf(view);
                    if (lp == null) {
                        return false;
                    }
                    WindowManager wm = (WindowManager) context.getSystemService(Context.WINDOW_SERVICE);
                    if (wm == null) {
                        return false;
                    }
                    downRawX = (int) event.getRawX();
                    downRawY = (int) event.getRawY();
                    startX = lp.x;
                    startY = lp.y;
                    dragWidth = lp.width;
                    dragHeight = lp.height;
                    moved = false;
                    active = true;
                    side = readSide(service, state, slot);
                    dual = state.dual;
                    mixed = dual && state.turnWithWarning;
                    if (!isSide(side)) { active = false; return false; }
                    state.draggingSlot = slot;
                    return true;
                }
                case MotionEvent.ACTION_MOVE: {
                    if (!active) {
                        return false;
                    }
                    if (!isFishEyeEnabled(context) || dual != state.dual || mixed != (dual && state.turnWithWarning)
                            || !side.equals(readSide(service, state, slot))) {
                        clearDrag(state);
                        return false;
                    }
                    WindowManager.LayoutParams lp = windowParamsOf(view);
                    if (lp == null) {
                        clearDrag(state);
                        return false;
                    }
                    WindowManager wm = (WindowManager) context.getSystemService(Context.WINDOW_SERVICE);
                    if (wm == null) {
                        clearDrag(state);
                        return true;
                    }
                    DisplayMetrics metrics = new DisplayMetrics();
                    wm.getDefaultDisplay().getRealMetrics(metrics);
                    int dx = (int) event.getRawX() - downRawX;
                    int dy = (int) event.getRawY() - downRawY;
                    if (dx != 0 || dy != 0) {
                        moved = true;
                    }
                    boolean left="LEFT".equalsIgnoreCase(side);
                    ViewProfile moving=ProfileStore.forSlot(context.getSharedPreferences(PREFS_NAME,0),left,mixed && "S".equals(slot));
                    WarningPlacement.Box movedBox=new WindowBounds(metrics.widthPixels,metrics.heightPixels)
                            .fit(startX+dx,startY+dy,dragWidth,moving.wide(),left,dual&&!mixed,true,moving.aspect());
                    int x=movedBox.x, y=movedBox.y;
                    if (mixed && "S".equals(slot)) {
                        SharedPreferences prefs=context.getSharedPreferences(PREFS_NAME,0);
                        WarningPlacement.Box b = warningLayout(prefs,
                                metrics.widthPixels,metrics.heightPixels,"LEFT".equals(side))
                                .place(x,y,prefs.getBoolean(WarningPlacement.SMART,false));
                        x=b.x; y=b.y;
                        dragWidth=b.w;dragHeight=b.h;
                    }
                    if (lp.x != x || lp.y != y || lp.width != dragWidth || lp.height != dragHeight) {
                        lp.x = x;
                        lp.y = y;
                        lp.width = dragWidth;
                        lp.height = dragHeight;
                        try {
                            wm.updateViewLayout(view, lp);
                        } catch (Throwable t) {
                            logOnce(service, "fish-eye drag failed", t);
                        }
                    }
                    return true;
                }
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL: {
                    if (!active) {
                        return false;
                    }
                    if (event.getActionMasked() == MotionEvent.ACTION_UP && moved && side != null) {
                        WindowManager.LayoutParams lp = windowParamsOf(view);
                        if (lp != null && dual == state.dual && mixed == (dual && state.turnWithWarning)
                                && side.equals(readSide(service, state, slot))) {
                            if (mixed && "S".equals(slot)) {
                                String key = WarningPlacement.key("LEFT".equals(side));
                                context.getSharedPreferences(PREFS_NAME,0).edit()
                                        .putInt(key+"x",lp.x).putInt(key+"y",lp.y).apply();
                            } else savePosition(context, dual&&!mixed, side, lp.x, lp.y);
                        }
                    }
                    clearDrag(state);
                    return true;
                }
                default:
                    return active;
            }
        }

        private void clearDrag(State state) {
            active = false;
            if (slot.equals(state.draggingSlot)) {
                state.draggingSlot = null;
            }
        }
    }

    static String sideForMeter(Object service, String slot) {
        return readSide(service, stateOf(service), slot);
    }

    private static String readSide(Object service, State state, String slot) {
        try {
            ensureSideFields(service, state);
            Object value = "P".equals(slot)
                    ? state.pSideField.get(service)
                    : state.sSideField.get(service);
            return value instanceof String ? (String) value : null;
        } catch (Throwable ignored) {
            return null;
        }
    }
}
