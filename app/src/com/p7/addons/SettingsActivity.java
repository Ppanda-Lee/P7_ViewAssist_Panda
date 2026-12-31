package com.p7.addons;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.graphics.Bitmap;
import android.widget.ImageView;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.Settings;
import android.text.Editable;
import android.text.InputType;
import android.text.TextWatcher;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import com.p7.addons.WarningPlacement.Box;

import java.lang.reflect.Method;
import java.io.File;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * P7 设置界面。
 *
 * <p>顶部只显示品牌和状态。画面、窗口、预警、系统共用同一触控边界。
 * 侧栏使用稳定页面编号，窗口宽度和车机昼夜主题变化时重排。
 */
public final class SettingsActivity extends Activity {

    private static final String TAG = "P7Addons";
    private static final String NIGHT_TAG = "P7Night";
    private static final String PREFS = "cameraassist";
    private static final String STATE_TAB = "p7_ui_tab";
    private static final String STATE_SCROLL = "p7_ui_scroll";
    private static final String STATE_PICTURE = "p7_ui_picture_open";
    private static final String STATE_HEALTH = "p7_ui_health_open";
    private static final String STATE_DIAGNOSTICS = "p7_ui_diagnostics_open";
    private ScrollView pageScroll;
    private static final String SERVICE = "com.xiaopeng.qa.camera.CameraOverlayService";
    private static final String ADB_CLIENT = "com.xiaopeng.qa.camera.AdbClient";
    private static final String CAMERA_TEST = "com.xiaopeng.qa.camera.CameraTestActivity";
    private static final int REQ_CAMERA = 41;

    private static final String K_BRIGHT = "bright";
    private static final String K_FISHEYE = "fisheye_side";
    private static final String K_DEWARP = "dewarp_fisheye";
    private static final String K_HAZARD = "hazard_dual_enabled";
    private static final String K_BSD = "bsd_warning_enabled";
    private static final String K_BSD_ALWAYS = WarningBars.ALWAYS;
    private static final String K_BSD_AUTO = "bsd_auto_overlay";
    private static final String K_BSD_RED = "bsd_red_overlay";
    private static final String K_DOW = "dow_auto_overlay";
    private static final String K_SOUND = "sound_alert_enabled";
    private static final String K_HOST = "host";
    private static final String K_PORT = "port";
    private static final String[] LEVELS = {"关", "轻", "中", "强"};

    private static final String HELP_TEXT =
            "单侧打灯时绿色箭头常亮，双闪联动时两侧箭头同步闪烁，镜像不改变方向。正常熄灯后约 1.2 秒收窗。\n"
            + "左右盲区文字提示框可拖动。开启「始终显示盲区状态」可查看两侧状态，影像弹窗单独设置。\n"
            + "没有提示不代表盲区无车。可在「系统 → 影像保护」查看左右盲区信号。\n"
            + SettingsLayout.PARK_TITLE + "\n" + SettingsLayout.PARK_DESCRIPTION + "，可提前关闭。\n"
            + "浮窗总开关：首次开启会尝试通过 ADB 自动授权相机与悬浮窗权限。\n"
            + "请停车后调节。在「主窗取景方式」选择预设视野，点「主窗调节」切换视野和本侧镜像。自由布局下，左右主窗和左右副窗分别记忆位置。\n"
            + "在「窗口布局」点主窗或副窗，双击实景调整取景。关闭「副窗同步主窗」后，在「打灯＋预警」或副窗左上角选独立视野。原生鱼眼不做畸变校正，镜像跟随同侧。\n"
            + "自由布局下，双击实景进入编辑，可拖边调整窗口形状。\n"
            + "在「画面」中点左侧或右侧视角，单指拖动、双指缩放。旋转请进入「高级调节」。\n"
            + "冻结与采集在「高级调节」的「调试模式」中。系统页也可停车采集。\n"
            + "ADB 地址可在系统页设置。主题跟随车机昼夜状态。";

    private SharedPreferences prefs;
    private boolean nightMode;
    private int currentTab; // Preserve the original four IDs across upgrades.
    private SidebarIcon updateIcon;
    private static final String CHECKED_VERSION = "update_checked_version";
    private ParkingCapture capture;
    private Dialog captureDialog;
    private WindowEditor windowEditor;
    private WindowDraft windowDraft;
    private TextView overlayState, cameraState, advancedState, lockHint;
    private Button expandPicture;
    private boolean pictureExpanded;
    private boolean healthExpanded, diagnosticsExpanded;
    private boolean updateBusy;
    private static final int UPDATE_IDLE = 0, UPDATE_CHECKING = 1, UPDATE_UP_TO_DATE = 2,
            UPDATE_AVAILABLE = 3, UPDATE_DOWNLOADING = 4, UPDATE_VERIFYING = 5,
            UPDATE_READY = 6, UPDATE_ERROR = 7;
    private int updateState = UPDATE_IDLE;
    private AppUpdater.Release updateLatest;
    private AppUpdater.Download updateDownload;
    private String updateError = "";
    private boolean updateErrorIsDownload;
    // A theme change recreates the Activity. Carry data only, never the old
    // Activity or its View tree. In-flight work already defers theme recreation.
    private static final class UpdateSnapshot {
        final int state;
        final AppUpdater.Release release;
        final AppUpdater.Download download;
        final String error;
        final boolean retryDownload;
        UpdateSnapshot(SettingsActivity page) {
            state=page.updateState;
            release=page.updateLatest;
            download=page.updateDownload;
            error=page.updateError;
            retryDownload=page.updateErrorIsDownload;
        }
    }

    @Override public Object onRetainNonConfigurationInstance() {
        return updateBusy ? null : new UpdateSnapshot(this);
    }
    private long updateProgressDone, updateProgressTotal, updateSpeed;
    private long updateProgressMarkBytes, updateProgressMarkTime;
    private TextView updateHeadline, updateSub, updateStatus, updateNotesTitle, updateNotes;
    private TextView updateProgressText, updateSourceHint;
    private ProgressBar updateProgressBar;
    private Button updateAction, updateMirrorButton, updateDirectButton, systemInstall;
    private TextView moreInstall, moreSource, moreVerify, verifyDetails;
    private LinearLayout updateProgressBox, installOptions, sourceOptions;
    private boolean installExpanded, sourceExpanded, verifyExpanded;
    // Main-window modes are selected in the live editor.
    private final TextView[] viewSummary=new TextView[2], viewAction=new TextView[2];
    private View permissionCard, lockRow;
    private Button grantAction;
    private static final String LINK_HINT="控制打灯、双闪、盲区预警和 P 挡自动弹窗";
    private TextView grantTitle, grantHint, linkHint;
    private Switch nightLock, legacyLight;
    private Button[] smartLevels;
    private View classicOptions;
    private boolean suppress;
    private boolean pollerRunning;
    private boolean linkOn;
    private boolean linkRequested;
    private long lastLinkToggleAt;
    private NightMode.Watcher themeWatcher;
    private boolean recreatingTheme;
    private float uiScale = 1f;
    private float fontScale = 1.02f;
    private int windowWidthPx;
    private SettingsLayout layout;
    private static final String PANE_EVENTS="settings_pane_events";
    private boolean windowStarted;
    private int loggedWidth,loggedHeight;

    private int cBg, cSurface, cSurfaceAlt, cText, cSub, cAccent, cOnAccent;
    private int cDivider, cStroke, cTrackOff, cThumbOn, cThumbOff, cChipBg, cChipText, cChipOff;
    private int cInput, cDanger, cSwitchOn, cButtonText;
    private final AtomicInteger linkAttempt = new AtomicInteger(0);
    private volatile boolean linkEnabling;

    private LinearLayout root;
    private TextView tvLinkState, tvLog, tvProbe, tvHealth, tvTiming;
    private TextView tvHealthState, tvHealthBrief;
    private Button btnDewarpStrength, btnOverlayPerm, btnCameraPerm;
    private EditText etHost, etPort;

    private Switch swLink, swBright, swDewarp;
    private Switch swHazard, swBsd, swBsdAuto, swBsdKeep, swBsdAlways, swBsdRed, swPark, swSound;
    private TextView parkNote, bsdAlwaysHint;

    private final ArrayList<String> logLines = new ArrayList<String>();
    private String lastProbeText = "";
    private final Handler poller = new Handler(Looper.getMainLooper());
    private final Runnable refreshRunnable = new Runnable() {
        @Override
        public void run() {
            if (!pollerRunning) {
                return;
            }
            if (refreshDynamic()) {
                return;
            }
            poller.postDelayed(this, 1000L);
        }
    };

    /**
     * 和参考的 P7 仪表助手一样，先把车机窗口的 density 固定为 192dpi，
     * 避免不同车型/模式下系统 dpi 变化导致整页字号和控件忽大忽小。
     */
    @Override
    protected void attachBaseContext(Context base) {
        try {
            // Override only density, leaving uiMode and other properties live.
            Configuration configuration = new Configuration();
            configuration.densityDpi = 192;
            super.attachBaseContext(base.createConfigurationContext(configuration));
        } catch (Throwable t) {
            super.attachBaseContext(base);
        }
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        nightMode = isCarNightNow();
        setTheme(nightMode ? android.R.style.Theme_Material_NoActionBar
                : android.R.style.Theme_Material_Light_NoActionBar);
        super.onCreate(savedInstanceState);
        if (savedInstanceState == null) {
            File cache = UpdateFileProvider.directory(getApplicationContext());
            Context app=getApplicationContext();
            new Thread(() -> {
                AppUpdater.clearInstalledUpdates(cache, ReleaseInfo.VERSION_CODE);
                UpdateInstaller.cleanup(app);
            },
                    "P7UpdateCleanup").start();
        }
        if (savedInstanceState != null) {
            currentTab = SettingsLayout.validTab(savedInstanceState.getInt(STATE_TAB, 0));
            pictureExpanded = savedInstanceState.getBoolean(STATE_PICTURE);
            healthExpanded = savedInstanceState.getBoolean(STATE_HEALTH);
            diagnosticsExpanded = savedInstanceState.getBoolean(STATE_DIAGNOSTICS);
        }
        Object retained=getLastNonConfigurationInstance();
        if (retained instanceof UpdateSnapshot) {
            UpdateSnapshot snapshot=(UpdateSnapshot)retained;
            updateLatest=snapshot.release;
            updateDownload=snapshot.download;
            updateState=snapshot.state;
            updateError=snapshot.error;
            updateErrorIsDownload=snapshot.retryDownload;
            if (updateState==UPDATE_READY && (updateDownload==null || !updateDownload.file.isFile())) {
                updateState=UPDATE_AVAILABLE;
                updateDownload=null;
            }
        }
        prefs = getSharedPreferences(PREFS, MODE_PRIVATE);
        // The legacy service defaults to true if the key is absent.
        if(!prefs.contains(K_BSD_AUTO) || prefs.getBoolean(DisplayPolicy.BlindWindows.KEEP,false))
            prefs.edit().putBoolean(K_BSD_AUTO,false).apply();
        ProfileStore.initialize(this);
        applyPalette();
        applySystemBars();
        updateUiMetrics(currentWindowWidthPx());
        linkOn = ServiceBridge.isLinkActive();
        linkRequested = linkOn;
        buildUi();
        recordPane(savedInstanceState==null?"启动":"重建");
        if (savedInstanceState!=null) {
            int y=savedInstanceState.getInt(STATE_SCROLL,0);
            ScrollView page=pageScroll;
            if (y>0) page.post(() -> page.scrollTo(0,y));
        }
        appendLog("P7全视影像 " + ReleaseInfo.VERSION + " 启动");
    }

    @Override
    protected void onSaveInstanceState(Bundle outState) {
        outState.putInt(STATE_TAB, currentTab);
        outState.putBoolean(STATE_PICTURE, pictureExpanded);
        outState.putBoolean(STATE_HEALTH, healthExpanded);
        outState.putBoolean(STATE_DIAGNOSTICS, diagnosticsExpanded);
        if (pageScroll!=null) outState.putInt(STATE_SCROLL,pageScroll.getScrollY());
        super.onSaveInstanceState(outState);
    }

    @Override
    protected void onResume() {
        super.onResume();
        showCarBars(getWindow());
        if(updateState==UPDATE_READY && (openedSettings || openedInstaller)) {
            boolean settings = openedSettings;
            openedSettings = openedInstaller = false;
            installExpanded = true;
            installStatus(!settings ? "若未完成安装，可重试或换用其他方式。"
                    : UpdateInstaller.allowed(this) ? "已授权，请点下方「系统安装」。"
                    : "未获得安装权限，可改用下方其他方式。");
        }
        if (themeWatcher==null) themeWatcher=new NightMode.Watcher(this, () -> {
            if (pollerRunning && !isFinishing()) maybeRecreateForNightMode();
        });
        scheduleReflow();
        refreshStates();
        if (refreshDynamic()) {
            return;
        }
        startPoller();
    }

    @Override
    protected void onPause() {
        dismissViewMenu();
        if (themeWatcher!=null) {
            themeWatcher.close();
            themeWatcher=null;
        }
        closeCapture();
        stopPoller();
        saveAdbEdits();
        super.onPause();
    }

    @Override
    protected void onDestroy() {
        poller.removeCallbacks(reflow);
        stopPoller();
        super.onDestroy();
    }

    @Override protected void onStart() {
        super.onStart();
        windowStarted=true;
        loggedWidth=loggedHeight=0;
        scheduleReflow();
    }

    @Override protected void onStop() {
        windowStarted=false;
        poller.removeCallbacks(reflow);
        recordPane(isFinishing()?"退出":"后台");
        super.onStop();
    }

    @Override protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        recordPane("再次打开");
        scheduleReflow();
    }

    @Override public void onWindowFocusChanged(boolean focus) {
        super.onWindowFocusChanged(focus);
        if (!focus) cancelPendingAdb();
        if (focus && root!=null) {
            showCarBars(getWindow());
            scheduleReflow();
        }
    }

    @Override public void onMultiWindowModeChanged(boolean multi,Configuration config) {
        super.onMultiWindowModeChanged(multi,config);
        if (root==null) return;
        showCarBars(getWindow());
        recordPane(multi?"进入多窗口":"退出多窗口");
        scheduleReflow();
    }

    @Override
    public void onConfigurationChanged(Configuration config) {
        super.onConfigurationChanged(config);
        if (root==null) return;
        // The root layout listener owns the debounced width change. The display
        // metrics can also change without a resize when IVI moves the task.
        enforceUiDensity();
        applySystemBars();
        scheduleReflow();
        if (pollerRunning) maybeRecreateForNightMode();
    }

    @Override
    public void onBackPressed() {
        if (currentTab != 0) {
            switchTab(0);
            return;
        }
        super.onBackPressed();
    }

    @Override
    public void onRequestPermissionsResult(int requestCode, String[] permissions,
                                           int[] grantResults) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);
        if (requestCode == REQ_CAMERA) {
            boolean ok = grantResults.length > 0
                    && grantResults[0] == PackageManager.PERMISSION_GRANTED;
            appendLog(ok ? "相机权限已授予" : "相机权限被拒绝");
            refreshPermissionButtons();
        }
    }

    // ------------------------------------------------------------------
    // 主题 / 基础绘制
    // ------------------------------------------------------------------

    private boolean isCarNightNow() {
        try {
            return NightMode.isNight(this);
        } catch (Throwable t) {
            return (getResources().getConfiguration().uiMode
                    & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        }
    }

    private boolean maybeRecreateForNightMode() {
        if (recreatingTheme) return true;
        boolean nightNow = isCarNightNow();
        // Do not wait for the settings activity to be rebuilt to refresh the
        // live caption or the selected still-frame lighting comparison.
        if (activeProfile!=null && activeProfile.dialog.isShowing()
                && !activeProfile.copying && activeProfile.renderedNight!=nightNow) {
            activeProfile.render();
        }
        if (nightNow == nightMode || updateBusy || captureDialog != null || profileDialog != null
                || windowEditor != null && (windowEditor.draft.modified || live != null)) {
            return false;
        }
        Log.i(NIGHT_TAG, "车机昼夜变化：" + (nightMode ? "夜间→日间" : "日间→夜间")
                + "，重建设置界面");
        saveAdbEdits();
        recreatingTheme=true;
        recreate();
        return true;
    }

    private void applyPalette() {
        if (nightMode) {
            // P7 original night settings, sampled from the vehicle screenshot.
            cBg = 0xFF15161A;
            cSurface = 0xFF191A1F;
            cSurfaceAlt = 0xFF202125;
            cText = 0xFFC9CDD3;
            cSub = 0xFF85888D;
            cAccent = 0xFF089969;
            cOnAccent = 0xFFE7F5F0;
            cDivider = 0xFF2B2C31;
            cStroke = 0xFF232529;
            cTrackOff = 0xFF31333A;
            cThumbOn = cOnAccent;
            cThumbOff = 0xFFEBEBEC;
            cChipBg = cSurfaceAlt;
            cChipText = cText;
            cChipOff = cSurfaceAlt;
            cInput = cSurface;
            cDanger = 0xFFFF8A7A;
            cSwitchOn = cAccent;
            cButtonText = cText;
        } else {
            cBg = 0xFFEDF3EF;
            cSurface = 0xFFFFFFFF;
            cSurfaceAlt = 0xFFE1F3E9;
            cText = 0xFF0F1C16;
            cSub = 0xFF5F7065;
            cAccent = 0xFF16875D;
            cOnAccent = 0xFFFFFFFF;
            cDivider = 0xFFD9E5DD;
            cStroke = 0xFFD5E5DA;
            cTrackOff = 0xFFB5C8BD;
            cThumbOn = 0xFFFFFFFF;
            cThumbOff = 0xFFFFFFFF;
            cChipBg = 0xFFDDF1E4;
            cChipText = 0xFF0B7350;
            cChipOff = 0xFFE8F0EA;
            cInput = 0xFFF4FAF6;
            cDanger = 0xFFC04435;
            cSwitchOn = 0xFF2ABB7C;
            cButtonText = 0xFF12734F;
        }
    }

    private void applySystemBars() {
        Window window = getWindow();
        window.addFlags(WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS);
        window.setStatusBarColor(cBg);
        window.setNavigationBarColor(cBg);
        window.setBackgroundDrawable(new ColorDrawable(cBg));
        View decor = window.getDecorView();
        int flags = decor.getSystemUiVisibility();
        if (nightMode) {
            flags &= ~View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
            flags &= ~View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR;
        } else {
            flags |= View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
            flags |= View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR;
        }
        decor.setSystemUiVisibility(flags);
        showCarBars(window);
    }

    // A task can fill the available pane without requesting immersive mode.
    // IVI can reuse the same window and its previous flags after a split change.
    private static void showCarBars(Window window) {
        window.clearFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);
        View decor=window.getDecorView();
        final int hide=View.SYSTEM_UI_FLAG_FULLSCREEN | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                | View.SYSTEM_UI_FLAG_IMMERSIVE | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
                | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION;
        int flags=decor.getSystemUiVisibility();
        if((flags & hide)!=0) decor.setSystemUiVisibility(flags & ~hide);
        if(Build.VERSION.SDK_INT>=30) {
            android.view.WindowInsetsController bars=window.getInsetsController();
            if(bars!=null) bars.show(android.view.WindowInsets.Type.systemBars());
        }
    }

    private int currentWindowWidthPx() {
        int width = getResources().getDisplayMetrics().widthPixels;
        try {
            if (Build.VERSION.SDK_INT >= 30) {
                width = getWindowManager().getCurrentWindowMetrics().getBounds().width();
            }
        } catch (Throwable ignored) {
        }
        return width > 0 ? width : getResources().getDisplayMetrics().widthPixels;
    }

    /**
     * 让界面跟着窗口宽度缩放，但不再照搬参考 App 的 1.5 倍：
     * 本设置页顶部内容多，1.5 倍会让全屏首屏只能看到两行开关。
     * 这里改为 900dp 约 1.0 倍、1200dp 封顶 1.25 倍，800dp 左右用 0.95 倍；
     * 同时把字体额外放大从 1.08 收到 1.02，保持标题/分组/说明的层级。
     */
    private void updateUiMetrics(int widthPx) {
        enforceUiDensity();
        DisplayMetrics dm = getResources().getDisplayMetrics();
        int width = widthPx > 0 ? widthPx : dm.widthPixels;
        windowWidthPx = width;
        layout = new SettingsLayout(width);
        float widthDp = width / Math.max(1f, dm.density);
        uiScale = Math.max(0.95f, Math.min(1.25f, widthDp / 900f));
        fontScale = uiScale * 1.02f;
    }

    private float fontSp(float baseSp) {
        return baseSp * fontScale;
    }

    /**
     * 车机 Android 12 上 attachBaseContext 的 192dpi 没有生效：实测窗口仍是
     * 0.9 密度（144dpi），导致整个页面只有预览尺寸的 75%。这里在开始排版前
     * 强制把资源密度和 scaledDensity 拉回设计的 1.2（192dpi）。窗口宽度仍按
     * 物理像素测量，然后由 uiScale 负责全屏 / 窄窗缩放。
     */
    private void enforceUiDensity() {
        try {
            DisplayMetrics dm = getResources().getDisplayMetrics();
            float before = dm.density;
            boolean changed = false;
            if (Math.abs(dm.density - 1.2f) > 0.002f) {
                dm.density = 1.2f;
                changed = true;
            }
            if (Math.abs(dm.scaledDensity - dm.density) > 0.002f) {
                dm.scaledDensity = dm.density;
                changed = true;
            }
            if (dm.densityDpi != 192) {
                dm.densityDpi = 192;
                changed = true;
            }
            if (getResources().getConfiguration().densityDpi != 192) {
                getResources().getConfiguration().densityDpi = 192;
            }
            if (changed) {
                Log.i(TAG, "UI density " + before + " -> " + dm.density
                        + " (" + dm.densityDpi + "dpi)");
            }
        } catch (Throwable t) {
            Log.w(TAG, "enforceUiDensity failed", t);
        }
    }

    private int dp(float value) {
        return Math.round(value * getResources().getDisplayMetrics().density * uiScale);
    }

    private GradientDrawable rounded(int fill, int stroke, float radiusDp) {
        GradientDrawable d = new GradientDrawable();
        d.setShape(GradientDrawable.RECTANGLE);
        d.setColor(fill);
        d.setCornerRadius(dp(radiusDp));
        if (stroke != 0) {
            d.setStroke(Math.max(1, dp(1)), stroke);
        }
        return d;
    }

    private TextView text(String value, float size, int color, boolean bold) {
        TextView tv = new TextView(this);
        tv.setText(value);
        tv.setTextSize(fontSp(size));
        tv.setTextColor(color);
        if (bold) {
            tv.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        }
        return tv;
    }

    private View divider() {
        View v = new View(this);
        v.setBackgroundColor(cDivider);
        return v;
    }

    // These sizes are already scaled to the actual pane width in SettingsLayout.
    private static final Typeface MEDIUM = Typeface.create("sans-serif-medium", Typeface.NORMAL);

    private TextView settingText(String value, int pixels, int color, boolean medium) {
        TextView view = new TextView(this);
        view.setText(value);
        view.setTextSize(TypedValue.COMPLEX_UNIT_PX, pixels);
        view.setTextColor(color);
        if (medium) view.setTypeface(MEDIUM);
        return view;
    }

    private void addSection(LinearLayout parent, String title) {
        TextView tv = settingText(title, layout.sectionSize, nightMode ? cSub : cAccent, true);
        tv.setPadding(dp(16), 0, 0, 0);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(20);
        lp.bottomMargin = dp(8);
        parent.addView(tv, lp);
    }

    private LinearLayout makeCard() {
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(16), dp(4), dp(16), dp(4));
        card.setBackground(rounded(cSurface, cStroke, 18f));
        return card;
    }

    private void addCardDivider(LinearLayout card) {
        if (card.getChildCount() > 0) {
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(1)));
            card.addView(divider(), lp);
        }
    }

    private Switch makeSwitch() {
        int width = layout.switchWidth;
        int height = width / 2;
        int inset = Math.round(height * 0.14f);
        return new ScaledSwitch(this, width, height, height - 2 * inset, inset,
                cSwitchOn, cTrackOff, cThumbOn, cThumbOff);
    }

    private LinearLayout settingTile(String title, TextView d, View control, int controlHeight) {
        LinearLayout tile = new LinearLayout(this);
        tile.setOrientation(LinearLayout.VERTICAL);
        int inset=Math.max(14,px(20));
        tile.setPadding(inset, dp(10), inset, dp(10));
        tile.setBackground(rounded(cSurface, cStroke, 16f));
        tile.setMinimumHeight(Math.max(104,px(126)));
        if (control instanceof Switch) control.setContentDescription(title);

        LinearLayout top = new LinearLayout(this);
        top.setOrientation(LinearLayout.HORIZONTAL);
        top.setGravity(Gravity.CENTER_VERTICAL);
        top.addView(settingText(title, layout.titleSize, cText, true),
                new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        LinearLayout.LayoutParams controlLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, controlHeight);
        controlLp.leftMargin = dp(8);
        top.addView(control, controlLp);
        tile.addView(top, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        d.setLineSpacing(0f, 1.15f);
        LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        dlp.topMargin = dp(6);
        tile.addView(d, dlp);
        return tile;
    }

    private LinearLayout makeSwitchTile(String title, String desc, final Switch sw) {
        return makeSwitchTile(title,settingText(desc,layout.bodySize,cSub,false),sw);
    }

    private LinearLayout makeSwitchTile(String title, TextView desc, final Switch sw) {
        LinearLayout tile = settingTile(title, desc, sw, ViewGroup.LayoutParams.WRAP_CONTENT);
        tile.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (sw.isEnabled()) {
                    sw.toggle();
                }
            }
        });
        return tile;
    }

    /** 与开关卡片同尺寸的控制卡片（例如畸变强度）。 */
    private LinearLayout makeControlTile(String title, String desc, Button control) {
        control.setTextSize(TypedValue.COMPLEX_UNIT_PX, layout.actionSize);
        LinearLayout tile=settingTile(title,settingText(desc,layout.bodySize,cSub,false),
                control, Math.max(dp(40), layout.switchWidth / 2));
        tile.setOnClickListener(v -> { if(control.isEnabled()) control.performClick(); });
        return tile;
    }

    private void addTileRow(LinearLayout parent, View left, View right) {
        if (layout.singleColumn) {
            addFullWidthTile(parent, left);
            if (right != null) addFullWidthTile(parent, right);
            return;
        }
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setBaselineAligned(false);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rlp.topMargin = dp(10);
        parent.addView(row, rlp);
        LinearLayout.LayoutParams l = new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.MATCH_PARENT, 1f);
        l.rightMargin = dp(6);
        row.addView(left, l);
        if (right != null) {
            LinearLayout.LayoutParams r = new LinearLayout.LayoutParams(
                    0, ViewGroup.LayoutParams.MATCH_PARENT, 1f);
            r.leftMargin = dp(6);
            row.addView(right, r);
        } else {
            View space = new View(this);
            LinearLayout.LayoutParams r = new LinearLayout.LayoutParams(
                    0, ViewGroup.LayoutParams.MATCH_PARENT, 1f);
            r.leftMargin = dp(6);
            row.addView(space, r);
        }
    }

    private void addFullWidthTile(LinearLayout parent, View tile) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(10);
        parent.addView(tile, lp);
    }

    private Button makeButton(String label, boolean primary) {
        Button b = new Button(this);
        b.setAllCaps(false);
        b.setText(label);
        b.setTextSize(fontSp(16f));
        b.setGravity(Gravity.CENTER);
        b.setTextColor(primary ? cOnAccent : cButtonText);
        b.setElevation(0f);
        b.setBackground(rounded(primary ? cAccent : cSurfaceAlt, 0, 14f));
        b.setPadding(dp(14), 0, dp(14), 0);
        return b;
    }

    private void styleExpandButton(Button button, boolean expanded) {
        button.setText(expanded ? "收起  ∧" : "展开  ∨");
        button.setTextColor(expanded ? green() : cOnAccent);
        button.setBackground(rounded(expanded ? cSurfaceAlt : cAccent, 0, 13));
    }

    private void addButtonRow(LinearLayout card, String title, String desc,
                              String buttonLabel, View.OnClickListener listener) {
        addCardDivider(card);
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(0, dp(10), 0, dp(10));
        LinearLayout texts = new LinearLayout(this);
        texts.setOrientation(LinearLayout.VERTICAL);
        texts.addView(settingText(title, layout.titleSize, cText, true));
        if (desc != null && !desc.isEmpty()) {
            texts.addView(settingText(desc, layout.bodySize, cSub, false));
        }
        row.addView(texts, new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        Button b = makeButton(buttonLabel, false);
        b.setTextSize(TypedValue.COMPLEX_UNIT_PX, layout.actionSize);
        b.setMinHeight(dp(44));
        b.setOnClickListener(listener);
        row.addView(b, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, dp(46)));
        row.setOnClickListener(listener);
        card.addView(row);
    }

    private void addButtonPair(LinearLayout card, String left, View.OnClickListener leftClick,
                               String right, View.OnClickListener rightClick) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setPadding(0, dp(7), 0, dp(7));
        Button b1 = makeButton(left, false);
        Button b2 = makeButton(right, false);
        LinearLayout.LayoutParams p1 = new LinearLayout.LayoutParams(
                0, dp(56), 1f);
        p1.rightMargin = dp(6);
        b1.setOnClickListener(leftClick);
        b2.setOnClickListener(rightClick);
        row.addView(b1, p1);
        LinearLayout.LayoutParams p2 = new LinearLayout.LayoutParams(
                0, dp(56), 1f);
        p2.leftMargin = dp(6);
        row.addView(b2, p2);
        card.addView(row);
    }

    private void addDescriptionRow(LinearLayout card, String value) {
        TextView tv = settingText(value, layout.detailSize, cSub, false);
        tv.setLineSpacing(0f, 1.17f);
        tv.setPadding(0, dp(12), 0, dp(10));
        card.addView(tv);
    }

    private String currentLinkStatus() {
        return SettingsLayout.linkStatus(linkOn,linkRequested,linkOn ? OverlayGuard.status() : "");
    }

    private void renderStatusChip() {
        if (tvLinkState == null) return;
        String status=currentLinkStatus();
        if (linkHint!=null) {
            boolean failed=OverlayGuard.ADB_ERROR.equals(status);
            String hint=failed ? "连续 3 次读取失败，请检查 ADB 地址、端口和授权" : LINK_HINT;
            if (!hint.contentEquals(linkHint.getText())) {
                linkHint.setText(hint);
                linkHint.setTextColor(failed ? cDanger : secondary());
            }
        }
        if (status.equals(tvLinkState.getTag())) return;
        tvLinkState.setTag(status);
        boolean normal="信号正常".equals(status);
        boolean bad=status.contains("异常") || status.contains("超时");
        statusText(tvLinkState, "●  ", status, normal ? green() : bad ? cDanger : cSub);
    }

    // ------------------------------------------------------------------
    // 一级页面骨架
    // ------------------------------------------------------------------

    private void clearUiRefs() {
        tvLinkState = null;
        tvLog = null;
        tvProbe = null;
        tvHealth = tvTiming = null;
        tvHealthState = tvHealthBrief = null;
        btnDewarpStrength = null;
        btnOverlayPerm = null;
        btnCameraPerm = null;
        etHost = null;
        etPort = null;
        swLink = null;
        swBright = null;
        swDewarp = null;
        windowEditor=null;
        permissionCard=lockRow=null;
        nightLock=legacyLight=null;
        smartLevels=null;
        classicOptions=null;
        grantAction=null;
        grantTitle=grantHint=linkHint=lockHint=advancedState=null;
        expandPicture=null;
        updateHeadline=updateSub=updateStatus=updateNotesTitle=updateNotes=null;
        updateProgressText=updateSourceHint=null;
        updateProgressBar=null;
        updateAction=updateMirrorButton=updateDirectButton=systemInstall=null;
        updateProgressBox=installOptions=sourceOptions=null;
        moreInstall=moreSource=moreVerify=verifyDetails=null;
        java.util.Arrays.fill(viewSummary,null);

        java.util.Arrays.fill(viewAction,null);
        swHazard = null;
        swBsd = null;
        swBsdAuto = swBsdKeep = null;
        swBsdAlways = null;
        swBsdRed = null;
        swPark = null;
        parkNote = bsdAlwaysHint = null;
        swSound = null;
    }

    private static final int TITLE_HEIGHT = 74, FIRST_ROW_GAP = 10;

    // The legacy dual-camera screen is a ScrollView. Reserve space on its
    // parent so controls cannot scroll back into the head unit's dead strip.
    public static void insetCameraPreview(Activity activity) {
        View content = activity.findViewById(android.R.id.content);
        if (content == null) return;
        content.addOnLayoutChangeListener((v,l,t,r,b,ol,ot,or,ob) -> {
            int width = r-l;
            if (width <= 0) return;
            int top = SettingsLayout.SAFE_TOP;
            if (v.getPaddingTop()!=top) v.setPadding(v.getPaddingLeft(),top,v.getPaddingRight(),v.getPaddingBottom());
        });
    }

    private LinearLayout previewPage(Dialog dialog, String title, String subtitle) {
        LinearLayout page = new LinearLayout(this);
        page.setOrientation(LinearLayout.VERTICAL);
        page.setBackgroundColor(cBg);
        int titleHeight=dp(TITLE_HEIGHT), rule=Math.max(1,dp(1)), gap=dp(FIRST_ROW_GAP);
        page.setPadding(0,SettingsLayout.previewTop(titleHeight,rule,gap),0,dp(12));
        LinearLayout heading = new LinearLayout(this);
        heading.setOrientation(LinearLayout.VERTICAL);
        heading.setGravity(Gravity.CENTER_VERTICAL);
        heading.setBackgroundColor(cSurface);
        heading.setPadding(dp(20),0,dp(20),0);
        heading.addView(text(title,20,cText,true));
        heading.addView(text(subtitle+"   ·   熊猫版 "+ReleaseInfo.VERSION,13,cSub,false));
        heading.setMinimumHeight(titleHeight);
        page.addView(heading,new LinearLayout.LayoutParams(-1,ViewGroup.LayoutParams.WRAP_CONTENT));
        page.addView(divider(),new LinearLayout.LayoutParams(-1,rule));
        LinearLayout area = new LinearLayout(this);
        area.setOrientation(LinearLayout.VERTICAL);
        area.setPadding(dp(16),gap,dp(16),0);
        page.addView(area,new LinearLayout.LayoutParams(-1,0,1));
        dialog.setContentView(page);
        return area;
    }

    private void buildUi() {
        dismissViewMenu();
        poller.removeCallbacks(reflow);
        if (windowEditor!=null) endPreview();
        clearUiRefs();
        root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(cBg);
        root.addView(buildHeader(), new LinearLayout.LayoutParams(-1, layout.headerHeight));
        LinearLayout shell = new LinearLayout(this);
        shell.setOrientation(LinearLayout.HORIZONTAL);
        shell.setBackgroundColor(cBg);

        shell.addView(buildSidebar(), new LinearLayout.LayoutParams(layout.navigation,
                ViewGroup.LayoutParams.MATCH_PARENT));

        LinearLayout right = new LinearLayout(this);
        right.setOrientation(LinearLayout.VERTICAL);
        right.setBackgroundColor(cBg);
        right.setPadding(0, 0, layout.end, 0);
        final ScrollView scroll = new ScrollView(this);
        pageScroll=scroll;
        scroll.setFillViewport(true);
        scroll.setBackgroundColor(cBg);
        LinearLayout content;
        if (currentTab == 0) content=buildPictureTab();
        else if (currentTab == 1) content=buildWarningTab();
        else if (currentTab == 3) content=buildWindowTab();
        else if (currentTab == SettingsLayout.UPDATE_TAB) content=buildUpdateTab();
        else content=buildSystemTab();
        content.setPadding(0,0,0,dp(16));
        scroll.addView(content, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        right.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        shell.addView(right, new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.MATCH_PARENT, 1f));

        root.addView(shell, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        setContentView(root);
        attachResizeWatcher();

        refreshStates();
        refreshPermissionButtons();
        if (currentTab == 2) {
            refreshProbePanel();
        }
        renderLog();
        renderStatusChip();
    }

    // Permission shortcuts and connection details on the system page.
    private Button topAction(String title) {
        Button button = makeButton(title, false);
        button.setTypeface(MEDIUM);
        button.setTextSize(TypedValue.COMPLEX_UNIT_PX, layout.actionSize);
        button.setLetterSpacing(0);
        button.setMaxLines(1);
        button.setPadding(8, 0, 8, 0);
        if (Build.VERSION.SDK_INT >= 26) {
            button.setAutoSizeTextTypeUniformWithConfiguration(12, layout.actionSize, 1,
                    TypedValue.COMPLEX_UNIT_PX);
        }
        return button;
    }

    private View buildTopPanel() {
        LinearLayout top = new LinearLayout(this);
        top.setOrientation(LinearLayout.VERTICAL);
        top.setBackgroundColor(cBg);
        top.setPadding(0, dp(FIRST_ROW_GAP), 0, dp(14));


        btnOverlayPerm = topAction("悬浮窗权限");
        btnOverlayPerm.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (hasOverlay()) {
                    Toast.makeText(SettingsActivity.this, "悬浮窗权限已授予",
                            Toast.LENGTH_SHORT).show();
                } else {
                    try {
                        startActivity(new Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                                Uri.parse("package:" + getPackageName())));
                    } catch (Throwable t) {
                        Toast.makeText(SettingsActivity.this,
                                "无法打开悬浮窗授权页：" + t, Toast.LENGTH_SHORT).show();
                    }
                }
            }
        });
        btnCameraPerm = topAction("相机权限");
        btnCameraPerm.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (checkSelfPermission("android.permission.CAMERA")
                        == PackageManager.PERMISSION_GRANTED) {
                    Toast.makeText(SettingsActivity.this, "相机权限已授予",
                            Toast.LENGTH_SHORT).show();
                } else {
                    requestPermissions(new String[]{"android.permission.CAMERA"}, REQ_CAMERA);
                }
            }
        });
        LinearLayout permRow = new LinearLayout(this);
        permRow.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams p1 = new LinearLayout.LayoutParams(0, layout.actionHeight, 1f);
        p1.rightMargin = dp(6);
        permRow.addView(btnOverlayPerm, p1);
        LinearLayout.LayoutParams p2 = new LinearLayout.LayoutParams(0, layout.actionHeight, 1f);
        p2.leftMargin = dp(6);
        p2.rightMargin = dp(6);
        permRow.addView(btnCameraPerm, p2);

        LinearLayout.LayoutParams permLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        top.addView(permRow, permLp);


        etHost = makeInput("127.0.0.1", InputType.TYPE_CLASS_TEXT);
        etPort = makeInput("5050", InputType.TYPE_CLASS_NUMBER);
        etHost.setText(prefs.getString(K_HOST, "127.0.0.1"));
        etPort.setText(String.valueOf(prefs.getInt(K_PORT, 5050)));
        attachSaveWatcher(etHost);
        attachSaveWatcher(etPort);
        LinearLayout adbRow = new LinearLayout(this);
        adbRow.setOrientation(LinearLayout.HORIZONTAL);
        adbRow.setGravity(Gravity.CENTER_VERTICAL);
        TextView adbLabel = settingText("ADB 地址", layout.bodySize, cSub, true);
        adbLabel.setPadding(0, dp(8), 0, dp(4));
        top.addView(adbLabel);
        LinearLayout.LayoutParams hp = new LinearLayout.LayoutParams(0, dp(44), 1f);
        hp.rightMargin = dp(6);
        adbRow.addView(etHost, hp);
        LinearLayout.LayoutParams pp = new LinearLayout.LayoutParams(0, dp(44), 1f);
        pp.leftMargin = dp(6);
        adbRow.addView(etPort, pp);
        top.addView(adbRow);

        TextView hint2 = settingText(
                "地址自动保存。首次连接使用本机独立密钥，可能需要重新确认 ADB 授权。请仅连接自己的车机。",
                layout.detailSize, cSub, false);
        hint2.setLineSpacing(0f, 1.15f);
        hint2.setPadding(0, dp(6), 0, dp(2));
        top.addView(hint2);
        return top;
    }

    private void attachSaveWatcher(EditText et) {
        et.addTextChangedListener(new TextWatcher() {
            @Override
            public void beforeTextChanged(CharSequence s, int start, int count, int after) {
            }

            @Override
            public void onTextChanged(CharSequence s, int start, int before, int count) {
            }

            @Override
            public void afterTextChanged(Editable s) {
                saveAdbEdits();
            }
        });
    }

    // Use the attached pane after the transition. Launcher metrics may still
    // refer to the old task or the whole display while the divider moves.
    private void attachResizeWatcher() {
        root.addOnLayoutChangeListener((v,l,t,r,b,ol,ot,or,ob) -> {
            if (v==root && (r-l!=or-ol || b-t!=ob-ot)) scheduleReflow();
        });
    }

    private void scheduleReflow() {
        poller.removeCallbacks(reflow);
        if (windowStarted && root!=null) poller.postDelayed(reflow,160L);
    }

    private final Runnable reflow=() -> {
        if (!windowStarted || isDestroyed() || isFinishing() || recreatingTheme
                || root==null || !root.isAttachedToWindow()) return;
        int w=root.getWidth(),h=root.getHeight();
        if (w<=0 || h<=0) return;
        boolean rebuild=SettingsLayout.needsReflow(windowWidthPx,w,h);
        if (!rebuild && (w!=loggedWidth || h!=loggedHeight)) {
            loggedWidth=w;
            loggedHeight=h;
            recordPane(layout.singleColumn?"单列":"双列");
        }
        if (!rebuild) return;
        int y=pageScroll.getScrollY();
        recordPane("尺寸变化");
        saveAdbEdits();
        updateUiMetrics(w);
        buildUi();
        ScrollView page=pageScroll;
        if (y>0) page.post(() -> { if (page==pageScroll) page.scrollTo(0,y); });
        if (pollerRunning) refreshDynamic();
    };

    // Keep only recent app window sizes and lifecycle events, even if the
    // launcher stops the task and the user must reopen it to inspect the log.
    private void recordPane(String event) {
        if (prefs==null || root==null) return;
        String bounds=root.getWidth()>0 && root.getHeight()>0
                ?root.getWidth()+"×"+root.getHeight():"待布局";
        String row=logTime()+" "+event+" "+bounds
                +" · 系统宽 "+currentWindowWidthPx();
        String rows=SettingsLayout.addWindowEvent(prefs.getString(PANE_EVENTS,""),row);
        prefs.edit().putString(PANE_EVENTS,rows).apply();
        Log.i("P7Pane",row);
        renderLog();
    }

    private EditText makeInput(String hint, int inputType) {
        EditText et = new EditText(this);
        et.setHint(hint);
        et.setHintTextColor(cSub);
        et.setTextColor(cText);
        et.setTextSize(TypedValue.COMPLEX_UNIT_PX, layout.actionSize);
        et.setInputType(inputType);
        et.setSingleLine(true);
        et.setPadding(dp(12), 0, dp(12), 0);
        et.setBackground(rounded(cInput, cStroke, 12f));
        return et;
    }

    private int px(int value) { return Math.round(value*Math.min(1f,windowWidthPx/1440f)); }
    private int green() { return nightMode ? 0xff50d2a0 : 0xff087351; }
    private int secondary() { return nightMode ? 0xff999da5 : cSub; }

    private TextView line(String label,int size,int ink,boolean medium) {
        TextView t=settingText(label,size,ink,medium);
        t.setSingleLine(true);
        t.setHorizontallyScrolling(false);
        t.setIncludeFontPadding(false);
        t.setGravity(Gravity.START|Gravity.CENTER_VERTICAL);
        t.setEllipsize(android.text.TextUtils.TruncateAt.END);
        if (size>13) t.setAutoSizeTextTypeUniformWithConfiguration(13,size,1,TypedValue.COMPLEX_UNIT_PX);
        return t;
    }

    private void statusText(TextView view,String icon,String label,int color) {
        android.text.SpannableString styled=new android.text.SpannableString(icon+label);
        styled.setSpan(new android.text.style.ForegroundColorSpan(color),0,icon.length(),0);
        view.setText(styled);
    }

    private LinearLayout creditRow(boolean panda) {
        LinearLayout row=new LinearLayout(this);
        row.setOrientation(LinearLayout.VERTICAL);
        LinearLayout names=new LinearLayout(this);
        TextView author=line(panda?SettingsLayout.PANDA:SettingsLayout.ORIGINAL,layout.authorSize,secondary(),false);
        TextView url=line(panda?SettingsLayout.PANDA_URL:SettingsLayout.ORIGINAL_URL,layout.urlSize,secondary(),false);
        TextView note=line(panda?SettingsLayout.SUPPORT:SettingsLayout.FREE,layout.noteSize,cText,false);
        note.setGravity(Gravity.END|Gravity.CENTER_VERTICAL);
        names.addView(author,layout.authorWidth,-1);
        if (!layout.stackedCredits) {
            names.addView(line("│",layout.urlSize,secondary(),false),SettingsLayout.CREDIT_SEPARATOR,-1);
            names.addView(url,layout.urlWidth,-1);
        }
        names.addView(note,layout.noteWidth,-1);
        int lineHeight=layout.stackedCredits?layout.creditHeight/2:layout.creditHeight;
        row.addView(names,-1,lineHeight);
        if (layout.stackedCredits) row.addView(url,-1,lineHeight);
        return row;
    }

    private View buildHeader() {
        LinearLayout header=new LinearLayout(this);
        header.setOrientation(LinearLayout.VERTICAL);
        LinearLayout body=new LinearLayout(this);
        body.setPadding(layout.inset,SettingsLayout.SYSTEM_BAND,layout.end,6);
        header.addView(body,-1,layout.headerHeight-18);
        LinearLayout identity=new LinearLayout(this);
        identity.setGravity(Gravity.CENTER_VERTICAL);
        ImageView logo=new ImageView(this);
        logo.setImageDrawable(getApplicationInfo().loadIcon(getPackageManager()));
        logo.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        identity.addView(logo,layout.logo,layout.logo);
        LinearLayout brand=new LinearLayout(this);
        brand.setOrientation(LinearLayout.VERTICAL);
        brand.setPadding(layout.logoGap,0,px(12),0);
        brand.addView(line("P7全视影像",Math.max(19,px(32)),cText,true),-1,48);
        brand.addView(line("熊猫版  │  "+ReleaseInfo.VERSION,Math.max(15,px(23)),secondary(),false),-1,40);
        identity.addView(brand,-1,-2);
        body.addView(identity,layout.brandWidth-layout.inset,-1);
        LinearLayout info=new LinearLayout(this);
        info.setOrientation(LinearLayout.VERTICAL);
        body.addView(info,new LinearLayout.LayoutParams(0,-1,1));
        info.addView(creditRow(false),-1,layout.creditHeight);
        info.addView(creditRow(true),-1,layout.creditHeight);
        LinearLayout status=new LinearLayout(this);
        tvLinkState=line("",layout.sectionSize,cText,false);
        overlayState=line("",layout.sectionSize,cText,false);
        cameraState=line("",layout.sectionSize,cText,false);
        for(TextView v:new TextView[]{tvLinkState,overlayState,cameraState})
            status.addView(v,new LinearLayout.LayoutParams(0,-1,1));
        info.addView(status,-1,SettingsLayout.STATUS_ROW);
        LinearLayout.LayoutParams border=new LinearLayout.LayoutParams(-1,1);
        border.setMargins(layout.inset,0,layout.end,0);
        header.addView(divider(),border);
        return header;
    }

    private View buildSidebar() {
        ScrollView viewport = new ScrollView(this);
        viewport.setFillViewport(true);
        viewport.setVerticalScrollBarEnabled(false);
        LinearLayout side = new LinearLayout(this);
        side.setOrientation(LinearLayout.VERTICAL);
        side.setPadding(layout.inset, 0, layout.inset, dp(18));
        side.setBackgroundColor(cBg);

        for (int i = 0; i < SettingsLayout.ORDER.length; i++) {
            final int index = SettingsLayout.ORDER[i];
            LinearLayout item = makeSidebarItem(index, SettingsLayout.TITLES[index], index == currentTab);
            item.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    switchTab(index);
                }
            });
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, layout.rowHeight);
            lp.topMargin = i == 0 ? 0 : layout.rowGap;
            side.addView(item, lp);
        }
        side.addView(new View(this), new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        viewport.addView(side, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        return viewport;
    }

    private LinearLayout makeSidebarItem(int tab, String title, boolean selected) {
        LinearLayout item = new LinearLayout(this);
        item.setOrientation(LinearLayout.HORIZONTAL);
        item.setGravity(Gravity.CENTER_VERTICAL);
        item.setPadding(layout.iconInset, 0, 0, 0);
        item.setSelected(selected);
        item.setFocusable(true);
        item.setContentDescription(title);
        item.setBackground(rounded(selected ? cSurfaceAlt : 0, 0, 19f));
        int ink = selected ? (nightMode ? cText : cAccent) : cSub;
        SidebarIcon icon = new SidebarIcon(this, tab, ink);
        if (tab==SettingsLayout.UPDATE_TAB) {
            updateIcon=icon;
            refreshUpdateBadge();
        }
        LinearLayout.LayoutParams iconLp = new LinearLayout.LayoutParams(layout.icon, layout.icon);
        iconLp.rightMargin = Math.max(4, layout.labelInset - layout.iconInset - layout.icon);
        item.addView(icon, iconLp);
        TextView label = settingText(title, layout.labelSize, ink, true);
        label.setIncludeFontPadding(false);
        label.setLetterSpacing(0.02f);
        label.setSingleLine();
        label.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        item.addView(label);
        return item;
    }

    private void switchTab(int tab) {
        tab = SettingsLayout.validTab(tab);
        if (tab == currentTab) {
            if (tab==SettingsLayout.UPDATE_TAB) pageScroll.smoothScrollTo(0,0);
            return;
        }
        if (windowEditor!=null) {
            endPreview();
            if(windowEditor.draft.modified) {
                final int target=tab;
                new AlertDialog.Builder(this).setTitle("窗口布局尚未保存")
                    .setNegativeButton("继续编辑",null)
                    .setPositiveButton("放弃修改",(d,w)->leaveWindows(target)).show();
                return;
            }
        }
        windowDraft=null;
        if (currentTab==SettingsLayout.UPDATE_TAB) cancelPendingAdb();
        saveAdbEdits();
        currentTab = tab;
        buildUi();
        refreshDynamic();
    }

    private LinearLayout vertical() {
        LinearLayout box=new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        return box;
    }

    private LinearLayout homeRow(String title,String description,View action,int height) {
        LinearLayout row=new LinearLayout(this);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setMinimumHeight(px(height));
        row.setPadding(px(40),px(12),px(40),px(12));
        LinearLayout labels=vertical();
        labels.addView(line(title,Math.max(layout.titleSize,px(28)),cText,true),-1,Math.max(31,px(42)));
        if(description!=null) {
            TextView detail=settingText(description,Math.max(layout.bodySize,px(22)),secondary(),false);
            detail.setMinHeight(Math.max(25,px(40)));
            detail.setGravity(Gravity.CENTER_VERTICAL);
            labels.addView(detail,-1,-2);
        }
        labels.setPadding(0,0,Math.max(10,px(16)),0);
        if(action instanceof Switch) action.setContentDescription(title);
        row.addView(labels,new LinearLayout.LayoutParams(0,-2,1));
        row.addView(action);
        if(action instanceof Switch) row.setOnClickListener(v->{
            if(action.isEnabled()) ((Switch)action).toggle();
        });
        return row;
    }

    private int sz(int v){return Math.round(v*Math.max(.79f,Math.min(1.08f,windowWidthPx/1440f)));}
    private LinearLayout.LayoutParams fill(float weight) {return new LinearLayout.LayoutParams(0,-1,weight);}
    private LinearLayout rail() {
        LinearLayout row=new LinearLayout(this);
        row.setGravity(Gravity.CENTER_VERTICAL);
        return row;
    }
    private Button touch(String label,boolean primary,View.OnClickListener action){
        Button b=topAction(label);
        b.setTextColor(primary?cOnAccent:cText);
        b.setBackground(rounded(primary?cAccent:cSurfaceAlt,0,13));
        b.setPadding(sz(10),0,sz(10),0);
        b.setOnClickListener(action);
        return b;
    }
    private LinearLayout picker(String a,String b,int selected,java.util.function.IntConsumer onPick,boolean accent){
        LinearLayout row=rail();
        row.setBackground(rounded(nightMode?0xff101215:0xffe2e6ea,0,15));
        int p=sz(5);row.setPadding(p,p,p,p);
        for(int i=0;i<2;i++){
            final int index=i;
            boolean active=i==selected;
            Button btn=topAction(i==0?a:b);
            btn.setTextSize(TypedValue.COMPLEX_UNIT_PX,sz(24));
            btn.setBackground(rounded(active?(accent?cAccent:(nightMode?0xff34393e:0xffffffff)):0x00000000,0,12));
            btn.setTextColor(active?(accent?(0xffffffff):green()):secondary());
            btn.setSelected(active);
            btn.setOnClickListener(v->onPick.accept(index));
            row.addView(btn,fill(1));
        }
        return row;
    }
    private LinearLayout framingBar(){
        LinearLayout row=rail();
        row.setPadding(px(20),0,px(8),0);
        row.addView(line("主窗取景方式",Math.max(px(27),layout.titleSize),cText,true),fill(1));
        row.addView(picker("预设视野","自由布局",prefs.getBoolean(K_FISHEYE,false)?0:1,i->{
            if(manualEditorBusy() || prefs.getBoolean(K_FISHEYE,false)==(i==0)) return;
            ProfileStore.setFree(prefs,i==1);
            windowDraft=null;
            buildUi();refreshDynamic();refreshStates();
        },true),Math.min(sz(386),Math.max(185,px(455))),sz(68));
        return row;
    }

    private LinearLayout perspective(int side) {
        LinearLayout card=vertical();
        card.setBackground(rounded(cSurface,cStroke,16));
        ImageView road=new ImageView(this);
        try(java.io.InputStream in=getAssets().open(side==0?"left.png":"right.png")){
            road.setImageBitmap(android.graphics.BitmapFactory.decodeStream(in));
        }catch(java.io.IOException e){Log.w(TAG,"View illustration unavailable",e);}
        road.setScaleType(ImageView.ScaleType.FIT_CENTER);
        card.setPadding(px(30),px(9),px(30),px(14));
        card.addView(road,-1,px(116));
        LinearLayout title=rail();
        title.addView(line(side==0?"左侧视角":"右侧视角",layout.titleSize,cText,true),fill(1));
        viewAction[side]=line("",layout.bodySize,green(),false);
        viewAction[side].setGravity(Gravity.END|Gravity.CENTER_VERTICAL);
        title.addView(viewAction[side],fill(1));
        card.addView(title,-1,Math.max(34,px(53)));
        viewSummary[side]=line("",Math.max(16,px(22)),secondary(),false);
        card.addView(viewSummary[side],-1,Math.max(32,px(44)));
        card.setOnClickListener(v->{
            if(!hasOverlay() || !cameraGranted()) requestMissing();
            else if(!prefs.getBoolean(K_FISHEYE,false)) editSlot(side==0,false);
            else editProfiles(null,side==0);
        });
        return card;
    }

    private void pictureControls(LinearLayout content, LinearLayout advanced) {
        grantAction=makeButton("",true);
        grantAction.setLayoutParams(new LinearLayout.LayoutParams(px(257),px(74)));
        grantAction.setPadding(0,0,0,0);
        grantAction.setTextSize(TypedValue.COMPLEX_UNIT_PX,px(25));
        grantAction.setOnClickListener(v->requestMissing());
        LinearLayout grant=homeRow("","",grantAction,128);
        grant.setBackground(rounded(cSurface,cStroke,16));
        LinearLayout labels=(LinearLayout)grant.getChildAt(0);
        grantTitle=(TextView)labels.getChildAt(0);
        grantHint=(TextView)labels.getChildAt(1);
        permissionCard=grant;
        LinearLayout.LayoutParams grantLp=new LinearLayout.LayoutParams(-1,-2);
        grantLp.bottomMargin=Math.max(10,px(16));
        content.addView(grant,grantLp);
        LinearLayout master=homeRow("影像浮窗总开关",LINK_HINT,swLink,116);
        linkHint=(TextView)((LinearLayout)master.getChildAt(0)).getChildAt(1);
        master.setBackground(rounded(cSurface,cStroke,16));
        content.addView(master);
        content.addView(framingBar(),-1,sz(96));
        LinearLayout pair=new LinearLayout(this);
        pair.addView(perspective(0),new LinearLayout.LayoutParams(0,-2,1));
        pair.addView(new View(this),px(21),1);
        pair.addView(perspective(1),new LinearLayout.LayoutParams(0,-2,1));
        content.addView(pair);
        TextView quality=line("画质与显示",layout.sectionSize,secondary(),false);
        quality.setPadding(px(20),0,0,0);
        content.addView(quality,-1,Math.max(48,px(60)));
        LinearLayout group=vertical();
        group.setBackground(rounded(cSurface,cStroke,16));
        group.addView(homeRow("画质增强","自动提亮暗处、压低强光",swBright,103));
        group.addView(divider(),-1,1);
        LinearLayout levels=new LinearLayout(this);
        smartLevels=new Button[3];
        for(int i=0;i<3;i++) {
            final int level=i+1;
            Button b=smartLevels[i]=makeButton(AdaptiveTone.label(level),false);
            b.setPadding(0,0,0,0);
            b.setTextSize(TypedValue.COMPLEX_UNIT_PX,Math.max(16,px(24)));
            b.setOnClickListener(v->{
                prefs.edit().putInt(AdaptiveTone.LEVEL,level).apply();
                refreshStates();
            });
            if(i>0) levels.addView(new View(this),px(9),1);
            levels.addView(b,Math.max(58,px(110)),Math.max(48,px(70)));
        }
        LinearLayout lock=homeRow("增强强度","",levels,118);
        lockHint=(TextView)((LinearLayout)lock.getChildAt(0)).getChildAt(1);
        lockRow=lock;
        group.addView(lock);
        group.addView(divider(),-1,1);
        expandPicture=makeButton("",false);
        expandPicture.setTextSize(TypedValue.COMPLEX_UNIT_PX,layout.actionSize);
        expandPicture.setMinHeight(dp(44));
        expandPicture.setLayoutParams(new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, dp(46)));
        LinearLayout more=homeRow("高级画面设置","",expandPicture,116);
        advancedState=(TextView)((LinearLayout)more.getChildAt(0)).getChildAt(1);
        advanced.setVisibility(pictureExpanded?View.VISIBLE:View.GONE);
        View.OnClickListener toggle=v->{
            pictureExpanded=!pictureExpanded;
            advanced.setVisibility(pictureExpanded?View.VISIBLE:View.GONE);
            refreshStates();
            if(pictureExpanded) advanced.post(()->{
                if(advanced.isShown()) advanced.requestRectangleOnScreen(new android.graphics.Rect(
                        0,-more.getHeight(),advanced.getWidth(),
                        Math.min(advanced.getHeight(),Math.max(1,pageScroll.getHeight()-more.getHeight()))),false);
            });
        };
        more.setOnClickListener(toggle);
        expandPicture.setOnClickListener(toggle);
        group.addView(more);
        content.addView(group);
        content.addView(advanced);
    }


    private int daylightLevel() {
        return BrightnessAlgorithm.dayLevel(prefs.getInt(BrightnessAlgorithm.DAY_LEVEL,2));
    }

    private LinearLayout buildPictureTab() {
        LinearLayout content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        LinearLayout advanced=vertical();

        swBright = makeSwitch();

        swDewarp = makeSwitch();

        btnDewarpStrength = makeButton("强度：关", false);
        btnDewarpStrength.setMinimumWidth(dp(84));
        btnDewarpStrength.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                cycleDewarpStrength();
            }
        });

        // 浮窗总开关移到“画面与影像”的第一排，独占一张通栏卡片。
        swLink = makeSwitch();
        swLink.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                if (suppress) {
                    return;
                }
                lastLinkToggleAt = System.currentTimeMillis();
                if (isChecked) {
                    linkRequested = true;
                    enableLink();
                } else {
                    linkRequested = false;
                    linkEnabling = false;
                    linkAttempt.incrementAndGet();
                    ServiceBridge.stopLink(SettingsActivity.this);
                    linkOn = false;
                    appendLog("浮窗总开关已关闭");
                    renderStatusChip();
                }
            }
        });
        pictureControls(content,advanced);
        Switch upperSides=makeSwitch();
        upperSides.setChecked(ProfileStore.sideRow(prefs)==SideRow.UPPER);
        upperSides.setOnCheckedChangeListener((button,on)->{
            ProfileStore.setSideRow(prefs,on);
            refreshStates();
            appendLog(on?"左右取景已切换至上排":"左右取景已切换至下排");
        });
        addFullWidthTile(advanced,makeSwitchTile("镜头错位",
                "打灯显示前后影像打开开关",upperSides));
        boolean presetMode=prefs.getBoolean(K_FISHEYE,false);
        if(presetMode) {
            addFullWidthTile(advanced,
                    makeSwitchTile("畸变校正（实验）", "左右视角可分别调节，尚未实车标定", swDewarp));
            addFullWidthTile(advanced,
                    makeControlTile("校正强度", "在视角调节的「高级调节」中设置百分比", btnDewarpStrength));
        }

        Button daylight = makeButton("强度：" + LEVELS[daylightLevel()],false);
        daylight.setOnClickListener(v -> {
            int next = daylightLevel()%3+1;
            prefs.edit().putInt(BrightnessAlgorithm.DAY_LEVEL,next).apply();
            daylight.setText("强度：" + LEVELS[next]);
        });
        Switch compact = makeSwitch();
        compact.setChecked(prefs.getBoolean(SideView.COMPACT,true));
        compact.setOnCheckedChangeListener((v,on) -> prefs.edit().putBoolean(SideView.COMPACT,on).apply());
        legacyLight=makeSwitch();
        legacyLight.setOnCheckedChangeListener((v,on)->{
            if(suppress) return;
            prefs.edit().putBoolean(AdaptiveTone.LEGACY,on).apply();
            refreshStates();
        });
        View legacy=makeSwitchTile("兼容模式","使用 Ce1.39 昼夜提亮，关闭 GPU 分区增强",legacyLight);
        if(presetMode) addTileRow(advanced,legacy,
                makeSwitchTile("隐藏拖动提示","浮窗不显示「可拖动」文字",compact));
        else addFullWidthTile(advanced,legacy);
        nightLock=makeSwitch();
        nightLock.setChecked(prefs.getBoolean(BrightnessAlgorithm.NIGHT_LOCK,true));
        nightLock.setOnCheckedChangeListener((v,on)->prefs.edit().putBoolean(BrightnessAlgorithm.NIGHT_LOCK,on).apply());
        LinearLayout classic=vertical();
        classicOptions=classic;
        addTileRow(classic,
                makeControlTile("白天提亮强度","兼容模式下的白天提亮幅度",daylight),
                makeSwitchTile("夜间亮度锁定","使用固定夜间亮度曲线",nightLock));
        advanced.addView(classic);



        swBright.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                if (suppress) {
                    return;
                }
                prefs.edit().putInt(K_BRIGHT, isChecked ? 1 : 0).apply();
                appendLog("画质增强：" + (isChecked ? "开启" : "关闭"));
                refreshStates();
            }
        });
        swDewarp.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                if (suppress || !prefs.getBoolean(K_FISHEYE,false)) {
                    return;
                }
                if (isChecked) {
                    int previous = prefs.getInt("dewarp_last_level", 1);
                    prefs.edit().putInt(K_DEWARP, Math.min(3, Math.max(1, previous))).apply();
                } else {
                    prefs.edit().putInt("dewarp_last_level", prefs.getInt(K_DEWARP, 1))
                            .putInt(K_DEWARP, 0).apply();
                }
                appendLog("畸变校正：" + (isChecked ? "开启" : "关闭"));
                refreshStates();
            }
        });
        return content;
    }

    private void leaveWindows(int target) {
        if(windowEditor!=null) windowEditor.draft.modified=false;
        switchTab(target);
    }

    private boolean manualEditorBusy() {
        if(!LivePreview.manualEditorOpen()) return false;
        Toast.makeText(this,"请先点浮窗右下角「完成」，再切换布局",Toast.LENGTH_SHORT).show();
        return true;
    }

    private android.widget.PopupWindow viewMenu;
    private void dismissViewMenu() {
        if(viewMenu!=null) viewMenu.dismiss();
    }
    interface Pick {void choose(int index);}
    private void dropdown(Button anchor,String[] labels,int selected,Pick action) {
        dismissViewMenu();
        if(anchor==null || !anchor.isAttachedToWindow()) return;
        LinearLayout list=vertical();
        list.setBackground(rounded(cSurface,cStroke,16));
        list.setClipToOutline(true);
        int row=anchor.getHeight();
        int width=anchor.getWidth();
        android.widget.PopupWindow menu=new android.widget.PopupWindow(list,width,row*labels.length,true);
        menu.setBackgroundDrawable(new android.graphics.drawable.ColorDrawable(0));
        menu.setElevation(12);
        menu.setOutsideTouchable(true);
        menu.setInputMethodMode(android.widget.PopupWindow.INPUT_METHOD_NOT_NEEDED);
        for(int i=0;i<labels.length;i++) {
            final int index=i;
            boolean on=i==selected;
            Button b=topAction(labels[i]);
            b.setTextColor(on?cOnAccent:cText);
            b.setPadding(6,0,6,0);
            b.setSingleLine(true);
            b.setAutoSizeTextTypeUniformWithConfiguration(13,layout.actionSize,1,TypedValue.COMPLEX_UNIT_PX);
            b.setBackground(rounded(on?cAccent:cSurface,0,12));
            b.setSelected(on);
            b.setOnClickListener(v->{menu.dismiss();action.choose(index);});
            list.addView(b,-1,row);
        }
        viewMenu=menu;
        menu.setOnDismissListener(()->{if(viewMenu==menu) viewMenu=null;});
        menu.showAsDropDown(anchor,0,4,Gravity.START);
    }


    private void manualWindows(LinearLayout content) {
        LinearLayout card=makeCard();
        TextView title=settingText("自由布局 · 四个窗口分别记忆位置",layout.titleSize,cText,true);
        title.setPadding(0,dp(12),0,dp(6));
        card.addView(title);
        addCardDivider(card);
        for(int i=0;i<SettingsLayout.MANUAL_STEPS.length;i++) {
            TextView step=settingText((i+1)+"    "+SettingsLayout.MANUAL_STEPS[i],layout.bodySize,secondary(),false);
            step.setPadding(0,dp(8),0,dp(8));
            card.addView(step);
        }
        content.addView(card);
        LinearLayout options=makeCard();
        addButtonRow(options,"同步主副窗大小","将主窗的宽度和高度应用到副窗。","同步大小",v->{
            ServiceBridge.syncSlotSize(this);
            appendLog("已请求同步主副窗大小");
            Toast.makeText(this,"已请求同步主副窗大小",Toast.LENGTH_SHORT).show();
        });
        addButtonRow(options,"复位自由布局","恢复主副窗的默认位置和尺寸。","复位",v->
            new AlertDialog.Builder(this).setTitle("复位自由布局？")
                    .setMessage("将恢复主副窗的默认位置和尺寸。")
                    .setNegativeButton("取消",null)
                    .setPositiveButton("复位",(d,w)->ServiceBridge.resetSlotGeometry(this)).show());
        addFullWidthTile(content,options);
    }

    private LinearLayout buildWindowTab() {
        LinearLayout content=vertical();
        boolean fish=prefs.getBoolean(K_FISHEYE,false);
        if(fish) windowEditor=new WindowEditor();
        LinearLayout shortcuts=new LinearLayout(this);
        shortcuts.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout pair=null;
        String[] names={"编辑左主窗","编辑右主窗","编辑左副窗","编辑右副窗"};
        for(int i=0;i<4;i++) {
            boolean left=i%2==0, warning=i>=2;
            if(left) {
                pair=new LinearLayout(this);
                pair.setGravity(Gravity.CENTER_VERTICAL);
                pair.setBackground(rounded(cSurface,cStroke,14));
                LinearLayout.LayoutParams group=new LinearLayout.LayoutParams(0,-1,1f);
                group.leftMargin=warning?px(16):0;
                shortcuts.addView(pair,group);
            } else {
                View divider=new View(this);
                divider.setBackgroundColor(cStroke);
                pair.addView(divider,2,layout.editorModesHeight/2);
            }
            Button edit=topAction(names[i]);
            edit.setContentDescription(names[i].replace("主窗","打灯主窗").replace("副窗","预警副窗"));
            edit.setPadding(0,0,0,0);
            edit.setAutoSizeTextTypeUniformWithConfiguration(13,layout.actionSize,1,TypedValue.COMPLEX_UNIT_PX);
            edit.setTextColor(cText);
            edit.setBackgroundColor(0);
            edit.setOnClickListener(v->{
                if(!fish) editSlot(left,warning);
                else if(windowEditor!=null) windowEditor.editWindow(left,warning);
            });
            if(fish && warning) windowEditor.warningButtons[i-2]=edit;
            pair.addView(edit,new LinearLayout.LayoutParams(0,-1,1f));
        }
        content.addView(shortcuts,-1,layout.editorModesHeight);
        content.addView(new View(this),-1,px(18));
        if(fish) {
            windowEditor.attach(content);
        } else {
            manualWindows(content);
        }
        swHazard=makeSwitch();
        swHazard.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                if (suppress) {
                    return;
                }
                ServiceBridge.setHazardDualEnabled(SettingsActivity.this, isChecked);
                appendLog("双闪联动影像：" + (isChecked ? "开启" : "关闭"));
                refreshStates();
            }
        });
        addFullWidthTile(content,makeSwitchTile("双闪时显示左右影像","开启后，双闪时同时显示两侧画面",swHazard));
        if(fish) {
            LinearLayout fishCard=makeCard();
            addButtonRow(fishCard,"复位所有窗口","清除主窗、副窗和双闪的位置与尺寸。",
                "复位位置", v -> new AlertDialog.Builder(this)
                        .setTitle("复位后视镜窗口位置？")
                        .setMessage("将清除主窗、副窗及双闪的位置和尺寸，保留取景和画质设置。")
                        .setNegativeButton("取消", null)
                        .setPositiveButton("复位", (d, which) -> {
                            endPreview();
                            BranchFisheyeHook.resetPositions(prefs);
                            windowDraft=null;
                            buildUi();
                            Toast.makeText(this, "窗口位置已复位", Toast.LENGTH_SHORT).show();
                        }).show());
            addFullWidthTile(content, fishCard);
        }
        return content;
    }

    private Dialog profileDialog;
    private ProfileEditor activeProfile;
    private LivePreview live;

    private void endPreview() {
        if (live != null) live.stop(null);
    }

    private boolean canPreview() {
        String why = LivePreview.unavailable();
        if (why == null) return true;
        Toast.makeText(this,why,Toast.LENGTH_SHORT).show();
        return false;
    }

    private final class WindowEditor {
        int turnSide;
        final Button[] warningButtons=new Button[2];
        final Button[] directions=new Button[2];
        TextView hazardNote;
        final WindowManager wm=(WindowManager)getApplicationContext().getSystemService(WINDOW_SERVICE);
        final Button[] tabs=new Button[3];
        final TextView hint=text("",14,cSub,false);
        final WindowDraft draft;
        final LayoutMap map;
        Button sync,policy,preview;
        Windows activeWindows;
        final String[] subNames={"后视镜视野","中后视野","原生鱼眼"};
        final Button[] subChoices=new Button[3];
        LinearLayout subRow;
        TextView subLabel;
        int subIndex() {return draft.choice(draft.left(1)?0:1)-1;}
        void selectSub(int index) {
            if(!draft.independent()) return;
            draft.cancelDrag();
            draft.choose(draft.left(1)?0:1,index+1);
            refreshMap();
            if(activeWindows!=null) {
                activeWindows.update();
                activeWindows.render(1);
                activeWindows.refreshSub();
            }
        }
        WindowEditor() {
            DisplayMetrics screen=new DisplayMetrics();
            getWindowManager().getDefaultDisplay().getRealMetrics(screen);
            if(windowDraft==null || windowDraft.bounds.sw!=screen.widthPixels || windowDraft.bounds.sh!=screen.heightPixels)
                windowDraft=new WindowDraft(prefs,screen.widthPixels,screen.heightPixels);
            draft=windowDraft;
            turnSide=draft.mode%2;
            map=new LayoutMap();
        }
        Button option(LinearLayout row,String label, float weight, View.OnClickListener listener) {
            Button b=topAction(label);
            b.setOnClickListener(listener);
            b.setAutoSizeTextTypeUniformWithConfiguration(12,Math.max(16,px(25)),1,TypedValue.COMPLEX_UNIT_PX);
            LinearLayout.LayoutParams p=new LinearLayout.LayoutParams(0,-1,weight);
            p.setMargins(px(4),px(4),px(4),px(4));
            row.addView(b,p);
            return b;
        }
        void select(int mode) {
            boolean resume=live!=null;
            endPreview();
            draft.cancelDrag();
            draft.mode=mode;
            if(mode<4) turnSide=mode%2;
            refresh();
            if(resume) showLive();
        }
        void changed() {
            draft.modified=true;
        }
        void refreshPreviewState() {
            if(preview==null) return;
            boolean on=live!=null;
            preview.setText(on?"结束预览":"实时预览");
            preview.setBackground(rounded(on?cAccent:cSurface,on?0:cAccent,12));
            preview.setTextColor(on?cOnAccent:green());
        }
        void attach(LinearLayout page) {
            Switch follow=makeSwitch();
            follow.setChecked(draft.followsMain());
            follow.setOnCheckedChangeListener((button,on)->{
                endPreview();
                draft.cancelDrag();
                draft.followMain(on);
                if(!on && !draft.mixed()) select(2+turnSide); else refreshMap();
            });
            LinearLayout sceneRow=new LinearLayout(SettingsActivity.this);
            LinearLayout modes=new LinearLayout(SettingsActivity.this);
            modes.setBackground(rounded(cSurfaceAlt,0,14));
            sceneRow.addView(modes,new LinearLayout.LayoutParams(0,-1,3f));
            tabs[0]=option(modes,"单侧打灯",1f,v->select(turnSide));
            tabs[1]=option(modes,"打灯＋预警",1.25f,v->select(2+turnSide));
            tabs[1].setContentDescription("打灯加另一侧预警");
            tabs[2]=option(modes,"双闪",.75f,v->select(4));
            sceneRow.addView(new View(SettingsActivity.this),px(14),-1);
            preview=option(sceneRow,"实时预览",1,v->{if(live!=null) endPreview(); else showLive();});
            refreshPreviewState();
            page.addView(sceneRow,-1,layout.editorModesHeight);
            LinearLayout tools=new LinearLayout(SettingsActivity.this);
            directions[0]=option(tools,"左打灯",1,v->select(draft.mixed()?2:0));
            directions[1]=option(tools,"右打灯",1,v->select(draft.mixed()?3:1));
            hazardNote=line("左右双闪窗口独立记忆",layout.bodySize,secondary(),false);
            tools.addView(hazardNote,new LinearLayout.LayoutParams(0,-1,1f));
            sync=option(tools,"",2.3f,v->{ endPreview();draft.toggleSync();changed();refresh(); });
            policy=option(tools,"",2.3f,v->{ endPreview();draft.smart=!draft.smart;changed();refresh(); });
            LinearLayout followRow=new LinearLayout(SettingsActivity.this);
            followRow.setGravity(Gravity.CENTER_VERTICAL);
            followRow.setPadding(px(18),0,px(12),0);
            followRow.addView(line(SettingsLayout.FOLLOW_MAIN,layout.actionSize,cText,true),
                    new LinearLayout.LayoutParams(0,-1,1f));
            follow.setContentDescription(SettingsLayout.FOLLOW_MAIN+"，副窗跟随同侧主窗取景");
            followRow.addView(follow,layout.switchWidth,layout.switchWidth/2);
            followRow.setOnClickListener(v->follow.toggle());
            tools.addView(followRow,layout.editorFollowWidth,-1);
            LinearLayout.LayoutParams second=new LinearLayout.LayoutParams(-1,layout.editorToolsHeight);
            second.setMargins(0,px(14),0,px(20));
            page.addView(tools,second);
            page.addView(map,-1,layout.editorMapHeight);
            hint.setGravity(Gravity.CENTER);
            hint.setTextSize(TypedValue.COMPLEX_UNIT_PX,layout.bodySize);
            hint.setMinHeight(Math.max(56,px(66)));
            page.addView(hint,-1,ViewGroup.LayoutParams.WRAP_CONTENT);
            subRow=new LinearLayout(SettingsActivity.this);
            subLabel=line("",layout.actionSize,cText,true);
            subLabel.setGravity(Gravity.CENTER);
            subRow.addView(subLabel,new LinearLayout.LayoutParams(0,-1,.9f));
            for(int j=0;j<subNames.length;j++) {
                final int index=j;
                subChoices[j]=option(subRow,subNames[j],1f,v->selectSub(index));
            }
            page.addView(subRow,-1,Math.max(64,px(66)));
            LinearLayout bottom=new LinearLayout(SettingsActivity.this);
            option(bottom,"放弃修改",1f,v->{
                endPreview();
                int mode=draft.mode;
                windowDraft=new WindowDraft(prefs,draft.bounds.sw,draft.bounds.sh);
                windowDraft.mode=mode;
                buildUi();
            });
            option(bottom,"复位当前布局",1f,v->{endPreview();draft.reset();changed();refresh();});
            Button done=option(bottom,"完成并保存",1,v->finishEdit());
            done.setBackground(rounded(cAccent,0,12));
            done.setTextColor(cOnAccent);
            page.addView(bottom,-1,Math.max(64,px(92)));
            refresh();
        }
        void mark(Button[] choices,int selected) {
            for(int i=0;i<choices.length;i++) {
                boolean on=i==selected;
                choices[i].setBackground(rounded(on?cAccent:cSurfaceAlt,0,12));
                choices[i].setTextColor(on?cOnAccent:secondary());
                choices[i].setSelected(on);
            }
        }
        void refresh() {
            mark(tabs,draft.mode/2);
            mark(directions,turnSide);
            for(Button direction:directions) direction.setVisibility(draft.mode==4?View.GONE:View.VISIBLE);
            sync.setVisibility(draft.mode<2?View.VISIBLE:View.GONE);
            policy.setVisibility(draft.mixed()?View.VISIBLE:View.GONE);
            hazardNote.setVisibility(draft.mode==4?View.VISIBLE:View.GONE);
            sync.setText(draft.sync?"左右同位置 · 开":"左右同位置 · 关");
            policy.setText(draft.smart?"副窗 · 智能避让  ›":"副窗 · 固定位置  ›");
            refreshMap();
        }
        void refreshMap() {
            for(Button b:warningButtons) {
                b.setEnabled(!draft.followsMain());
                b.setAlpha(b.isEnabled()?1f:.4f);
            }
            boolean conflict=draft.conflict();
            boolean independent=draft.independent();
            subRow.setVisibility(independent?View.VISIBLE:View.GONE);
            hint.setVisibility(independent && !conflict?View.GONE:View.VISIBLE);
            if(independent) {
                subLabel.setText(draft.left(1)?"左副窗取景":"右副窗取景");
                mark(subChoices,subIndex());
            }
            hint.setTextColor(conflict?0xffe18b40:draft.modified?green():secondary());
            String help=draft.followsMain()?"关闭「副窗同步主窗」后可编辑副窗取景":draft.mixed()?"点副窗独立调节取景，拖动方框调整位置":
                    "请停车后调节，拖动方框移位，双指缩放";
            hint.setText(conflict?"两窗重叠，请移动窗口或开启智能避让":
                    (draft.modified?"未保存  ·  ":"")+help);
            map.invalidate();
        }
        void finishEdit() {
            endPreview();
            int bad=draft.conflictMode();
            if(bad>=0) {
                select(bad);
                new AlertDialog.Builder(SettingsActivity.this).setTitle("主窗与预警副窗重叠")
                    .setMessage("固定位置可能遮住打灯画面。可返回调整或开启智能避让。")
                    .setNegativeButton("返回调整",null)
                    .setPositiveButton("仍然保存",(d,which)->commit()).show();
            } else commit();
        }
        void commit() {
            if(windowEditor!=this || isFinishing()) return;
            draft.save(prefs);
            refresh();
            Toast.makeText(SettingsActivity.this,"窗口布局已保存",Toast.LENGTH_SHORT).show();
        }
        void chooseScene() {
            endPreview();
            if(windowEditor!=this || isFinishing()) return;
            new AlertDialog.Builder(SettingsActivity.this).setTitle("选择预览场景")
                    .setSingleChoiceItems(WindowDraft.MODES,draft.mode,(d,which)->{
                        d.dismiss();
                        if(windowEditor!=this || isFinishing()) return;
                        select(which);
                        showLive();
                    }).setNegativeButton("返回布局",null).show();
        }
        void showLive() {
            showLive(false);
        }
        void showLive(boolean editWarning) {
            if(windowEditor!=this || live!=null || !canPreview()) return;
            new Windows(false).start(editWarning);
        }
        void editWindow(boolean left,boolean warning) {
            if(windowEditor!=this || warning && draft.followsMain()) return;
            endPreview();
            select(warning?WindowDraft.sceneForWarning(left):(left?0:1));
            if(!hasOverlay() || !cameraGranted()) { requestMissing(); return; }
            if(canPreview()) new Windows(warning).start(false);
        }

        // Draw the grip directly so it is recognizable without a symbol font.
        void drawGrip(android.graphics.Canvas c,android.graphics.Paint paint,float x,float y,float r) {
            paint.setColor(cAccent);
            c.drawCircle(x,y,r,paint);
            paint.setColor(cOnAccent);
            paint.setStrokeWidth(r*.10f);
            paint.setStrokeCap(android.graphics.Paint.Cap.ROUND);
            float d=.55f*r, a=.26f*r;
            c.drawLine(x-d,y,x+d,y,paint);
            for(int sign=-1;sign<=1;sign+=2) {
                c.drawLine(x-d,y,x-d+a,y+sign*a,paint);
                c.drawLine(x+d,y,x+d-a,y+sign*a,paint);
            }
            paint.setStrokeCap(android.graphics.Paint.Cap.BUTT);
        }

        final class LayoutMap extends View {
            final android.graphics.Paint paint=new android.graphics.Paint(android.graphics.Paint.ANTI_ALIAS_FLAG);
            float scale,dx,dy;
            LayoutMap() {
                super(SettingsActivity.this);
                Move move=new Move(-1,null);
                setOnTouchListener((v,event)->{
                    boolean handled=move.onTouch(v,event);
                    // Let the surrounding page scroll only when a drag starts off a window.
                    int action=event.getActionMasked();
                    if(action==android.view.MotionEvent.ACTION_DOWN && move.slot>=0)
                        v.getParent().requestDisallowInterceptTouchEvent(true);
                    return handled;
                });
            }
            @Override protected void onDraw(android.graphics.Canvas c) {
                WindowBounds r=draft.bounds;
                scale=Math.min((float)getWidth()/r.sw,(float)getHeight()/r.sh);
                dx=(getWidth()-r.sw*scale)/2;dy=(getHeight()-r.sh*scale)/2;
                c.save();c.translate(dx,dy);c.scale(scale,scale);
                paint.setColor(nightMode?0xff1e242b:0xffdce6ed);
                c.drawRoundRect(0,0,r.sw,r.sh,32,32,paint);
                if(r.rail!=0) {
                    c.save();
                    c.clipRect(120,0,1560,1080);
                    c.rotate(-20,840,540);
                    paint.setStrokeWidth(12);
                    paint.setColor(nightMode?0xff272e36:0xffc9d7e0);
                    for(int j=-6;j<=6;j++) {
                        c.drawLine(-500,540+230*j,2200,540+230*j,paint);
                        c.drawLine(840+265*j,-500,840+265*j,1800,paint);
                    }
                    paint.setStrokeWidth(25);
                    paint.setColor(nightMode?0xff3c4855:0xffaec3cf);
                    c.drawLines(new float[]{-400,770,850,770,850,770,1105,540,1105,540,1105,-400},paint);
                    c.restore();
                    paint.setColor(cSurfaceAlt);
                    c.drawRect(1574,0,2400,1080,paint);
                }
                paint.setColor(nightMode?0xff0c0d10:0xffbccac5);
                c.drawRect(0,0,r.rail,r.sh,paint);
                c.drawRect(0,r.sh-r.rail,r.sw,r.sh,paint);
                if(r.rail!=0) c.drawRect(1560,0,1574,1080,paint);
                for(int i=0;i<draft.count();i++) {
                    Box b=draft.box(i);
                    float cx=b.x+b.w*.5f,cy=b.y+b.h*.5f;
                    int accent=i==0?green():secondary();
                    paint.setColor(accent);
                    float radius=OverlayCorners.RADIUS;
                    c.drawRoundRect(b.x,b.y,b.x+b.w,b.y+b.h,radius,radius,paint);
                    paint.setColor(i==0?(nightMode?0xff12382f:0xffd5f3e7):cSurfaceAlt);
                    c.drawRoundRect(b.x+5,b.y+5,b.x+b.w-5,b.y+b.h-5,radius-5,radius-5,paint);
                    paint.setTextAlign(android.graphics.Paint.Align.CENTER);
                    paint.setTextSize(Math.min(60,b.w/7f));
                    paint.setColor(cText);
                    c.drawText(draft.title(i),cx,cy-(paint.ascent()+paint.descent())/2,paint);
                    paint.setTextSize(Math.min(46,b.w/8f));
                    paint.setColor(accent);
                    boolean warning=draft.mixed() && i==1;
                    if(warning) {
                        paint.setTextSize(Math.min(50,b.w/9f));
                        paint.setColor(green());
                    }
                    c.drawText(warning?(draft.independent()?subNames[subIndex()]:"跟随同侧主窗"):
                            b.w+" × "+b.h,cx,cy+Math.min(105,b.h*.31f),paint);
                    for(int j=-1;j<=1;j++) for(int k=0;k<=1;k++)
                        c.drawCircle(cx+j*22,cy-b.h*.25f+k*17,5,paint);
                    float rGrip=WindowDraft.grip(b,scale);
                    float xGrip=b.x+b.w-rGrip*1.15f;
                    drawGrip(c,paint,xGrip,cy,rGrip);
                }
                c.restore();
            }
        }

        final class Move extends EditTouch {
            final int fixed;
            final Windows windows;
            int slot=-1;
            boolean picked;
            Box anchor;
            boolean resizing;
            float ratio,fx,fy;
            Move(int fixed,Windows windows){this.fixed=fixed;this.windows=windows;}
            @Override void startGesture() { slot=fixed; picked=false; }
            @Override void reset() {
                if(windows!=null && live!=null && !resizing) windows.editCrop(fixed,true);
            }
            @Override void tap() {
                if(windows==null && slot==1 && draft.mixed() && !resizing) showLive(!draft.followsMain());
            }
            void begin(float x,float y) {
                ratio=1;
                if(fixed<0) {
                    if(map.scale<=0 || live!=null) return;
                    int[] at=new int[2];map.getLocationOnScreen(at);
                    ratio=map.scale;
                    x=(x-at[0]-map.dx)/ratio;y=(y-at[1]-map.dy)/ratio;
                    if(!picked) for(int i=draft.count()-1;i>=0;i--) {
                        Box b=draft.box(i);
                        if(x>=b.x && x<b.x+b.w && y>=b.y && y<b.y+b.h) {slot=i;break;}
                    }
                    picked=true;
                    if(slot<0) return;
                }
                anchor=draft.box(slot);
                if(windows!=null) {
                    if(slot==1 && windows.menu!=null) windows.showSubMenu(false);
                    int[] at=new int[2];
                    windows.hosts[slot].getLocationOnScreen(at);
                    x+=anchor.x-at[0]; y+=anchor.y-at[1];
                }
                fx=x-anchor.x;fy=y-anchor.y;
                resizing=singleFinger() && WindowDraft.onGrip(anchor,ratio,fx,fy);
            }
            void change(float dx,float dy,float scale) {
                if(slot<0 || (windows==null)!=(live==null)) return;
                if(resizing) draft.dragTo(slot,anchor.x,anchor.y,Math.max(1,Math.round(anchor.w+dx/ratio)));
                else {
                    ViewProfile v=draft.profile(slot);
                    int width=singleFinger()?anchor.w:draft.bounds.width(Math.max(1,Math.round(anchor.w*scale)),v.wide(),draft.mode==4,v.aspect());
                    float k=1-width/(float)anchor.w;
                    draft.dragTo(slot,Math.round(anchor.x+dx/ratio+fx*k),Math.round(anchor.y+dy/ratio+fy*k),width);
                }
                map.postInvalidateOnAnimation();
                if(windows!=null) windows.update();
            }
            @Override void finish(boolean cancel) {
                if(draft.finishDrag(slot,cancel)) {
                    refreshMap();
                    if(windows!=null) windows.update();
                }
            }
        }
        final class Windows {
            final int count=draft.count();
            final int first;
            Windows(boolean onlyWarning) { first=onlyWarning?1:0; }
            final FrameLayout[] hosts=new FrameLayout[count];
            final android.view.TextureView[] feeds=new android.view.TextureView[count];
            final TextView[] covers=new TextView[count];
            final WindowManager.LayoutParams[] params=new WindowManager.LayoutParams[count];
            boolean scheduled;
            void update() {
                if(scheduled || activeWindows!=this) return;
                scheduled=true;
                hosts[first].postOnAnimation(()->{
                    scheduled=false;
                    if(activeWindows!=this) return;
                    try { for(int i=first;i<count;i++) place(i,false); }
                    catch(RuntimeException e){endPreview();}
                });
            }
            void place(int i,boolean create) {
                Box b=draft.box(i);
                WindowManager.LayoutParams p=params[i];
                if(!create && p.x==b.x && p.y==b.y && p.width==b.w && p.height==b.h) return;
                p.x=b.x;p.y=b.y;p.width=b.w;p.height=b.h;
                for(int child=0;child<hosts[i].getChildCount();child++) {
                    View key=hosts[i].getChildAt(child);
                    if(!(key instanceof Button)) continue;
                    FrameLayout.LayoutParams lp=(FrameLayout.LayoutParams)key.getLayoutParams();
                    int width=Math.max(1,Math.min(166,b.w/2-24));
                    int height=Math.max(1,Math.min(64,b.h/3-8));
                    if(lp.width!=width || lp.height!=height) {
                        lp.width=width;lp.height=height;key.setLayoutParams(lp);
                    }
                }
                if(create) wm.addView(hosts[i],p); else wm.updateViewLayout(hosts[i],p);
            }
            Button key(int i,String name,int gravity,View.OnClickListener click) {
                Button b=makeButton(name,false);
                b.setSingleLine(true);
                b.setAutoSizeTextTypeUniformWithConfiguration(13,22,1,TypedValue.COMPLEX_UNIT_PX);
                b.setPadding(0,0,0,0);
                b.setTextColor(0xffffffff);
                b.setBackground(rounded(0xc015161a,0x55ffffff,14));
                b.setOnClickListener(click);
                FrameLayout.LayoutParams lp=new FrameLayout.LayoutParams(166,64,gravity);
                lp.setMargins(18,16,18,16);
                hosts[i].addView(b,lp);
                return b;
            }
            final Button[] cropButton=new Button[count];
            final View[] grips=new View[count],titles=new View[count];
            final boolean[] cropping=new boolean[count];
            final long[] lastToggle=new long[count];

            boolean mirrored(int slot){ return ProfileStore.mirror(prefs,draft.left(slot)); }
            final int strength=prefs.getInt(K_DEWARP,0);
            void render(int slot) {
                ViewProfile profile=draft.profile(slot);
                live.frame(slot-first,profile,draft.left(slot),mirrored(slot),profile.strength(strength));
            }
            void editCrop(int slot,boolean edit) {
                if(live==null) return;
                boolean sub=slot==1 && draft.mixed();
                if(sub && edit && draft.followsMain()) {
                    Toast.makeText(SettingsActivity.this,"请先在窗口布局关闭「副窗同步主窗」",Toast.LENGTH_SHORT).show();
                    return;
                }
                if(sub && menu!=null) showSubMenu(false);
                cropping[slot]=edit;
                lastToggle[slot]=android.os.SystemClock.uptimeMillis();
                grips[slot].setVisibility(edit?View.GONE:View.VISIBLE);
                Button toggle=cropButton[slot];
                toggle.setText(edit?"调整窗口":"双击调整");
                toggle.setBackground(rounded(edit?cAccent:0xc015161a,0x55ffffff,14));
                hosts[slot].setOnTouchListener(edit?new EditTouch(){
                    ViewProfile origin;
                    ViewGesture.Limits range;
                    int width,height;
                    void begin(float x,float y) {
                        width=Math.max(1,hosts[slot].getWidth());
                        height=Math.max(1,hosts[slot].getHeight());
                        origin=draft.profile(slot);
                        range=limits(origin);
                    }
                    ViewGesture.Limits limits(ViewProfile p) {
                        return new ViewGesture.Limits(p,draft.left(slot),width,height,p.strength(strength));
                    }
                    void reset() { editCrop(slot,false); }
                    void change(float dx,float dy,float scale) {
                        if(live==null || origin==null || !cropping[slot]) return;
                        ViewProfile next=range.drag(origin,mirrored(slot),singleFinger()?dx/width:0,singleFinger()?dy/width:0,scale);
                        if(next!=origin) next=limits(next).fit(next);
                        if(next.sameView(draft.profile(slot))) return;
                        draft.crop(slot,next);

                        render(slot);
                        refreshMap();
                    }
                }:new Move(slot,this));
                if(edit) Toast.makeText(SettingsActivity.this,"单指拖动取景，双指缩放，再次双击调整窗口",
                        Toast.LENGTH_SHORT).show();
            }
            LinearLayout menu;
            final Button[] liveChoices=new Button[3];
            void showSubMenu(boolean open) {
                menu.setVisibility(open?View.VISIBLE:View.GONE);
                grips[1].setVisibility(open || cropping[1]?View.GONE:View.VISIBLE);
            }
            void refreshSub() {
                int selected=subIndex();
                titles[1].setContentDescription("选择"+draft.title(1)+"取景，当前"+subNames[selected]);
                ((Button)titles[1]).setText((draft.left(1)?"左 · ":"右 · ")+subNames[selected]+" ∨");
                mark(liveChoices,selected);
                showSubMenu(false);
            }
            void attach(int i) {
                FrameLayout host=hosts[i]=new FrameLayout(SettingsActivity.this);
                host.setBackgroundColor(0xff111316);
                OverlayCorners.apply(host);
                feeds[i]=new android.view.TextureView(SettingsActivity.this);
                host.addView(feeds[i],new FrameLayout.LayoutParams(-1,-1));
                TextView cover=covers[i]=text(PreviewStatus.CONNECTING.message,16,0xffe1e4e9,false);
                cover.setGravity(Gravity.CENTER);
                cover.setBackgroundColor(0xff111316);
                host.addView(cover,new FrameLayout.LayoutParams(-1,-1));
                TextView title=text(draft.title(i),14,0xffffffff,true);
                title.setPadding(16,10,16,10);
                title.setBackground(rounded(0xb315161a,0,12));
                FrameLayout.LayoutParams tag=new FrameLayout.LayoutParams(-2,-2,Gravity.TOP|Gravity.LEFT);
                tag.setMargins(18,16,0,0);
                host.addView(title,tag);
                View grip=new View(SettingsActivity.this) {
                    final android.graphics.Paint ink=new android.graphics.Paint(android.graphics.Paint.ANTI_ALIAS_FLAG);
                    @Override protected void onDraw(android.graphics.Canvas canvas) {
                        drawGrip(canvas,ink,getWidth()/2f,getHeight()/2f,Math.min(getWidth(),getHeight())/2f);
                    }
                };
                grip.setContentDescription("左右拖动调整窗口大小");
                FrameLayout.LayoutParams handle=new FrameLayout.LayoutParams(76,76,Gravity.CENTER_VERTICAL|Gravity.RIGHT);
                handle.rightMargin=6;
                host.addView(grip,handle);
                grips[i]=grip;
                titles[i]=title;
                cropButton[i]=key(i,"双击调整",Gravity.TOP|Gravity.RIGHT,v->{
                    // A double tap on the button itself should also enter edit only once.
                    if(android.os.SystemClock.uptimeMillis()-lastToggle[i]>android.view.ViewConfiguration.getDoubleTapTimeout())
                        editCrop(i,!cropping[i]);
                });
                if(i==1 && draft.mixed()) {
                    if(draft.followsMain()) {
                        cropButton[i].setText("同步中");
                        cropButton[i].setEnabled(false);
                    } else {
                        title.setVisibility(View.GONE);
                        titles[i]=key(i,"",Gravity.TOP|Gravity.LEFT,v->
                            showSubMenu(menu.getVisibility()!=View.VISIBLE));
                        menu=new LinearLayout(SettingsActivity.this);
                        menu.setBackground(rounded(0xdb121418,0,14));
                        for(int j=0;j<subNames.length;j++) {
                            final int index=j;
                            liveChoices[j]=option(menu,subNames[j],1f,v->{
                                selectSub(index);
                                if(!cropping[1]) editCrop(1,true);
                            });
                            liveChoices[j].setPadding(0,0,0,0);
                        }
                        FrameLayout.LayoutParams row=new FrameLayout.LayoutParams(-1,64,Gravity.CENTER);
                        row.setMargins(10,0,10,0);
                        host.addView(menu,row);
                        refreshSub();
                    }
                } else {
                    // Keep scene switching on the identity label, clear of the crop control.
                    title.setVisibility(View.GONE);
                    titles[i]=key(i,draft.title(i)+"  ∨",Gravity.TOP|Gravity.LEFT,v->chooseScene());
                    titles[i].setContentDescription("选择预览场景，当前"+draft.title(i));
                }
                key(i,"返回布局",Gravity.BOTTOM|Gravity.LEFT,v->endPreview());
                key(i,"完成并保存",Gravity.BOTTOM|Gravity.RIGHT,v->finishEdit());
                host.setOnTouchListener(new Move(i,this));
                WindowManager.LayoutParams p=params[i]=new WindowManager.LayoutParams(
                    WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,
                    WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE|WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL|
                    WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED|WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS,
                    android.graphics.PixelFormat.TRANSLUCENT);
                p.gravity=Gravity.TOP|Gravity.LEFT;
                place(i,true);
            }
            void remove() {
                if(activeWindows==this) {activeWindows=null;draft.cancelDrag();refreshMap();}
                for(FrameLayout f:hosts) if(f!=null) try {wm.removeViewImmediate(f);} catch(IllegalArgumentException ignored){}
            }
            void start(boolean editWarning) {
                try { for(int i=first;i<count;i++) attach(i); }
                catch(RuntimeException e) {
                    remove();
                    Toast.makeText(SettingsActivity.this,"无法显示实景，请检查悬浮窗权限",Toast.LENGTH_SHORT).show();
                    return;
                }
                activeWindows=this;
                live=new LivePreview(ProfileStore.sideRow(prefs),reason->{
                    live=null;remove();refreshPreviewState();
                    if(reason!=null) Toast.makeText(SettingsActivity.this,reason,Toast.LENGTH_SHORT).show();
                },java.util.Arrays.copyOfRange(feeds,first,count));
                live.onStatus((index,status)->{
                    if(activeWindows!=this) return;
                    TextView cover=covers[first+index];
                    cover.setText(status.message);
                    cover.setVisibility(status==PreviewStatus.LIVE?View.GONE:View.VISIBLE);
                });
                refreshPreviewState();
                for(int i=first;i<count;i++) render(i);
                live.start();
                if(editWarning && live!=null && draft.mixed()) editCrop(1,true);
            }
        }
    }

    private Button editorAction(LinearLayout row, String title, View.OnClickListener click) {
        Button b = makeButton(title, false);
        b.setPadding(dp(3),0,dp(3),0);
        b.setTextSize(fontSp(14));
        b.setOnClickListener(click);
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(0, dp(44), 1);
        p.setMargins(dp(3),dp(4),dp(3),dp(4));
        row.addView(b,p);
        return b;
    }

    private void highlight(Button[] list, int active) {
        for (int i=0;i<list.length;i++) {
            list[i].setBackground(rounded(i==active?cAccent:cSurfaceAlt,0,12));
            list[i].setTextColor(i==active?cOnAccent:cButtonText);
        }
    }

    private void editProfiles(Bitmap captured, boolean left) {
        if (profileDialog != null) profileDialog.dismiss();
        new ProfileEditor(captured, left).open();
    }

    /** Drafts are isolated by side and view family until Save. */
    private final class ProfileEditor {
        final Dialog dialog = new Dialog(SettingsActivity.this, android.R.style.Theme_Material_NoActionBar);
        final ViewProfile[] draft = {ProfileStore.load(prefs, true), ProfileStore.load(prefs, false)};
        final ViewProfile[] base = draft.clone();
        final WindowBounds bounds;
        final ViewProfile[] custom = {ProfileStore.custom(prefs, true), ProfileStore.custom(prefs, false)};
        final boolean[] modifiedCustom = new boolean[2];
        final boolean[] mirrored={ProfileStore.mirror(prefs,true),ProfileStore.mirror(prefs,false)};
        boolean compareLight;
        // Worker-only cache for gesture updates on the same frozen frame.
        int[] lastRaw, lastEnhanced;
        int lastStrength;
        SideRow lastRow;
        boolean lastSide;
        Button lightButton, liveButton, recallButton;
        final android.view.TextureView video = new android.view.TextureView(SettingsActivity.this);
        final FrameLayout viewport = new FrameLayout(SettingsActivity.this);
        final FrameLayout picture = new FrameLayout(SettingsActivity.this);
        boolean copying;
        boolean renderedNight;
        final String[] fields = {"水平偏移", "垂直偏移", "旋转（镜像前）", "取景宽度", "畸变校正"};
        final int[] low = {-200, -110, -350, 200, -1}, high = {200, 110, 350, 520, 100};
        final android.widget.SeekBar[] bars = new android.widget.SeekBar[5];
        final TextView[] values = new TextView[5];
        final ImageView image = new ImageView(SettingsActivity.this);
        final TextView info = text("", 13f, cSub, false);
        boolean captured;
        int[] source;
        Button captureButton;
        final java.util.concurrent.ExecutorService worker = java.util.concurrent.Executors.newSingleThreadExecutor();
        volatile int revision;
        int index;
        boolean binding;

        ProfileEditor(Bitmap frame, boolean left) {
            DisplayMetrics screen=new DisplayMetrics();
            getWindowManager().getDefaultDisplay().getRealMetrics(screen);
            bounds=new WindowBounds(screen.widthPixels,screen.heightPixels);
            index = left ? 0 : 1;
            captured = frame != null;
            if (captured) {
                source=new int[1280*720];
                frame.getPixels(source, 0, 1280, 0, 0, 1280, 720);
            }
            else clearStill();
        }

        final TextView waiting=text("",16f,cSub,false);
        long retryAfter;
        int failedStarts;
        void clearStill() {
            captured=false;
            compareLight=false;
            source=null;
            image.setImageDrawable(null);
        }
        void resumeIfFree() {
            if(!dialog.isShowing() || live!=null || captured || copying || capture!=null
                    || captureDialog!=null || !windowStarted || isFinishing()) return;
            String why=LivePreview.unavailable();
            if(why!=null) { if(!why.contentEquals(waiting.getText())) waiting.setText(why); failedStarts=0; return; }
            if(failedStarts<3 && OverlayGuard.now()>=retryAfter) toggleLive();
        }

        void resizeVideo() {
            double aspect=SideView.aspect(draft[index].wide());
            int w=Math.min(viewport.getWidth(),(int)(viewport.getHeight()*aspect));
            int h=(int)Math.round(w/aspect);
            if (w>0 && h>0 && (picture.getLayoutParams().width!=w || picture.getLayoutParams().height!=h))
                picture.setLayoutParams(new FrameLayout.LayoutParams(w,h,Gravity.CENTER));
        }

        void toggleLive() {
            if (live!=null) { endPreview(); return; }
            if (!dialog.isShowing() || !canPreview()) return;
            if (captureDialog==dialog && capture!=null) {
                capture.endReview();
                capture=null; captureDialog=null;
                clearStill();
            } else if(captureDialog!=null) {
                Toast.makeText(SettingsActivity.this,"请先结束静帧采集",Toast.LENGTH_SHORT).show();
                return;
            }
            long started=OverlayGuard.now();
            live=new LivePreview(ProfileStore.sideRow(prefs),reason -> {
                live=null;
                copying=false;
                video.setVisibility(View.GONE);
                image.setImageDrawable(null);
                if (dialog.isShowing()) {
                    clearStill();
                    long now=OverlayGuard.now();
                    failedStarts=(now-started>10000 || reason==null)?0:failedStarts+1;
                    retryAfter=now+3000;
                    waiting.setText(reason==null?"等待实时预览":reason);
                    render();
                }
            },video);
            live.onStatus((index,status)->{
                if(dialog.isShowing() && !captured && !copying) render();
            });
            resizeVideo();
            video.setVisibility(View.VISIBLE);
            render();
            live.start();
        }

        void captureOrFreeze() {
            if (live==null) { startCapture(this); return; }
            if (copying) return;
            if (captured) { clearStill(); image.setImageDrawable(null); render(); return; }
            copying=true;
            image.setImageDrawable(null);
            render();
            live.freeze(b -> {
                copying=false;
                if (!dialog.isShowing()) return;
                if (b!=null) {
                    compareLight=prefs.getInt(K_BRIGHT,1)>0;
                    useFrame(b);
                    b.recycle();
                } else {
                    render();
                    Toast.makeText(SettingsActivity.this,"暂时无法冻结，请稍后重试",Toast.LENGTH_SHORT).show();
                }
            });
        }

        final ViewProfile[][] views=new ViewProfile[2][2], remembered=new ViewProfile[2][2];
        LinearLayout sidePicker, modePicker, debugTools;
        Switch mirrorSwitch;
        TextView mirrorLabel;
        boolean debug;
        void remember(int i) {
            int tab=ViewGesture.tab(draft[i].family());
            if(tab<0) return;
            views[i][tab]=draft[i];
            if(modifiedCustom[i] || ProfileStore.hasCustom(prefs,i==0))
                remembered[i][tab]=custom[i];
        }
        void selectView(int tab) {
            int id=ViewGesture.MODES[tab];
            if(draft[index].family()==id) return;
            remember(index);
            boolean left=index==0;
            if(views[index][tab]==null){
                views[index][tab]=ProfileStore.familyView(prefs,left,id,false);
                remembered[index][tab]=ProfileStore.familyView(prefs,left,id,true);
            }
            draft[index]=base[index]=views[index][tab];
            ViewProfile old=remembered[index][tab];
            modifiedCustom[index]=old!=null;
            custom[index]=old!=null?old:draft[index].asCustom();
            bind();
        }

        void mark(LinearLayout row,int active,boolean accent) {
            for(int i=0;i<2;i++){
                Button b=(Button)row.getChildAt(i);
                if(b.isSelected()==(i==active)) continue;
                b.setSelected(i==active);
                b.setBackground(rounded(i==active?(accent?cAccent:(nightMode?0xff34393e:0xffffffff)):0,0,12));
                b.setTextColor(i==active?(accent?0xffffffff:green()):secondary());
            }
        }

        void debugMode(boolean on) {
            debug=on;
            debugTools.setVisibility(on?View.VISIBLE:View.GONE);
            if(!on && captured) {
                if(captureDialog==dialog && capture!=null){
                    capture.endReview();capture=null;captureDialog=null;
                }
                clearStill();image.setImageDrawable(null);
                if(live==null) toggleLive();
            }
            render();
        }

        void open() {
            profileDialog = dialog;
            activeProfile = this;
            LinearLayout page=vertical();
            int pad=sz(34);
            page.setPadding(pad,SettingsLayout.SYSTEM_BAND,pad,sz(26));
            page.setBackgroundColor(cBg);
            dialog.setContentView(page);
            LinearLayout heading=rail();
            heading.addView(line("视角调节",sz(34),cText,true),fill(1));
            heading.addView(line("请停车后调节",sz(21),secondary(),false),-2,-1);
            page.addView(heading,-1,Math.max(92,sz(92)));
            addCardDivider(page);
            LinearLayout header=rail();
            sidePicker=picker("左侧","右侧",index,i->{index=i;bind();},false);
            header.addView(sidePicker,Math.min(sz(318),windowWidthPx/3),sz(68));
            header.addView(new View(SettingsActivity.this),fill(1));

            mirrorLabel=line("",sz(23),cText,true);
            header.addView(mirrorLabel,-2,-1);
            mirrorSwitch=makeSwitch();
            mirrorLabel.setOnClickListener(v->mirrorSwitch.toggle());
            mirrorSwitch.setChecked(mirrored[index]);
            mirrorSwitch.setOnCheckedChangeListener((b,on)->{if(!binding){mirrored[index]=on;render();}});
            header.addView(mirrorSwitch);
            page.addView(header,-1,sz(104));
            boolean narrow=windowWidthPx<1030;
            LinearLayout body=rail();
            if(narrow)body.setOrientation(LinearLayout.VERTICAL);
            page.addView(body,new LinearLayout.LayoutParams(-1,0,1));
            LinearLayout preview=vertical();
            preview.setBackground(rounded(cSurface,cStroke,18));
            preview.setPadding(sz(20),0,sz(20),sz(18));
            LinearLayout status=rail();
            info.setGravity(Gravity.CENTER_VERTICAL); info.setSingleLine(true);
            info.setTextColor(green());
            info.setAutoSizeTextTypeUniformWithConfiguration(13,sz(21),1,TypedValue.COMPLEX_UNIT_PX);
            status.addView(info,fill(1));
            liveButton=touch("实时预览",false,v->{failedStarts=0;toggleLive();});
            status.addView(liveButton,sz(155),sz(53));
            status.addView(line("  单指拖动取景  ·  双指缩放",sz(20),secondary(),false),fill(1));

            ((TextView)status.getChildAt(2)).setGravity(Gravity.END|Gravity.CENTER_VERTICAL);
            preview.addView(status,-1,sz(62));
            image.setScaleType(ImageView.ScaleType.FIT_CENTER);
            video.setVisibility(View.GONE);
            // Fit the clip to the image, not to the letterboxed touch area.
            OverlayCorners.apply(picture);
            viewport.addView(picture,new FrameLayout.LayoutParams(1,1,Gravity.CENTER));
            picture.addView(video,new FrameLayout.LayoutParams(-1,-1));
            image.setBackgroundColor(0xff111316);
            picture.addView(image,new FrameLayout.LayoutParams(-1,-1));
            waiting.setGravity(Gravity.CENTER);
            waiting.setPadding(sz(20),0,sz(20),0);
            waiting.setText("正在连接实时预览…");
            picture.addView(waiting,new FrameLayout.LayoutParams(-1,-1));
            viewport.setOnTouchListener(new EditTouch(){
                ViewProfile origin;
                ViewGesture.Limits range;
                int width;
                void begin(float x,float y) {
                    origin=draft[index];
                    range=limits(origin);
                    width=Math.max(1,Math.min(viewport.getWidth(),(int)(viewport.getHeight()*SideView.aspect(origin.wide()))));
                }
                void change(float dx,float dy,float scale) {
                    if(copying || origin==null) return;
                    ViewProfile next=range.drag(origin,mirrored[index],singleFinger()?dx/width:0,singleFinger()?dy/width:0,scale);
                    if(next!=draft[index]) updateCustom(next);
                }
            });
            viewport.addOnLayoutChangeListener((v,l,t,r,b,ol,ot,or,ob)->resizeVideo());
            preview.addView(viewport,new LinearLayout.LayoutParams(-1,0,1));
            modePicker=picker("后视镜视野","中后视野",ViewGesture.tab(draft[index].family()),this::selectView,true);
            LinearLayout.LayoutParams modes=new LinearLayout.LayoutParams(
                    Math.min(sz(654),windowWidthPx-2*pad-sz(48)),sz(74));
            modes.topMargin=sz(16);modes.gravity=Gravity.CENTER_HORIZONTAL;
            preview.addView(modePicker,modes);
            body.addView(preview,narrow?new LinearLayout.LayoutParams(-1,0,1):fill(1));
            ScrollView scroll=new ScrollView(SettingsActivity.this);
            LinearLayout knobs=makeCard();
            scroll.addView(knobs);
            LinearLayout.LayoutParams tools=narrow?new LinearLayout.LayoutParams(-1,
                    Math.min(sz(345),getResources().getDisplayMetrics().heightPixels/3)):
                    new LinearLayout.LayoutParams(sz(417),-1);
            if(narrow)tools.topMargin=sz(12);else tools.leftMargin=sz(20);
            body.addView(scroll,tools);
            LinearLayout regular=vertical();
            LinearLayout toolTitle=rail();
            TextView title=line("高级调节",sz(26),cText,true);
            toolTitle.addView(title,fill(1));
            TextView debugLink=line("调试模式  ›",sz(21),secondary(),false);
            toolTitle.addView(debugLink,-2,-1);
            knobs.addView(toolTitle,-1,sz(68));
            addCardDivider(knobs);
            knobs.addView(regular);
            debugTools=vertical();
            knobs.addView(debugTools);
            debugTools.setVisibility(View.GONE);
            debugLink.setOnClickListener(v->{
                if(copying)return;
                debugMode(!debug);
                title.setText(debug?"调试模式":"高级调节");
                debugLink.setText(debug?"退出调试模式":"调试模式  ›");
                regular.setVisibility(debug?View.GONE:View.VISIBLE);
                scroll.scrollTo(0,0);
            });
            addDescriptionRow(debugTools,"停车拍照和离线调试使用。退出后恢复实时预览。");
            captureButton=touch("冻结画面",true,v->captureOrFreeze());
            debugTools.addView(captureButton,-1,sz(66));
            Button still=touch("静帧采集",false,v->{
                if(copying || capture!=null)return;
                if(live!=null)endPreview();
                startCapture(this);
            });
            debugTools.addView(new View(SettingsActivity.this),-1,sz(10));
            debugTools.addView(still,-1,sz(66));
            lightButton=touch("查看原亮度",false,v->{compareLight=!compareLight;render();});
            debugTools.addView(lightButton,-1,sz(66));
            LinearLayout extras=rail();
            editorAction(extras,"恢复本侧默认",v->{
                int id=base[index].family();
                if(id<0) id=base[index].preset;
                draft[index]=base[index]=ViewProfile.preset(id,index==0);
                bind();
            });
            recallButton=editorAction(extras,"找回自定义",v->{
                draft[index]=base[index]=custom[index];bind();
            });
            LinearLayout pair=null;
            for (int i=0;i<5;i++) {
                values[i] = text("",14,cText,true);
                values[i].setPadding(0,dp(9),0,0);
                if(!narrow || i%2==0){pair=rail();regular.addView(pair);}
                LinearLayout cell=vertical();
                pair.addView(cell,new LinearLayout.LayoutParams(0,-2,1));
                cell.addView(values[i]);
                final android.widget.SeekBar bar = bars[i] = new android.widget.SeekBar(SettingsActivity.this);
                bar.setMax(high[i]-low[i]);
                bar.setProgressTintList(android.content.res.ColorStateList.valueOf(cAccent));
                bar.setThumbTintList(android.content.res.ColorStateList.valueOf(cAccent));
                bar.setOnSeekBarChangeListener(new android.widget.SeekBar.OnSeekBarChangeListener() {
                    public void onStartTrackingTouch(android.widget.SeekBar b) {}
                    public void onStopTrackingTouch(android.widget.SeekBar b) {}
                    public void onProgressChanged(android.widget.SeekBar b,int n,boolean user) {
                        if (binding || !user) return;
                        updateCustom(draft[index].edited(value(0),value(1),value(2),value(3),value(4)));
                    }
                });
                cell.addView(bar,new LinearLayout.LayoutParams(-1,sz(42)));
            }
            regular.addView(extras);
            LinearLayout actions=rail();
            actions.setPadding(0,sz(16),0,0);
            int unit=Math.min(sz(200),(windowWidthPx-2*pad-20)/4);
            actions.addView(touch("取消",false,v->dialog.dismiss()),unit,sz(73));
            actions.addView(new View(SettingsActivity.this),sz(12),1);
            actions.addView(touch("收起调节",false,v->{
                if(copying)return;
                boolean opening=scroll.getVisibility()!=View.VISIBLE;
                if(!opening && debug) debugLink.performClick();
                scroll.setVisibility(opening?View.VISIBLE:View.GONE);
                ((Button)v).setText(opening?"收起调节":"高级调节");
            }),unit,sz(73));
            actions.addView(new View(SettingsActivity.this),fill(1));
            Button save = touch("完成并保存",true,v -> {
                if ((draft[0].road || draft[1].road) && prefs.getInt(K_DEWARP,0)==0) {
                    new AlertDialog.Builder(SettingsActivity.this).setTitle("开启畸变校正？")
                        .setMessage("后视镜投影需要开启全局校正。另一侧若选择跟随全局，也会使用恢复的校正档位。")
                        .setNegativeButton("返回调节",null)
                        .setPositiveButton("开启并保存",(d,which)->{
                            if(!dialog.isShowing()) return;
                            saveProfiles(true);
                        }).show();
                } else saveProfiles(false);
            });
            actions.addView(save,unit*5/4,sz(73));
            save.setTextColor(cOnAccent);
            page.addView(actions);
            dialog.setOnDismissListener(d -> {
                if(profileDialog==dialog) endPreview();
                revision++;
                worker.shutdownNow();
                if (profileDialog == dialog) {
                    profileDialog = null;
                    activeProfile = null;
                }
                if (captureDialog == dialog) closeCapture();
            });
            dialog.show();
            showCarBars(dialog.getWindow());
            dialog.getWindow().setLayout(-1,-1);
            bind();
            if(captured) debugLink.performClick();
            if(!captured) page.post(()->{
                if(profileDialog==dialog) resumeIfFree();
            });
        }

        int value(int i) { return bars[i].getProgress()+low[i]; }

        void saveProfiles(boolean enableCorrection) {
            SharedPreferences.Editor edit=prefs.edit()
                    .putBoolean(ProfileStore.LAST_LEFT,index==0);
            ProfileStore.putMirrors(edit,mirrored[0],mirrored[1]);
            if(enableCorrection) edit.putInt(K_DEWARP,ViewProfile.clamp(prefs.getInt("dewarp_last_level",1),1,3));
            for(int i=0;i<2;i++){
                remember(i);
                if(draft[i].family()<0) ProfileStore.putProfile(prefs,edit,i==0,draft[i],modifiedCustom[i]?custom[i]:null);
                for(int t=0;t<2;t++) if(views[i][t]!=null)
                    ProfileStore.putFamily(edit,i==0,views[i][t],remembered[i][t],views[i][t]==draft[i]);
            }
            windowDraft=null;
            edit.putInt(ProfileStore.REVISION,prefs.getInt(ProfileStore.REVISION,0)+1).apply();
            refreshStates();
            dialog.dismiss();
            Toast.makeText(SettingsActivity.this, prefs.getBoolean(K_FISHEYE,false)?
                    "视角已保存":"视角已保存，退出自由布局后生效", Toast.LENGTH_SHORT).show();
        }

        void useFrame(Bitmap frame) {
            int[] pixels = new int[1280 * 720];
            frame.getPixels(pixels,0,1280,0,0,1280,720);
            source = pixels;
            captured = true;
            render();
        }

        int previewWidth(ViewProfile p) {
            String key=SideView.position(prefs.getBoolean(SideView.SYNC,false),false,index==0);
            return bounds.width(prefs.getInt(key+"w",0),p.wide(),false);
        }
        int previewStrength(ViewProfile p) {
            return p.strength(p.correction<0 ? prefs.getInt(K_DEWARP,0) : 1);
        }
        ViewGesture.Limits limits(ViewProfile p) {
            int w=previewWidth(p);
            return new ViewGesture.Limits(p,index==0,w,(int)Math.round(w/SideView.aspect(p.wide())),previewStrength(p));
        }
        void updateCustom(ViewProfile next) {
            ViewGesture.Limits range=limits(next);
            ViewProfile fitted=range.fit(next);
            if(!fitted.sameView(draft[index])) {
                draft[index]=custom[index]=fitted;
                modifiedCustom[index]=true;
            }
            bind(range);
        }
        void bind() { bind(limits(draft[index])); }
        void bind(ViewGesture.Limits range) {
            binding=true;
            String label=index==0?"左侧镜像":"右侧镜像";
            mirrorLabel.setText(label+"  ");
            mirrorSwitch.setContentDescription(label);
            mirrorSwitch.setChecked(mirrored[index]);
            ViewProfile p=range.fit(draft[index]);
            low[0]=-(high[0]=range.x);
            low[1]=-(high[1]=range.y);
            high[3]=range.width;
            low[3]=range.minWidth;
            int[] a={p.x,p.y,p.rotation,Math.min(p.span,range.width),p.correction};
            for(int i=0;i<5;i++) {
                bars[i].setMax(high[i]-low[i]);
                bars[i].setEnabled(high[i]>low[i]);
                bars[i].setProgress(a[i]-low[i]);
            }
            binding=false;
            render();
        }

        private boolean showPreviewLayers(PreviewStatus status) {
            boolean fresh=status==PreviewStatus.LIVE;
            if(!status.message.isEmpty()) waiting.setText(status.message);
            waiting.setVisibility(!fresh && !captured ? View.VISIBLE : View.GONE);
            image.setVisibility(fresh ? View.INVISIBLE : View.VISIBLE);
            liveButton.setVisibility(live==null ? View.VISIBLE : View.GONE);
            return fresh;
        }

        void render() {
            boolean left = index == 0;
            ViewProfile p = draft[index];
            int level = prefs.getInt(K_DEWARP,0);
            int strength = previewStrength(p);
            boolean mirror = mirrored[index];
            boolean night = isCarNightNow();
            renderedNight = night;
            boolean brighten = captured && compareLight;
            int smart=BranchBrightnessHook.preferred(prefs,1);
            boolean locked=night && prefs.getBoolean(BrightnessAlgorithm.NIGHT_LOCK,true);
            int dayLevel = daylightLevel();
            boolean running=live!=null;
            PreviewStatus status=(running?live.status(0):PreviewStatus.PAUSED).editor(copying,captured);
            boolean fresh=showPreviewLayers(status);
            recallButton.setVisibility(custom[index].family()==p.family() && !p.sameView(custom[index]) && ViewGesture.distinctCustom(custom[index],left)
                    && (modifiedCustom[index] || ProfileStore.hasCustom(prefs,left))
                    ? View.VISIBLE : View.GONE);
            captureButton.setVisibility(running ? View.VISIBLE : View.GONE);
            captureButton.setEnabled(fresh || captured);
            captureButton.setText(!running ? "静帧采集" : captured ? "继续实时" : copying ? "冻结中" : "冻结画面");
            lightButton.setVisibility(captured ? View.VISIBLE : View.GONE);
            if (captured) lightButton.setText(brighten ? "查看原亮度" : "预览增强");
            int width=previewWidth(p);
            int height = (int)Math.round(width / SideView.aspect(p.wide()));
            SideView crop = new SideView(p.forDisplay(strength),left,width,height,ProfileStore.sideRow(prefs));
            mark(sidePicker,index,false);
            mark(modePicker,ViewGesture.tab(p.family()),true);
            String[] data = {value(0)+" px", value(1)+" px", String.format(Locale.US,"%+.2f°",p.degrees(left)),
                    value(3)+" px",p.correction < 0 ? "跟随全局" : p.correction+"%"};
            for (int i=0;i<5;i++) values[i].setText(fields[i]+"    "+data[i]);
            String light = !captured ? (running ? (prefs.getInt(K_BRIGHT,1)>0?(locked?"实时 · 夜间亮度锁定":"实时 · 自动提亮"):"实时 · 原亮度") : "等待实时预览") :
                    (running?"已冻结 · ":"停车静帧 · ")+(!brighten ? "原亮度" : (night ? "夜间提亮估算" : "白天提亮估算 · "+LEVELS[dayLevel]));
            if(smart>0 && (brighten || (!captured && running && prefs.getInt(K_BRIGHT,1)>0)))
                light=(brighten?"静帧估算":"实时")+" · 智能增强 · "+AdaptiveTone.label(smart);
            info.setTextColor(fresh?green():status==PreviewStatus.STALLED?0xffe18b40:cSub);
            info.setText((debug && (fresh || captured)?light:status.title) +
                    (level==0 && strength>0 ? "  ·  仅预览校正" : ""));
            int id = ++revision;
            resizeVideo();
            if (running && !captured) {
                live.frame(0,p,left,mirror,strength);
                return;
            }
            if(!captured || source==null) return;
            int[] framePixels = source;
            worker.execute(() -> {
                if (revision != id) return;
                int w=826, h=(int)Math.round((double)height*w/width);
                int[] pixels=framePixels;
                if(brighten && smart>0) {
                    if(lastRaw!=framePixels || lastStrength!=smart || lastSide!=left || lastRow!=crop.row) {
                        lastEnhanced=AdaptiveTone.preview(framePixels,left,smart,crop.row);
                        lastRow=crop.row;
                        lastRaw=framePixels;
                        lastStrength=smart;
                        lastSide=left;
                    }
                    pixels=lastEnhanced;
                }
                int[] out=new int[w*h];
                for (int y=0;y<h;y++) {
                    if (revision != id) return;
                    for (int x=0;x<w;x++) {
                        out[y*w+x]=crop.sample(pixels,left,mirror,strength,(x+.5)/w,(y+.5)/h);
                    }
                }
                if (revision != id) return;
                if (brighten && smart==0 && locked) NightTone.preview(out,w);
                else if (brighten && smart==0) BrightnessAlgorithm.preview(out,night,dayLevel);
                Bitmap bitmap=Bitmap.createBitmap(out,w,h,Bitmap.Config.ARGB_8888);
                poller.post(() -> {if (revision==id && dialog.isShowing()) image.setImageBitmap(bitmap);});
            });
        }
    }

    private LinearLayout buildCaptureTab() {
        LinearLayout content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        addSection(content, "停车采集与截图");
        LinearLayout card = makeCard();
        addDescriptionRow(card, "请先停稳挂 P 挡，退出原厂影像并打开浮窗总开关。取帧时会暂时停用畸变校正。");
        addDescriptionRow(card, "1   点下方按钮，保持本页在前台，打任意一侧转向灯并等浮窗稳定。");
        addDescriptionRow(card, "2   取帧后关灯，等浮窗消失。确认四路画面完整，用 P7Snap 截主屏。");
        addDescriptionRow(card, "3   点“调视角”比较左右预设。静帧 90 秒后自动关闭，请及时保存。");
        addButtonRow(card, "从浮窗取一帧", "最多等待 25 秒，不会另开相机。",
                "开始采集", v -> startCapture());
        content.addView(card);
        addSection(content, "发到手机");
        LinearLayout transfer = makeCard();
        addDescriptionRow(transfer, "在 P7Snap 勾选主屏截图，点“扫码下载”。手机和车机连接同一 Wi-Fi，扫码下载原文件。也可以用 LocalSend。");
        addDescriptionRow(transfer, "如果取帧失败或画面不是四宫格，请直接截取左右打灯浮窗。夜间请在同一位置各截一张提亮关、开的画面。");
        content.addView(transfer);
        return content;
    }

    private void startCapture() {
        startCapture(null);
    }

    private void startCapture(ProfileEditor editor) {
        if (!ServiceBridge.isLinkActive()) {
            Toast.makeText(this, "请先开启浮窗总开关，等待连接完成", Toast.LENGTH_LONG).show();
            return;
        }
        if (editor == null) closeCapture();
        else if (capture != null || !editor.dialog.isShowing()) return;
        AlertDialog waiting = new AlertDialog.Builder(this)
                .setTitle("等待打灯画面")
                .setMessage("请停稳挂 P 挡，退出原厂影像，打任意一侧转向灯并保持几秒。取帧期间暂时停用畸变校正，成功后请关灯。静帧保留 90 秒。")
                .setNegativeButton("取消", null).create();
        captureDialog = waiting;
        waiting.setOnDismissListener(dialog -> {
            if (captureDialog == waiting) {
                captureDialog = null;
                if (capture != null) capture.cancel();
                capture = null;
            }
        });
        waiting.show();
        capture = ParkingCapture.arm((frame, error) -> {
            if (!waiting.isShowing() || isFinishing() || isDestroyed()) return;
            captureDialog = null;
            waiting.dismiss();
            if (frame == null) {
                capture = null;
                Toast.makeText(this, error, Toast.LENGTH_LONG).show();
                return;
            }
            if (editor == null) {
                showFrame(frame);
            } else if (editor.dialog.isShowing()) {
                editor.useFrame(frame);
                captureDialog = editor.dialog;
                capture.reviewUntilDismissed(editor.dialog::dismiss);
                Toast.makeText(this,"已取停车静帧，请关灯。90 秒内保存视角。",Toast.LENGTH_LONG).show();
            } else closeCapture();
        });
    }

    private void closeCapture() {
        endPreview();
        if (profileDialog != null) profileDialog.dismiss();
        ParkingCapture previous = capture;
        capture = null;
        if (previous != null) previous.cancel();
        Dialog old = captureDialog;
        captureDialog = null;
        if (old != null && old.isShowing()) old.dismiss();
    }

    private void showFrame(Bitmap frame) {
        Dialog dialog = new Dialog(this, android.R.style.Theme_Material_NoActionBar);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        LinearLayout page = previewPage(dialog,"停车静帧","左右镜头与四宫格");
        TextView header = text("", 16f, cText, true);
        header.setGravity(Gravity.CENTER);
        header.setPadding(0, 0, 0, dp(8));
        page.addView(header);
        ImageView image = new ImageView(this);
        image.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        page.addView(image, new LinearLayout.LayoutParams(-1, 0, 1));
        LinearLayout actions = new LinearLayout(this);
        actions.setPadding(0, dp(8), 0, 0);
        page.addView(actions);
        String[] labels = {"四宫格", "左侧", "右侧", "调视角", "关闭"};
        final int[] selected = {0};
        Button[] buttons = new Button[labels.length];
        for (int pos = 0; pos < labels.length; pos++) {
            int index=(pos+4)%labels.length;
            final int i = index;
            Button button = makeButton(labels[i], false);
            buttons[i] = button;
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, dp(48), 1f);
            lp.setMargins(dp(4), 0, dp(4), 0);
            actions.addView(button, lp);
            button.setOnClickListener(v -> {
                if (i == 4) { dialog.dismiss(); return; }
                if (i == 3) { editProfiles(frame,selected[0] != 2); return; }
                selected[0] = i;
                for (int j = 0; j < buttons.length; j++) {
                    buttons[j].setBackground(rounded(i == j ? cAccent : cSurfaceAlt, 0, 14f));
                    buttons[j].setTextColor(i == j ? cOnAccent : cButtonText);
                }
                Bitmap shown = i == 0 ? frame : Bitmap.createBitmap(frame, i == 1 ? 0 : 640, ProfileStore.sideRow(prefs).top, 640, 360);
                image.setImageBitmap(shown);
                header.setText("停车静帧  ·  " + labels[i] + "  " + shown.getWidth() + " × "
                        + shown.getHeight() + "  ·  " + ReleaseInfo.VERSION + "  ·  请关灯后截主屏");
            });
        }
        buttons[0].performClick();
        captureDialog = dialog;
        dialog.setOnDismissListener(d -> {
            image.setImageDrawable(null);
            if (captureDialog == dialog) closeCapture();
        });
        dialog.show();
        showCarBars(dialog.getWindow());
        dialog.getWindow().setLayout(-1, -1);
        capture.reviewUntilDismissed(dialog::dismiss);
    }

    private void cycleDewarpStrength() {
        if (!prefs.getBoolean(K_FISHEYE, false)) {
            return;
        }
        int level = prefs.getInt(K_DEWARP, 0);
        if (level <= 0) {
            return;
        }
        if(ProfileStore.load(prefs,true).correction>=0 && ProfileStore.load(prefs,false).correction>=0) {
            editProfiles(null,prefs.getBoolean(ProfileStore.LAST_LEFT,true));
            return;
        }
        int next = level >= 3 ? 1 : level + 1;
        prefs.edit().putInt(K_DEWARP, next).apply();
        Toast.makeText(this, "畸变校正强度：" + LEVELS[next], Toast.LENGTH_SHORT).show();
        refreshStates();
    }

    private void editSlot(boolean left,boolean warning) {
        if(!hasOverlay() || !cameraGranted()) { requestMissing(); return; }
        if(manualEditorBusy()) return;
        ServiceBridge.editSlotLayout(this,(warning?"S_":"P_")+(left?"LEFT":"RIGHT"));
        appendLog("已请求编辑"+(left?"左":"右")+(warning?"副窗":"主窗"));
        String tip = "拖动窗口移位，双击进入编辑，双指缩放，拖边改变形状";
        if (!linkOn && !linkRequested) {
            tip += "\n当前只是编辑预览；要响应打灯，请打开顶部浮窗总开关";
        }
        Toast.makeText(this, tip, Toast.LENGTH_LONG).show();
    }

    private void openCameraPreview() {
        Intent intent = new Intent();
        intent.setClassName(this, CAMERA_TEST);
        try {
            startActivity(intent);
        } catch (Throwable t) {
            Toast.makeText(this, "无法打开摄像头预览：" + t, Toast.LENGTH_SHORT).show();
        }
    }

    // ------------------------------------------------------------------
    // 预警
    // ------------------------------------------------------------------

    private LinearLayout buildWarningTab() {
        LinearLayout content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        addSection(content, "盲区文字提示");

        swBsd = makeSwitch();
        swBsdAuto = makeSwitch();
        swBsdKeep = makeSwitch();
        swBsdRed = makeSwitch();
        swBsdAlways = makeSwitch();
        swPark = makeSwitch();
        swSound = makeSwitch();

        addFullWidthTile(content, makeSwitchTile("左右盲区文字提示框",
                "默认仅在对应侧收到盲区预警时显示红框。可拖动，不影响影像弹窗。", swBsd));
        Button reset = makeButton("复位", false);
        reset.setOnClickListener(v -> new AlertDialog.Builder(this)
                .setTitle("复位提示框位置？")
                .setMessage("左右文字框将回到屏幕两侧，摄像头浮窗位置保持不变。")
                .setNegativeButton("取消", null)
                .setPositiveButton("复位", (d, which) -> {
                    // Also work offline, when no service or windows exist.
                    prefs.edit().remove("bsd_left_x").remove("bsd_left_y")
                            .remove("bsd_right_x").remove("bsd_right_y").apply();
                    if (ServiceBridge.isLinkActive()) ServiceBridge.resetBsdPositions(this);
                    Toast.makeText(this, "已清除左右提示框的位置记录", Toast.LENGTH_SHORT).show();
                }).show());
        bsdAlwaysHint=settingText("",layout.bodySize,cSub,false);
        addTileRow(content,
                makeSwitchTile("始终显示盲区状态", bsdAlwaysHint, swBsdAlways),
                makeControlTile("复位提示框位置", "仅恢复左右文字框的默认位置", reset));
        TextView hint = settingText("没有提示不代表盲区无车。可在「系统 → 影像保护」查看左右盲区信号。", layout.detailSize, cSub, false);
        hint.setPadding(dp(4),dp(10),0,dp(6));
        content.addView(hint);

        addSection(content, "影像与声音预警");
        addTileRow(content,
                makeSwitchTile("盲区预警弹窗", "预警时弹出对应侧影像，解除后延时收起", swBsdAuto),
                makeSwitchTile("盲区影像常显", "持续显示左右影像，原厂影像优先", swBsdKeep));
        addTileRow(content,
                makeSwitchTile("盲区预警红边", "预设视野红边占画面宽度约 8%，跟随镜像", swBsdRed),
                makeSwitchTile("变道声音提醒", "收到盲区预警时播放提示音", swSound));
        addFullWidthTile(content,makeSwitchTile(SettingsLayout.PARK_TITLE, SettingsLayout.PARK_DESCRIPTION, swPark));
        parkNote = settingText("", layout.detailSize, cSub, false);
        parkNote.setPadding(dp(4), dp(10), 0, 0);
        content.addView(parkNote);

        CompoundButton.OnCheckedChangeListener bsdListener =
                new CompoundButton.OnCheckedChangeListener() {
                    @Override
                    public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                        if (suppress) {
                            return;
                        }
                        if(buttonView==swBsdAuto || buttonView==swBsdKeep) {
                            boolean auto=swBsdAuto.isChecked() && !(buttonView==swBsdKeep && isChecked);
                            boolean keep=swBsdKeep.isChecked() && !(buttonView==swBsdAuto && isChecked);
                            prefs.edit().putBoolean(K_BSD_AUTO,auto)
                                    .putBoolean(DisplayPolicy.BlindWindows.KEEP,keep).apply();
                            if(buttonView==swBsdKeep && keep)
                                Toast.makeText(SettingsActivity.this,"点击任一影像的 × 可退出常显",Toast.LENGTH_SHORT).show();
                            refreshStates();
                        }
                        ServiceBridge.applyConfig(SettingsActivity.this,
                                swBsd.isChecked(), swBsdAlways.isChecked(),
                                swBsdAuto.isChecked(), swBsdRed.isChecked());
                        refreshStates();
                    }
                };
        swBsd.setOnCheckedChangeListener(bsdListener);
        swBsdAlways.setOnCheckedChangeListener(bsdListener);
        swBsdAuto.setOnCheckedChangeListener(bsdListener);
        swBsdKeep.setOnCheckedChangeListener(bsdListener);
        swBsdRed.setOnCheckedChangeListener(bsdListener);
        swPark.setOnCheckedChangeListener((button,enabled) -> {
            if (suppress) return;
            // Publish both flags together before the stock service reloads its DOW state.
            prefs.edit().putBoolean(K_DOW,enabled).putBoolean(PassengerSeatPopup.KEY,enabled).apply();
            if (!enabled) OverlayGuard.cancelPassengerPopup();
            ServiceBridge.setDowAutoOverlay(SettingsActivity.this,enabled);
            appendLog(SettingsLayout.PARK_TITLE + (enabled ? "已开启" : "已关闭"));
            refreshStates();
        });
        swSound.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                if (suppress) {
                    return;
                }
                ServiceBridge.setSoundAlertEnabled(SettingsActivity.this, isChecked);
                appendLog("变道声音提醒：" + (isChecked ? "开启" : "关闭"));
                refreshStates();
            }
        });
        return content;
    }

    // ------------------------------------------------------------------
    // 系统：使用说明 / 关于 + 诊断
    // ------------------------------------------------------------------

    private LinearLayout buildSystemTab() {
        LinearLayout content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        content.addView(buildTopPanel());
        addSection(content, "影像保护");
        addDescriptionRow(content, "倒车后：D 挡连续两次车速超过 11 km/h，或挂 P 挡且原厂退出后恢复；原厂影像或窄路在屏时优先让位。");

        LinearLayout health = makeCard();
        LinearLayout summaryRow = new LinearLayout(this);
        summaryRow.setOrientation(LinearLayout.HORIZONTAL);
        summaryRow.setGravity(Gravity.CENTER_VERTICAL);
        summaryRow.setPadding(dp(16), dp(12), dp(16), dp(12));
        LinearLayout summaryText = vertical();
        tvHealthState = settingText("", layout.titleSize, cText, true);
        summaryText.addView(tvHealthState);
        tvHealthBrief = settingText("", layout.bodySize, cSub, false);
        tvHealthBrief.setLineSpacing(0f, 1.15f);
        tvHealthBrief.setPadding(0, dp(6), 0, 0);
        summaryText.addView(tvHealthBrief);
        summaryRow.addView(summaryText, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        tvHealth = settingText("", layout.detailSize, cText, false);
        tvHealth.setLineSpacing(0f, 1.25f);
        tvHealth.setPadding(dp(16), dp(12), dp(16), dp(12));
        tvHealth.setVisibility(healthExpanded ? View.VISIBLE : View.GONE);
        Button healthToggle = topAction("查看详细状态  ∨");
        healthToggle.setTextColor(green());
        healthToggle.setMinHeight(layout.actionHeight);
        View detailRule=divider();
        detailRule.setVisibility(healthExpanded ? View.VISIBLE : View.GONE);
        View.OnClickListener toggleHealth=v -> {
            healthExpanded = !healthExpanded;
            tvHealth.setVisibility(healthExpanded ? View.VISIBLE : View.GONE);
            detailRule.setVisibility(tvHealth.getVisibility());
            healthToggle.setText(healthExpanded ? "收起详细状态  ∧" : "查看详细状态  ∨");
            refreshHealthSummary();
        };
        healthToggle.setOnClickListener(toggleHealth);
        summaryRow.setOnClickListener(toggleHealth);
        healthToggle.setText(healthExpanded ? "收起详细状态  ∧" : "查看详细状态  ∨");
        summaryRow.addView(healthToggle,layout.actionSize*9,layout.actionHeight);
        health.addView(summaryRow);
        health.addView(detailRule,-1,Math.max(1,dp(1)));
        health.addView(tvHealth);
        addFullWidthTile(content, health);

        Switch guard = makeSwitch();
        guard.setChecked(prefs.getBoolean(OverlayGuard.STRICT,true));
        guard.setOnCheckedChangeListener((b,v) -> prefs.edit().putBoolean(OverlayGuard.STRICT,v).apply());
        Switch freeze = makeSwitch();
        freeze.setChecked(prefs.getBoolean(OverlayGuard.FREEZE,true));
        freeze.setOnCheckedChangeListener((button,enabled) -> {
            if(enabled) {
                prefs.edit().putBoolean(OverlayGuard.FREEZE,true).apply();
                return;
            }
            // Keep protection active until the user explicitly accepts the risk.
            if(!prefs.getBoolean(OverlayGuard.FREEZE,true)) return;
            button.setChecked(true);
            new AlertDialog.Builder(this)
                    .setTitle("关闭影像卡顿保护？")
                    .setMessage("关闭后，影像中断时浮窗可能停留在最后一帧，容易被误认为实时画面。")
                    .setNegativeButton("保持开启",null)
                    .setPositiveButton("确认关闭",(dialog,which)->{
                        prefs.edit().putBoolean(OverlayGuard.FREEZE,false).apply();
                        button.setChecked(false);
                    }).show();
        });
        addTileRow(content,makeSwitchTile("信号超时保护","挡位或前台信号超时暂停浮窗",guard),
                makeSwitchTile("影像卡顿保护","浮窗停更时遮住旧画面，恢复后自动显示",freeze));
        addSection(content, "诊断与调试");
        LinearLayout diagContent = vertical();
        diagContent.setVisibility(diagnosticsExpanded ? View.VISIBLE : View.GONE);
        Button diagToggle = makeButton("", false);
        diagToggle.setTextSize(TypedValue.COMPLEX_UNIT_PX, layout.actionSize);
        diagToggle.setMinHeight(dp(44));
        diagToggle.setLayoutParams(new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, dp(46)));
        styleExpandButton(diagToggle, diagnosticsExpanded);
        diagToggle.setContentDescription((diagnosticsExpanded ? "收起" : "展开") + "高级诊断与测试");
        LinearLayout diagCard = makeCard();
        diagCard.addView(homeRow("高级诊断与测试", "最近五次打灯 · 停更阈值 · 状态日志 · 停车采集", diagToggle, 116));
        addFullWidthTile(content, diagCard);

        Button captureToggle = makeButton("停车采集与截图   ›", false);
        LinearLayout capturePanel = buildCaptureTab();
        capturePanel.setVisibility(View.GONE);
        captureToggle.setOnClickListener(v -> {
            boolean show = capturePanel.getVisibility() != View.VISIBLE;
            capturePanel.setVisibility(show ? View.VISIBLE : View.GONE);
            captureToggle.setText(show ? "收起停车采集与截图" : "停车采集与截图   ›");
        });
        diagContent.addView(captureToggle, -1, layout.actionHeight + px(12));
        diagContent.addView(capturePanel);

        addSection(diagContent, "打灯响应");
        Switch fast = makeSwitch();
        fast.setChecked(prefs.getBoolean(OverlayGuard.FAST, true));
        fast.setOnCheckedChangeListener((b, v) -> prefs.edit().putBoolean(OverlayGuard.FAST, v).apply());
        addFullWidthTile(diagContent, makeSwitchTile("加快首帧（实验）",
                "查询顺畅时缩短轮询等待。若出现卡顿或不稳定，关闭可恢复原等待时间。", fast));
        LinearLayout performance = makeCard();
        addCardHeaderWithButton(performance, "最近五次打灯", "清空", v -> {
            OverlayGuard.timing.clear();
            tvTiming.setText(OverlayGuard.timeReport());
        });
        tvTiming = settingText(OverlayGuard.timeReport(), layout.detailSize, cText, false);
        tvTiming.setLineSpacing(0, 1.25f);
        tvTiming.setPadding(0, dp(8), 0, dp(8));
        performance.addView(tvTiming);
        addDescriptionRow(performance, "各列均为收到转向信号后的毫秒数。首次更新指窗口纹理更新，未经过的阶段显示 —。");
        addFullWidthTile(diagContent, performance);
        Button timeout = makeButton(prefs.getInt(OverlayGuard.LIMIT, 700) + " ms", false);
        timeout.setOnClickListener(v -> {
            int limit = prefs.getInt(OverlayGuard.LIMIT, 700);
            int next = limit == 700 ? 1000 : limit == 1000 ? 500 : 700;
            prefs.edit().putInt(OverlayGuard.LIMIT, next).apply();
            timeout.setText(next + " ms");
        });
        addFullWidthTile(diagContent, makeControlTile("停更阈值", "点击切换 500、700、1000 ms，首次出图另等 1.5 秒", timeout));

        LinearLayout diagDetail = makeCard();
        addButtonRow(diagDetail, "摄像头预览", "单独检查相机输入，调节视角请进入画面页。", "打开", v -> openCameraPreview());
        addCardDivider(diagDetail);
        addCardHeaderWithButton(diagDetail, "主窗更新探针", "清空探针",
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        ServiceBridge.clearProbeRecords();
                        lastProbeText = "";
                        refreshProbePanel();
                    }
                });
        tvProbe = settingText("暂无记录", layout.detailSize, cSub, false);
        tvProbe.setTypeface(Typeface.MONOSPACE);
        tvProbe.setLineSpacing(0f, 1.13f);
        tvProbe.setPadding(0, dp(10), 0, dp(8));
        diagDetail.addView(tvProbe);

        addCardDivider(diagDetail);
        addCardHeaderWithButton(diagDetail, "状态日志", "清空日志",
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        logLines.clear();
                        prefs.edit().remove(PANE_EVENTS).apply();
                        ServiceBridge.clearLogs();
                        appendLog("日志已清空");
                    }
                });
        tvLog = settingText("暂无日志", layout.detailSize, cSub, false);
        tvLog.setTypeface(Typeface.MONOSPACE);
        tvLog.setLineSpacing(0f, 1.13f);
        tvLog.setPadding(0, dp(10), 0, dp(8));
        diagDetail.addView(tvLog);
        addFullWidthTile(diagContent, diagDetail);
        diagToggle.setOnClickListener(v -> {
            diagnosticsExpanded = !diagnosticsExpanded;
            diagContent.setVisibility(diagnosticsExpanded ? View.VISIBLE : View.GONE);
            styleExpandButton(diagToggle, diagnosticsExpanded);
            diagToggle.setContentDescription((diagnosticsExpanded ? "收起" : "展开") + "高级诊断与测试");
        });
        content.addView(diagContent);
        refreshHealthSummary();
        return content;
    }

    private void addCardHeaderWithButton(LinearLayout card, String title,
                                         String buttonLabel, View.OnClickListener click) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(0, dp(10), 0, 0);
        row.addView(settingText(title, layout.titleSize, cText, true), new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        Button b = makeButton(buttonLabel, false);
        b.setTextSize(TypedValue.COMPLEX_UNIT_PX, layout.detailSize);
        b.setOnClickListener(click);
        row.addView(b, new LinearLayout.LayoutParams(dp(110), dp(42)));
        card.addView(row);
    }

    private void showHelpDialog() {
        new AlertDialog.Builder(this)
                .setTitle("使用说明")
                .setMessage(HELP_TEXT)
                .setPositiveButton("知道了", null)
                .show();
    }

    // ------------------------------------------------------------------
    // 状态、轮询与动作
    // ------------------------------------------------------------------

    private String healthReport(String report) {
        return report + "\n副驾座椅    " + OverlayGuard.passengerStatus()
                + "\n" + WarningBars.report() + "\n\n"
                + NightMode.read(this).describe() + "\n" + BranchBrightnessHook.report(prefs)
                + "\n" + ExposureProbe.report();
    }

    private String healthBrief(String report) {
        String gear = "", window = "";
        for (String raw : report.split("\n")) {
            String line = raw.trim();
            if (line.startsWith("挡位 ")) {
                int cut = line.indexOf("    全景模式");
                gear = cut > 0 ? line.substring(0, cut) : line;
            } else if (line.startsWith("原厂窗口 ")) {
                int cut = line.indexOf("    倒车结束保护");
                window = cut > 0 ? line.substring(0, cut) : line;
            }
        }
        if (gear.isEmpty()) return "打开详细状态查看当前数据";
        return window.isEmpty() ? gear : gear + "    " + window;
    }

    private void refreshHealthSummary() {
        if (tvHealthState == null) return;
        String status = currentLinkStatus();
        String report = linkOn ? OverlayGuard.report() : status;
        boolean normal = "信号正常".equals(status);
        boolean bad = OverlayGuard.ADB_ERROR.equals(status) || status.contains("异常") || status.contains("超时");
        tvHealthState.setText("●  " + status);
        tvHealthState.setTextColor(normal ? green() : bad ? cDanger : cText);
        tvHealthBrief.setText(linkOn ? healthBrief(report) :
                linkRequested ? "正在连接车辆信号" : "请在「画面」页开启影像浮窗总开关");
        if (healthExpanded) tvHealth.setText(healthReport(report));
    }

    private void refreshStates() {
        suppress = true;
        try {
            boolean fish = prefs.getBoolean(K_FISHEYE, false);
            int dewarp = prefs.getInt(K_DEWARP, 0);
            if (swBright != null) {
                swBright.setChecked(prefs.getInt(K_BRIGHT, 1) != 0);
            }
            if (nightLock!=null) {
                boolean bright=swBright.isChecked();
                boolean classic=BranchBrightnessHook.preferred(prefs,1)==0;
                legacyLight.setChecked(classic);
                legacyLight.setEnabled(!AdaptiveGles.failed());
                classicOptions.setVisibility(classic?View.VISIBLE:View.GONE);
                int active=AdaptiveTone.level(prefs.getInt(AdaptiveTone.LEVEL,2))-1;
                if(!smartLevels[active].isSelected()) highlight(smartLevels,active);
                for(int i=0;i<3;i++) {
                    smartLevels[i].setSelected(active==i);
                    smartLevels[i].setEnabled(bright && !classic);
                }
                lockRow.setAlpha(bright && !classic?1f:.65f);
                lockHint.setText(!bright?"请先开启画质增强":AdaptiveGles.failed()?"GPU 暂不可用，已自动回退兼容模式":
                        classic?"兼容模式生效中，展开更多可查看设置":"");
                lockHint.setVisibility(bright && !classic && !AdaptiveGles.failed()?View.GONE:View.VISIBLE);
                advancedState.setText(fish?(ProfileStore.sideRow(prefs)==SideRow.UPPER?"左右在上排":"左右在下排")+" · 校正"+(dewarp>0?"开":"关")+" · 兼容模式"+(classic?"开":"关"):"自由布局 · 手动选区");
                styleExpandButton(expandPicture,pictureExpanded);
                expandPicture.setContentDescription((pictureExpanded?"收起":"展开")+"高级画面设置");
                for(int i=0;i<2;i++) {
                    ViewProfile p=ProfileStore.load(prefs,i==0);
                    String correction=dewarp<=0?"关":p.correction<0?LEVELS[Math.min(dewarp,3)]:p.correction+"%";
                    String mode=fish?ViewProfile.NAMES[p.family()<0?p.preset:p.family()]:SettingsLayout.VIEW_MODES[2];
                    viewSummary[i].setText(fish?mode+(p.preset==ViewProfile.CUSTOM?" · 已微调":"")
                            +"  ·  校正 "+correction+(ProfileStore.mirror(prefs,i==0)?"  ·  镜像开":"  ·  镜像关"):"自由布局  ·  位置独立");
                }
            }
            if (swDewarp != null) {
                swDewarp.setChecked(fish && dewarp > 0);
                swDewarp.setEnabled(fish);
                swDewarp.setAlpha(fish ? 1f : 0.4f);
            }
            if (btnDewarpStrength != null) {
                if (!fish) {
                    btnDewarpStrength.setText("未开启");
                    btnDewarpStrength.setEnabled(false);
                    btnDewarpStrength.setAlpha(0.4f);
                } else {
                    int level = Math.max(0, Math.min(3, dewarp));
                    int left=ProfileStore.load(prefs,true).correction;
                    int right=ProfileStore.load(prefs,false).correction;
                    String l=left<0?LEVELS[level]:left+"%";
                    String r=right<0?LEVELS[level]:right+"%";
                    btnDewarpStrength.setText(level==0?"未开启":l.equals(r)?"左右 "+l:"左 "+l+"  右 "+r);
                    btnDewarpStrength.setEnabled(level > 0);
                    btnDewarpStrength.setAlpha(level > 0 ? 1f : 0.4f);
                }
            }
            if (swHazard != null) {
                swHazard.setChecked(prefs.getBoolean(K_HAZARD, false));
            }
            if (swBsd != null) {
                swBsd.setChecked(prefs.getBoolean(K_BSD, false));
                swBsdAuto.setChecked(prefs.getBoolean(K_BSD_AUTO, false));
                swBsdKeep.setChecked(prefs.getBoolean(DisplayPolicy.BlindWindows.KEEP,false));
                swBsdRed.setChecked(prefs.getBoolean(K_BSD_RED, true));
                swBsdAlways.setChecked(prefs.getBoolean(K_BSD_ALWAYS, false));
                swBsdAlways.setEnabled(swBsd.isChecked());
                swBsdAlways.setAlpha(swBsd.isChecked() ? 1f : 0.4f);
                bsdAlwaysHint.setText(swBsd.isChecked() ? "灰色表示暂无预警，橙色表示信号未确认" :
                        "请先开启上方的左右盲区文字提示框");
                boolean door=prefs.getBoolean(K_DOW,false);
                boolean passenger=prefs.getBoolean(PassengerSeatPopup.KEY,false);
                swPark.setChecked(SettingsLayout.parkChecked(door,passenger));
                parkNote.setText(SettingsLayout.parkNote(door,passenger));
                parkNote.setTextColor(door==passenger ? cSub : cText);
                swSound.setChecked(prefs.getBoolean(K_SOUND, true));
            }
            if (swLink != null) {
                swLink.setChecked(linkRequested);
            }
        } finally {
            suppress = false;
        }
    }

    /** 刷新动态状态；若因车机昼夜变化重建了界面，返回 true。 */
    private boolean refreshDynamic() {
        if(activeProfile!=null) activeProfile.resumeIfFree();
        if(swBsdKeep!=null && swBsdKeep.isChecked()!=prefs.getBoolean(DisplayPolicy.BlindWindows.KEEP,false))
            refreshStates();
        boolean active = ServiceBridge.isLinkActive();
        long now = System.currentTimeMillis();
        if (!linkEnabling && now - lastLinkToggleAt > 2500L) {
            linkRequested = active;
        }
        linkOn = active;
        if (!suppress) {
            suppress = true;
            try {
                if (swLink != null) {
                    swLink.setChecked(linkRequested);
                }
            } finally {
                suppress = false;
            }
        }
        renderStatusChip();
        refreshHealthSummary();
        if (tvTiming != null) tvTiming.setText(OverlayGuard.timeReport());
        drainServiceLogs();
        refreshPermissionButtons();
        if (currentTab == 2) {
            refreshProbePanel();
        }
        return maybeRecreateForNightMode();
    }

    private void drainServiceLogs() {
        List<?> lines = ServiceBridge.drainLogs();
        if (lines == null || lines.isEmpty()) {
            return;
        }
        String time = logTime();
        for (Object line : lines) {
            if (line instanceof String) recordLog(time, (String) line);
        }
        renderLog();
    }

    private void appendLog(String message) {
        recordLog(logTime(), message);
        renderLog();
    }

    private static String logTime() {
        return new SimpleDateFormat("HH:mm:ss", Locale.getDefault())
                .format(new Date());
    }

    private void recordLog(String time, String message) {
        logLines.add(time + " " + message);
        while (logLines.size() > 160) {
            logLines.remove(0);
        }
    }

    private void renderLog() {
        if (tvLog == null) {
            return;
        }
        StringBuilder sb = new StringBuilder();
        String panes=prefs.getString(PANE_EVENTS,"");
        if (!panes.isEmpty()) sb.append("分屏记录\n").append(panes).append("\n\n");
        for (int i = 0; i < logLines.size(); i++) {
            if (i > 0) {
                sb.append('\n');
            }
            sb.append(logLines.get(i));
        }
        tvLog.setText(sb.length()==0?"暂无日志":sb.toString());
    }

    private void refreshProbePanel() {
        if (tvProbe == null) {
            return;
        }
        ServiceBridge.ensureProbeRunning();
        String text = ServiceBridge.getProbeText();
        if (!text.equals(lastProbeText)) {
            lastProbeText = text;
            tvProbe.setText(text);
        }
    }

    private boolean cameraGranted() {
        return checkSelfPermission("android.permission.CAMERA")==PackageManager.PERMISSION_GRANTED;
    }

    private void requestMissing() {
        if(!hasOverlay()) {
            try {
                startActivity(new Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                        Uri.parse("package:"+getPackageName())));
            } catch(RuntimeException e) {
                Toast.makeText(this,"请在车机设置中允许悬浮窗",Toast.LENGTH_SHORT).show();
            }
        } else if(!cameraGranted()) {
            requestPermissions(new String[]{"android.permission.CAMERA"},REQ_CAMERA);
        }
    }

    private void permissionState(TextView view,String label,boolean ok) {
        if(Boolean.valueOf(ok).equals(view.getTag())) return;
        view.setTag(ok);
        int warning=nightMode?0xffffbf78:cDanger;
        view.setTextColor(ok?cText:warning);
        statusText(view,ok?"✓  ":"!  ",label+(ok?"已授权":"未授权"),ok?green():warning);
    }

    private void refreshPermissionButtons() {
        boolean overlay=hasOverlay(),camera=cameraGranted();
        permissionState(overlayState,"悬浮窗",overlay);
        permissionState(cameraState,"相机",camera);
        if(btnOverlayPerm!=null) showPermission(btnOverlayPerm,"悬浮窗",overlay);
        if(btnCameraPerm!=null) showPermission(btnCameraPerm,"相机",camera);
        if(permissionCard==null) return;
        boolean fish=prefs.getBoolean(K_FISHEYE,false);
        int state=(overlay?1:0)+(camera?2:0)+(fish?4:0);
        if(Integer.valueOf(state).equals(permissionCard.getTag())) return;
        permissionCard.setTag(state);
        boolean ready=overlay && camera;
        permissionCard.setVisibility(ready?View.GONE:View.VISIBLE);
        if(!ready) {
            grantTitle.setText(overlay?"还需相机权限":camera?"还需悬浮窗权限":"请先允许悬浮窗和相机");
            grantHint.setText(overlay?"允许使用相机后，才能显示打灯影像和实时预览":
                    "允许在其他应用上方显示打灯影像");
            grantAction.setText(overlay?"允许使用相机":"允许悬浮窗");
        }
        for(TextView action:viewAction) {
            action.setText(!ready?"去授权  ›":fish?"主窗调节  ›":"编辑主窗  ›");
            action.setTextColor(ready?green():secondary());
        }
    }

    private void showPermission(Button button, String name, boolean granted) {
        // This runs on every status poll. Repaint only on first display or a change.
        if (Boolean.valueOf(granted).equals(button.getTag())) return;
        button.setTag(granted);
        button.setText(SettingsLayout.permissionLabel(name, granted));
        button.setTextColor(SettingsLayout.permissionText(nightMode, granted));
        button.setBackground(rounded(SettingsLayout.permissionFill(nightMode, granted), 0, 14f));
    }

    private boolean hasOverlay() {
        return Settings.canDrawOverlays(this);
    }

    private void saveAdbEdits() {
        if (etHost == null || etPort == null) {
            return;
        }
        String host = etHost.getText().toString().trim();
        int port;
        try {
            port = Integer.parseInt(etPort.getText().toString().trim());
        } catch (NumberFormatException e) {
            return;
        }
        if (host.isEmpty() || port <= 0 || port > 65535) {
            return;
        }
        SharedPreferences.Editor editor = prefs.edit();
        if (!host.equals(prefs.getString(K_HOST, ""))) {
            editor.putString(K_HOST, host);
        }
        if (port != prefs.getInt(K_PORT, 0)) {
            editor.putInt(K_PORT, port);
        }
        editor.apply();
    }

    private void enableLink() {
        String host;
        int port;
        if (etHost != null && etPort != null) {
            host = etHost.getText().toString().trim();
            try {
                port = Integer.parseInt(etPort.getText().toString().trim());
            } catch (NumberFormatException e) {
                port = -1;
            }
        } else {
            host = prefs.getString(K_HOST, "127.0.0.1").trim();
            port = prefs.getInt(K_PORT, 5050);
        }
        if (host.isEmpty() || port <= 0 || port > 65535) {
            linkRequested = false;
            linkEnabling = false;
            linkAttempt.incrementAndGet();
            suppress = true;
            if (swLink != null) {
                swLink.setChecked(false);
            }
            suppress = false;
            appendLog("ADB 地址或端口无效");
            Toast.makeText(this, "ADB 地址或端口无效", Toast.LENGTH_SHORT).show();
            renderStatusChip();
            return;
        }
        prefs.edit().putString(K_HOST, host).putInt(K_PORT, port).apply();
        lastLinkToggleAt = System.currentTimeMillis();
        linkRequested = true;
        linkEnabling = true;
        final int attempt = linkAttempt.incrementAndGet();
        appendLog("正在经 ADB 自动授权相机与悬浮窗权限…");
        renderStatusChip();
        ServiceBridge.applyConfig(this,
                prefs.getBoolean(K_BSD, false),
                prefs.getBoolean(K_BSD_ALWAYS, false),
                prefs.getBoolean(K_BSD_AUTO, false),
                prefs.getBoolean(K_BSD_RED, true));
        final String grantHost = host;
        final int grantPort = port;
        // ADB 连接可能等 5 秒以上；放到工作线程，避免点击总开关时卡住整个界面。
        new Thread(new Runnable() {
            @Override
            public void run() {
                final String grantLog = autoGrant(grantHost, grantPort);
                poller.post(new Runnable() {
                    @Override
                    public void run() {
                        if (attempt != linkAttempt.get() || !linkRequested) {
                            return;
                        }
                        linkEnabling = false;
                        lastLinkToggleAt = System.currentTimeMillis();
                        boolean alive = !isFinishing() && !isDestroyed();
                        if (alive) {
                            if (grantLog != null && !grantLog.isEmpty()) {
                                appendLog(grantLog);
                            }
                            if (!hasOverlay()) {
                                appendLog("悬浮窗权限仍不可用（自动授权未生效或已跳过），浮窗可能无法弹出");
                            }
                            if (checkSelfPermission("android.permission.CAMERA")
                                    != PackageManager.PERMISSION_GRANTED) {
                                appendLog("相机权限仍不可用（自动授权未生效或已跳过），预览可能黑屏");
                            }
                        }
                        ServiceBridge.startLink(getApplicationContext(), grantHost, grantPort);
                        if (alive) {
                            linkOn = ServiceBridge.isLinkActive();
                            refreshPermissionButtons();
                            renderStatusChip();
                        }
                    }
                });
            }
        }, "P7AdbGrant").start();
    }

    /** Runs on a worker thread; never touches views. Returns log text for the UI thread. */
    private String autoGrant(String host, int port) {
        StringBuilder log = new StringBuilder();
        Object adb = null;
        try {
            Class<?> ac = Class.forName(ADB_CLIENT);
            byte[] key = InstallationKey.load(getApplicationContext());
            try {
                adb = ac.getConstructor(String.class, int.class, byte[].class)
                        .newInstance(host, port, key);
            } finally {
                java.util.Arrays.fill(key, (byte)0);
            }
            Method exec = ac.getMethod("exec", String.class);
            if (!hasOverlay()) {
                Object out = exec.invoke(adb, "appops set " + getPackageName()
                        + " SYSTEM_ALERT_WINDOW allow");
                log.append("ADB 授权悬浮窗：").append(out == null || out.toString().trim().isEmpty()
                        ? "已执行" : out.toString().trim()).append('\n');
            }
            if (checkSelfPermission("android.permission.CAMERA")
                    != PackageManager.PERMISSION_GRANTED) {
                Object out = exec.invoke(adb, "pm grant " + getPackageName()
                        + " android.permission.CAMERA");
                log.append("ADB 授权相机：").append(out == null || out.toString().trim().isEmpty()
                        ? "已执行" : out.toString().trim()).append('\n');
            }
        } catch (Throwable t) {
            Throwable cause = t.getCause() != null ? t.getCause() : t;
            log.append("ADB 自动授权失败（不影响手动授权）：").append(cause.getMessage());
        } finally {
            if (adb != null) {
                try {
                    adb.getClass().getMethod("close").invoke(adb);
                } catch (Throwable ignored) {
                }
            }
        }
        return log.toString().trim();
    }

    private void startPoller() {
        if (pollerRunning) {
            return;
        }
        pollerRunning = true;
        poller.post(refreshRunnable);
    }

    private void stopPoller() {
        pollerRunning = false;
        poller.removeCallbacks(refreshRunnable);
    }

    private void showAbout() {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(dp(22), dp(8), dp(22), dp(4));

        TextView version = text("P7全视影像熊猫版", 21f, cText, true);
        box.addView(version);
        TextView info = text("版本：" + ReleaseInfo.VERSION
                + "\n系统：Android " + Build.VERSION.RELEASE
                + "（API " + Build.VERSION.SDK_INT + "）"
                + "\n"+SettingsLayout.ORIGINAL+"\n"+SettingsLayout.ORIGINAL_URL
                + "\n"+SettingsLayout.PANDA+"\n"+SettingsLayout.PANDA_URL
                + "\n"+SettingsLayout.SUPPORT, 15f,
                cSub, false);
        info.setLineSpacing(0f, 1.15f);
        info.setPadding(0, dp(12), 0, dp(12));
        box.addView(info);
        TextView license = text(SettingsLayout.FREE+"\n本软件按“原样”提供，分发须保留版权与原始开源地址。",
                15f, cText, false);
        license.setLineSpacing(0f, 1.15f);
        box.addView(license);

        ScrollView scroll=new ScrollView(this);
        scroll.addView(box);
        new AlertDialog.Builder(this)
                .setTitle("关于 P7全视影像")
                .setView(scroll)
                .setPositiveButton("关闭", null)
                .setNeutralButton("原作者项目", (dialog, which) -> openCredit(SettingsLayout.ORIGINAL_URL))
                .setNegativeButton("下载 APK", (dialog, which) -> openCredit(SettingsLayout.DOWNLOAD_URL))
                .show();
    }

    // ------------------------------------------------------------------
    // 软件更新：内嵌更新中心（参考 XPHelper 的状态式交互）
    // ------------------------------------------------------------------

    private boolean hasCheckedUpdate() {
        return SettingsLayout.updateBadge(ReleaseInfo.VERSION_CODE,prefs.getInt(CHECKED_VERSION,0));
    }

    private void refreshUpdateBadge() {
        if (updateIcon!=null) updateIcon.setBadge(hasCheckedUpdate());
    }

    private LinearLayout buildUpdateTab() {
        LinearLayout content=vertical();
        buildUpdateCenter(content);
        addSection(content,"版本信息");
        LinearLayout version=makeCard();
        addButtonRow(version,"本版更新说明","查看 "+ReleaseInfo.VERSION+" 的功能改动与问题修复",
                "查看  ›",v->showInstalledNotes());
        content.addView(version);
        addSection(content,"帮助与关于");
        LinearLayout help=makeCard();
        addButtonRow(help,"使用说明","打灯、预警、窗口与视角调节","查看  ›",v->showHelpDialog());
        addButtonRow(help,"关于熊猫版","作者、项目地址与许可说明","查看  ›",v->showAbout());
        content.addView(help);
        return content;
    }

    private void showInstalledNotes() {
        String notes="• 「盲区预警弹窗」与「盲区影像常显」只能开启一项，也可以都关闭。\n\n"
                + "• 盲区预警时亮起琥珀色标识，解除后自动弹窗按打灯规则延时收起。\n\n"
                + "• 双侧常显时原厂影像优先。点击任一窗口的 × 可退出常显。";
        new AlertDialog.Builder(this).setTitle(ReleaseInfo.VERSION+"  ·  本版更新说明")
                .setMessage(notes).setPositiveButton("关闭",null).show();
    }

    private void buildUpdateCenter(LinearLayout content) {
        LinearLayout card = makeCard();

        LinearLayout head = new LinearLayout(this);
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);
        head.setPadding(0, dp(14), 0, dp(14));
        LinearLayout texts = vertical();
        updateHeadline = settingText("软件更新", layout.titleSize, cText, true);
        updateSub = settingText("", layout.bodySize, cSub, false);
        updateSub.setPadding(0, dp(3), 0, 0);
        texts.addView(updateHeadline);
        texts.addView(updateSub);
        head.addView(texts, new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        updateAction = topAction("检查更新");
        updateAction.setTextColor(cOnAccent);
        updateAction.setBackground(rounded(cAccent,0,14));
        updateAction.setOnClickListener(v -> onUpdateAction());
        texts.setPadding(0,0,dp(8),0);
        head.addView(updateAction,layout.updateButtonWidth,layout.updateButtonHeight);
        card.addView(head);
        addCardDivider(card);

        updateStatus = settingText("", layout.bodySize, cSub, false);
        updateStatus.setLineSpacing(0f, 1.15f);
        updateStatus.setPadding(0, dp(12), 0, dp(4));
        card.addView(updateStatus);

        updateProgressBox = vertical();
        updateProgressBox.setPadding(0, dp(10), 0, dp(4));
        updateProgressBar = new ProgressBar(this, null,
                android.R.attr.progressBarStyleHorizontal);
        updateProgressBar.setMax(100);
        updateProgressBar.setProgressTintList(ColorStateList.valueOf(cAccent));
        updateProgressBar.setIndeterminateTintList(ColorStateList.valueOf(cAccent));
        updateProgressBox.addView(updateProgressBar, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(8)));
        updateProgressText = settingText("", layout.detailSize, cSub, false);
        updateProgressText.setPadding(0, dp(6), 0, 0);
        updateProgressBox.addView(updateProgressText);
        card.addView(updateProgressBox);

        moreInstall = updateLink(() -> {
            installExpanded = !installExpanded;
            renderUpdatePanel();
        });
        card.addView(moreInstall);
        installOptions = vertical();
        card.addView(installOptions);
        systemInstall = topAction("系统安装");
        systemInstall.setOnClickListener(v -> requestUpdateInstall(UpdateInstaller.SYSTEM));
        installOptions.addView(systemInstall,-1,dp(52));
        installOptions.addView(updatePair("鹏友助手安装", () -> requestUpdateInstall(UpdateInstaller.HELPER),
                "保存到下载", () -> requestUpdateInstall(UpdateInstaller.SAVE)));
        installOptions.addView(updatePair("重新检查", this::checkForUpdates,
                "删除安装包", this::deleteReadyUpdate));
        moreVerify = updateLink(() -> {
            verifyExpanded = !verifyExpanded;
            renderUpdatePanel();
        });
        card.addView(moreVerify);
        verifyDetails = settingText("",layout.detailSize,cSub,false);
        verifyDetails.setPadding(0,0,0,dp(12));
        verifyDetails.setTextIsSelectable(true);
        card.addView(verifyDetails);

        updateNotesTitle = settingText("", layout.bodySize, cText, true);
        updateNotesTitle.setPadding(0, dp(14), 0, dp(2));
        card.addView(updateNotesTitle);
        updateNotes = settingText("", layout.bodySize, cText, false);
        updateNotes.setLineSpacing(0f, 1.22f);
        updateNotes.setTextIsSelectable(true);
        updateNotes.setPadding(0, 0, 0, dp(12));
        card.addView(updateNotes);

        moreSource = updateLink(() -> {
            sourceExpanded = !sourceExpanded;
            renderUpdatePanel();
        });
        card.addView(moreSource);
        LinearLayout source = sourceOptions = new LinearLayout(this);
        source.setOrientation(layout.singleColumn ? LinearLayout.VERTICAL : LinearLayout.HORIZONTAL);
        source.setGravity(Gravity.CENTER_VERTICAL);
        source.setPadding(0,dp(12),0,dp(12));
        LinearLayout sourceLabels=vertical();
        sourceLabels.addView(settingText("下载方式",layout.sectionSize,cText,true));
        updateSourceHint=settingText("",layout.bodySize,cSub,false);
        updateSourceHint.setPadding(0,dp(5),dp(8),0);
        sourceLabels.addView(updateSourceHint);
        source.addView(sourceLabels, layout.singleColumn ? new LinearLayout.LayoutParams(-1,-2)
                : new LinearLayout.LayoutParams(0,-2,1f));
        LinearLayout updateSourceRow = new LinearLayout(this);
        updateSourceRow.setOrientation(LinearLayout.HORIZONTAL);
        updateSourceRow.setPadding(5,5,5,5);
        updateSourceRow.setBackground(rounded(cSurfaceAlt,0,14));
        updateMirrorButton = topAction("镜像优先");
        updateMirrorButton.setOnClickListener(v -> setUpdateSource(true));
        updateDirectButton = topAction("GitHub 直连");
        updateDirectButton.setOnClickListener(v -> setUpdateSource(false));
        updateSourceRow.addView(updateMirrorButton,new LinearLayout.LayoutParams(0,-1,1));
        updateSourceRow.addView(updateDirectButton,new LinearLayout.LayoutParams(0,-1,1));
        LinearLayout.LayoutParams lp=new LinearLayout.LayoutParams(layout.sourceWidth,layout.updateButtonHeight);
        if (layout.singleColumn) lp.topMargin=dp(10);
        source.addView(updateSourceRow,lp);
        card.addView(source);

        content.addView(card);
        renderUpdatePanel();
    }

    private TextView updateLink(Runnable action) {
        TextView link = settingText("",layout.bodySize,cSub,false);
        link.setGravity(Gravity.CENTER_VERTICAL);
        link.setMinHeight(dp(48));
        link.setOnClickListener(v -> action.run());
        return link;
    }

    private static void setDisclosure(TextView link, String label, boolean expanded) {
        link.setText(label + (expanded ? "  ﹀" : "  ›"));
        link.setContentDescription(label + (expanded ? "，已展开" : "，已收起"));
    }

    private LinearLayout updatePair(String first, Runnable left, String second, Runnable right) {
        LinearLayout row = new LinearLayout(this);
        row.setPadding(0, dp(6), 0, dp(4));
        Button a = topAction(first), b = topAction(second);
        a.setOnClickListener(v -> left.run());
        b.setOnClickListener(v -> right.run());
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0,dp(52),1f);
        lp.rightMargin = dp(8);
        row.addView(a,lp);
        row.addView(b,new LinearLayout.LayoutParams(0,dp(52),1f));
        return row;
    }

    private void resetInstallPanel() {
        openedInstaller = openedSettings = installExpanded = verifyExpanded = sourceExpanded = false;
        installMessage = "";
        ++installAttempt;
    }

    private void setUpdateSource(boolean mirror) {
        if (updateBusy) return;
        prefs.edit().putBoolean(AppUpdater.KEY_MIRROR, mirror).apply();
        appendLog("更新下载方式：" + (mirror ? "gh-proxy.org 镜像（失败回退 GitHub 直连）" : "GitHub 直连"));
        renderUpdatePanel();
    }

    private void onUpdateAction() {
        if (updateBusy) return;
        if (updateState == UPDATE_READY) {
            requestUpdateInstall(UpdateInstaller.ADB);
        } else if (updateState == UPDATE_AVAILABLE
                || (updateState == UPDATE_ERROR && updateErrorIsDownload)) {
            if (updateLatest != null) downloadUpdate(updateLatest);
        } else {
            checkForUpdates();
        }
    }

    private void checkForUpdates() {
        if (updateBusy) return;
        updateBusy = true;
        resetInstallPanel();
        updateState = UPDATE_CHECKING;
        updateError = "";
        updateErrorIsDownload = false;
        renderUpdatePanel();
        final boolean preferMirror = prefs.getBoolean(AppUpdater.KEY_MIRROR, true);
        new Thread(() -> {
            try {
                final AppUpdater.Release release = AppUpdater.latest(preferMirror);
                runOnUiThread(() -> {
                    updateBusy = false;
                    if (isDestroyed()) return;
                    updateLatest = release;
                    prefs.edit().putInt(CHECKED_VERSION, release.versionCode).apply();
                    refreshUpdateBadge();
                    boolean available = release.versionCode
                            > AppUpdater.versionCode(ReleaseInfo.VERSION);
                    if (!available) {
                        updateState = UPDATE_UP_TO_DATE;
                        updateDownload = null;
                    } else if (updateDownload != null && updateDownload.file.isFile()
                            && updateDownload.file.length()==release.apkSize
                            && updateDownload.file.getName().equals(AppUpdater.cacheName(release))) {
                        updateState = UPDATE_READY;
                    } else {
                        updateDownload = null;
                        updateState = UPDATE_AVAILABLE;
                    }
                    renderUpdatePanel();
                });
            } catch (final Exception e) {
                runOnUiThread(() -> {
                    updateBusy = false;
                    if (isDestroyed()) return;
                    updateState = UPDATE_ERROR;
                    updateErrorIsDownload = false;
                    updateError = "检查更新失败：" + updateErrorDetail(e);
                    renderUpdatePanel();
                });
            }
        }, "P7UpdateCheck").start();
    }

    private void downloadUpdate(final AppUpdater.Release release) {
        if (updateBusy || release == null) return;
        updateBusy = true;
        resetInstallPanel();
        updateState = UPDATE_DOWNLOADING;
        updateError = "";
        updateErrorIsDownload = false;
        updateProgressDone = 0;
        updateProgressTotal = release.apkSize;
        updateSpeed = 0;
        updateProgressMarkBytes = 0;
        updateProgressMarkTime = SystemClock.elapsedRealtime();
        renderUpdatePanel();
        final boolean preferMirror = prefs.getBoolean(AppUpdater.KEY_MIRROR, true);
        final Context appContext = getApplicationContext();
        new Thread(() -> {
            try {
                AppUpdater.Progress callback = (done, total) -> runOnUiThread(() -> {
                    if (isDestroyed() || updateState != UPDATE_DOWNLOADING) return;
                    long now = SystemClock.elapsedRealtime();
                    long elapsed = now - updateProgressMarkTime;
                    if (elapsed >= 500) {
                        updateSpeed = Math.max(0, done - updateProgressMarkBytes) * 1000 / elapsed;
                        updateProgressMarkBytes = done;
                        updateProgressMarkTime = now;
                    }
                    updateProgressDone = done;
                    if (total > 0) updateProgressTotal = total;
                    renderUpdatePanel();
                });
                AppUpdater.Download download = AppUpdater.download(release, preferMirror,
                        UpdateFileProvider.directory(appContext), callback);
                runOnUiThread(() -> {
                    if (isDestroyed()) return;
                    updateState = UPDATE_VERIFYING;
                    renderUpdatePanel();
                });
                AppUpdater.verifyInstalledPackage(appContext, download.file, release);
                runOnUiThread(() -> {
                    updateBusy = false;
                    if (isDestroyed()) return;
                    updateDownload = download;
                    updateState = UPDATE_READY;
                    renderUpdatePanel();
                    appendLog("更新包已下载并通过校验：" + release.tag);
                });
            } catch (final Exception e) {
                runOnUiThread(() -> {
                    updateBusy = false;
                    if (isDestroyed()) return;
                    updateState = UPDATE_ERROR;
                    updateErrorIsDownload = true;
                    updateError = "下载或校验失败：" + updateErrorDetail(e);
                    renderUpdatePanel();
                });
            }
        }, "P7UpdateDownload").start();
    }

    private static String updateErrorDetail(Exception error) {
        String detail = error.getMessage();
        return detail == null || detail.trim().isEmpty() ? error.toString() : detail;
    }

    private static String updateKb(long bytes) {
        return String.format(Locale.ROOT, "%.0f KB", bytes / 1024.0);
    }

    private void renderUpdatePanel() {
        if (updateHeadline == null) return;
        int currentCode = AppUpdater.versionCode(ReleaseInfo.VERSION);
        boolean mirror = prefs.getBoolean(AppUpdater.KEY_MIRROR, true);
        boolean hasRelease = updateLatest != null;
        updateHeadline.setText("软件更新");
        updateSub.setText("当前版本  " + ReleaseInfo.VERSION
                + (updateState==UPDATE_IDLE ? (hasCheckedUpdate()?"  ·  有新版本":"  ·  尚未检查") : ""));
        updateStatus.setTextColor(cSub);
        updateStatus.setVisibility(updateState==UPDATE_IDLE ? View.GONE : View.VISIBLE);
        updateProgressBox.setVisibility(View.GONE);
        updateProgressBar.setIndeterminate(false);
        updateProgressBar.setProgress(0);
        boolean ready = updateState == UPDATE_READY && hasRelease && updateDownload != null;
        boolean alternatives = ready && !updateBusy;
        boolean settings = !ready && !updateBusy;
        moreInstall.setVisibility(alternatives ? View.VISIBLE : View.GONE);
        setDisclosure(moreInstall,"更多安装方式",installExpanded);
        installOptions.setVisibility(alternatives && installExpanded ? View.VISIBLE : View.GONE);
        moreVerify.setVisibility(ready && !updateBusy ? View.VISIBLE : View.GONE);
        setDisclosure(moreVerify,"校验详情",verifyExpanded);
        verifyDetails.setVisibility(ready && !updateBusy && verifyExpanded ? View.VISIBLE : View.GONE);
        moreSource.setVisibility(settings ? View.VISIBLE : View.GONE);
        setDisclosure(moreSource,"更多设置",sourceExpanded);
        sourceOptions.setVisibility(settings && sourceExpanded ? View.VISIBLE : View.GONE);
        updateAction.setVisibility(updateBusy ? View.GONE : View.VISIBLE);
        updateAction.setEnabled(!updateBusy);
        updateAction.setText("检查更新");
        boolean showNotes = hasRelease && !updateBusy && (updateState == UPDATE_AVAILABLE
                || updateState == UPDATE_UP_TO_DATE || (updateState == UPDATE_ERROR && updateErrorIsDownload));
        updateNotesTitle.setVisibility(showNotes ? View.VISIBLE : View.GONE);
        updateNotes.setVisibility(showNotes ? View.VISIBLE : View.GONE);
        if (showNotes) {
            updateNotesTitle.setText("更新说明 · " + updateLatest.tag);
            String notes = AppUpdater.readableNotes(updateLatest.notes)
                    .replaceAll("(?i)\\s*·\\s*versionCode\\s*[:=]?\\s*\\d+", "")
                    .replaceAll("(?im)^\\s*APK SHA-256\\s*[:：]?\\s*[0-9a-f]{64}\\s*$", "").trim();
            updateNotes.setText(notes.isEmpty() ? "本版本未附更新说明" : notes);
        }
        if (hasRelease && updateLatest.versionCode > currentCode && updateState != UPDATE_CHECKING)
            updateSub.setText("当前 " + ReleaseInfo.VERSION + "  →  " + updateLatest.tag);

        if (updateState == UPDATE_CHECKING) {
            updateHeadline.setText("正在检查更新");
            updateStatus.setVisibility(View.GONE);
            updateProgressBox.setVisibility(View.VISIBLE);
            updateProgressBar.setIndeterminate(true);
            updateProgressText.setText("可切换到其他页面，检查会继续进行");
        } else if (updateState == UPDATE_UP_TO_DATE && hasRelease) {
            updateHeadline.setText("已是最新版本");
            updateStatus.setVisibility(View.GONE);
            updateAction.setText("重新检查");
        } else if (updateState == UPDATE_AVAILABLE && hasRelease) {
            updateHeadline.setText("发现新版本");
            updateStatus.setText((updateLatest.prerelease ? "测试版  ·  " : "")
                    + updateKb(updateLatest.apkSize) + "  ·  请停车后更新");
            updateAction.setText("立即更新");
        } else if (updateState == UPDATE_DOWNLOADING && hasRelease) {
            updateHeadline.setText("正在下载更新包");
            updateStatus.setVisibility(View.GONE);
            updateProgressBox.setVisibility(View.VISIBLE);
            long total = Math.max(1, updateProgressTotal);
            int percent = (int) Math.max(0, Math.min(100, updateProgressDone * 100 / total));
            updateProgressBar.setProgress(percent);
            updateProgressText.setText(percent + "%  ·  " + updateKb(updateProgressDone)
                    + " / " + updateKb(total) + "  ·  " + updateKb(updateSpeed) + "/s");
        } else if (updateState == UPDATE_VERIFYING) {
            updateHeadline.setText("正在校验更新包");
            updateStatus.setVisibility(View.GONE);
            updateProgressBox.setVisibility(View.VISIBLE);
            updateProgressBar.setIndeterminate(true);
            updateProgressText.setText("请稍候，正在核对安装包与签名");
        } else if (ready) {
            updateHeadline.setText("更新包已就绪");
            updateAction.setText("立即安装");
            systemInstall.setText(UpdateInstaller.allowed(this) ? "系统安装" : "系统授权");
            updateStatus.setTextColor(installMessage.isEmpty() ? green() : cText);
            updateStatus.setText(installMessage.isEmpty() ? "✓  校验通过  ·  优先使用本机 ADB，安装需确认" : installMessage);
            if (verifyExpanded) {
                String source = updateDownload.cached ? "本机缓存" : updateDownload.usedMirror ? "镜像" : "GitHub 直连";
                verifyDetails.setText("来源  " + source + "  ·  " + updateKb(updateDownload.file.length())
                        + "\n包名、版本和签名已核对\nSHA-256  " + updateLatest.sha256);
            }
        } else if (updateState == UPDATE_ERROR) {
            updateHeadline.setText("更新未完成");
            updateStatus.setTextColor(cDanger);
            updateStatus.setText(updateError);
            updateAction.setText(updateErrorIsDownload ? "重试下载" : "重试检查");
        }

        updateMirrorButton.setEnabled(!updateBusy);
        updateDirectButton.setEnabled(!updateBusy);
        int selected=nightMode ? 0xff35363b : 0xffc0ead7;
        updateMirrorButton.setSelected(mirror);
        updateDirectButton.setSelected(!mirror);
        updateMirrorButton.setBackground(rounded(mirror ? selected : cSurfaceAlt, 0, 12));
        updateDirectButton.setBackground(rounded(mirror ? cSurfaceAlt : selected, 0, 12));
        updateMirrorButton.setTextColor(mirror ? green() : secondary());
        updateDirectButton.setTextColor(mirror ? secondary() : green());
        updateSourceHint.setText(mirror
                ? "gh-proxy.org 镜像失败时自动切换到 GitHub 直连"
                : "仅使用 GitHub 直连，不经过镜像");
    }

    private volatile int installAttempt;
    private boolean waitingForAdb;

    // An ADB pairing prompt or a slow connection must not launch an installer later
    // after the user has left this page or chosen a different installation method.
    private void cancelPendingAdb() {
        if (!waitingForAdb) return;
        ++installAttempt;
        waitingForAdb = updateBusy = false;
        offerInstallOptions("若未完成安装，可重试或换用其他方式。");
    }

    private void startAdbInstaller(File apk, AppUpdater.Release release, String host, int port) {
        final int attempt = ++installAttempt;
        final Context app = getApplicationContext();
        waitingForAdb = updateBusy = true;
        installStatus("正在准备安装副本并通过本机 ADB 打开安装器…");
        poller.postDelayed(() -> {
            if (attempt != installAttempt || !waitingForAdb || isDestroyed()) return;
            ++installAttempt;
            waitingForAdb = updateBusy = false;
            offerInstallOptions("本机 ADB 响应超时，请选择下方其他方式。");
        }, 10000L);
        new Thread(() -> {
            Exception error = null;
            try {
                UpdateInstaller.launchLocal(app, apk, release, host, port, () -> attempt == installAttempt);
            } catch (Exception e) {
                error = e;
            }
            final Exception failure = error;
            runOnUiThread(() -> {
                if (attempt != installAttempt || isDestroyed() || isFinishing()) return;
                waitingForAdb = updateBusy = false;
                if (failure != null) {
                    handleAdbFailure(apk,failure);
                    return;
                }
                openedInstaller = true;
                installStatus("已请求系统安装器，请在车机上确认更新。");
                watchInstallLaunch();
            });
        },"P7UpdateAdb").start();
    }
    // Called only for the current, verified download. No automatic retries on return.
    private void handleAdbFailure(File apk, Exception failure) {
        String reason=updateErrorDetail(failure);
        if(!(failure instanceof UpdateInstaller.NotStarted) || !hasWindowFocus()
                || currentTab!=SettingsLayout.UPDATE_TAB || updateState!=UPDATE_READY
                || updateDownload==null || !apk.equals(updateDownload.file)) {
            offerInstallOptions(reason+"。可手动选择其他方式。");
            return;
        }
        if(!UpdateInstaller.trustedHelper(getPackageManager())) {
            offerInstallOptions(reason+"，未检测到可验证的鹏友助手。请选择安装方式。");
            return;
        }
        openedInstaller=UpdateInstaller.launch(this,apk,true);
        if(!openedInstaller) {
            offerInstallOptions(reason+"，鹏友助手未打开。请选择安装方式。");
            return;
        }
        installStatus(reason+"，已请求鹏友助手，请确认安装。");
        watchInstallLaunch();
    }

    private String installMessage="";
    private boolean openedSettings, openedInstaller;

    private void installStatus(String message) {
        installMessage=message;
        appendLog("软件更新 · "+message);
        renderUpdatePanel();
    }

    private void offerInstallOptions(String message) {
        installExpanded = true;
        installStatus(message);
    }

    // Some car ROMs accept an intent but never open the requested screen.
    private void watchInstallLaunch() {
        int attempt = ++installAttempt;
        poller.postDelayed(() -> {
            if (attempt != installAttempt || isDestroyed() || isFinishing() || !hasWindowFocus()
                    || updateBusy || updateState != UPDATE_READY || !(openedSettings || openedInstaller)) return;
            boolean settings = openedSettings;
            openedSettings = openedInstaller = false;
            offerInstallOptions(settings ? "授权页未打开，可改用下方其他方式。"
                    : "若安装器未打开，可改用下方其他方式。");
        }, 1800L);
    }

    private void openInstallSettings() {
        openedInstaller = false;
        openedSettings = UpdateInstaller.openSettings(this);
        if (openedSettings) {
            installStatus("已请求系统授权页，请允许本应用安装更新。");
            watchInstallLaunch();
        } else offerInstallOptions("车机没有可用的授权页，请选择下方其他方式。");
    }

    private void requestUpdateInstall(int method) {
        if(updateBusy || updateState!=UPDATE_READY || updateDownload==null || updateLatest==null) return;
        if(method==UpdateInstaller.SYSTEM && !UpdateInstaller.allowed(this)) {
            openInstallSettings();
            return;
        }
        openedSettings=openedInstaller=false;
        ++installAttempt;
        final AppUpdater.Download selected=updateDownload;
        final AppUpdater.Release release=updateLatest;
        final String host=prefs.getString(K_HOST,"127.0.0.1").trim();
        final int port=prefs.getInt(K_PORT,5050);
        updateBusy=true;
        installStatus(method==UpdateInstaller.SAVE?"正在复核并保存到 Download…":"正在复核安装包与签名…");
        new Thread(()->{
            boolean verified=false;
            try {
                Context app=getApplicationContext();
                AppUpdater.verifyInstalledPackage(app,selected.file,release);
                verified=true;
                String saved=method==UpdateInstaller.SAVE?UpdateInstaller.save(app,selected.file,release):null;
                runOnUiThread(()->{
                    if(isDestroyed() || isFinishing()) return;
                    updateBusy=false;
                    if(saved!=null) {installStatus(saved);return;}
                    if(currentTab!=SettingsLayout.UPDATE_TAB || !hasWindowFocus()) {
                        installStatus("校验通过。请在更新页重新点击安装，确认系统提示。");
                        return;
                    }
                    if(method==UpdateInstaller.ADB) {
                        startAdbInstaller(selected.file,release,host,port);
                        return;
                    }
                    boolean helper=method==UpdateInstaller.HELPER;
                    if(!helper && !UpdateInstaller.allowed(this)) {
                        offerInstallOptions("尚未获得安装权限，请重新授权或选择其他安装方式。");
                        return;
                    }
                    openedInstaller=UpdateInstaller.launch(this,selected.file,helper);
                    String target=helper?"鹏友助手":"系统安装器";
                    if (openedInstaller) {
                        installStatus("已请求"+target+"，请在车机上确认更新。");
                        watchInstallLaunch();
                    } else offerInstallOptions(target+"不可用，请选择下方其他方式。");
                });
            } catch(Exception failure) {
                final boolean badPackage=!verified;
                runOnUiThread(()->{
                    if(isDestroyed() || isFinishing()) return;
                    updateBusy=false;
                    if(badPackage) {
                        updateDownload=null;
                        updateState=UPDATE_ERROR;
                        updateErrorIsDownload=true;
                        updateError="安装前校验失败："+updateErrorDetail(failure);
                        renderUpdatePanel();
                    } else offerInstallOptions("操作未完成："+updateErrorDetail(failure)+"。可重试或更换安装方式。");
                });
            }
        },"P7UpdateInstall").start();
    }


    private void deleteReadyUpdate() {
        if (updateBusy || updateDownload == null) return;
        if (updateDownload.file.exists() && !updateDownload.file.delete()) {
            Toast.makeText(this,"删除失败，请稍后重试",Toast.LENGTH_SHORT).show();
            return;
        }
        resetInstallPanel();
        appendLog("已删除更新包：" + updateDownload.file.getName());
        updateDownload = null;
        if (updateLatest != null
                && updateLatest.versionCode > AppUpdater.versionCode(ReleaseInfo.VERSION)) {
            updateState = UPDATE_AVAILABLE;
        } else {
            updateState = UPDATE_IDLE;
        }
        updateBusy = false;
        renderUpdatePanel();
    }


    private void openCredit(String url) {
        try {
            startActivity(new Intent(Intent.ACTION_VIEW,Uri.parse(url)));
        } catch (RuntimeException e) {
            Toast.makeText(this,"无法打开链接，请用浏览器访问 "+url,Toast.LENGTH_LONG).show();
        }
    }

    // ------------------------------------------------------------------
    // 主 dex 服务 API 的反射桥
    // ------------------------------------------------------------------

    private static final class ServiceBridge {
        private static Class<?> service() throws Exception {
            return Class.forName(SERVICE);
        }

        private static Object invoke(String name, Class<?>[] types, Object... args) {
            try {
                Method m = service().getMethod(name, types);
                return m.invoke(null, args);
            } catch (Throwable t) {
                Log.w(TAG, "service call failed: " + name, t);
                return null;
            }
        }

        static boolean isLinkActive() {
            Object value = invoke("isLinkActive", new Class<?>[0]);
            return value instanceof Boolean && (Boolean) value;
        }

        static void startLink(Context context, String host, int port) {
            invoke("startLink",
                    new Class<?>[]{Context.class, String.class, int.class},
                    context, host, port);
        }

        static void stopLink(Context context) {
            invoke("stopLink", new Class<?>[]{Context.class}, context);
        }

        static void applyConfig(Context context, boolean bsd, boolean always,
                                boolean auto, boolean red) {
            invoke("applyConfig",
                    new Class<?>[]{Context.class, boolean.class, boolean.class,
                            boolean.class, boolean.class},
                    context, bsd, always, auto, red);
        }

        static void setDowAutoOverlay(Context context, boolean value) {
            invoke("setDowAutoOverlay", new Class<?>[]{Context.class, boolean.class}, context, value);
        }

        static void setSoundAlertEnabled(Context context, boolean value) {
            invoke("setSoundAlertEnabled", new Class<?>[]{Context.class, boolean.class}, context, value);
        }

        static void setHazardDualEnabled(Context context, boolean value) {
            invoke("setHazardDualEnabled", new Class<?>[]{Context.class, boolean.class}, context, value);
        }

        static void editSlotLayout(Context context, String side) {
            invoke("editSlotLayout", new Class<?>[]{Context.class, String.class}, context, side);
        }

        static void syncSlotSize(Context context) {
            invoke("syncSlotSize", new Class<?>[]{Context.class}, context);
        }

        static void resetBsdPositions(Context context) {
            invoke("resetBsdPositions", new Class<?>[]{Context.class}, context);
        }

        static void resetSlotGeometry(Context context) {
            invoke("resetSlotGeometry", new Class<?>[]{Context.class}, context);
        }

        static List<?> drainLogs() {
            Object value = invoke("drainLogs", new Class<?>[0]);
            return value instanceof List<?> ? (List<?>) value : null;
        }

        static void clearLogs() {
            invoke("clearLogs", new Class<?>[0]);
        }

        static String getProbeText() {
            Object value = invoke("getProbeText", new Class<?>[0]);
            return value instanceof String ? (String) value : "";
        }

        static void clearProbeRecords() {
            invoke("clearProbeRecords", new Class<?>[0]);
        }

        static void ensureProbeRunning() {
            invoke("ensureProbeRunning", new Class<?>[0]);
        }
    }
}
