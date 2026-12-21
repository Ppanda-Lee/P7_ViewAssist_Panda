.class public Lcom/xiaopeng/qa/camera/CameraOverlayService;
.super Landroid/app/Service;
.source "CameraOverlayService.java"

# interfaces
.implements Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;
.implements Lcom/xiaopeng/qa/camera/SignalGate$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;,
        Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;
    }
.end annotation


# static fields
.field private static final ACTION_ALIGN_RIGHT_TO_LEFT:Ljava/lang/String; = "com.xiaopeng.qa.camera.ALIGN_RIGHT_TO_LEFT"

.field private static final ACTION_APPLY_CONFIG:Ljava/lang/String; = "com.xiaopeng.qa.camera.APPLY_CONFIG"

.field private static final ACTION_APPLY_SIZE:Ljava/lang/String; = "com.xiaopeng.qa.camera.APPLY_SIZE"

.field private static final ACTION_CLOSE_BSD_WINDOW:Ljava/lang/String; = "com.xiaopeng.qa.camera.CLOSE_BSD_WINDOW"

.field private static final ACTION_EDIT_BSD_WARNING:Ljava/lang/String; = "com.xiaopeng.qa.camera.EDIT_BSD_WARNING"

.field private static final ACTION_HIDE_ALL:Ljava/lang/String; = "com.xiaopeng.qa.camera.HIDE_ALL"

.field private static final ACTION_HIDE_MANUAL:Ljava/lang/String; = "com.xiaopeng.qa.camera.HIDE_MANUAL"

.field private static final ACTION_RECORD_POS:Ljava/lang/String; = "com.xiaopeng.qa.camera.RECORD_POS"

.field private static final ACTION_RESET_BSD_POS:Ljava/lang/String; = "com.xiaopeng.qa.camera.RESET_BSD_POS"

.field private static final ACTION_RESET_OVERLAY:Ljava/lang/String; = "com.xiaopeng.qa.camera.RESET_OVERLAY"

.field private static final ACTION_SHOW_MANUAL:Ljava/lang/String; = "com.xiaopeng.qa.camera.SHOW_MANUAL"

.field private static final ACTION_START_LINK:Ljava/lang/String; = "com.xiaopeng.qa.camera.START_LINK"

.field private static final ACTION_STOP_LINK:Ljava/lang/String; = "com.xiaopeng.qa.camera.STOP_LINK"

.field private static final ACTION_SYNC_BSD_TO_TURN:Ljava/lang/String; = "com.xiaopeng.qa.camera.SYNC_BSD_TO_TURN"

.field public static final ACTION_TEST_INJECT:Ljava/lang/String; = "com.xiaopeng.qa.camera.TEST_INJECT"

.field private static final AUTO_FIX_INTERVAL_MS:J = 0x493e0L

.field private static final AVM_REFRESH_INTERVAL_MS:J = 0x5dcL

.field private static final AVM_REFRESH_MAX:I = 0x5

.field private static final BOTTOM_BAR_RATIO:F = 0.92f

.field private static final BSD_DUAL_GAP_DP:I = 0x8

.field private static final BUFFER_H:I = 0x2d0

.field private static final BUFFER_W:I = 0x500

.field private static final CAMERA_LINGER_ENABLED:Z = false

.field private static final CAMERA_REOPEN_GUARD_MS:J = 0x0L

.field private static final CAM_SCALE_DEFAULT:F = 1.0f

.field private static final CAM_SCALE_MAX:F = 4.0f

.field private static final CAM_SCALE_MIN:F = 0.2f

.field private static final CHANNEL_ID:Ljava/lang/String; = "cameraassist_overlay"

.field private static final EVT_TURN:Ljava/lang/String; = "TURN"

.field private static final EVT_WARN:Ljava/lang/String; = "WARN"

.field public static final EXTRA_BSD_SIDE:Ljava/lang/String; = "bsd_side"

.field public static final EXTRA_HOST:Ljava/lang/String; = "host"

.field public static final EXTRA_PORT:Ljava/lang/String; = "port"

.field private static final HEAL_MAX_PER_WINDOW:I = 0x2

.field private static final HEAL_WINDOW_MS:J = 0x7530L

.field private static final LEFT_BAR_RATIO:F = 0.08f

.field private static final LINGER_MS:J = 0x4b0L

.field private static final LINGER_REUSE_SESSION:Z = true

.field private static final MAIN_STALL_KILL_MS:J = 0x7530L

.field private static final MAIN_TICK_MS:J = 0x7d0L

.field private static final MIN_SIZE_RATIO:F = 0.15f

.field private static final NARROW_EXIT_SUPPRESS_MS:J = 0x7d0L

.field private static final NOTIF_ID:I = 0x1

.field private static final OPEN_RETRY_MAX:I = 0x3

.field private static final OVERLAY_DEF_W_RATIO:F = 0.4f

.field private static final PREFS_NAME:Ljava/lang/String; = "cameraassist"

.field private static final PREF_HOST:Ljava/lang/String; = "host"

.field private static final PREF_LINK_ENABLED:Ljava/lang/String; = "link_enabled"

.field private static final PREF_PORT:Ljava/lang/String; = "port"

.field private static final PREF_SELFKILL_COUNT:Ljava/lang/String; = "selfkill_count"

.field private static final PREF_SELFKILL_LAST:Ljava/lang/String; = "selfkill_last_ms"

.field private static final PROBE_MAX:I = 0xc

.field private static final P_PROBE_WATCH_MS:J = 0x1388L

.field private static final P_UPDATE_STALL_MS:J = 0x1388L

.field private static final SELF_KILL_MAX:I = 0x2

.field private static final SELF_KILL_WINDOW_MS:J = 0x927c0L

.field private static final SESSION_RETRY_MAX:I = 0x2

.field private static final SLOT_HIDDEN_X:I = -0x7530

.field private static final SLOT_HIDDEN_Y:I = -0x7530

.field private static final SNAP_THRESHOLD_DP:I = 0x14

.field private static final SYS_IMG_BLOCK_MS:J = 0x1388L

.field private static final TAG:Ljava/lang/String; = "CameraAssist"

.field private static volatile lastPUpdatedMs:J

.field private static final linkActive:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final manualVisible:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static volatile pUpdatedTotal:J

.field private static final probeRecords:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final recentLogs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sProbeOwner:Lcom/xiaopeng/qa/camera/CameraOverlayService;


# instance fields
.field private adb:Lcom/xiaopeng/qa/camera/AdbClient;

.field private avmModeActive:Z

.field private avmRefreshCount:I

.field private bgHandler:Landroid/os/Handler;

.field private bgThread:Landroid/os/HandlerThread;

.field private borderView:Landroid/view/View;

.field private bsdAutoActiveDir:Ljava/lang/String;

.field private bsdAutoCalling:Z

.field private bsdAutoOverlay:Z

.field private bsdEditActive:Z

.field private bsdEditLeft:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

.field private bsdEditPreviewActive:Z

.field private bsdEditRight:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

.field private bsdRedOverlay:Z

.field private bsdRightLabelView:Landroid/widget/TextView;

.field private bsdRightOverlayShowing:Z

.field private bsdRightOverlayView:Landroid/view/View;

.field private bsdRightSurface:Landroid/view/Surface;

.field private final bsdRightSurfaceListener:Landroid/view/TextureView$SurfaceTextureListener;

.field private bsdRightSurfaceTex:Landroid/graphics/SurfaceTexture;

.field private bsdRightTextureView:Landroid/view/TextureView;

.field private bsdShowAlways:Z

.field private bsdWarningEnabled:Z

.field private bufferH:I

.field private bufferW:I

.field private camScale:F

.field private camera1Preview:Lcom/xiaopeng/qa/camera/Camera1Preview;

.field private cameraDevice:Landroid/hardware/camera2/CameraDevice;

.field private cameraId:Ljava/lang/String;

.field private cameraLingerActive:Z

.field private cameraLingerReuseCount:I

.field private final cameraLingerRunnable:Ljava/lang/Runnable;

.field private cameraManager:Landroid/hardware/camera2/CameraManager;

.field private cameraOpening:Z

.field private cameraOpeningAtMs:J

.field private cameraReopenPending:Z

.field private captureSession:Landroid/hardware/camera2/CameraCaptureSession;

.field private closeSuppressedDir:Ljava/lang/String;

.field private cropHandleB:Landroid/view/View;

.field private cropHandleBL:Landroid/view/View;

.field private cropHandleBR:Landroid/view/View;

.field private cropHandleL:Landroid/view/View;

.field private cropHandleR:Landroid/view/View;

.field private cropHandleT:Landroid/view/View;

.field private cropHandleTL:Landroid/view/View;

.field private cropHandleTR:Landroid/view/View;

.field private final deviceCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

.field private direction:Ljava/lang/String;

.field private dowAutoOverlay:Z

.field private dualSessionTargets:Z

.field private editHintView:Landroid/widget/TextView;

.field private editMode:Z

.field private evtSeqGen:J

.field private evtSeqLeft:J

.field private evtSeqRight:J

.field private evtTurnLeft:Z

.field private evtTurnRight:Z

.field private evtWarnLeft:Z

.field private evtWarnRight:Z

.field private factoryCameraActive:Z

.field private glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

.field private glRelayDisabled:Z

.field private glRelayMode:Z

.field private hazardDualEnabled:Z

.field private labelView:Landroid/widget/TextView;

.field private lastActiveDir:Ljava/lang/String;

.field private lastAppliedQuadKey:Ljava/lang/String;

.field private lastAutoFixMs:J

.field private lastAvmLeadSide:Ljava/lang/String;

.field private lastAvmRefreshMs:J

.field private lastBsdLeft:Z

.field private lastBsdRight:Z

.field private lastCameraClosedMs:J

.field private lastDowLogLeft:Z

.field private lastDowLogRight:Z

.field private lastFocusLogHit:Z

.field private lastFocusLogPkg:Ljava/lang/String;

.field private lastGearForRExit:I

.field private lastNarrowAssistActive:Z

.field private lastPGeom:[I

.field private lastRelayFullRebuildMs:J

.field private lastSentAvmMode:I

.field private lastTurnBsdLeft:Z

.field private lastTurnBsdRight:Z

.field private mainHandler:Landroid/os/Handler;

.field private volatile mainLoopTickMs:J

.field private final mainTick:Ljava/lang/Runnable;

.field private monitor:Lcom/xiaopeng/qa/camera/SignalMonitor;

.field private narrowActive:Z

.field private narrowExitSuppressUntilMs:J

.field private narrowTurnDirSnapshot:Ljava/lang/String;

.field private narrowTurnStillOn:Z

.field private openRetryCount:I

.field private openedCameraId:Ljava/lang/String;

.field private openedDirection:Ljava/lang/String;

.field private overlayView:Landroid/view/View;

.field private pProbeAnchorMs:J

.field private pProbeGateLoggedAt:J

.field private pProbeGateSince:J

.field private final pProbeHandler:Landroid/os/Handler;

.field private pProbeHeartbeatAt:J

.field private pProbeMismatchLoggedAt:J

.field private volatile pProbeRunning:Z

.field private final pProbeWatchdog:Ljava/lang/Runnable;

.field private pStallRecorded:Z

.field private panX:F

.field private panY:F

.field private final pendingSurfaceRelease:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/Surface;",
            ">;"
        }
    .end annotation
.end field

.field private final pendingTexRelease:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/graphics/SurfaceTexture;",
            ">;"
        }
    .end annotation
.end field

.field private previewSurface:Landroid/view/Surface;

.field private previewSurfaceTex:Landroid/graphics/SurfaceTexture;

.field private rExitSuppressMs:J

.field private rExitSuppressUntilMs:J

.field private rawBsdLeft:Z

.field private rawBsdRight:Z

.field private relayFullRebuildCount:I

.field private relayLastStallMs:J

.field private relayStallCount:I

.field private final relayStallWatchdog:Ljava/lang/Runnable;

.field private relayWatchChangeMs:J

.field private relayWatchFrames:J

.field private savedDirectionBeforeEdit:Ljava/lang/String;

.field private volatile sessionCreating:Z

.field private sessionCreatingSinceMs:J

.field private sessionFailStreak:I

.field private volatile sessionRebuildPending:Z

.field private final sessionRebuildRunnable:Ljava/lang/Runnable;

.field private sessionReqSeq:I

.field private sessionRetryCount:I

.field private sessionTargetSig:Ljava/lang/String;

.field private final sessionWatchdog:Ljava/lang/Runnable;

.field private sideWarning:Lcom/xiaopeng/qa/camera/SideWarning;

.field private signalGate:Lcom/xiaopeng/qa/camera/SignalGate;

.field private slotEditActive:Z

.field private slotEditP:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

.field private slotEditS:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

.field private slotEditSide:Ljava/lang/String;

.field private slotEditSlot:Ljava/lang/String;

.field private slotPShown:Z

.field private slotPSide:Ljava/lang/String;

.field private slotPType:Ljava/lang/String;

.field private slotSShown:Z

.field private slotSSide:Ljava/lang/String;

.field private slotSType:Ljava/lang/String;

.field private soundAlert:Lcom/xiaopeng/qa/camera/SoundAlert;

.field private soundAlertEnabled:Z

.field private final stallHealHistory:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "[J>;"
        }
    .end annotation
.end field

.field private final surfaceListener:Landroid/view/TextureView$SurfaceTextureListener;

.field private svcWatchdogStarted:Z

.field private volatile sysImgCastBlockUntilMs:J

.field private testInjectBsd:Z

.field private testInjectDow:Z

.field private testInjectLeftUntilMs:J

.field private testInjectRightUntilMs:J

.field private textureView:Landroid/view/TextureView;

.field private wm:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 113
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->linkActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 115
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->manualVisible:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 117
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 118
    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->recentLogs:Ljava/util/List;

    .line 228
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastPUpdatedMs:J

    .line 230
    sput-wide v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pUpdatedTotal:J

    .line 244
    const/4 v0, 0x0

    sput-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sProbeOwner:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 246
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 247
    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->probeRecords:Ljava/util/List;

    .line 246
    return-void
.end method

.method public constructor <init>()V
    .registers 9

    .line 58
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 127
    const/16 v0, 0x500

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bufferW:I

    .line 128
    const/16 v0, 0x2d0

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bufferH:I

    .line 132
    const/4 v0, 0x1

    .line 134
    .line 140
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainLoopTickMs:J

    .line 147
    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->svcWatchdogStarted:Z

    .line 148
    const-string v4, "172.20.1.40"

    .line 149
    const/16 v4, 0x2328

    .line 152
    .line 154
    .line 156
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastAutoFixMs:J

    .line 174
    const/4 v4, 0x0

    .line 175
    .line 177
    .line 178
    .line 179
    .line 180
    const/16 v5, 0x1e0

    .line 181
    const/16 v5, 0x10e

    .line 182
    const/16 v5, 0x1e

    .line 183
    const/16 v5, 0x4b

    .line 184
    const/16 v5, 0x238c

    .line 188
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->editMode:Z

    .line 190
    const/high16 v5, 0x3f800000    # 1.0f

    iput v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->camScale:F

    .line 193
    const/4 v5, 0x0

    iput v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->panX:F

    .line 195
    iput v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->panY:F

    .line 217
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    .line 219
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayMode:Z

    .line 221
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayDisabled:Z

    .line 223
    const-wide/16 v5, -0x1

    iput-wide v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchFrames:J

    .line 224
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchChangeMs:J

    .line 232
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeAnchorMs:J

    .line 238
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pStallRecorded:Z

    .line 240
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeRunning:Z

    .line 242
    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeHandler:Landroid/os/Handler;

    .line 250
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeGateSince:J

    .line 252
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeGateLoggedAt:J

    .line 254
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeMismatchLoggedAt:J

    .line 256
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeHeartbeatAt:J

    .line 257
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayLastStallMs:J

    .line 258
    iput v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayStallCount:I

    .line 260
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastRelayFullRebuildMs:J

    .line 262
    iput v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayFullRebuildCount:I

    .line 266
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurfaceTex:Landroid/graphics/SurfaceTexture;

    .line 268
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openedCameraId:Ljava/lang/String;

    .line 270
    iput v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openRetryCount:I

    .line 274
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreating:Z

    .line 276
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRebuildPending:Z

    .line 278
    iput v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRetryCount:I

    .line 284
    const-string v5, ""

    iput-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;

    .line 286
    iput v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I

    .line 288
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingSurfaceRelease:Ljava/util/ArrayList;

    .line 290
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingTexRelease:Ljava/util/ArrayList;

    .line 292
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraOpening:Z

    .line 294
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraOpeningAtMs:J

    .line 296
    iput v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->avmRefreshCount:I

    .line 300
    const-string v5, "LEFT"

    iput-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    .line 302
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openedDirection:Ljava/lang/String;

    .line 304
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->avmModeActive:Z

    .line 307
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastActiveDir:Ljava/lang/String;

    .line 312
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeSuppressedDir:Ljava/lang/String;

    .line 315
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->factoryCameraActive:Z

    .line 326
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdWarningEnabled:Z

    .line 328
    const-wide/16 v6, 0x7d0

    iput-wide v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->rExitSuppressMs:J

    .line 330
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->rExitSuppressUntilMs:J

    .line 332
    const/4 v6, -0x1

    iput v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastGearForRExit:I

    .line 335
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdShowAlways:Z

    .line 340
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoOverlay:Z

    .line 344
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->dowAutoOverlay:Z

    .line 348
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRedOverlay:Z

    .line 350
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->soundAlertEnabled:Z

    .line 351
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->soundAlert:Lcom/xiaopeng/qa/camera/SoundAlert;

    .line 356
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hazardDualEnabled:Z

    .line 358
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastBsdLeft:Z

    .line 359
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastBsdRight:Z

    .line 361
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastDowLogLeft:Z

    .line 362
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastDowLogRight:Z

    .line 364
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectLeftUntilMs:J

    .line 365
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectRightUntilMs:J

    .line 366
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectDow:Z

    .line 367
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectBsd:Z

    .line 371
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastTurnBsdLeft:Z

    .line 372
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastTurnBsdRight:Z

    .line 375
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->rawBsdLeft:Z

    .line 376
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->rawBsdRight:Z

    .line 379
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoActiveDir:Ljava/lang/String;

    .line 382
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoCalling:Z

    .line 419
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraReopenPending:Z

    .line 421
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastCameraClosedMs:J

    .line 423
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerActive:Z

    .line 425
    iput v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerReuseCount:I

    .line 427
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$2;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$2;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerRunnable:Ljava/lang/Runnable;

    .line 448
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    .line 449
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightTextureView:Landroid/view/TextureView;

    .line 450
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightLabelView:Landroid/widget/TextView;

    .line 451
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurface:Landroid/view/Surface;

    .line 453
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurfaceTex:Landroid/graphics/SurfaceTexture;

    .line 455
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayShowing:Z

    .line 457
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->dualSessionTargets:Z

    .line 460
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditActive:Z

    .line 462
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditPreviewActive:Z

    .line 464
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->savedDirectionBeforeEdit:Ljava/lang/String;

    .line 466
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditLeft:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    .line 467
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditRight:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    .line 472
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastAvmRefreshMs:J

    .line 474
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastFocusLogPkg:Ljava/lang/String;

    .line 475
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastFocusLogHit:Z

    .line 478
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastNarrowAssistActive:Z

    .line 480
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowTurnDirSnapshot:Ljava/lang/String;

    .line 482
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowTurnStillOn:Z

    .line 484
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowExitSuppressUntilMs:J

    .line 1046
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$7;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$7;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainTick:Ljava/lang/Runnable;

    .line 1615
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTurnLeft:Z

    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTurnRight:Z

    .line 1616
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtWarnLeft:Z

    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtWarnRight:Z

    .line 1617
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqLeft:J

    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqRight:J

    .line 1618
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqGen:J

    .line 1620
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;

    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPType:Ljava/lang/String;

    .line 1621
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSSide:Ljava/lang/String;

    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSType:Ljava/lang/String;

    .line 1622
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPShown:Z

    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSShown:Z

    .line 1624
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditActive:Z

    .line 1625
    iput-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditSide:Ljava/lang/String;

    .line 1626
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditSlot:Ljava/lang/String;

    .line 1627
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditP:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    .line 1628
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditS:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    .line 1630
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastAvmLeadSide:Ljava/lang/String;

    .line 1631
    iput v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastSentAvmMode:I

    .line 1634
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowActive:Z

    .line 1640
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sysImgCastBlockUntilMs:J

    .line 2401
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurfaceListener:Landroid/view/TextureView$SurfaceTextureListener;

    .line 3708
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastAppliedQuadKey:Ljava/lang/String;

    .line 4223
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->surfaceListener:Landroid/view/TextureView$SurfaceTextureListener;

    .line 4687
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$26;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$26;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->deviceCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

    .line 4766
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreatingSinceMs:J

    .line 4768
    iput v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionFailStreak:I

    .line 4773
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastPGeom:[I

    .line 4788
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$27;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$27;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRebuildRunnable:Ljava/lang/Runnable;

    .line 4820
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$28;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$28;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionWatchdog:Ljava/lang/Runnable;

    .line 5123
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->stallHealHistory:Ljava/util/HashMap;

    .line 5404
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$34;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$34;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeWatchdog:Ljava/lang/Runnable;

    .line 5492
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$35;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$35;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayStallWatchdog:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Lcom/xiaopeng/qa/camera/AdbClient;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->adb:Lcom/xiaopeng/qa/camera/AdbClient;

    return-object p0
.end method

.method static synthetic access$100(Ljava/lang/String;)V
    .registers 1

    .line 58
    invoke-static {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)J
    .registers 3

    .line 58
    iget-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectLeftUntilMs:J

    return-wide v0
.end method

.method static synthetic access$10000(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->recoverStalledOutput(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1002(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)J
    .registers 3

    .line 58
    iput-wide p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectLeftUntilMs:J

    return-wide p1
.end method

.method static synthetic access$10100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/util/HashMap;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->stallHealHistory:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$10200(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)V
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->replaceSlotTexture(Z)V

    return-void
.end method

.method static synthetic access$10300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->checkPFrameProbe()V

    return-void
.end method

.method static synthetic access$10400(Ljava/lang/String;)V
    .registers 1

    .line 58
    invoke-static {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->recordProbe(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$10500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/os/Handler;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$10602(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeRunning:Z

    return p1
.end method

.method static synthetic access$10700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->checkRelayStall()V

    return-void
.end method

.method static synthetic access$10800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->handleRelayLeakPressure()V

    return-void
.end method

.method static synthetic access$10900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayDisabled:Z

    return p0
.end method

.method static synthetic access$1100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)J
    .registers 3

    .line 58
    iget-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectRightUntilMs:J

    return-wide v0
.end method

.method static synthetic access$11002(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)I
    .registers 2

    .line 58
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionFailStreak:I

    return p1
.end method

.method static synthetic access$1102(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)J
    .registers 3

    .line 58
    iput-wide p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectRightUntilMs:J

    return-wide p1
.end method

.method static synthetic access$11100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->flushPendingSurfaceRelease()V

    return-void
.end method

.method static synthetic access$11200(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->runPendingSessionRebuild()V

    return-void
.end method

.method static synthetic access$11300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->removeOverlay()V

    return-void
.end method

.method static synthetic access$11400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->ensureOverlay()V

    return-void
.end method

.method static synthetic access$11500(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;Landroid/util/DisplayMetrics;)[I
    .registers 3

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readSlotGeo(Ljava/lang/String;Landroid/util/DisplayMetrics;)[I

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$11600(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->detachRelayOutput(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$11700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeSlotEditInternal()V

    return-void
.end method

.method static synthetic access$1200(Lcom/xiaopeng/qa/camera/CameraOverlayService;ZZ)V
    .registers 3

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->postWarnEvent(ZZ)V

    return-void
.end method

.method static synthetic access$1300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)J
    .registers 3

    .line 58
    iget-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainLoopTickMs:J

    return-wide v0
.end method

.method static synthetic access$1302(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)J
    .registers 3

    .line 58
    iput-wide p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainLoopTickMs:J

    return-wide p1
.end method

.method static synthetic access$1400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/os/Handler;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hazardDualEnabled:Z

    return p0
.end method

.method static synthetic access$1600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeSuppressedDir:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1602(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeSuppressedDir:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1700(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;Z)V
    .registers 3

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->postTurnEvent(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$1800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->postTurnEventBilateral()V

    return-void
.end method

.method static synthetic access$1900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Lcom/xiaopeng/qa/camera/SignalGate;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;

    return-object p0
.end method

.method static synthetic access$200(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerActive:Z

    return p0
.end method

.method static synthetic access$202(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerActive:Z

    return p1
.end method

.method static synthetic access$2100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowActive:Z

    return p0
.end method

.method static synthetic access$2102(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowActive:Z

    return p1
.end method

.method static synthetic access$2300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Lcom/xiaopeng/qa/camera/SideWarning;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sideWarning:Lcom/xiaopeng/qa/camera/SideWarning;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdShowAlways:Z

    return p0
.end method

.method static synthetic access$2502(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->rawBsdLeft:Z

    return p1
.end method

.method static synthetic access$2602(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->rawBsdRight:Z

    return p1
.end method

.method static synthetic access$2700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->syncTurnBsdGlow()V

    return-void
.end method

.method static synthetic access$2802(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)I
    .registers 2

    .line 58
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastGearForRExit:I

    return p1
.end method

.method static synthetic access$2902(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)J
    .registers 3

    .line 58
    iput-wide p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->rExitSuppressUntilMs:J

    return-wide p1
.end method

.method static synthetic access$300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/hardware/camera2/CameraDevice;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    return-object p0
.end method

.method static synthetic access$3000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)J
    .registers 3

    .line 58
    iget-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->rExitSuppressMs:J

    return-wide v0
.end method

.method static synthetic access$302(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/hardware/camera2/CameraDevice;)Landroid/hardware/camera2/CameraDevice;
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    return-object p1
.end method

.method static synthetic access$3100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->factoryCameraActive:Z

    return p0
.end method

.method static synthetic access$3102(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->factoryCameraActive:Z

    return p1
.end method

.method static synthetic access$3202(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)J
    .registers 3

    .line 58
    iput-wide p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sysImgCastBlockUntilMs:J

    return-wide p1
.end method

.method static synthetic access$3300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideAllSlots()V

    return-void
.end method

.method static synthetic access$3400(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)V
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sendAvmModeForced(I)V

    return-void
.end method

.method static synthetic access$3500(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evaluateSlots(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeCameraOnly()V

    return-void
.end method

.method static synthetic access$3800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->resetAvmSendMemo()V

    return-void
.end method

.method static synthetic access$3902(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->avmModeActive:Z

    return p1
.end method

.method static synthetic access$400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/hardware/camera2/CameraCaptureSession;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    return-object p0
.end method

.method static synthetic access$4000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoOverlay:Z

    return p0
.end method

.method static synthetic access$402(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    return-object p1
.end method

.method static synthetic access$4100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectBsd:Z

    return p0
.end method

.method static synthetic access$4200(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectDow:Z

    return p0
.end method

.method static synthetic access$4300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->dowAutoOverlay:Z

    return p0
.end method

.method static synthetic access$4400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastDowLogLeft:Z

    return p0
.end method

.method static synthetic access$4402(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastDowLogLeft:Z

    return p1
.end method

.method static synthetic access$4500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastDowLogRight:Z

    return p0
.end method

.method static synthetic access$4502(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastDowLogRight:Z

    return p1
.end method

.method static synthetic access$4600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastFocusLogPkg:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$4602(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastFocusLogPkg:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$4700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastFocusLogHit:Z

    return p0
.end method

.method static synthetic access$4702(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastFocusLogHit:Z

    return p1
.end method

.method static synthetic access$4800(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideSlotWindow(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPShown:Z

    return p0
.end method

.method static synthetic access$500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)I
    .registers 1

    .line 58
    iget p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerReuseCount:I

    return p0
.end method

.method static synthetic access$5000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$502(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)I
    .registers 2

    .line 58
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerReuseCount:I

    return p1
.end method

.method static synthetic access$5100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$5200(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 58
    invoke-static {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->normSide(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$5300(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 4

    .line 58
    invoke-direct {p0, p1, p2, p3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openSlotEditor(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$5400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSShown:Z

    return p0
.end method

.method static synthetic access$5500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSSide:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$5600(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)I
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$5700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyBsdRightRenderTransform()V

    return-void
.end method

.method static synthetic access$5800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->refreshRelayOutputs()V

    return-void
.end method

.method static synthetic access$5900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->createPreviewSession()V

    return-void
.end method

.method static synthetic access$600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->releaseCamera()V

    return-void
.end method

.method static synthetic access$6000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayMode:Z

    return p0
.end method

.method static synthetic access$6100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Lcom/xiaopeng/qa/camera/GlCameraRelay;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    return-object p0
.end method

.method static synthetic access$6200(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)V
    .registers 3

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->requestSessionRebuild(J)V

    return-void
.end method

.method static synthetic access$6300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/graphics/SurfaceTexture;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurfaceTex:Landroid/graphics/SurfaceTexture;

    return-object p0
.end method

.method static synthetic access$6302(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/graphics/SurfaceTexture;)Landroid/graphics/SurfaceTexture;
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurfaceTex:Landroid/graphics/SurfaceTexture;

    return-object p1
.end method

.method static synthetic access$6400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/Surface;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurface:Landroid/view/Surface;

    return-object p0
.end method

.method static synthetic access$6402(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/view/Surface;)Landroid/view/Surface;
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurface:Landroid/view/Surface;

    return-object p1
.end method

.method static synthetic access$6500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/util/ArrayList;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingSurfaceRelease:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$6600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/util/ArrayList;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingTexRelease:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$6700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hasAnyPreviewTarget()Z

    move-result p0

    return p0
.end method

.method static synthetic access$6800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeOverlayFromButton()V

    return-void
.end method

.method static synthetic access$6900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/View;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)J
    .registers 3

    .line 58
    iget-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastAutoFixMs:J

    return-wide v0
.end method

.method static synthetic access$7000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)F
    .registers 1

    .line 58
    iget p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->panX:F

    return p0
.end method

.method static synthetic access$7002(Lcom/xiaopeng/qa/camera/CameraOverlayService;F)F
    .registers 2

    .line 58
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->panX:F

    return p1
.end method

.method static synthetic access$702(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)J
    .registers 3

    .line 58
    iput-wide p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastAutoFixMs:J

    return-wide p1
.end method

.method static synthetic access$7100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)F
    .registers 1

    .line 58
    iget p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->panY:F

    return p0
.end method

.method static synthetic access$7102(Lcom/xiaopeng/qa/camera/CameraOverlayService;F)F
    .registers 2

    .line 58
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->panY:F

    return p1
.end method

.method static synthetic access$7200(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->toggleEditMode()V

    return-void
.end method

.method static synthetic access$7300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->editMode:Z

    return p0
.end method

.method static synthetic access$7400(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/view/MotionEvent;)F
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->computeSpan(Landroid/view/MotionEvent;)F

    move-result p0

    return p0
.end method

.method static synthetic access$7500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)F
    .registers 1

    .line 58
    iget p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->camScale:F

    return p0
.end method

.method static synthetic access$7600(Lcom/xiaopeng/qa/camera/CameraOverlayService;F)V
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyCamScale(F)V

    return-void
.end method

.method static synthetic access$7700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyRenderTransform()V

    return-void
.end method

.method static synthetic access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    return-object p0
.end method

.method static synthetic access$7900(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/view/WindowManager$LayoutParams;)V
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->snapToNearestEdge(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method static synthetic access$800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/os/Handler;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$8002(Lcom/xiaopeng/qa/camera/CameraOverlayService;[I)[I
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastPGeom:[I

    return-object p1
.end method

.method static synthetic access$8100(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)V
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sendAvmMode(I)V

    return-void
.end method

.method static synthetic access$8200(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/graphics/SurfaceTexture;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurfaceTex:Landroid/graphics/SurfaceTexture;

    return-object p0
.end method

.method static synthetic access$8202(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/graphics/SurfaceTexture;)Landroid/graphics/SurfaceTexture;
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurfaceTex:Landroid/graphics/SurfaceTexture;

    return-object p1
.end method

.method static synthetic access$8300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/Surface;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurface:Landroid/view/Surface;

    return-object p0
.end method

.method static synthetic access$8302(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/view/Surface;)Landroid/view/Surface;
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurface:Landroid/view/Surface;

    return-object p1
.end method

.method static synthetic access$8402(J)J
    .registers 2

    .line 58
    sput-wide p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastPUpdatedMs:J

    return-wide p0
.end method

.method static synthetic access$8508()J
    .registers 4

    .line 58
    sget-wide v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pUpdatedTotal:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    sput-wide v2, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pUpdatedTotal:J

    return-wide v0
.end method

.method static synthetic access$8602(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraReopenPending:Z

    return p1
.end method

.method static synthetic access$8700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openCamera()V

    return-void
.end method

.method static synthetic access$8802(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraOpening:Z

    return p1
.end method

.method static synthetic access$8902(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)I
    .registers 2

    .line 58
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openRetryCount:I

    return p1
.end method

.method static synthetic access$900(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;I)V
    .registers 3

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->startLinkInternal(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$9000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)I
    .registers 1

    .line 58
    iget p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRetryCount:I

    return p0
.end method

.method static synthetic access$9002(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)I
    .registers 2

    .line 58
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRetryCount:I

    return p1
.end method

.method static synthetic access$9008(Lcom/xiaopeng/qa/camera/CameraOverlayService;)I
    .registers 3

    .line 58
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRetryCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRetryCount:I

    return v0
.end method

.method static synthetic access$9100(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/hardware/camera2/CameraDevice;Ljava/lang/String;)V
    .registers 3

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->releaseDeviceAndRetry(Landroid/hardware/camera2/CameraDevice;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$9200(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRebuildPending:Z

    return p0
.end method

.method static synthetic access$9202(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRebuildPending:Z

    return p1
.end method

.method static synthetic access$9300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreating:Z

    return p0
.end method

.method static synthetic access$9302(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreating:Z

    return p1
.end method

.method static synthetic access$9400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)J
    .registers 3

    .line 58
    iget-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreatingSinceMs:J

    return-wide v0
.end method

.method static synthetic access$9402(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)J
    .registers 3

    .line 58
    iput-wide p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreatingSinceMs:J

    return-wide p1
.end method

.method static synthetic access$9500(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->recoverOverlayTexture(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$9600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)I
    .registers 1

    .line 58
    iget p0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I

    return p0
.end method

.method static synthetic access$9608(Lcom/xiaopeng/qa/camera/CameraOverlayService;)I
    .registers 3

    .line 58
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I

    return v0
.end method

.method static synthetic access$9702(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$9800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->doRebuildSession()V

    return-void
.end method

.method static synthetic access$9900(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/util/ArrayList;Ljava/lang/String;I)V
    .registers 4

    .line 58
    invoke-direct {p0, p1, p2, p3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->startSession(Ljava/util/ArrayList;Ljava/lang/String;I)V

    return-void
.end method

.method public static alignRightToLeft(Landroid/content/Context;)V
    .registers 3

    .line 544
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 545
    const-string v1, "com.xiaopeng.qa.camera.ALIGN_RIGHT_TO_LEFT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 546
    invoke-static {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 547
    return-void
.end method

.method private alignRightToLeftInternal()V
    .registers 14

    .line 4141
    const-string v0, "cameraassist"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 4142
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 4143
    new-instance v3, Landroid/util/DisplayMetrics;

    invoke-direct {v3}, Landroid/util/DisplayMetrics;-><init>()V

    .line 4144
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 4145
    iget v4, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    const v5, 0x3ecccccd    # 0.4f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 4146
    int-to-float v5, v4

    const/high16 v6, 0x41100000    # 9.0f

    mul-float/2addr v5, v6

    const/high16 v6, 0x41800000    # 16.0f

    div-float/2addr v5, v6

    float-to-int v5, v5

    .line 4147
    iget v6, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v5, v6, :cond_2f

    iget v5, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 4150
    :cond_2f
    const-string v6, "left_overlay_w"

    invoke-interface {v0, v6}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v7

    const-string v8, "right_overlay_w"

    if-eqz v7, :cond_41

    .line 4151
    invoke-interface {v0, v6, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    invoke-interface {v2, v8, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_44

    .line 4153
    :cond_41
    invoke-interface {v2, v8}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4155
    :goto_44
    const-string v7, "left_overlay_h"

    invoke-interface {v0, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v8

    const-string v9, "right_overlay_h"

    if-eqz v8, :cond_56

    .line 4156
    invoke-interface {v0, v7, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    invoke-interface {v2, v9, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_59

    .line 4158
    :cond_56
    invoke-interface {v2, v9}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4162
    :goto_59
    const-string v8, "left_cam_scale"

    invoke-interface {v0, v8}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v9

    const-string v10, "right_pan_y"

    const-string v11, "right_pan_x"

    const-string v12, "right_cam_scale"

    if-eqz v9, :cond_84

    .line 4163
    const/high16 v9, 0x3f800000    # 1.0f

    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v9

    invoke-interface {v2, v12, v9}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 4164
    const-string v9, "left_pan_x"

    const/4 v12, 0x0

    invoke-interface {v0, v9, v12}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v9

    invoke-interface {v2, v11, v9}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 4165
    const-string v9, "left_pan_y"

    invoke-interface {v0, v9, v12}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v9

    invoke-interface {v2, v10, v9}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    goto :goto_8d

    .line 4167
    :cond_84
    invoke-interface {v2, v12}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4168
    invoke-interface {v2, v11}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4169
    invoke-interface {v2, v10}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4173
    :goto_8d
    invoke-interface {v0, v6, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 4174
    invoke-interface {v0, v7, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 4175
    const-string v6, "left_overlay_pos_recorded"

    invoke-interface {v0, v6, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 4176
    const-string v6, "left_overlay_pos_x"

    const/16 v7, 0x78

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 4177
    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    sub-int/2addr v3, v5

    sub-int/2addr v3, v7

    const-string v7, "left_overlay_pos_y"

    invoke-interface {v0, v7, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 4178
    const-string v7, "right_overlay_pos_x"

    invoke-interface {v2, v7, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 4179
    const-string v7, "right_overlay_pos_y"

    invoke-interface {v2, v7, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 4181
    const-string v7, "right_overlay_pos_recorded"

    const/4 v9, 0x1

    invoke-interface {v2, v7, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 4182
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4184
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u53f3\u6d6e\u7a97\u5df2\u5bf9\u9f50\u5de6\u6d6e\u7a97\uff1apos=("

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, ","

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ") size="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 4185
    invoke-interface {v0, v8}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f5

    const-string v0, " \u753b\u9762\u5df2\u540c\u6b65"

    goto :goto_f7

    :cond_f5
    const-string v0, " \u753b\u9762\u4fdd\u6301\u9ed8\u8ba4"

    :goto_f7
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4184
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 4187
    const-string v0, "RIGHT"

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_113

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-eqz v0, :cond_113

    .line 4188
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyOverlayConfigForDirection()V

    .line 4190
    :cond_113
    const-string v0, "\u53f3\u6d6e\u7a97\u5df2\u5bf9\u9f50\u5de6\u6d6e\u7a97\uff08\u4f4d\u7f6e/\u5927\u5c0f/\u5f62\u72b6\uff09"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 4191
    return-void
.end method

.method private applyAssignment(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 14

    .line 1771
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sameStr(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPType:Ljava/lang/String;

    invoke-static {v0, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sameStr(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_15

    :cond_13
    move v0, v1

    goto :goto_16

    :cond_15
    :goto_15
    move v0, v2

    .line 1772
    :goto_16
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSSide:Ljava/lang/String;

    invoke-static {v3, p3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sameStr(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_26

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSType:Ljava/lang/String;

    invoke-static {v3, p4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sameStr(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_27

    :cond_26
    move v1, v2

    .line 1773
    :cond_27
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;

    const-string v3, "\u7a7a"

    const-string v4, "/"

    if-nez v2, :cond_31

    move-object v2, v3

    goto :goto_4a

    :cond_31
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPType:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1774
    :goto_4a
    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSSide:Ljava/lang/String;

    if-nez v5, :cond_50

    move-object v5, v3

    goto :goto_69

    :cond_50
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSSide:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSType:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1775
    :goto_69
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;

    .line 1776
    iput-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPType:Ljava/lang/String;

    .line 1777
    iput-object p3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSSide:Ljava/lang/String;

    .line 1778
    iput-object p4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSType:Ljava/lang/String;

    .line 1779
    const-string v6, "P"

    if-nez p1, :cond_79

    .line 1780
    invoke-direct {p0, v6}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideSlotWindow(Ljava/lang/String;)V

    goto :goto_8b

    .line 1781
    :cond_79
    if-nez v0, :cond_88

    iget-boolean v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPShown:Z

    if-nez v7, :cond_80

    goto :goto_88

    .line 1784
    :cond_80
    invoke-direct {p0, v6}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotHost(Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    invoke-direct {p0, v6, v7, p1, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->syncSlotRedFrame(Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8b

    .line 1782
    :cond_88
    :goto_88
    invoke-direct {p0, v6}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->renderSlot(Ljava/lang/String;)V

    .line 1786
    :goto_8b
    const-string v6, "S"

    if-nez p3, :cond_93

    .line 1787
    invoke-direct {p0, v6}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideSlotWindow(Ljava/lang/String;)V

    goto :goto_a9

    .line 1788
    :cond_93
    if-nez v1, :cond_a6

    iget-boolean v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSShown:Z

    if-eqz v7, :cond_a6

    iget-object v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    if-nez v7, :cond_9e

    goto :goto_a6

    .line 1791
    :cond_9e
    invoke-direct {p0, v6}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotHost(Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    invoke-direct {p0, v6, v7, p3, p4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->syncSlotRedFrame(Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a9

    .line 1789
    :cond_a6
    :goto_a6
    invoke-direct {p0, v6}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->renderSlot(Ljava/lang/String;)V

    .line 1793
    :goto_a9
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->updateCameraForSlots()V

    .line 1794
    if-nez v0, :cond_b0

    if-eqz v1, :cond_11d

    .line 1795
    :cond_b0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u69fd\u4f4d\u5206\u914d["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    const-string v0, "] P:"

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    const-string v0, "\u2192"

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    if-nez p1, :cond_d3

    move-object p1, v3

    goto :goto_e8

    :cond_d3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_e8
    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " S:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1796
    if-nez p3, :cond_fd

    goto :goto_112

    :cond_fd
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_112
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1795
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1798
    :cond_11d
    return-void
.end method

.method private applyBsdLeftConfigIfPresent()V
    .registers 9

    .line 7022
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 7023
    :cond_5
    const-string v0, "cameraassist"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 7024
    const-string v1, "bsd_left_cam_scale"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "bsd_left_overlay_w"

    if-nez v1, :cond_1d

    .line 7025
    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1d

    .line 7026
    return-void

    .line 7029
    :cond_1d
    :try_start_1d
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager$LayoutParams;

    .line 7030
    new-instance v3, Landroid/util/DisplayMetrics;

    invoke-direct {v3}, Landroid/util/DisplayMetrics;-><init>()V

    .line 7031
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 7032
    iget v4, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    const v5, 0x3e19999a    # 0.15f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 7033
    iget v6, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v6, v6

    mul-float/2addr v6, v5

    float-to-int v5, v6

    .line 7034
    iget v6, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-interface {v0, v2, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 7035
    const-string v6, "bsd_left_overlay_h"

    iget v7, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 7036
    if-ge v2, v4, :cond_51

    goto :goto_52

    :cond_51
    move v4, v2

    .line 7037
    :goto_52
    iget v2, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    if-le v4, v2, :cond_58

    iget v4, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 7038
    :cond_58
    if-ge v0, v5, :cond_5b

    goto :goto_5c

    :cond_5b
    move v5, v0

    .line 7039
    :goto_5c
    iget v0, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v5, v0, :cond_62

    iget v5, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 7040
    :cond_62
    iput v4, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 7041
    iput v5, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 7045
    const-string v0, "P"

    invoke-direct {p0, v0, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readSlotGeo(Ljava/lang/String;Landroid/util/DisplayMetrics;)[I

    move-result-object v0

    .line 7046
    const/4 v2, 0x2

    aget v2, v0, v2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 7047
    const/4 v2, 0x3

    aget v0, v0, v2

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 7048
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-interface {v0, v2, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 7049
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyBsdLeftRenderTransform()V

    .line 7050
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BSD \u5de6\u9884\u8b66\u5f39\u7a97\u5e94\u7528 bsd_left_ \u81ea\u5b9a\u4e49\u914d\u7f6e w="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " h="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    :try_end_a0
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_a0} :catch_a1

    .line 7053
    goto :goto_a9

    .line 7051
    :catch_a1
    move-exception v0

    .line 7052
    const-string v1, "CameraAssist"

    const-string v2, "applyBsdLeftConfigIfPresent failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 7054
    :goto_a9
    return-void
.end method

.method private applyBsdLeftRenderTransform()V
    .registers 11

    .line 7058
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-eqz v0, :cond_118

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    if-nez v1, :cond_a

    goto/16 :goto_118

    .line 7059
    :cond_a
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    .line 7060
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 7061
    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 7062
    const/4 v2, 0x1

    if-gtz v1, :cond_18

    move v1, v2

    .line 7063
    :cond_18
    if-gtz v0, :cond_1b

    move v0, v2

    .line 7064
    :cond_1b
    new-instance v3, Landroid/util/DisplayMetrics;

    invoke-direct {v3}, Landroid/util/DisplayMetrics;-><init>()V

    .line 7065
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 7066
    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v3, v3

    const v4, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v4

    .line 7067
    const/high16 v4, 0x41100000    # 9.0f

    mul-float/2addr v4, v3

    const/high16 v5, 0x41800000    # 16.0f

    div-float/2addr v4, v5

    .line 7068
    const-string v5, "cameraassist"

    const/4 v6, 0x0

    invoke-virtual {p0, v5, v6}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 7069
    nop

    .line 7070
    const-string v6, "left_cam_scale"

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v6

    .line 7069
    const-string v7, "bsd_left_cam_scale"

    invoke-interface {v5, v7, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v6

    .line 7071
    const v8, 0x3e4ccccd    # 0.2f

    cmpg-float v9, v6, v8

    if-gez v9, :cond_54

    move v6, v8

    .line 7072
    :cond_54
    const/high16 v8, 0x40800000    # 4.0f

    cmpl-float v9, v6, v8

    if-lez v9, :cond_5b

    move v6, v8

    .line 7073
    :cond_5b
    mul-float/2addr v3, v6

    .line 7074
    mul-float/2addr v4, v6

    .line 7075
    const/high16 v6, 0x44a00000    # 1280.0f

    div-float v6, v3, v6

    .line 7078
    invoke-interface {v5, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v7

    .line 7079
    xor-int/2addr v2, v7

    const/high16 v7, 0x40000000    # 2.0f

    if-eqz v2, :cond_7d

    .line 7080
    int-to-float v2, v1

    div-float v5, v2, v3

    int-to-float v8, v0

    div-float v9, v8, v4

    invoke-static {v5, v9}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 7081
    mul-float/2addr v6, v5

    .line 7082
    mul-float v9, v3, v5

    sub-float/2addr v2, v9

    div-float/2addr v2, v7

    .line 7083
    mul-float/2addr v5, v4

    sub-float/2addr v8, v5

    div-float/2addr v8, v7

    .line 7084
    goto :goto_a0

    .line 7085
    :cond_7d
    nop

    .line 7086
    const-string v2, "left_pan_x"

    const/4 v8, 0x0

    invoke-interface {v5, v2, v8}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    .line 7085
    const-string v9, "bsd_left_pan_x"

    invoke-interface {v5, v9, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    .line 7087
    nop

    .line 7088
    const-string v9, "left_pan_y"

    invoke-interface {v5, v9, v8}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v8

    .line 7087
    const-string v9, "bsd_left_pan_y"

    invoke-interface {v5, v9, v8}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v5

    .line 7089
    int-to-float v8, v1

    sub-float/2addr v8, v3

    div-float/2addr v8, v7

    add-float/2addr v2, v8

    .line 7090
    int-to-float v8, v0

    sub-float/2addr v8, v4

    div-float/2addr v8, v7

    add-float/2addr v8, v5

    .line 7092
    :goto_a0
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 7093
    invoke-virtual {v5}, Landroid/graphics/Matrix;->reset()V

    .line 7094
    invoke-virtual {v5, v6, v6}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 7095
    invoke-virtual {v5, v2, v8}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 7096
    iget-object v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    invoke-virtual {v7, v5}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    .line 7097
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "BSD\u5de6\u7a97RT vw="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " vh="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Wv="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    float-to-int v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Hv="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    float-to-int v1, v4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " scale="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 7098
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "%.4f"

    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " dx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    float-to-int v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " dy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    float-to-int v1, v8

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 7097
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 7099
    return-void

    .line 7058
    :cond_118
    :goto_118
    return-void
.end method

.method private applyBsdRightRenderTransform()V
    .registers 3

    .line 2610
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSSide:Ljava/lang/String;

    if-nez v0, :cond_6

    const-string v0, "RIGHT"

    :cond_6
    const-string v1, "S"

    invoke-direct {p0, v1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applySlotTransform(Ljava/lang/String;Ljava/lang/String;)V

    .line 2611
    return-void
.end method

.method private applyCamScale(F)V
    .registers 4

    .line 3555
    const v0, 0x3e4ccccd    # 0.2f

    cmpg-float v1, p1, v0

    if-gez v1, :cond_8

    move p1, v0

    .line 3556
    :cond_8
    const/high16 v0, 0x40800000    # 4.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_f

    move p1, v0

    .line 3557
    :cond_f
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->camScale:F

    .line 3558
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyRenderTransform()V

    .line 3559
    return-void
.end method

.method public static applyConfig(Landroid/content/Context;ZZZZ)V
    .registers 7

    .line 559
    const-string v0, "cameraassist"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 560
    const-string v1, "bsd_warning_enabled"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 561
    const-string p1, "bsd_show_always"

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 562
    const-string p1, "bsd_auto_overlay"

    invoke-interface {v0, p1, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 563
    const-string p1, "bsd_red_overlay"

    invoke-interface {v0, p1, p4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 564
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 565
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 566
    const-string p2, "com.xiaopeng.qa.camera.APPLY_CONFIG"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 567
    invoke-static {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 568
    return-void
.end method

.method private applyConfigInternal()V
    .registers 3

    .line 1224
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->loadConfigPrefs()V

    .line 1225
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdWarningEnabled:Z

    if-eqz v0, :cond_19

    .line 1226
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sideWarning:Lcom/xiaopeng/qa/camera/SideWarning;

    if-eqz v0, :cond_20

    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->linkActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 1227
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sideWarning:Lcom/xiaopeng/qa/camera/SideWarning;

    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SideWarning;->attach()V

    goto :goto_20

    .line 1230
    :cond_19
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sideWarning:Lcom/xiaopeng/qa/camera/SideWarning;

    if-eqz v0, :cond_20

    .line 1231
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SideWarning;->detach()V

    .line 1234
    :cond_20
    :goto_20
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u914d\u7f6e\u5df2\u5e94\u7528\uff1aBSD\u63d0\u9192="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdWarningEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " BSD\u5e38\u663e="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdShowAlways:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " BSD\u81ea\u52a8\u5f39\u7a97="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoOverlay:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " DOW\u81ea\u52a8\u5f39\u7a97(P\u6863)="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->dowAutoOverlay:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " BSD\u7ea2\u906e\u7f69="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRedOverlay:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u53cc\u95ea\u8054\u52a8="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hazardDualEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1240
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRedOverlay:Z

    if-nez v0, :cond_8a

    .line 1241
    const-string v0, "P"

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotHost(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideRedOverlayOn(Landroid/view/View;)V

    .line 1242
    const-string v0, "S"

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotHost(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideRedOverlayOn(Landroid/view/View;)V

    .line 1245
    :cond_8a
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->soundAlertEnabled:Z

    if-nez v0, :cond_95

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->soundAlert:Lcom/xiaopeng/qa/camera/SoundAlert;

    if-eqz v0, :cond_95

    .line 1246
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SoundAlert;->cancel()V

    .line 1249
    :cond_95
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hazardDualEnabled:Z

    if-nez v0, :cond_ab

    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTurnLeft:Z

    if-eqz v0, :cond_ab

    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTurnRight:Z

    if-eqz v0, :cond_ab

    .line 1250
    const-string v0, "\u53cc\u95ea\u8054\u52a8\u5df2\u5173\u95ed\uff0c\u6536\u8d77\u5f53\u524d\u53cc\u95ea\u53cc\u4fa7\u5f71\u50cf"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1251
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->postTurnEvent(Ljava/lang/String;Z)V

    .line 1253
    :cond_ab
    return-void
.end method

.method private applyManualTransform()V
    .registers 10

    .line 3591
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-eqz v0, :cond_bc

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    if-nez v1, :cond_a

    goto/16 :goto_bc

    .line 3592
    :cond_a
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    .line 3593
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 3594
    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 3595
    if-lez v1, :cond_18

    if-gtz v0, :cond_24

    .line 3596
    :cond_18
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getWidth()I

    move-result v1

    .line 3597
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getHeight()I

    move-result v0

    .line 3599
    :cond_24
    const/4 v2, 0x1

    if-gtz v1, :cond_28

    move v1, v2

    .line 3600
    :cond_28
    if-gtz v0, :cond_2b

    move v0, v2

    .line 3601
    :cond_2b
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 3602
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 3603
    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v2, v2

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v2, v3

    .line 3604
    const/high16 v3, 0x41100000    # 9.0f

    mul-float/2addr v3, v2

    const/high16 v4, 0x41800000    # 16.0f

    div-float/2addr v3, v4

    .line 3605
    iget v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->camScale:F

    .line 3606
    const v5, 0x3e4ccccd    # 0.2f

    cmpg-float v6, v4, v5

    if-gez v6, :cond_50

    move v4, v5

    .line 3607
    :cond_50
    const/high16 v5, 0x40800000    # 4.0f

    cmpl-float v6, v4, v5

    if-lez v6, :cond_57

    move v4, v5

    .line 3608
    :cond_57
    mul-float/2addr v2, v4

    .line 3609
    mul-float/2addr v3, v4

    .line 3610
    const/high16 v4, 0x44a00000    # 1280.0f

    div-float v4, v2, v4

    .line 3611
    int-to-float v5, v1

    div-float v6, v5, v2

    int-to-float v7, v0

    div-float v8, v7, v3

    invoke-static {v6, v8}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 3612
    mul-float/2addr v4, v6

    .line 3613
    mul-float/2addr v2, v6

    sub-float/2addr v5, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v5, v2

    .line 3614
    mul-float/2addr v3, v6

    sub-float/2addr v7, v3

    div-float/2addr v7, v2

    .line 3615
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    .line 3616
    invoke-virtual {v2}, Landroid/graphics/Matrix;->reset()V

    .line 3617
    invoke-virtual {v2, v4, v4}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 3618
    invoke-virtual {v2, v5, v7}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 3619
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    invoke-virtual {v3, v2}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    .line 3620
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MANUAL RT vw="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " vh="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " scale="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.4f"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 3621
    return-void

    .line 3591
    :cond_bc
    :goto_bc
    return-void
.end method

.method private applyOverlayConfigForDirection()V
    .registers 5

    .line 4007
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 4008
    :cond_5
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->editMode:Z

    if-eqz v0, :cond_16

    const-string v0, "MANUAL"

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    .line 4009
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->saveEditConfigInternal()V

    .line 4011
    :cond_16
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->editMode:Z

    .line 4012
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->borderView:Landroid/view/View;

    const/16 v2, 0x8

    if-eqz v1, :cond_22

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 4013
    :cond_22
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleL:Landroid/view/View;

    if-eqz v1, :cond_29

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 4014
    :cond_29
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleR:Landroid/view/View;

    if-eqz v1, :cond_30

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 4015
    :cond_30
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleT:Landroid/view/View;

    if-eqz v1, :cond_37

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 4016
    :cond_37
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleB:Landroid/view/View;

    if-eqz v1, :cond_3e

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 4017
    :cond_3e
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleTL:Landroid/view/View;

    if-eqz v1, :cond_45

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 4018
    :cond_45
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleTR:Landroid/view/View;

    if-eqz v1, :cond_4c

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 4019
    :cond_4c
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleBL:Landroid/view/View;

    if-eqz v1, :cond_53

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 4020
    :cond_53
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleBR:Landroid/view/View;

    if-eqz v1, :cond_5a

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 4021
    :cond_5a
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->editHintView:Landroid/widget/TextView;

    if-eqz v1, :cond_63

    const-string v2, "\u53ef\u62d6\u52a8"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4022
    :cond_63
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 4023
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 4026
    const-string v2, "P"

    invoke-direct {p0, v2, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readSlotGeo(Ljava/lang/String;Landroid/util/DisplayMetrics;)[I

    move-result-object v1

    .line 4027
    aget v0, v1, v0

    .line 4028
    const/4 v2, 0x1

    aget v2, v1, v2

    .line 4029
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readCamScale()F

    move-result v3

    iput v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->camScale:F

    .line 4030
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readPanX()F

    move-result v3

    iput v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->panX:F

    .line 4031
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readPanY()F

    move-result v3

    iput v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->panY:F

    .line 4032
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/view/WindowManager$LayoutParams;

    .line 4033
    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 4034
    iput v2, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 4035
    const/4 v0, 0x2

    aget v0, v1, v0

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 4036
    const/4 v0, 0x3

    aget v0, v1, v0

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 4038
    :try_start_a4
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-interface {v0, v1, v3}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_ab
    .catch Ljava/lang/Exception; {:try_start_a4 .. :try_end_ab} :catch_ac

    .line 4040
    goto :goto_ad

    .line 4039
    :catch_ac
    move-exception v0

    .line 4041
    :goto_ad
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyRenderTransform()V

    .line 4042
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u65b9\u5411\u5207\u6362\uff0c\u5df2\u5e94\u7528 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u6d6e\u7a97\u914d\u7f6e"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 4043
    return-void
.end method

.method public static applyOverlaySize(Landroid/content/Context;)V
    .registers 3

    .line 529
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 530
    const-string v1, "com.xiaopeng.qa.camera.APPLY_SIZE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 531
    invoke-static {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 532
    return-void
.end method

.method private applyOverlaySizeInternal()V
    .registers 7

    .line 3178
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 3179
    :cond_5
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 3180
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 3181
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager$LayoutParams;

    .line 3184
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    const-string v3, "MANUAL"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_41

    .line 3185
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readOverlayScale()F

    move-result v2

    .line 3186
    iget v4, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    mul-float/2addr v4, v2

    float-to-int v2, v4

    .line 3187
    int-to-float v4, v2

    const/high16 v5, 0x41100000    # 9.0f

    mul-float/2addr v4, v5

    const/high16 v5, 0x41800000    # 16.0f

    div-float/2addr v4, v5

    float-to-int v4, v4

    .line 3188
    iget v5, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v4, v5, :cond_3c

    iget v4, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 3189
    :cond_3c
    const/high16 v5, 0x3f800000    # 1.0f

    iput v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->camScale:F

    .line 3190
    goto :goto_66

    .line 3191
    :cond_41
    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v4, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-direct {p0, v2, v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->migrateLegacyOverlayScale(II)V

    .line 3192
    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-direct {p0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readOverlayW(I)I

    move-result v2

    .line 3193
    iget v4, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-direct {p0, v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readOverlayH(I)I

    move-result v4

    .line 3194
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readCamScale()F

    move-result v5

    iput v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->camScale:F

    .line 3195
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readPanX()F

    move-result v5

    iput v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->panX:F

    .line 3196
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readPanY()F

    move-result v5

    iput v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->panY:F

    .line 3198
    :goto_66
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 3199
    iput v4, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 3203
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8c

    .line 3204
    const-string v2, "P"

    invoke-direct {p0, v2, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readSlotGeo(Ljava/lang/String;Landroid/util/DisplayMetrics;)[I

    move-result-object v0

    .line 3205
    const/4 v2, 0x0

    aget v2, v0, v2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 3206
    const/4 v2, 0x1

    aget v2, v0, v2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 3207
    const/4 v2, 0x2

    aget v2, v0, v2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 3208
    const/4 v2, 0x3

    aget v0, v0, v2

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 3211
    :cond_8c
    :try_start_8c
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-interface {v0, v2, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_93
    .catch Ljava/lang/Exception; {:try_start_8c .. :try_end_93} :catch_94

    .line 3214
    goto :goto_9c

    .line 3212
    :catch_94
    move-exception v0

    .line 3213
    const-string v1, "CameraAssist"

    const-string v2, "applyOverlaySize update failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3215
    :goto_9c
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyRenderTransform()V

    .line 3216
    return-void
.end method

.method private applyRenderTransform()V
    .registers 3

    .line 3580
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-eqz v0, :cond_28

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    if-nez v0, :cond_9

    goto :goto_28

    .line 3581
    :cond_9
    const-string v0, "MANUAL"

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 3582
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyManualTransform()V

    .line 3583
    return-void

    .line 3585
    :cond_17
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;

    if-eqz v0, :cond_1c

    goto :goto_22

    :cond_1c
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->normSide(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3586
    :goto_22
    const-string v1, "P"

    invoke-direct {p0, v1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applySlotTransform(Ljava/lang/String;Ljava/lang/String;)V

    .line 3587
    return-void

    .line 3580
    :cond_28
    :goto_28
    return-void
.end method

.method private applySlotGeometry(Ljava/lang/String;Landroid/view/View;)V
    .registers 11

    .line 1977
    if-nez p2, :cond_3

    return-void

    .line 1979
    :cond_3
    const-string v0, "P"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPShown:Z

    if-eqz v1, :cond_14

    goto :goto_15

    :cond_10
    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSShown:Z

    if-nez v1, :cond_15

    :cond_14
    return-void

    .line 1980
    :cond_15
    :goto_15
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 1981
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 1982
    invoke-direct {p0, p1, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readSlotGeo(Ljava/lang/String;Landroid/util/DisplayMetrics;)[I

    move-result-object v1

    .line 1983
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/view/WindowManager$LayoutParams;

    .line 1984
    const/4 v3, 0x0

    aget v4, v1, v3

    iput v4, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 1985
    const/4 v4, 0x1

    aget v5, v1, v4

    iput v5, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 1986
    const/4 v5, 0x2

    aget v6, v1, v5

    iput v6, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 1987
    const/4 v6, 0x3

    aget v7, v1, v6

    iput v7, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 1988
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    .line 1989
    aget v0, v1, v3

    aget v3, v1, v4

    aget v4, v1, v5

    aget v1, v1, v6

    filled-new-array {v0, v3, v4, v1}, [I

    move-result-object v0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastPGeom:[I

    .line 1992
    :cond_55
    :try_start_55
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, p2, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1994
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u69fd\u4f4d\u51e0\u4f55["

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "] w="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " h="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " pos=("

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ","

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ") prefix="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 1995
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->geoPrefixOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1994
    invoke-static {p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    :try_end_ae
    .catch Ljava/lang/Exception; {:try_start_55 .. :try_end_ae} :catch_af

    .line 1998
    goto :goto_ce

    .line 1996
    :catch_af
    move-exception p2

    .line 1997
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateViewLayout slot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " failed"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CameraAssist"

    invoke-static {v0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1999
    :goto_ce
    return-void
.end method

.method private applySlotTransform(Ljava/lang/String;Ljava/lang/String;)V
    .registers 23

    .line 3732
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotTexture(Ljava/lang/String;)Landroid/view/TextureView;

    move-result-object v2

    .line 3733
    invoke-direct/range {p0 .. p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotHost(Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 3734
    if-eqz v2, :cond_1bb

    if-nez v3, :cond_12

    goto/16 :goto_1bb

    .line 3735
    :cond_12
    invoke-static/range {p2 .. p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->normSide(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 3736
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/view/WindowManager$LayoutParams;

    .line 3737
    iget v5, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 3738
    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 3739
    if-lez v5, :cond_24

    if-gtz v3, :cond_2c

    .line 3740
    :cond_24
    invoke-virtual {v2}, Landroid/view/TextureView;->getWidth()I

    move-result v5

    .line 3741
    invoke-virtual {v2}, Landroid/view/TextureView;->getHeight()I

    move-result v3

    .line 3743
    :cond_2c
    if-gtz v5, :cond_2f

    const/4 v5, 0x1

    .line 3744
    :cond_2f
    if-gtz v3, :cond_32

    const/4 v3, 0x1

    .line 3745
    :cond_32
    new-instance v7, Landroid/util/DisplayMetrics;

    invoke-direct {v7}, Landroid/util/DisplayMetrics;-><init>()V

    .line 3746
    iget-object v8, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v8}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 3747
    iget v7, v7, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v7, v7

    const v8, 0x3ecccccd    # 0.4f

    mul-float/2addr v7, v8

    .line 3748
    const/high16 v8, 0x41100000    # 9.0f

    mul-float/2addr v8, v7

    const/high16 v9, 0x41800000    # 16.0f

    div-float/2addr v8, v9

    .line 3749
    invoke-direct {v0, v1, v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->framePrefixOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 3750
    const-string v10, "cameraassist"

    const/4 v11, 0x0

    invoke-virtual {v0, v10, v11}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v12

    .line 3751
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "cam_scale"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-interface {v12, v13, v15}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v13

    .line 3752
    const v16, 0x3e4ccccd    # 0.2f

    cmpg-float v17, v13, v16

    if-gez v17, :cond_7a

    move/from16 v13, v16

    .line 3753
    :cond_7a
    const/high16 v16, 0x40800000    # 4.0f

    cmpl-float v17, v13, v16

    if-lez v17, :cond_82

    move/from16 v13, v16

    .line 3754
    :cond_82
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v11, "pan_x"

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/4 v15, 0x0

    invoke-interface {v12, v11, v15}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v11

    .line 3755
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v15, "pan_y"

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v15, 0x0

    invoke-interface {v12, v6, v15}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v6

    .line 3756
    mul-float/2addr v7, v13

    .line 3757
    mul-float/2addr v8, v13

    .line 3758
    const/high16 v13, 0x44a00000    # 1280.0f

    div-float v13, v7, v13

    .line 3761
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v12, v14}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v12

    const/4 v14, 0x1

    .line 3762
    xor-int/2addr v12, v14

    if-eqz v12, :cond_ea

    .line 3763
    int-to-float v15, v5

    div-float v14, v15, v7

    move-object/from16 v18, v10

    int-to-float v10, v3

    move-object/from16 v19, v9

    div-float v9, v10, v8

    invoke-static {v14, v9}, Ljava/lang/Math;->min(FF)F

    move-result v9

    .line 3764
    mul-float/2addr v13, v9

    .line 3765
    mul-float v14, v7, v9

    sub-float/2addr v15, v14

    const/high16 v14, 0x40000000    # 2.0f

    div-float/2addr v15, v14

    .line 3766
    mul-float/2addr v9, v8

    sub-float/2addr v10, v9

    div-float/2addr v10, v14

    .line 3767
    goto :goto_fa

    .line 3768
    :cond_ea
    move-object/from16 v19, v9

    move-object/from16 v18, v10

    const/high16 v14, 0x40000000    # 2.0f

    int-to-float v9, v5

    sub-float/2addr v9, v7

    div-float/2addr v9, v14

    add-float v15, v9, v11

    .line 3769
    int-to-float v9, v3

    sub-float/2addr v9, v8

    div-float/2addr v9, v14

    add-float v10, v9, v6

    .line 3771
    :goto_fa
    new-instance v9, Landroid/graphics/Matrix;

    invoke-direct {v9}, Landroid/graphics/Matrix;-><init>()V

    .line 3772
    invoke-virtual {v9}, Landroid/graphics/Matrix;->reset()V

    .line 3773
    invoke-virtual {v9, v13, v13}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 3774
    invoke-virtual {v9, v15, v10}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 3775
    invoke-virtual {v2, v9}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    .line 3776
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u69fd\u4f4dRT["

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, "/"

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, "] vw="

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, " vh="

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, " buf="

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v9, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bufferW:I

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, "x"

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v9, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bufferH:I

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, " Wv="

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    float-to-int v7, v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " Hv="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    float-to-int v7, v8

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " pan=("

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    float-to-int v7, v11

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, ","

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    float-to-int v6, v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, ") scale="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3778
    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "%.4f"

    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " default="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " key="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v6, v19

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3776
    invoke-static {v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 3803
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-static {v0, v1, v2}, Lcom/p7/addons/BranchFisheyeHook;->apply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 3734
    :cond_1bb
    :goto_1bb
    return-void
.end method

.method private static buildMethodSig(Ljava/lang/reflect/Method;)Ljava/lang/String;
    .registers 7

    .line 4603
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4604
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v2, :cond_24

    aget-object v4, v1, v3

    .line 4605
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_1a

    const-string v5, ", "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4606
    :cond_1a
    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4604
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 4608
    :cond_24
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "("

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private buildRelayOutputs()Ljava/util/ArrayList;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;",
            ">;"
        }
    .end annotation

    .line 4950
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4951
    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPShown:Z

    if-eqz v1, :cond_40

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    if-eqz v1, :cond_40

    invoke-virtual {v1}, Landroid/view/TextureView;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_40

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    .line 4952
    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v1

    if-eqz v1, :cond_40

    .line 4953
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    invoke-direct {p0, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->isOutputAttachable(Landroid/view/View;Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_40

    .line 4954
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    .line 4955
    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v1

    .line 4954
    const-string v2, "P"

    invoke-static {v2, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->ofTexture(Ljava/lang/String;Landroid/graphics/SurfaceTexture;)Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    move-result-object v1

    .line 4956
    if-eqz v1, :cond_40

    .line 4958
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-direct {p0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->isOutputVisible(Landroid/view/View;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    iput-boolean v2, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->paused:Z

    .line 4959
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4963
    :cond_40
    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSShown:Z

    if-eqz v1, :cond_7b

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightTextureView:Landroid/view/TextureView;

    if-eqz v1, :cond_7b

    invoke-virtual {v1}, Landroid/view/TextureView;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_7b

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightTextureView:Landroid/view/TextureView;

    .line 4964
    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v1

    if-eqz v1, :cond_7b

    .line 4965
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightTextureView:Landroid/view/TextureView;

    invoke-direct {p0, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->isOutputAttachable(Landroid/view/View;Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_7b

    .line 4966
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightTextureView:Landroid/view/TextureView;

    .line 4967
    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v1

    .line 4966
    const-string v2, "S"

    invoke-static {v2, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->ofTexture(Ljava/lang/String;Landroid/graphics/SurfaceTexture;)Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    move-result-object v1

    .line 4968
    if-eqz v1, :cond_7b

    .line 4969
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    invoke-direct {p0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->isOutputVisible(Landroid/view/View;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    iput-boolean v2, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->paused:Z

    .line 4970
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4974
    :cond_7b
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditP:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v1, :cond_8a

    .line 4975
    const-string v2, "EDIT_P"

    invoke-virtual {v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->outputTarget(Ljava/lang/String;)Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    move-result-object v1

    .line 4976
    if-eqz v1, :cond_8a

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4978
    :cond_8a
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditS:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v1, :cond_99

    .line 4979
    const-string v2, "EDIT_S"

    invoke-virtual {v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->outputTarget(Ljava/lang/String;)Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    move-result-object v1

    .line 4980
    if-eqz v1, :cond_99

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4982
    .line 4998
    :cond_99
    return-object v0
.end method

.method private callGetCmdControlParameters()Ljava/lang/Object;
    .registers 9

    .line 4523
    const-string v0, "CameraAssist"

    :try_start_2
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_f
    if-ge v4, v2, :cond_55

    aget-object v5, v1, v4

    .line 4524
    const-string v6, "getCmdControlParameters"

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_52

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    if-nez v6, :cond_52

    .line 4525
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraManager:Landroid/hardware/camera2/CameraManager;

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v5, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 4526
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AVM: getCmdControlParameters \u8c03\u7528\u6210\u529f -> "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez v1, :cond_3e

    const-string v3, "null"

    goto :goto_46

    :cond_3e
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    :goto_46
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4527
    return-object v1

    .line 4523
    :cond_52
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    .line 4530
    :cond_55
    const-string v1, "AVM: CameraManager \u65e0 getCmdControlParameters() \u65b9\u6cd5\uff08\u624b\u673a\u65e0\u6b64\u63a5\u53e3\u5c5e\u9884\u671f\uff09"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_5a} :catch_5b

    .line 4533
    goto :goto_72

    .line 4531
    :catch_5b
    move-exception v1

    .line 4532
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AVM: getCmdControlParameters \u8c03\u7528\u5f02\u5e38: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4534
    :goto_72
    const/4 v0, 0x0

    return-object v0
.end method

.method private callSetCmdControlParameters(Ljava/lang/Object;)Z
    .registers 13

    .line 4539
    const-string v0, "CameraAssist"

    .line 4541
    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "flatten"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_17} :catch_18

    .line 4544
    goto :goto_30

    .line 4542
    :catch_18
    move-exception v2

    .line 4543
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AVM: flatten() \u8c03\u7528\u5931\u8d25: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    .line 4546
    :goto_30
    :try_start_30
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 4547
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    array-length v5, v4

    move v6, v1

    :goto_41
    if-ge v6, v5, :cond_57

    aget-object v7, v4, v6

    .line 4548
    const-string v8, "setCmdControlParameters"

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_54

    .line 4549
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4547
    :cond_54
    add-int/lit8 v6, v6, 0x1

    goto :goto_41

    .line 4552
    :cond_57
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_63

    .line 4553
    const-string p1, "AVM: CameraManager \u65e0 setCmdControlParameters \u65b9\u6cd5\uff08\u624b\u673a\u65e0\u6b64\u63a5\u53e3\u5c5e\u9884\u671f\uff09"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4554
    return v1

    .line 4556
    :cond_63
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_67
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_91

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/reflect/Method;

    .line 4557
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    if-ne v7, v6, :cond_90

    .line 4558
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    aget-object v6, v6, v1

    invoke-virtual {v6, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_90

    .line 4559
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v5, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->tryInvokeSet(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 4561
    :cond_90
    goto :goto_67

    .line 4562
    :cond_91
    const/4 v4, 0x2

    if-eqz v2, :cond_f2

    .line 4563
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_98
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_c7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/reflect/Method;

    .line 4564
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    .line 4565
    array-length v9, v8

    if-ne v9, v4, :cond_c6

    aget-object v9, v8, v1

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v9, v10, :cond_c6

    aget-object v8, v8, v6

    const-class v9, Ljava/lang/String;

    if-ne v8, v9, :cond_c6

    .line 4566
    new-array p1, v4, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, p1, v1

    aput-object v2, p1, v6

    invoke-direct {p0, v7, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->tryInvokeSet(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 4568
    :cond_c6
    goto :goto_98

    .line 4569
    :cond_c7
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_cb
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_f2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/reflect/Method;

    .line 4570
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    array-length v8, v8

    if-ne v8, v6, :cond_f1

    .line 4571
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    aget-object v8, v8, v1

    const-class v9, Ljava/lang/String;

    if-ne v8, v9, :cond_f1

    .line 4572
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v7, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->tryInvokeSet(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 4574
    :cond_f1
    goto :goto_cb

    .line 4576
    :cond_f2
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_127

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/reflect/Method;

    .line 4577
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    .line 4578
    array-length v7, v5

    if-ne v7, v4, :cond_126

    aget-object v7, v5, v1

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_126

    aget-object v5, v5, v6

    invoke-virtual {v5, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_126

    .line 4579
    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v1

    aput-object p1, v2, v6

    invoke-direct {p0, v3, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->tryInvokeSet(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 4581
    :cond_126
    goto :goto_f6

    .line 4582
    :cond_127
    const-string p1, "AVM: \u6240\u6709 setCmdControlParameters \u91cd\u8f7d\u5747\u5c1d\u8bd5\u5931\u8d25\u6216\u53c2\u6570\u4e0d\u5339\u914d"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12c
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_12c} :catch_12d

    .line 4585
    goto :goto_144

    .line 4583
    :catch_12d
    move-exception p1

    .line 4584
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AVM: setCmdControlParameters \u8c03\u7528\u5f02\u5e38: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4586
    :goto_144
    return v1
.end method

.method private canLingerCamera()Z
    .registers 2

    .line 2827
    const/4 v0, 0x0

    return v0
.end method

.method private canReuseOpenedCamera()Z
    .registers 5

    .line 4395
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 4396
    :cond_6
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->isDualPreviewActive()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0

    .line 4397
    :cond_e
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openedCameraId:Ljava/lang/String;

    if-nez v0, :cond_13

    return v1

    .line 4399
    :cond_13
    :try_start_13
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v0

    .line 4400
    array-length v2, v0

    if-nez v2, :cond_1d

    return v1

    .line 4401
    :cond_1d
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openedCameraId:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pickCameraId([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_27
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_13 .. :try_end_27} :catch_2a
    .catch Ljava/lang/SecurityException; {:try_start_13 .. :try_end_27} :catch_28

    return v0

    .line 4405
    :catch_28
    move-exception v0

    .line 4406
    return v1

    .line 4402
    :catch_2a
    move-exception v0

    .line 4403
    const-string v2, "CameraAssist"

    const-string v3, "canReuseOpenedCamera \u53d6\u6444\u50cf\u5934\u5217\u8868\u5931\u8d25"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 4404
    return v1
.end method

.method private cancelCameraLinger()V
    .registers 3

    .line 2813
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainHandler:Landroid/os/Handler;

    if-eqz v0, :cond_5

    goto :goto_7

    :cond_5
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeHandler:Landroid/os/Handler;

    .line 2814
    :goto_7
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2815
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerActive:Z

    .line 2816
    return-void
.end method

.method private checkPFrameProbe()V
    .registers 19

    .line 5248
    move-object/from16 v0, p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 5249
    iget-object v3, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    .line 5252
    iget-object v4, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    const/4 v6, 0x0

    if-nez v4, :cond_14

    iget-boolean v4, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPShown:Z

    if-eqz v4, :cond_12

    goto :goto_14

    :cond_12
    move v4, v6

    goto :goto_15

    :cond_14
    :goto_14
    const/4 v4, 0x1

    .line 5253
    :goto_15
    if-eqz v3, :cond_22

    const-string v7, "P"

    invoke-virtual {v3, v7}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->hasOutput(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_20

    goto :goto_22

    :cond_20
    move v3, v6

    goto :goto_23

    :cond_22
    :goto_22
    const/4 v3, 0x1

    .line 5254
    :goto_23
    const-wide/16 v7, 0x0

    if-nez v4, :cond_30

    .line 5256
    sput-wide v7, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastPUpdatedMs:J

    .line 5257
    iput-wide v7, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeAnchorMs:J

    .line 5258
    iput-boolean v6, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pStallRecorded:Z

    .line 5259
    iput-wide v7, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeGateSince:J

    .line 5260
    return-void

    .line 5264
    :cond_30
    iget-boolean v4, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPShown:Z

    const-string v9, "\uff09| "

    const-wide/16 v10, 0x7530

    if-eqz v4, :cond_3a

    if-nez v3, :cond_87

    .line 5265
    :cond_3a
    iget-wide v12, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeMismatchLoggedAt:J

    cmp-long v4, v12, v7

    if-eqz v4, :cond_46

    sub-long v12, v1, v12

    cmp-long v4, v12, v10

    if-ltz v4, :cond_87

    .line 5266
    :cond_46
    iput-wide v1, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeMismatchLoggedAt:J

    .line 5267
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u7a97\u53e3\u5728\u5c4f\u4f46\u72b6\u6001\u5f02\u5e38\uff08slotPShown="

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-boolean v12, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPShown:Z

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v12, " P\u8def\u5728\u8868="

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 5268
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " overlayView="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-eqz v4, :cond_6f

    const/4 v4, 0x1

    goto :goto_70

    :cond_6f
    move v4, v6

    :goto_70
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 5269
    invoke-direct {v0, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->describePProbe(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 5267
    invoke-static {v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->recordProbe(Ljava/lang/String;)V

    .line 5274
    :cond_87
    iget-object v3, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz v3, :cond_96

    iget-boolean v3, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraOpening:Z

    if-nez v3, :cond_96

    iget-boolean v3, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreating:Z

    if-eqz v3, :cond_94

    goto :goto_96

    :cond_94
    move v3, v6

    goto :goto_97

    :cond_96
    :goto_96
    const/4 v3, 0x1

    .line 5275
    :goto_97
    const-wide/16 v12, 0x3e8

    if-eqz v3, :cond_10a

    .line 5276
    iget-wide v14, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeGateSince:J

    cmp-long v4, v14, v7

    if-nez v4, :cond_a3

    iput-wide v1, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeGateSince:J

    .line 5277
    :cond_a3
    iget-wide v14, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeGateSince:J

    sub-long v14, v1, v14

    .line 5278
    const-wide/16 v16, 0x2710

    cmp-long v4, v14, v16

    if-ltz v4, :cond_142

    iget-wide v5, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeGateLoggedAt:J

    cmp-long v17, v5, v7

    if-eqz v17, :cond_b9

    sub-long v5, v1, v5

    cmp-long v5, v5, v10

    if-ltz v5, :cond_142

    .line 5279
    :cond_b9
    iput-wide v1, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeGateLoggedAt:J

    .line 5280
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u63a2\u9488\u95e8\u63a7\u6301\u7eed "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    div-long/2addr v14, v12

    invoke-virtual {v5, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "s\uff08\u76f8\u673a="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz v6, :cond_d8

    const-string v6, "\u5c31\u7eea"

    goto :goto_da

    :cond_d8
    const-string v6, "\u7a7a"

    :goto_da
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u6253\u5f00\u4e2d="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 5281
    iget-boolean v6, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraOpening:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u4f1a\u8bdd\u91cd\u5efa\u4e2d="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-boolean v6, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreating:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 5282
    invoke-direct {v0, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->describePProbe(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 5280
    invoke-static {v5}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->recordProbe(Ljava/lang/String;)V

    goto :goto_142

    .line 5284
    :cond_10a
    iget-wide v5, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeGateSince:J

    cmp-long v9, v5, v7

    if-eqz v9, :cond_142

    .line 5285
    sub-long v5, v1, v5

    .line 5286
    iput-wide v7, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeGateSince:J

    .line 5287
    iput-wide v7, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeGateLoggedAt:J

    .line 5288
    const-wide/16 v9, 0xbb8

    cmp-long v9, v5, v9

    if-ltz v9, :cond_143

    .line 5289
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u63a2\u9488\u95e8\u63a7\u89e3\u9664\uff08\u6301\u7eed "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    div-long/2addr v5, v12

    invoke-virtual {v9, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "s\uff09| "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-direct {v0, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->describePProbe(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->recordProbe(Ljava/lang/String;)V

    goto :goto_143

    .line 5284
    :cond_142
    :goto_142
    nop

    .line 5294
    :cond_143
    :goto_143
    iget-boolean v5, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pStallRecorded:Z

    if-nez v5, :cond_1ac

    iget-wide v5, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeHeartbeatAt:J

    cmp-long v9, v5, v7

    if-eqz v9, :cond_156

    sub-long v5, v1, v5

    const-wide/32 v9, 0xea60

    cmp-long v5, v5, v9

    if-ltz v5, :cond_1ac

    .line 5295
    :cond_156
    iput-wide v1, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeHeartbeatAt:J

    .line 5296
    sget-wide v5, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastPUpdatedMs:J

    cmp-long v5, v5, v7

    if-lez v5, :cond_163

    sget-wide v5, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastPUpdatedMs:J

    sub-long v5, v1, v5

    goto :goto_165

    :cond_163
    const-wide/16 v5, -0x1

    .line 5297
    :goto_165
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u5fc3\u8df3 \u4e3b\u7a97\u56de\u8c03\u5171"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget-wide v10, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pUpdatedTotal:J

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "\u6b21 \u4e0a\u6b21\u51fa\u65b0\u5e27="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 5298
    cmp-long v10, v5, v7

    if-gez v10, :cond_183

    const-string v5, "\u672c\u8f6e0\u6b21"

    goto :goto_197

    :cond_183
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    div-long/2addr v5, v12

    invoke-virtual {v10, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "s\u524d"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_197
    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u95e8\u63a7="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 5299
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 5297
    invoke-static {v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->recordProbe(Ljava/lang/String;)V

    .line 5301
    :cond_1ac
    sget-wide v5, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastPUpdatedMs:J

    .line 5302
    cmp-long v3, v5, v7

    if-gtz v3, :cond_1bc

    .line 5303
    iget-wide v5, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeAnchorMs:J

    cmp-long v3, v5, v7

    if-gtz v3, :cond_1bb

    .line 5304
    iput-wide v1, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeAnchorMs:J

    .line 5305
    return-void

    .line 5307
    :cond_1bb
    goto :goto_1be

    .line 5309
    :cond_1bc
    iput-wide v7, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeAnchorMs:J

    .line 5311
    :goto_1be
    sub-long v5, v1, v5

    .line 5312
    const-wide/16 v7, 0x1388

    cmp-long v3, v5, v7

    if-ltz v3, :cond_1f3

    .line 5313
    iget-boolean v3, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pStallRecorded:Z

    if-nez v3, :cond_21f

    .line 5314
    const/4 v3, 0x1

    iput-boolean v3, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pStallRecorded:Z

    .line 5315
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u4e3b\u7a97 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    div-long/2addr v5, v12

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "s \u672a\u66f4\u65b0 | "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {v0, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->describePProbe(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->recordProbe(Ljava/lang/String;)V

    goto :goto_21f

    .line 5317
    :cond_1f3
    iget-boolean v3, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pStallRecorded:Z

    if-eqz v3, :cond_21f

    .line 5318
    const/4 v3, 0x0

    iput-boolean v3, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pStallRecorded:Z

    .line 5319
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u4e3b\u7a97\u753b\u9762\u6062\u590d\u66f4\u65b0\uff08\u51bb\u7ed3\u7ea6 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    div-long/2addr v5, v12

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "s \u540e\u6062\u590d\uff09| "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {v0, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->describePProbe(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->recordProbe(Ljava/lang/String;)V

    .line 5321
    :cond_21f
    :goto_21f
    return-void
.end method

.method private checkRelayStall()V
    .registers 13

    .line 5511
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    .line 5512
    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayMode:Z

    if-nez v1, :cond_7

    return-void

    .line 5515
    :cond_7
    const-wide/16 v1, -0x1

    if-nez v0, :cond_31

    .line 5516
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hasAnyPreviewTarget()Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 5517
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->ensureRelay()Lcom/xiaopeng/qa/camera/GlCameraRelay;

    move-result-object v0

    .line 5518
    const-string v3, "\u4e2d\u8f6c\u770b\u95e8\u72d7\uff1arelay \u7f3a\u5931\uff0c\u5df2\u91cd\u5efa\u5e76\u91cd\u65b0\u5bf9\u8d26\u8f93\u51fa\u8868"

    invoke-static {v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 5519
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->buildRelayOutputs()Ljava/util/ArrayList;

    move-result-object v3

    .line 5520
    invoke-virtual {v0, v3}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->setOutputs(Ljava/util/List;)V

    .line 5521
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchFrames:J

    .line 5522
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchChangeMs:J

    .line 5523
    goto :goto_31

    .line 5524
    :cond_2a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchChangeMs:J

    .line 5525
    return-void

    .line 5530
    :cond_31
    :goto_31
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->refreshRelayOutputs()V

    .line 5532
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputCount()I

    move-result v3

    if-gtz v3, :cond_41

    .line 5533
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchChangeMs:J

    .line 5534
    return-void

    .line 5538
    :cond_41
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz v3, :cond_d6

    iget-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraOpening:Z

    if-nez v3, :cond_d6

    iget-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreating:Z

    if-eqz v3, :cond_4f

    goto/16 :goto_d6

    .line 5542
    :cond_4f
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputCountActive()I

    move-result v3

    if-gtz v3, :cond_5c

    .line 5544
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchChangeMs:J

    .line 5545
    return-void

    .line 5547
    :cond_5c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 5548
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->getFrameCount()J

    move-result-wide v5

    .line 5549
    iget-wide v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchFrames:J

    cmp-long v7, v5, v7

    if-eqz v7, :cond_6f

    .line 5550
    iput-wide v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchFrames:J

    .line 5551
    iput-wide v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchChangeMs:J

    .line 5552
    return-void

    .line 5554
    :cond_6f
    iget-wide v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchChangeMs:J

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-gtz v9, :cond_7a

    .line 5555
    iput-wide v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchChangeMs:J

    .line 5556
    return-void

    .line 5558
    :cond_7a
    sub-long v5, v3, v5

    .line 5559
    const-wide/16 v9, 0x4b0

    cmp-long v9, v5, v9

    if-gez v9, :cond_83

    return-void

    .line 5560
    :cond_83
    iget v9, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayStallCount:I

    const/4 v10, 0x1

    add-int/2addr v9, v10

    iput v9, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayStallCount:I

    .line 5561
    iput-wide v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayLastStallMs:J

    .line 5562
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "GL \u4e2d\u8f6c "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "ms \u65e0\u65b0\u5e27\uff0c\u91cd\u5efa\u4e2d\u8f6c\uff08\u7b2c "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayStallCount:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u6b21\uff09"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 5567
    iget v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayStallCount:I

    const/4 v6, 0x4

    if-lt v5, v6, :cond_bf

    .line 5568
    iput-boolean v10, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayDisabled:Z

    .line 5569
    const-string v5, "GL \u4e2d\u8f6c\u8fde\u7eed 4 \u6b21\u505c\u5e27\uff0c\u56de\u9000\u76f4\u8fde\uff08\u5355\u7a97\u53ef\u51fa\u753b\u9762\uff09"

    invoke-static {v5}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 5571
    :cond_bf
    const/4 v5, 0x0

    iput-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    .line 5572
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->abandon()V

    .line 5573
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchFrames:J

    .line 5574
    iput-wide v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchChangeMs:J

    .line 5575
    const-string v0, ""

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;

    .line 5576
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I

    add-int/2addr v0, v10

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I

    .line 5577
    invoke-direct {p0, v7, v8}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->requestSessionRebuild(J)V

    .line 5578
    return-void

    .line 5539
    :cond_d6
    :goto_d6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchChangeMs:J

    .line 5540
    return-void
.end method

.method public static clearLogs()V
    .registers 2

    .line 700
    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->recentLogs:Ljava/util/List;

    monitor-enter v0

    .line 701
    :try_start_3
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 702
    monitor-exit v0

    .line 703
    return-void

    .line 702
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw v1
.end method

.method public static clearProbeRecords()V
    .registers 2

    .line 5371
    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->probeRecords:Ljava/util/List;

    monitor-enter v0

    .line 5372
    :try_start_3
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 5373
    monitor-exit v0

    .line 5374
    return-void

    .line 5373
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw v1
.end method

.method private closeBsdEditWindowInternal(Ljava/lang/String;)V
    .registers 4

    .line 6995
    const-string v0, "LEFT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditLeft:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v0, :cond_1d

    .line 6996
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->saveConfigInternal()V

    .line 6997
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditLeft:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-virtual {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->removeFromWindow()V

    .line 6998
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditLeft:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    .line 6999
    const-string p1, "BSD \u5de6\u9884\u8b66\u7f16\u8f91\u7a97\u5df2\u5355\u72ec\u5173\u95ed\u5e76\u4fdd\u5b58"

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    goto :goto_38

    .line 7000
    :cond_1d
    const-string v0, "RIGHT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_38

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditRight:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz p1, :cond_38

    .line 7001
    invoke-virtual {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->saveConfigInternal()V

    .line 7002
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditRight:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-virtual {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->removeFromWindow()V

    .line 7003
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditRight:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    .line 7004
    const-string p1, "BSD \u53f3\u9884\u8b66\u7f16\u8f91\u7a97\u5df2\u5355\u72ec\u5173\u95ed\u5e76\u4fdd\u5b58"

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 7006
    :cond_38
    :goto_38
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditLeft:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-nez p1, :cond_54

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditRight:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-nez p1, :cond_54

    .line 7007
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditActive:Z

    .line 7009
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditPreviewActive:Z

    if-eqz v0, :cond_54

    .line 7010
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditPreviewActive:Z

    .line 7011
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->releaseCamera()V

    .line 7012
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->savedDirectionBeforeEdit:Ljava/lang/String;

    if-eqz p1, :cond_54

    .line 7013
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    .line 7014
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->savedDirectionBeforeEdit:Ljava/lang/String;

    .line 7018
    :cond_54
    return-void
.end method

.method public static closeBsdWindow(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 655
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 656
    const-string v1, "com.xiaopeng.qa.camera.CLOSE_BSD_WINDOW"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 657
    if-eqz p1, :cond_13

    .line 658
    const-string v1, "bsd_side"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 660
    :cond_13
    invoke-static {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 661
    return-void
.end method

.method private closeCameraOnly()V
    .registers 3

    .line 4645
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastCameraClosedMs:J

    .line 4646
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraReopenPending:Z

    .line 4648
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cancelCameraLinger()V

    .line 4650
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreating:Z

    .line 4651
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRebuildPending:Z

    .line 4653
    const-string v0, ""

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;

    .line 4655
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->camera1Preview:Lcom/xiaopeng/qa/camera/Camera1Preview;

    const/4 v1, 0x0

    if-eqz v0, :cond_1e

    .line 4656
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/Camera1Preview;->close()V

    .line 4657
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->camera1Preview:Lcom/xiaopeng/qa/camera/Camera1Preview;

    .line 4659
    :cond_1e
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v0, :cond_27

    .line 4660
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    .line 4661
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 4663
    :cond_27
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz v0, :cond_30

    .line 4664
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraDevice;->close()V

    .line 4665
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    .line 4667
    :cond_30
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurface:Landroid/view/Surface;

    if-eqz v0, :cond_39

    .line 4668
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 4669
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurface:Landroid/view/Surface;

    .line 4671
    :cond_39
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurfaceTex:Landroid/graphics/SurfaceTexture;

    .line 4673
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurface:Landroid/view/Surface;

    if-eqz v0, :cond_44

    .line 4674
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 4675
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurface:Landroid/view/Surface;

    .line 4677
    :cond_44
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurfaceTex:Landroid/graphics/SurfaceTexture;

    .line 4679
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditLeft:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v0, :cond_4d

    .line 4680
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->releaseSurface()V

    .line 4682
    :cond_4d
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditRight:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v0, :cond_54

    .line 4683
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->releaseSurface()V

    .line 4685
    :cond_54
    return-void
.end method

.method private closeOverlayFromButton()V
    .registers 4

    .line 2907
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 2908
    :cond_5
    const-string v0, "MANUAL"

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_29

    .line 2909
    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->manualVisible:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 2910
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideOverlayAndCamera()V

    .line 2911
    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->linkActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_23

    .line 2912
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->stopSelfInternal()V

    .line 2914
    :cond_23
    const-string v0, "\u624b\u52a8\u6d6e\u7a97\u5df2\u901a\u8fc7\u5173\u95ed\u6309\u94ae\u5173\u95ed"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 2915
    return-void

    .line 2919
    :cond_29
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;

    if-eqz v0, :cond_2f

    move-object v2, v0

    goto :goto_31

    :cond_2f
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    .line 2920
    :goto_31
    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeSuppressedDir:Ljava/lang/String;

    .line 2921
    if-eqz v0, :cond_38

    .line 2922
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->saveEditConfigInternal()V

    .line 2924
    :cond_38
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;

    .line 2925
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPType:Ljava/lang/String;

    .line 2926
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSSide:Ljava/lang/String;

    .line 2927
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSType:Ljava/lang/String;

    .line 2928
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideAllSlots()V

    .line 2929
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastActiveDir:Ljava/lang/String;

    .line 2930
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->avmModeActive:Z

    .line 2931
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->updateCameraForSlots()V

    .line 2932
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6d6e\u7a97\u5df2\u624b\u52a8\u5173\u95ed\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09\uff0c\u8fdb\u5165\u5173\u95ed\u6291\u5236\uff1a\u540c\u65b9\u5411\u4eae\u8d77\u4e0d\u91cd\u5f00\uff0c\u7b491\u79d2\u7184\u706d\u6216\u6362\u65b9\u5411"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 2933
    return-void
.end method

.method public static closeSlotEdit(Landroid/content/Context;)V
    .registers 3

    .line 619
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 620
    const-string v1, "com.xiaopeng.qa.camera.CLOSE_BSD_WINDOW"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 621
    invoke-static {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 622
    return-void
.end method

.method private closeSlotEditInternal()V
    .registers 6

    .line 6798
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditActive:Z

    if-nez v0, :cond_5

    return-void

    .line 6799
    :cond_5
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditP:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    const/4 v1, 0x0

    if-eqz v0, :cond_14

    .line 6800
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->saveConfigInternal()V

    .line 6801
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditP:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->removeFromWindow()V

    .line 6802
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditP:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    .line 6804
    :cond_14
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditS:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v0, :cond_22

    .line 6805
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->saveConfigInternal()V

    .line 6806
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditS:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->removeFromWindow()V

    .line 6807
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditS:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    .line 6809
    :cond_22
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditActive:Z

    .line 6813
    const-string v2, "P"

    invoke-direct {p0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->syncSlotLpFromPrefs(Ljava/lang/String;)V

    .line 6814
    const-string v2, "S"

    invoke-direct {p0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->syncSlotLpFromPrefs(Ljava/lang/String;)V

    .line 6815
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6d6e\u7a97\u4f4d\u7f6e/\u753b\u9762\u7f16\u8f91\u5df2\u4fdd\u5b58\uff08"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "LEFT"

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditSide:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47

    const-string v3, "\u5de6\u72b6\u6001"

    goto :goto_49

    :cond_47
    const-string v3, "\u53f3\u72b6\u6001"

    :goto_49
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 6816
    iget-boolean v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditPreviewActive:Z

    if-eqz v2, :cond_68

    .line 6817
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditPreviewActive:Z

    .line 6818
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->savedDirectionBeforeEdit:Ljava/lang/String;

    if-eqz v0, :cond_68

    .line 6819
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    .line 6820
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->savedDirectionBeforeEdit:Ljava/lang/String;

    .line 6823
    :cond_68
    const-string v0, "\u7f16\u8f91\u9000\u51fa\u6062\u590d"

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evaluateSlots(Ljava/lang/String;)V

    .line 6827
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz v0, :cond_80

    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hasAnyPreviewTarget()Z

    move-result v0

    if-eqz v0, :cond_80

    .line 6828
    const-string v0, ""

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;

    .line 6829
    const-wide/16 v0, 0x78

    invoke-direct {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->requestSessionRebuild(J)V

    .line 6831
    :cond_80
    return-void
.end method

.method private collectNarrowAssistOverlays()V
    .registers 6

    .line 1536
    const-string v0, "\u7a84\u8def\u8f85\u52a9\u7a97\u53e3\u51fa\u73b0\uff0c\u4e3b\u52a8\u6536\u8d77\u5df2\u663e\u793a\u6d6e\u7a97"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1537
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastActiveDir:Ljava/lang/String;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_15

    const-string v3, "MANUAL"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    move v0, v1

    goto :goto_16

    :cond_15
    move v0, v2

    .line 1538
    :goto_16
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoActiveDir:Ljava/lang/String;

    if-eqz v3, :cond_1c

    move v3, v1

    goto :goto_1d

    :cond_1c
    move v3, v2

    .line 1539
    :goto_1d
    const/4 v4, 0x0

    if-eqz v0, :cond_27

    .line 1540
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastActiveDir:Ljava/lang/String;

    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowTurnDirSnapshot:Ljava/lang/String;

    .line 1541
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowTurnStillOn:Z

    goto :goto_2b

    .line 1543
    :cond_27
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowTurnDirSnapshot:Ljava/lang/String;

    .line 1544
    iput-boolean v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowTurnStillOn:Z

    .line 1546
    :goto_2b
    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->avmModeActive:Z

    .line 1547
    if-nez v0, :cond_31

    if-eqz v3, :cond_4a

    .line 1548
    :cond_31
    if-eqz v3, :cond_35

    .line 1549
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoActiveDir:Ljava/lang/String;

    .line 1551
    :cond_35
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideOverlayAndCamera()V

    .line 1552
    if-eqz v1, :cond_45

    .line 1553
    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sendAvmMode(I)V

    .line 1554
    const-string v0, "\u7a84\u8def\u8f85\u52a9\u6536\u8d77\uff1a\u6d6e\u7a97\u66fe\u7ed1\u5b9a AVM \u89c6\u89d2\uff0c\u6062\u590d display-mode=8\uff08360 \u5168\u666f\u9ed8\u8ba4\uff09"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    goto :goto_4a

    .line 1556
    :cond_45
    const-string v0, "\u7a84\u8def\u8f85\u52a9\u6536\u8d77\uff1a\u6d6e\u7a97\u4e3a\u7269\u7406\u9884\u89c8\u8def\u5f84\uff0c\u65e0\u9700\u4e0b\u53d1 AVM mode"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1559
    :cond_4a
    :goto_4a
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayShowing:Z

    if-eqz v0, :cond_56

    .line 1560
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideBsdRightOverlay()V

    .line 1561
    const-string v0, "\u7a84\u8def\u8f85\u52a9\u6536\u8d77\uff1aBSD \u53f3\u72ec\u7acb\u7a97\u5df2\u6536\u8d77"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1563
    :cond_56
    return-void
.end method

.method private collectTargets(Ljava/util/ArrayList;)Ljava/lang/String;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/Surface;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 5037
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayMode:Z

    if-eqz v0, :cond_6e

    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayDisabled:Z

    if-eqz v0, :cond_9

    goto :goto_6e

    .line 5040
    :cond_9
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->ensureRelay()Lcom/xiaopeng/qa/camera/GlCameraRelay;

    move-result-object v0

    .line 5041
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->buildRelayOutputs()Ljava/util/ArrayList;

    move-result-object v1

    .line 5042
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const-string v3, "RELAY"

    const-wide/16 v4, 0x0

    const-wide/16 v6, -0x1

    if-eqz v2, :cond_3f

    .line 5044
    invoke-virtual {v0, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->setOutputs(Ljava/util/List;)V

    .line 5045
    iput-wide v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchFrames:J

    .line 5046
    iput-wide v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchChangeMs:J

    .line 5050
    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerActive:Z

    if-eqz v1, :cond_3c

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz v1, :cond_3c

    .line 5055
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->obtainInputSurface()Landroid/view/Surface;

    move-result-object v0

    .line 5056
    if-eqz v0, :cond_3b

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 5057
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5059
    :cond_3b
    return-object v3

    .line 5061
    :cond_3c
    const-string p1, ""

    return-object p1

    .line 5070
    :cond_3f
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->obtainInputSurface()Landroid/view/Surface;

    move-result-object v2

    .line 5071
    if-eqz v2, :cond_61

    invoke-virtual {v2}, Landroid/view/Surface;->isValid()Z

    move-result v8

    if-nez v8, :cond_4c

    goto :goto_61

    .line 5078
    :cond_4c
    invoke-virtual {v0, v4, v5}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->setBaseIntervalMs(J)V

    .line 5079
    invoke-virtual {v0, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->setOutputs(Ljava/util/List;)V

    .line 5080
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5081
    iput-wide v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchFrames:J

    .line 5082
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchChangeMs:J

    .line 5083
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->startRelayWatchdog()V

    .line 5085
    return-object v3

    .line 5072
    :cond_61
    :goto_61
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayMode:Z

    .line 5073
    const-string v0, "GL \u4e2d\u8f6c\u521d\u59cb\u5316\u5931\u8d25\uff0c\u56de\u9000\u76f4\u8fde\u76f8\u673a\uff08\u591a\u7a97\u4ecd\u53ef\u80fd\u53d7\u9650\uff09"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 5074
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->collectTargetsDirect(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 5038
    :cond_6e
    :goto_6e
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->collectTargetsDirect(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private collectTargetsDirect(Ljava/util/ArrayList;)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/Surface;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 5584
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->startPFrameProbe()V

    .line 5585
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 5590
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    const/16 v2, 0x2d0

    const/16 v3, 0x500

    const/4 v4, 0x0

    if-eqz v1, :cond_63

    invoke-virtual {v1}, Landroid/view/TextureView;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_63

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    .line 5591
    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v1

    if-eqz v1, :cond_63

    .line 5592
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v1

    .line 5593
    invoke-virtual {v1, v3, v2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 5594
    iput v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bufferW:I

    .line 5595
    iput v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bufferH:I

    .line 5596
    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurface:Landroid/view/Surface;

    if-eqz v5, :cond_34

    iget-object v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurfaceTex:Landroid/graphics/SurfaceTexture;

    if-eq v6, v1, :cond_46

    .line 5597
    :cond_34
    if-eqz v5, :cond_3d

    .line 5598
    iget-object v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingSurfaceRelease:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5599
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurface:Landroid/view/Surface;

    .line 5601
    :cond_3d
    new-instance v5, Landroid/view/Surface;

    invoke-direct {v5, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurface:Landroid/view/Surface;

    .line 5602
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurfaceTex:Landroid/graphics/SurfaceTexture;

    .line 5607
    :cond_46
    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPShown:Z

    if-eqz v1, :cond_7a

    .line 5608
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurface:Landroid/view/Surface;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5613
    const/16 v1, 0x4d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurface:Landroid/view/Surface;

    invoke-static {v5}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7a

    .line 5615
    :cond_63
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurface:Landroid/view/Surface;

    if-eqz v1, :cond_7a

    .line 5617
    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingSurfaceRelease:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5618
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurfaceTex:Landroid/graphics/SurfaceTexture;

    if-eqz v1, :cond_75

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingTexRelease:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5619
    :cond_75
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurface:Landroid/view/Surface;

    .line 5620
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurfaceTex:Landroid/graphics/SurfaceTexture;

    goto :goto_7b

    .line 5615
    :cond_7a
    :goto_7a
    nop

    .line 5622
    :goto_7b
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightTextureView:Landroid/view/TextureView;

    if-eqz v1, :cond_cd

    invoke-virtual {v1}, Landroid/view/TextureView;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_cd

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightTextureView:Landroid/view/TextureView;

    .line 5623
    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v1

    if-eqz v1, :cond_cd

    .line 5624
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightTextureView:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v1

    .line 5625
    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurface:Landroid/view/Surface;

    if-eqz v5, :cond_9b

    iget-object v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurfaceTex:Landroid/graphics/SurfaceTexture;

    if-eq v6, v1, :cond_b0

    .line 5626
    :cond_9b
    if-eqz v5, :cond_a4

    .line 5627
    iget-object v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingSurfaceRelease:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5628
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurface:Landroid/view/Surface;

    .line 5630
    :cond_a4
    invoke-virtual {v1, v3, v2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 5631
    new-instance v2, Landroid/view/Surface;

    invoke-direct {v2, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurface:Landroid/view/Surface;

    .line 5632
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurfaceTex:Landroid/graphics/SurfaceTexture;

    .line 5635
    :cond_b0
    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSShown:Z

    if-eqz v1, :cond_e4

    .line 5636
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurface:Landroid/view/Surface;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5637
    const/16 v1, 0x52

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurface:Landroid/view/Surface;

    invoke-static {v2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_e4

    .line 5639
    :cond_cd
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurface:Landroid/view/Surface;

    if-eqz v1, :cond_e4

    .line 5641
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingSurfaceRelease:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5642
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurfaceTex:Landroid/graphics/SurfaceTexture;

    if-eqz v1, :cond_df

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingTexRelease:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5643
    :cond_df
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurface:Landroid/view/Surface;

    .line 5644
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurfaceTex:Landroid/graphics/SurfaceTexture;

    goto :goto_e5

    .line 5639
    :cond_e4
    :goto_e4
    nop

    .line 5646
    :goto_e5
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditP:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v1, :cond_113

    .line 5647
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 5648
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditP:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-virtual {v2, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->addSurfaceTarget(Ljava/util/ArrayList;)V

    .line 5649
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-le v2, v1, :cond_113

    .line 5650
    const/16 v1, 0x4c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 5651
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    .line 5650
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5654
    :cond_113
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditS:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v1, :cond_141

    .line 5655
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 5656
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditS:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-virtual {v2, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->addSurfaceTarget(Ljava/util/ArrayList;)V

    .line 5657
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-le v2, v1, :cond_141

    .line 5658
    const/16 v1, 0x45

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 5659
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    .line 5658
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5662
    .line 5669
    :cond_141
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private computeSpan(Landroid/view/MotionEvent;)F
    .registers 6

    .line 3450
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_9

    const/4 p1, 0x0

    return p1

    .line 3451
    :cond_9
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    sub-float/2addr v1, v3

    .line 3452
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    sub-float/2addr v0, p1

    .line 3453
    mul-float/2addr v1, v1

    mul-float/2addr v0, v0

    add-float/2addr v1, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method

.method private copyFrameKeys(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    .line 6951
    const-string v0, "pan_x"

    const-string v1, "pan_y"

    const-string v2, "cam_scale"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 6952
    const/4 v1, 0x0

    :goto_b
    const/4 v2, 0x3

    if-ge v1, v2, :cond_98

    aget-object v2, v0, v1

    .line 6953
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_52

    .line 6954
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    invoke-interface {p2, v3, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    goto :goto_94

    .line 6955
    :cond_52
    if-eqz p5, :cond_94

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_94

    .line 6956
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    invoke-interface {p2, v3, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 6952
    :cond_94
    :goto_94
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_b

    .line 6959
    :cond_98
    return-void
.end method

.method private copyGeoKeys(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    .line 6915
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "overlay_w"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1a

    return-void

    .line 6916
    :cond_1a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 6917
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "overlay_h"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 6918
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "overlay_pos_x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f7

    .line 6919
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 6920
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v3, "overlay_pos_y"

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 6921
    if-gtz v0, :cond_b8

    if-lez p1, :cond_f7

    .line 6922
    :cond_b8
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 6923
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 6924
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "overlay_pos_recorded"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x1

    invoke-interface {p2, p1, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 6927
    :cond_f7
    return-void
.end method

.method private createNotificationChannel()V
    .registers 5

    .line 1054
    nop

    .line 1055
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "CameraAssist \u9884\u89c8"

    const/4 v2, 0x2

    const-string v3, "cameraassist_overlay"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 1057
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 1058
    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 1060
    return-void
.end method

.method private createPreviewSession()V
    .registers 3

    .line 4762
    const-wide/16 v0, 0x3c

    invoke-direct {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->requestSessionRebuild(J)V

    .line 4763
    return-void
.end method

.method private curFramePrefix()Ljava/lang/String;
    .registers 3

    .line 1908
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;

    if-eqz v0, :cond_5

    goto :goto_b

    :cond_5
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->normSide(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1909
    :goto_b
    const-string v1, "P"

    invoke-direct {p0, v1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->framePrefixOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private describePProbe(J)Ljava/lang/String;
    .registers 8

    .line 5325
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    .line 5326
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 5327
    const-string v2, "\u4e3b\u7a97\u56de\u8c03\u5171"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-wide v3, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pUpdatedTotal:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u6b21"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5328
    const-string v2, " \u76f8\u673a="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz v3, :cond_25

    const-string v3, "\u5c31\u7eea"

    goto :goto_27

    :cond_25
    const-string v3, "\u7a7a"

    :goto_27
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5329
    const-string v2, " \u4f1a\u8bdd\u91cd\u5efa\u4e2d="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreating:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 5330
    const-string v2, " \u4e2d\u8f6c="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayMode:Z

    if-eqz v3, :cond_49

    iget-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayDisabled:Z

    if-eqz v3, :cond_46

    const-string v3, "\u5df2\u964d\u7ea7\u76f4\u8fde"

    goto :goto_4b

    :cond_46
    const-string v3, "\u5728\u7528"

    goto :goto_4b

    :cond_49
    const-string v3, "\u672a\u542f\u7528"

    :goto_4b
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5331
    if-eqz v0, :cond_80

    .line 5332
    const-string v2, " \u8f93\u5165\u5e27="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->getFrameCount()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 5333
    const-string v2, " \u8f93\u51fa\u8868="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputCount()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 5334
    const-string v2, " | P[ "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "P"

    invoke-virtual {v0, v3, p1, p2}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->snapshotOutput(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " ]"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_85

    .line 5336
    :cond_80
    const-string p1, " relay=\u7a7a"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5338
    :goto_85
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private destroySecondaryWindow()V
    .registers 2

    .line 2330
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->destroySecondaryWindow(Z)V

    .line 2331
    return-void
.end method

.method private destroySecondaryWindow(Z)V
    .registers 7

    .line 2338
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayShowing:Z

    .line 2339
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    .line 2340
    const/4 v2, 0x0

    if-nez v1, :cond_11

    .line 2341
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSShown:Z

    .line 2342
    if-nez p1, :cond_10

    .line 2343
    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSSide:Ljava/lang/String;

    .line 2344
    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSType:Ljava/lang/String;

    .line 2346
    :cond_10
    return-void

    .line 2351
    :cond_11
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    if-eqz v3, :cond_1c

    .line 2353
    :try_start_15
    const-string v4, "S"

    invoke-virtual {v3, v4, v2}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->detachOutput(Ljava/lang/String;Landroid/graphics/SurfaceTexture;)V
    :try_end_1a
    .catchall {:try_start_15 .. :try_end_1a} :catchall_1b

    .line 2355
    goto :goto_1c

    .line 2354
    :catchall_1b
    move-exception v3

    .line 2357
    :cond_1c
    :goto_1c
    invoke-direct {p0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideRedOverlayOn(Landroid/view/View;)V

    .line 2359
    :try_start_1f
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v3, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_24} :catch_25

    .line 2361
    goto :goto_26

    .line 2360
    :catch_25
    move-exception v1

    .line 2362
    :goto_26
    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    .line 2363
    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightTextureView:Landroid/view/TextureView;

    .line 2364
    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightLabelView:Landroid/widget/TextView;

    .line 2365
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSShown:Z

    .line 2366
    if-nez p1, :cond_34

    .line 2367
    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSSide:Ljava/lang/String;

    .line 2368
    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSType:Ljava/lang/String;

    .line 2370
    :cond_34
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->refreshRelayOutputs()V

    .line 2371
    const-string p1, "\u6b21\u7ea7\u7a97\u5df2\u9500\u6bc1\uff08\u7a97\u53e3\u5df2\u4ece WindowManager \u79fb\u9664\uff09"

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 2372
    return-void
.end method

.method private detachRelayOutput(Ljava/lang/String;)V
    .registers 4

    .line 5090
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    if-nez v0, :cond_5

    return-void

    .line 5091
    :cond_5
    nop

    .line 5092
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditP:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v0, :cond_19

    const-string v0, "EDIT_P"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditP:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->currentTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    goto :goto_1a

    .line 5093
    :cond_19
    const/4 v0, 0x0

    :goto_1a
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditS:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v1, :cond_2c

    const-string v1, "EDIT_S"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditS:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->currentTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    .line 5094
    :cond_2c
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    invoke-virtual {v1, p1, v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->detachOutput(Ljava/lang/String;Landroid/graphics/SurfaceTexture;)V

    .line 5095
    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->requestSessionRebuild(J)V

    .line 5096
    return-void
.end method

.method private doRebuildSession()V
    .registers 8

    .line 4845
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-nez v0, :cond_5

    return-void

    .line 4846
    :cond_5
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4847
    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->collectTargets(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v1

    .line 4848
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_47

    .line 4851
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerActive:Z

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz v0, :cond_21

    .line 4852
    const-string v0, "RELAY"

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;

    .line 4853
    return-void

    .line 4859
    :cond_21
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditP:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-nez v0, :cond_32

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditS:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v0, :cond_2a

    goto :goto_32

    .line 4875
    :cond_2a
    const-string v0, ""

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;

    .line 4876
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->releaseCamera()V

    .line 4877
    return-void

    .line 4860
    :cond_32
    :goto_32
    const-string v0, "WAIT_EDIT_TEXTURE"

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;

    .line 4861
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I

    .line 4862
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;

    if-eqz v1, :cond_46

    .line 4863
    new-instance v2, Lcom/xiaopeng/qa/camera/CameraOverlayService$29;

    invoke-direct {v2, p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$29;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)V

    const-wide/16 v3, 0x78

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 4872
    :cond_46
    return-void

    .line 4879
    :cond_47
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v2, :cond_54

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_54

    .line 4880
    return-void

    .line 4882
    :cond_54
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreating:Z

    .line 4883
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreatingSinceMs:J

    .line 4884
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;

    if-eqz v3, :cond_6f

    .line 4885
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionWatchdog:Ljava/lang/Runnable;

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 4886
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionWatchdog:Ljava/lang/Runnable;

    const-wide/16 v5, 0x4b0

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 4888
    :cond_6f
    iget v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I

    .line 4889
    nop

    .line 4890
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v2, :cond_82

    .line 4891
    nop

    .line 4892
    const/4 v4, 0x0

    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 4894
    :try_start_7d
    invoke-virtual {v2}, Landroid/hardware/camera2/CameraCaptureSession;->close()V
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_7d .. :try_end_80} :catch_81

    .line 4896
    goto :goto_82

    .line 4895
    :catch_81
    move-exception v2

    .line 4898
    :cond_82
    :goto_82
    nop

    .line 4899
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;

    new-instance v4, Lcom/xiaopeng/qa/camera/CameraOverlayService$30;

    invoke-direct {v4, p0, v3, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$30;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;ILjava/util/ArrayList;Ljava/lang/String;)V

    const-wide/16 v0, 0x28

    invoke-virtual {v2, v4, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 4910
    return-void
.end method

.method private dp(I)I
    .registers 3

    .line 3458
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method public static drainLogs()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 688
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 689
    sget-object v1, Lcom/xiaopeng/qa/camera/CameraOverlayService;->recentLogs:Ljava/util/List;

    monitor-enter v1

    .line 690
    :try_start_8
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_14

    .line 691
    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 692
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 694
    :cond_14
    monitor-exit v1

    .line 695
    return-object v0

    .line 694
    :catchall_16
    move-exception v0

    monitor-exit v1
    :try_end_18
    .catchall {:try_start_8 .. :try_end_18} :catchall_16

    throw v0
.end method

.method public static editBsdWarning(Landroid/content/Context;)V
    .registers 3

    .line 641
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 642
    const-string v1, "com.xiaopeng.qa.camera.EDIT_BSD_WARNING"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 643
    invoke-static {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 644
    return-void
.end method

.method public static editSlotLayout(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 611
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 612
    const-string v1, "com.xiaopeng.qa.camera.EDIT_BSD_WARNING"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 613
    const-string v1, "bsd_side"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 614
    invoke-static {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 615
    return-void
.end method

.method private ensureOverlay()V
    .registers 15

    .line 2936
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-eqz v0, :cond_5

    return-void

    .line 2937
    :cond_5
    const-string v0, "layout_inflater"

    invoke-virtual {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 2938
    const v1, 0x7f040003

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    .line 2939
    const v1, 0x7f03003a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/TextureView;

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    .line 2941
    const/4 v1, 0x1

    if-eqz v0, :cond_32

    .line 2942
    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setClipToOutline(Z)V

    .line 2943
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    new-instance v3, Lcom/xiaopeng/qa/camera/CameraOverlayService$17;

    invoke-direct {v3, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$17;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    invoke-virtual {v0, v3}, Landroid/view/TextureView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 2950
    :cond_32
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    const v3, 0x7f030039

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->labelView:Landroid/widget/TextView;

    .line 2951
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->updateLabel()V

    .line 2953
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    const v3, 0x7f030036

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->borderView:Landroid/view/View;

    .line 2954
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    const v3, 0x7f030031

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleL:Landroid/view/View;

    .line 2955
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    const v3, 0x7f030032

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleR:Landroid/view/View;

    .line 2956
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    const v3, 0x7f030034

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleT:Landroid/view/View;

    .line 2957
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    const v3, 0x7f03002f

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleB:Landroid/view/View;

    .line 2958
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    const v3, 0x7f030033

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleTL:Landroid/view/View;

    .line 2959
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    const v3, 0x7f030035

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleTR:Landroid/view/View;

    .line 2960
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    const v3, 0x7f03002e

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleBL:Landroid/view/View;

    .line 2961
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    const v3, 0x7f030030

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleBR:Landroid/view/View;

    .line 2962
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    const v3, 0x7f030038

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->editHintView:Landroid/widget/TextView;

    .line 2963
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2964
    const/4 v3, 0x2

    invoke-direct {p0, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->dp(I)I

    move-result v4

    const/16 v5, -0x2676

    invoke-virtual {v0, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2965
    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2966
    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->borderView:Landroid/view/View;

    if-eqz v5, :cond_cc

    invoke-virtual {v5, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2967
    :cond_cc
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->editHintView:Landroid/widget/TextView;

    if-eqz v0, :cond_d5

    const-string v5, "\u53ef\u62d6\u52a8"

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2969
    :cond_d5
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    const v5, 0x7f030037

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 2970
    if-eqz v0, :cond_e8

    .line 2971
    new-instance v5, Lcom/xiaopeng/qa/camera/CameraOverlayService$18;

    invoke-direct {v5, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$18;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2979
    :cond_e8
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleL:Landroid/view/View;

    const-string v5, "left"

    invoke-direct {p0, v0, v5}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->setupWindowEdgeHandle(Landroid/view/View;Ljava/lang/String;)V

    .line 2980
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleR:Landroid/view/View;

    const-string v5, "right"

    invoke-direct {p0, v0, v5}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->setupWindowEdgeHandle(Landroid/view/View;Ljava/lang/String;)V

    .line 2981
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleT:Landroid/view/View;

    const-string v5, "top"

    invoke-direct {p0, v0, v5}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->setupWindowEdgeHandle(Landroid/view/View;Ljava/lang/String;)V

    .line 2982
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleB:Landroid/view/View;

    const-string v5, "bottom"

    invoke-direct {p0, v0, v5}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->setupWindowEdgeHandle(Landroid/view/View;Ljava/lang/String;)V

    .line 2984
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleTL:Landroid/view/View;

    const-string v5, "tl"

    invoke-direct {p0, v0, v5}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->setupWindowCornerHandle(Landroid/view/View;Ljava/lang/String;)V

    .line 2985
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleTR:Landroid/view/View;

    const-string v5, "tr"

    invoke-direct {p0, v0, v5}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->setupWindowCornerHandle(Landroid/view/View;Ljava/lang/String;)V

    .line 2986
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleBL:Landroid/view/View;

    const-string v5, "bl"

    invoke-direct {p0, v0, v5}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->setupWindowCornerHandle(Landroid/view/View;Ljava/lang/String;)V

    .line 2987
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleBR:Landroid/view/View;

    const-string v5, "br"

    invoke-direct {p0, v0, v5}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->setupWindowCornerHandle(Landroid/view/View;Ljava/lang/String;)V

    .line 2989
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 2990
    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v5}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v5

    invoke-virtual {v5, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 2993
    const-string v5, "MANUAL"

    iget-object v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 2998
    const-string v6, "P"

    if-eqz v5, :cond_175

    .line 2999
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readOverlayScale()F

    move-result v3

    .line 3000
    iget v5, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v5, v5

    mul-float/2addr v5, v3

    float-to-int v3, v5

    .line 3001
    int-to-float v5, v3

    const/high16 v7, 0x41100000    # 9.0f

    mul-float/2addr v5, v7

    const/high16 v7, 0x41800000    # 16.0f

    div-float/2addr v5, v7

    float-to-int v5, v5

    .line 3002
    iget v7, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v5, v7, :cond_151

    iget v5, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 3003
    :cond_151
    const/high16 v7, 0x3f800000    # 1.0f

    iput v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->camScale:F

    .line 3004
    const-string v7, "cameraassist"

    invoke-virtual {p0, v7, v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v7

    .line 3005
    const-string v8, "overlay_pos_x"

    const/16 v9, 0x10

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    .line 3006
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v0, v0

    const/high16 v9, 0x3e800000    # 0.25f

    mul-float/2addr v0, v9

    float-to-int v0, v0

    const-string v9, "overlay_pos_y"

    invoke-interface {v7, v9, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 3007
    move v9, v5

    move v13, v8

    move v8, v3

    move v3, v13

    goto :goto_18c

    .line 3008
    :cond_175
    iget v5, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v7, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-direct {p0, v5, v7}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->migrateLegacyOverlayScale(II)V

    .line 3009
    invoke-direct {p0, v6, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readSlotGeo(Ljava/lang/String;Landroid/util/DisplayMetrics;)[I

    move-result-object v0

    .line 3010
    aget v5, v0, v4

    .line 3011
    aget v7, v0, v1

    .line 3012
    aget v8, v0, v3

    .line 3013
    const/4 v3, 0x3

    aget v0, v0, v3

    move v9, v7

    move v3, v8

    move v8, v5

    .line 3016
    :goto_18c
    new-instance v5, Landroid/view/WindowManager$LayoutParams;

    const/16 v10, 0x7f6

    const/16 v11, 0x228

    const/4 v12, -0x3

    move-object v7, v5

    invoke-direct/range {v7 .. v12}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 3023
    const v7, 0x800033

    iput v7, v5, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 3024
    iput v3, v5, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 3025
    iput v0, v5, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 3027
    :try_start_1a0
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-interface {v0, v3, v5}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3028
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPShown:Z
    :try_end_1a9
    .catch Ljava/lang/Exception; {:try_start_1a0 .. :try_end_1a9} :catch_1c6

    .line 3034
    nop

    .line 3036
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->setupSlotPInteraction(Landroid/view/View;)V

    .line 3037
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    if-eqz v0, :cond_1b8

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->surfaceListener:Landroid/view/TextureView$SurfaceTextureListener;

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 3038
    :cond_1b8
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;

    if-nez v0, :cond_1c2

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->normSide(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_1c2
    invoke-direct {p0, v6, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applySlotTransform(Ljava/lang/String;Ljava/lang/String;)V

    .line 3039
    return-void

    .line 3029
    :catch_1c6
    move-exception v0

    .line 3030
    const-string v1, "CameraAssist"

    const-string v3, "addView overlay failed"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3031
    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    .line 3032
    iput-boolean v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPShown:Z

    .line 3033
    return-void
.end method

.method public static ensureProbeRunning()V
    .registers 2

    .line 5397
    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sProbeOwner:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 5398
    if-nez v0, :cond_5

    return-void

    .line 5399
    :cond_5
    iget-boolean v1, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeRunning:Z

    if-eqz v1, :cond_a

    return-void

    .line 5400
    :cond_a
    invoke-direct {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->startPFrameProbe()V

    .line 5401
    return-void
.end method

.method private ensureRelay()Lcom/xiaopeng/qa/camera/GlCameraRelay;
    .registers 4

    .line 5100
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    if-nez v0, :cond_1a

    .line 5101
    new-instance v0, Lcom/xiaopeng/qa/camera/GlCameraRelay;

    const/16 v1, 0x500

    const/16 v2, 0x2d0

    invoke-direct {v0, v1, v2}, Lcom/xiaopeng/qa/camera/GlCameraRelay;-><init>(II)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    .line 5103
    new-instance v1, Lcom/xiaopeng/qa/camera/CameraOverlayService$32;

    invoke-direct {v1, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$32;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    invoke-virtual {v0, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->setOutputStallListener(Lcom/xiaopeng/qa/camera/GlCameraRelay$OutputStallListener;)V

    .line 5110
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->startRelayWatchdog()V

    .line 5112
    :cond_1a
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    return-object v0
.end method

.method private ensureSecondaryWindow()V
    .registers 13

    .line 2245
    const-string v0, "S"

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    if-eqz v1, :cond_7

    return-void

    .line 2247
    :cond_7
    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_9
    const-string v3, "layout_inflater"

    invoke-virtual {p0, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/LayoutInflater;

    .line 2248
    const v4, 0x7f040003

    invoke-virtual {v3, v4, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    .line 2249
    const v4, 0x7f03003a

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/TextureView;

    iput-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightTextureView:Landroid/view/TextureView;

    .line 2250
    const/4 v4, 0x1

    if-eqz v3, :cond_3c

    .line 2251
    invoke-virtual {v3, v4}, Landroid/view/TextureView;->setClipToOutline(Z)V

    .line 2252
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightTextureView:Landroid/view/TextureView;

    new-instance v5, Lcom/xiaopeng/qa/camera/CameraOverlayService$14;

    invoke-direct {v5, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$14;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    invoke-virtual {v3, v5}, Landroid/view/TextureView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 2258
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightTextureView:Landroid/view/TextureView;

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurfaceListener:Landroid/view/TextureView$SurfaceTextureListener;

    invoke-virtual {v3, v5}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 2260
    :cond_3c
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    const v5, 0x7f030039

    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightLabelView:Landroid/widget/TextView;

    .line 2261
    if-eqz v3, :cond_50

    const-string v5, "\u6b21\u7ea7\u7a97"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2262
    :cond_50
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    const v5, 0x7f030037

    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 2263
    const/16 v5, 0x8

    if-eqz v3, :cond_60

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    .line 2264
    :cond_60
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    const v6, 0x7f030036

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 2265
    if-eqz v3, :cond_6e

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    .line 2266
    :cond_6e
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    const v6, 0x7f030038

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 2267
    if-eqz v3, :cond_7c

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    .line 2268
    :cond_7c
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    invoke-direct {p0, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideEdgeHandles(Landroid/view/View;)V

    .line 2269
    new-instance v3, Landroid/util/DisplayMetrics;

    invoke-direct {v3}, Landroid/util/DisplayMetrics;-><init>()V

    .line 2270
    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v5}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 2271
    invoke-direct {p0, v0, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readSlotGeo(Ljava/lang/String;Landroid/util/DisplayMetrics;)[I

    move-result-object v3

    .line 2272
    new-instance v11, Landroid/view/WindowManager$LayoutParams;

    aget v6, v3, v1

    aget v7, v3, v4

    const/16 v8, 0x7f6

    const/16 v9, 0x228

    const/4 v10, -0x3

    move-object v5, v11

    invoke-direct/range {v5 .. v10}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 2280
    const v5, 0x800033

    iput v5, v11, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 2283
    const/4 v5, 0x2

    aget v6, v3, v5

    iput v6, v11, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 2284
    const/4 v6, 0x3

    aget v7, v3, v6

    iput v7, v11, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 2285
    iget-object v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-virtual {v7, v8}, Landroid/view/View;->setAlpha(F)V

    .line 2286
    iget-object v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    iget-object v8, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    invoke-interface {v7, v8, v11}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2287
    iput-boolean v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSShown:Z

    .line 2289
    iget-object v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    invoke-direct {p0, v7}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->setupSlotSInteraction(Landroid/view/View;)V

    .line 2290
    iget-object v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSSide:Ljava/lang/String;

    if-nez v7, :cond_cc

    const-string v7, "RIGHT"

    :cond_cc
    invoke-direct {p0, v0, v7}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applySlotTransform(Ljava/lang/String;Ljava/lang/String;)V

    .line 2291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u6b21\u7ea7\u7a97\u5df2\u521b\u5efa\u5e76\u5e38\u9a7b w="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v7, v3, v1

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " h="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v4, v3, v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " pos=("

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v4, v3, v5

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ","

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v3, v3, v6

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    :try_end_111
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_111} :catch_112

    .line 2298
    goto :goto_122

    .line 2292
    :catch_112
    move-exception v0

    .line 2293
    const-string v3, "CameraAssist"

    const-string v4, "addView secondary overlay failed"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2294
    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    .line 2295
    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightTextureView:Landroid/view/TextureView;

    .line 2296
    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightLabelView:Landroid/widget/TextView;

    .line 2297
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSShown:Z

    .line 2299
    :goto_122
    return-void
.end method

.method private ensureSoundAlert()V
    .registers 4

    .line 2155
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->soundAlert:Lcom/xiaopeng/qa/camera/SoundAlert;

    if-nez v0, :cond_27

    .line 2157
    :try_start_4
    new-instance v0, Lcom/xiaopeng/qa/camera/SoundAlert;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/SoundAlert;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->soundAlert:Lcom/xiaopeng/qa/camera/SoundAlert;
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_c

    .line 2160
    goto :goto_27

    .line 2158
    :catchall_c
    move-exception v0

    .line 2159
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u63d0\u9192\u97f3\u64ad\u653e\u5668\u521d\u59cb\u5316\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 2162
    :cond_27
    :goto_27
    return-void
.end method

.method private evaluateSlots(Ljava/lang/String;)V
    .registers 16

    .line 1737
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditActive:Z

    if-eqz v0, :cond_21

    .line 1738
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6d6e\u7a97\u4f4d\u7f6e\u7f16\u8f91\u4e2d\uff0c\u6682\u4e0d\u5237\u65b0\u69fd\u4f4d\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\uff09"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1739
    return-void

    .line 1741
    :cond_21
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->refreshSeq()V

    .line 1742
    const-string v0, "LEFT"

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTypeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1743
    const-string v2, "RIGHT"

    invoke-direct {p0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTypeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1745
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 1746
    iget-boolean v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowActive:Z

    const/4 v7, 0x0

    if-nez v6, :cond_3f

    iget-wide v8, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->rExitSuppressUntilMs:J

    cmp-long v4, v4, v8

    if-gez v4, :cond_6b

    .line 1747
    :cond_3f
    if-nez v1, :cond_43

    if-eqz v3, :cond_68

    .line 1748
    :cond_43
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u69fd\u4f4d\u6291\u5236\u4e2d\uff08"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowActive:Z

    if-eqz v3, :cond_55

    const-string v3, "\u7cfb\u7edf\u5f71\u50cf\u5728\u5c4f"

    goto :goto_57

    :cond_55
    const-string v3, "R\u6321\u6291\u5236\u7a97\u53e3"

    :goto_57
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\uff09\uff0c\u6682\u4e0d\u5f39\u7a97"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1750
    :cond_68
    nop

    .line 1751
    move-object v1, v7

    move-object v3, v1

    .line 1753
    :cond_6b
    nop

    .line 1754
    if-eqz v1, :cond_90

    if-eqz v3, :cond_90

    .line 1755
    iget-wide v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqLeft:J

    iget-wide v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqRight:J

    cmp-long v4, v4, v6

    if-gtz v4, :cond_7a

    const/4 v4, 0x1

    goto :goto_7b

    :cond_7a
    const/4 v4, 0x0

    .line 1756
    :goto_7b
    if-eqz v4, :cond_7f

    move-object v5, v0

    goto :goto_80

    :cond_7f
    move-object v5, v2

    .line 1757
    :goto_80
    if-eqz v4, :cond_84

    move-object v7, v1

    goto :goto_85

    :cond_84
    move-object v7, v3

    .line 1758
    :goto_85
    if-eqz v4, :cond_88

    move-object v0, v2

    .line 1759
    :cond_88
    if-eqz v4, :cond_8b

    move-object v1, v3

    .line 1760
    :cond_8b
    move-object v11, v0

    move-object v12, v1

    move-object v9, v5

    move-object v10, v7

    goto :goto_a4

    :cond_90
    if-eqz v1, :cond_98

    .line 1761
    nop

    .line 1762
    move-object v9, v0

    move-object v10, v1

    move-object v11, v7

    move-object v12, v11

    goto :goto_a4

    .line 1763
    :cond_98
    if-eqz v3, :cond_a0

    .line 1764
    nop

    .line 1765
    move-object v9, v2

    move-object v10, v3

    move-object v11, v7

    move-object v12, v11

    goto :goto_a4

    .line 1763
    :cond_a0
    move-object v9, v7

    move-object v10, v9

    move-object v11, v10

    move-object v12, v11

    .line 1767
    :goto_a4
    move-object v8, p0

    move-object v13, p1

    invoke-direct/range {v8 .. v13}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyAssignment(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1768
    return-void
.end method

.method private evtSeqOf(Ljava/lang/String;)J
    .registers 4

    .line 1660
    const-string v0, "RIGHT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqRight:J

    goto :goto_d

    :cond_b
    iget-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqLeft:J

    :goto_d
    return-wide v0
.end method

.method private evtTurnOf(Ljava/lang/String;)Z
    .registers 3

    .line 1652
    const-string v0, "RIGHT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTurnRight:Z

    goto :goto_d

    :cond_b
    iget-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTurnLeft:Z

    :goto_d
    return p1
.end method

.method private evtTypeOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1665
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTurnOf(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p1, "TURN"

    return-object p1

    .line 1666
    :cond_9
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtWarnOf(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_12

    const-string p1, "WARN"

    return-object p1

    .line 1667
    :cond_12
    const/4 p1, 0x0

    return-object p1
.end method

.method private evtWarnOf(Ljava/lang/String;)Z
    .registers 3

    .line 1656
    const-string v0, "RIGHT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtWarnRight:Z

    goto :goto_d

    :cond_b
    iget-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtWarnLeft:Z

    :goto_d
    return p1
.end method

.method private flushPendingSurfaceRelease()V
    .registers 3

    .line 5774
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingSurfaceRelease:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/Surface;

    .line 5776
    :try_start_12
    invoke-virtual {v1}, Landroid/view/Surface;->release()V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_15} :catch_16

    .line 5778
    goto :goto_17

    .line 5777
    :catch_16
    move-exception v1

    .line 5779
    :goto_17
    goto :goto_6

    .line 5780
    :cond_18
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingSurfaceRelease:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 5781
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingTexRelease:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/SurfaceTexture;

    .line 5783
    :try_start_2f
    invoke-virtual {v1}, Landroid/graphics/SurfaceTexture;->release()V
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_32} :catch_33

    .line 5785
    goto :goto_34

    .line 5784
    :catch_33
    move-exception v1

    .line 5786
    :goto_34
    goto :goto_23

    .line 5787
    :cond_35
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingTexRelease:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 5788
    return-void
.end method

.method private framePrefixOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1903
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->geoPrefixOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "RIGHT"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_18

    const-string p2, "r_"

    goto :goto_1a

    :cond_18
    const-string p2, "l_"

    :goto_1a
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private geoPrefixOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1899
    const-string v0, "P"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    const-string p1, "pa_"

    goto :goto_d

    :cond_b
    const-string p1, "pb_"

    :goto_d
    return-object p1
.end method

.method private getAvmBinding(Ljava/lang/String;)I
    .registers 2

    .line 4449
    const/16 p1, 0x8

    return p1
.end method

.method public static getProbeText()Ljava/lang/String;
    .registers 5

    .line 5357
    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->probeRecords:Ljava/util/List;

    monitor-enter v0

    .line 5358
    :try_start_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    .line 5359
    const-string v1, "\u6682\u65e0\u8bb0\u5f55\uff08\u63a2\u9488\u6bcf 60 \u79d2\u5199\u4e00\u6761\u5fc3\u8df3\uff1b\u4e3b\u7a97 5 \u79d2\u4e0d\u51fa\u65b0\u5e27\u65f6\u7acb\u5373\u5199\u51bb\u7ed3\u8bb0\u5f55\uff09"

    monitor-exit v0

    return-object v1

    .line 5361
    :cond_d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 5362
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_16
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 5363
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 5364
    goto :goto_16

    .line 5365
    :cond_2c
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 5366
    :catchall_36
    move-exception v1

    monitor-exit v0
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_36

    throw v1
.end method

.method private handleRelayLeakPressure()V
    .registers 10

    .line 5443
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    .line 5444
    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayMode:Z

    if-eqz v1, :cond_a6

    if-nez v0, :cond_a

    goto/16 :goto_a6

    .line 5445
    :cond_a
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->consumeFullRebuildRequest()Z

    move-result v1

    .line 5446
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->getLeakedOutputs()I

    move-result v2

    .line 5447
    if-nez v1, :cond_17

    if-gtz v2, :cond_17

    return-void

    .line 5448
    :cond_17
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 5449
    iget-wide v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastRelayFullRebuildMs:J

    sub-long v5, v3, v5

    const-wide/32 v7, 0xea60

    cmp-long v1, v5, v7

    const/4 v5, 0x1

    if-gez v1, :cond_2d

    .line 5450
    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayFullRebuildCount:I

    add-int/2addr v1, v5

    iput v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayFullRebuildCount:I

    goto :goto_2f

    .line 5452
    :cond_2d
    iput v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayFullRebuildCount:I

    .line 5454
    :goto_2f
    iput-wide v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastRelayFullRebuildMs:J

    .line 5455
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u4e2d\u8f6c\u8d44\u6e90\u538b\u529b\uff1a\u6cc4\u6f0f\u8f93\u51fa "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u8def\uff0c\u6574\u5b9e\u4f8b\u91cd\u5efa\uff0860s \u5185\u7b2c "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayFullRebuildCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u6b21\uff0c\u89e3\u5957\u6709\u6548="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 5456
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->isSurfaceReleaseEffective()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 5455
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 5457
    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayFullRebuildCount:I

    const/4 v2, 0x2

    if-le v1, v2, :cond_73

    .line 5458
    iput-boolean v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayDisabled:Z

    .line 5459
    const-string v1, "60s \u5185\u6574\u5b9e\u4f8b\u91cd\u5efa\u8d85\u8fc7 2 \u6b21\uff0c\u964d\u7ea7\u76f4\u8fde\uff08\u53cc\u7a97\u5c11\u4e00\u8def\uff0c\u4f46\u4e0d\u518d\u9ed1\u5c4f\uff09"

    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 5461
    :cond_73
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    .line 5463
    :try_start_76
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->release()V
    :try_end_79
    .catchall {:try_start_76 .. :try_end_79} :catchall_7a

    .line 5466
    goto :goto_91

    .line 5464
    :catchall_7a
    move-exception v0

    .line 5465
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u91ca\u653e\u65e7\u4e2d\u8f6c\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 5467
    :goto_91
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchFrames:J

    .line 5468
    iput-wide v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayWatchChangeMs:J

    .line 5469
    const-string v0, ""

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;

    .line 5470
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I

    add-int/2addr v0, v5

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I

    .line 5471
    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->requestSessionRebuild(J)V

    .line 5472
    return-void

    .line 5444
    :cond_a6
    :goto_a6
    return-void
.end method

.method private hasAnyPreviewTarget()Z
    .registers 3

    .line 4744
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPShown:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_10

    return v1

    .line 4745
    :cond_10
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSShown:Z

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightTextureView:Landroid/view/TextureView;

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_1f

    return v1

    .line 4746
    :cond_1f
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditP:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v0, :cond_2a

    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->isTargetReady()Z

    move-result v0

    if-eqz v0, :cond_2a

    return v1

    .line 4747
    :cond_2a
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditS:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v0, :cond_35

    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->isTargetReady()Z

    move-result v0

    if-eqz v0, :cond_35

    return v1

    .line 4748
    :cond_35
    const/4 v0, 0x0

    return v0
.end method

.method private hideAllSlots()V
    .registers 2

    .line 2038
    const-string v0, "P"

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideSlotWindow(Ljava/lang/String;)V

    .line 2039
    const-string v0, "S"

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideSlotWindow(Ljava/lang/String;)V

    .line 2040
    return-void
.end method

.method private hideBsdRightOverlay()V
    .registers 2

    .line 2315
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayShowing:Z

    .line 2316
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    if-nez v0, :cond_8

    return-void

    .line 2317
    :cond_8
    const-string v0, "S"

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideSlotWindow(Ljava/lang/String;)V

    .line 2318
    const-string v0, "\u6b21\u7ea7\u7a97\u5df2\u9690\u85cf\uff08\u7a97\u53e3\u5e38\u9a7b\uff0cSurface \u4fdd\u6d3b\uff09"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 2319
    return-void
.end method

.method private hideEdgeHandles(Landroid/view/View;)V
    .registers 6

    .line 2303
    if-nez p1, :cond_3

    return-void

    .line 2304
    :cond_3
    const/16 v0, 0x8

    new-array v1, v0, [I

    fill-array-data v1, :array_1c

    .line 2306
    const/4 v2, 0x0

    :goto_b
    if-ge v2, v0, :cond_1b

    aget v3, v1, v2

    .line 2307
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 2308
    if-eqz v3, :cond_18

    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 2306
    :cond_18
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 2310
    :cond_1b
    return-void

    :array_1c
    .array-data 4
        0x7f030031
        0x7f030032
        0x7f030034
        0x7f03002f
        0x7f030033
        0x7f030035
        0x7f03002e
        0x7f030030
    .end array-data
.end method

.method public static hideManual(Landroid/content/Context;)V
    .registers 3

    .line 515
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 516
    const-string v1, "com.xiaopeng.qa.camera.HIDE_MANUAL"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 517
    invoke-static {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 518
    return-void
.end method

.method private hideOverlayAndCamera()V
    .registers 2

    .line 2749
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideOverlayAndCamera(Z)V

    .line 2750
    return-void
.end method

.method private hideOverlayAndCamera(Z)V
    .registers 4

    .line 2766
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    if-eqz v0, :cond_13

    const-string v1, "MANUAL"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    .line 2767
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->saveEditConfigInternal()V

    .line 2770
    :cond_13
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastActiveDir:Ljava/lang/String;

    .line 2771
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->avmModeActive:Z

    .line 2774
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideAllSlots()V

    .line 2775
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->removeOverlay()V

    .line 2776
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->destroySecondaryWindow()V

    .line 2777
    if-eqz p1, :cond_2e

    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->canLingerCamera()Z

    move-result p1

    if-eqz p1, :cond_2e

    .line 2779
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->scheduleCameraLinger()V

    goto :goto_34

    .line 2781
    :cond_2e
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cancelCameraLinger()V

    .line 2782
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->releaseCamera()V

    .line 2786
    .line 2787
    :goto_34
    return-void
.end method

.method private hideRedOverlayOn(Landroid/view/View;)V
    .registers 5

    .line 2544
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->soundAlert:Lcom/xiaopeng/qa/camera/SoundAlert;

    if-eqz v0, :cond_4

    .line 2545
    :cond_4
    if-nez p1, :cond_7

    return-void

    .line 2546
    :cond_7
    const-string v0, "bsd_red_overlay"

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 2547
    if-eqz v0, :cond_28

    .line 2548
    const v1, 0x7f030036

    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    .line 2549
    instance-of v2, v1, Landroid/animation/Animator;

    if-eqz v2, :cond_1f

    .line 2550
    check-cast v1, Landroid/animation/Animator;

    invoke-virtual {v1}, Landroid/animation/Animator;->cancel()V

    .line 2552
    :cond_1f
    instance-of v1, p1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_28

    .line 2553
    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 2556
    :cond_28
    return-void
.end method

.method private hideSlotWindow(Ljava/lang/String;)V
    .registers 4

    .line 2051
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_1a

    .line 2052
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainHandler:Landroid/os/Handler;

    if-eqz v0, :cond_f

    goto :goto_11

    :cond_f
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeHandler:Landroid/os/Handler;

    .line 2053
    :goto_11
    new-instance v1, Lcom/xiaopeng/qa/camera/CameraOverlayService$11;

    invoke-direct {v1, p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$11;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2059
    return-void

    .line 2061
    :cond_1a
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotHost(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 2062
    if-eqz v0, :cond_23

    .line 2063
    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideRedOverlayOn(Landroid/view/View;)V

    .line 2065
    :cond_23
    const-string v0, "P"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2f

    .line 2066
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->removeOverlay()V

    goto :goto_33

    .line 2068
    :cond_2f
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->destroySecondaryWindow(Z)V

    .line 2070
    :goto_33
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->refreshRelayOutputs()V

    .line 2071
    return-void
.end method

.method private isDualPreviewActive()Z
    .registers 3

    .line 4385
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightTextureView:Landroid/view/TextureView;

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    return v1

    .line 4386
    :cond_6
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayShowing:Z

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    if-eqz v0, :cond_f

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :cond_10
    :goto_10
    return v1
.end method

.method public static isLinkActive()Z
    .registers 1

    .line 679
    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->linkActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public static isManualVisible()Z
    .registers 1

    .line 683
    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->manualVisible:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method private isOutputAttachable(Landroid/view/View;Landroid/view/View;)Z
    .registers 4

    .line 4930
    const/4 p1, 0x0

    if-eqz p2, :cond_20

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_20

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v0

    if-gtz v0, :cond_10

    goto :goto_20

    .line 4931
    :cond_10
    invoke-virtual {p2}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-virtual {p2}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p2

    if-nez p2, :cond_1d

    goto :goto_1f

    .line 4932
    :cond_1d
    const/4 p1, 0x1

    return p1

    .line 4931
    :cond_1f
    :goto_1f
    return p1

    .line 4930
    :cond_20
    :goto_20
    return p1
.end method

.method private isOutputDrawable(Landroid/view/View;Landroid/view/View;)Z
    .registers 3

    .line 4921
    invoke-direct {p0, p1, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->isOutputAttachable(Landroid/view/View;Landroid/view/View;)Z

    move-result p2

    if-eqz p2, :cond_e

    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->isOutputVisible(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_e

    const/4 p1, 0x1

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    :goto_f
    return p1
.end method

.method private isOutputVisible(Landroid/view/View;)Z
    .registers 3

    .line 4942
    if-eqz p1, :cond_10

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result p1

    const v0, 0x3c23d70a    # 0.01f

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_e

    goto :goto_10

    :cond_e
    const/4 p1, 0x0

    goto :goto_11

    :cond_10
    :goto_10
    const/4 p1, 0x1

    :goto_11
    return p1
.end method

.method private loadConfigPrefs()V
    .registers 11

    .line 1172
    const-string v0, "cameraassist"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v3, 0x1

    .line 1180
    const-string v2, "bsd_warning_enabled"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdWarningEnabled:Z

    .line 1181
    const-string v2, "bsd_show_always"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdShowAlways:Z

    .line 1182
    const-string v2, "bsd_auto_overlay"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoOverlay:Z

    .line 1183
    const-string v2, "dow_auto_overlay"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->dowAutoOverlay:Z

    .line 1184
    const-string v2, "bsd_red_overlay"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRedOverlay:Z

    .line 1186
    const-string v2, "sound_alert_enabled"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->soundAlertEnabled:Z

    .line 1188
    const-string v2, "hazard_dual_enabled"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hazardDualEnabled:Z

    .line 1189
    const-string v2, "r_exit_suppress_ms"

    const-wide/16 v4, 0x7d0

    invoke-interface {v0, v2, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    iput-wide v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->rExitSuppressMs:J

    .line 1190
    const-wide/16 v8, 0x0

    cmp-long v2, v6, v8

    if-gez v2, :cond_52

    iput-wide v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->rExitSuppressMs:J

    .line 1192
    :cond_52
    return-void
.end method

.method private makeDraggable(Landroid/view/View;)V
    .registers 3

    .line 3238
    if-nez p1, :cond_3

    return-void

    .line 3239
    :cond_3
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 3409
    return-void
.end method

.method private migrateLegacyOverlayScale(II)V
    .registers 13

    .line 3118
    const-string v0, "cameraassist"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 3119
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 3120
    const-string v3, "left_"

    const-string v4, "right_"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    :goto_13
    const/4 v4, 0x2

    if-ge v1, v4, :cond_119

    aget-object v4, v3, v1

    .line 3121
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "overlay_scale"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a9

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "overlay_w"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_a9

    .line 3122
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const v8, 0x3ecccccd    # 0.4f

    invoke-interface {v0, v5, v8}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v5

    .line 3123
    const v8, 0x3e4ccccd    # 0.2f

    cmpg-float v9, v5, v8

    if-gez v9, :cond_6a

    move v5, v8

    .line 3124
    :cond_6a
    const/high16 v8, 0x3f800000    # 1.0f

    cmpl-float v9, v5, v8

    if-lez v9, :cond_71

    move v5, v8

    .line 3125
    :cond_71
    int-to-float v8, p1

    mul-float/2addr v8, v5

    float-to-int v5, v8

    .line 3126
    int-to-float v8, v5

    const/high16 v9, 0x41100000    # 9.0f

    mul-float/2addr v8, v9

    const/high16 v9, 0x41800000    # 16.0f

    div-float/2addr v8, v9

    float-to-int v8, v8

    .line 3127
    if-le v8, p2, :cond_7f

    move v8, p2

    .line 3128
    :cond_7f
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2, v7, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3129
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "overlay_h"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3131
    :cond_a9
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 3132
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "crop_l"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 3133
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "crop_t"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 3134
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "crop_r"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 3135
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "crop_b"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 3120
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_13

    .line 3137
    :cond_119
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3138
    return-void
.end method

.method private migrateV158()V
    .registers 10

    .line 6931
    const-string v0, "cameraassist"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 6932
    const-string v8, "migrate_v158"

    invoke-interface {v0, v8, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_10

    return-void

    .line 6933
    :cond_10
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 6935
    const-string v2, "left_"

    const-string v3, "pa_"

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->copyGeoKeys(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    .line 6936
    const-string v2, "overlay_"

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->copyGeoKeys(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    .line 6938
    const-string v2, "bsd_right_"

    const-string v3, "pb_"

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->copyGeoKeys(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    .line 6939
    const-string v5, "left_"

    const-string v6, "pa_l_"

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, v0

    move-object v4, v1

    invoke-direct/range {v2 .. v7}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->copyFrameKeys(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 6940
    const-string v5, "right_"

    const-string v6, "pa_r_"

    invoke-direct/range {v2 .. v7}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->copyFrameKeys(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 6941
    const-string v5, "bsd_left_"

    const-string v6, "pb_l_"

    const-string v7, "left_"

    invoke-direct/range {v2 .. v7}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->copyFrameKeys(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 6942
    const-string v5, "bsd_right_"

    const-string v6, "pb_r_"

    const-string v7, "right_"

    invoke-direct/range {v2 .. v7}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->copyFrameKeys(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 6943
    const/4 v0, 0x1

    invoke-interface {v1, v8, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 6944
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6945
    const-string v0, "v1.58 \u914d\u7f6e\u8fc1\u79fb\u5b8c\u6210\uff1a\u4f18\u5148\u7a97/\u6b21\u7ea7\u7a97\u51e0\u4f55\u4e0e\u56db\u5957\u753b\u9762\u914d\u7f6e\u5df2\u6620\u5c04"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 6946
    return-void
.end method

.method private static normSide(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 1648
    const-string v0, "RIGHT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    goto :goto_b

    :cond_9
    const-string v0, "LEFT"

    :goto_b
    return-object v0
.end method

.method private onBsdEdge(Ljava/lang/String;Z)V
    .registers 7

    .line 1456
    const/4 v0, 0x0

    const/4 v1, 0x1

    const-string v2, "RIGHT"

    if-nez p2, :cond_4f

    .line 1458
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoActiveDir:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3c

    .line 1459
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoActiveDir:Ljava/lang/String;

    .line 1460
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastActiveDir:Ljava/lang/String;

    if-eqz p2, :cond_1d

    const-string v0, "MANUAL"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1d

    .line 1462
    return-void

    .line 1465
    :cond_1d
    invoke-direct {p0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideOverlayAndCamera(Z)V

    .line 1466
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "BSD \u81ea\u52a8\u5f39\u7a97\uff1aBSD \u9884\u8b66\u7184\u706d\uff0c\u5df2\u5173\u95ed "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " \u6444\u50cf\u5934\u6d6e\u7a97\uff08\u76f8\u673a\u5ef6\u8fdf\u91ca\u653e\uff09"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1468
    :cond_3c
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4e

    iget-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayShowing:Z

    if-eqz p1, :cond_4e

    .line 1469
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideBsdRightOverlay()V

    .line 1470
    const-string p1, "BSD \u81ea\u52a8\u5f39\u7a97\uff1a\u53f3\u4fa7\u9884\u8b66\u7184\u706d\uff0c\u5df2\u5173\u95ed BSD \u53f3\u6d6e\u7a97"

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1472
    :cond_4e
    return-void

    .line 1475
    :cond_4f
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->shouldSuppressBsdAuto()Z

    move-result p2

    if-eqz p2, :cond_56

    .line 1476
    return-void

    .line 1478
    :cond_56
    const-string p2, "LEFT"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v3, 0x0

    if-eqz p1, :cond_8b

    .line 1482
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoActiveDir:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_79

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-eqz p1, :cond_79

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz p1, :cond_79

    .line 1484
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->showBsdRightOverlay()V

    .line 1485
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoActiveDir:Ljava/lang/String;

    .line 1486
    const-string p1, "BSD \u81ea\u52a8\u5f39\u7a97\uff1a\u5de6\u9884\u8b66\u5230\u6765\uff0c\u53f3\u4fa7\u5148\u8f6c\u4e3a BSD \u53f3\u72ec\u7acb\u7a97\u663e\u793a\uff0c\u518d\u5207\u5de6\u4e3b\u6d6e\u7a97\uff08\u53cc\u5f00\uff09"

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1489
    :cond_79
    iput-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoActiveDir:Ljava/lang/String;

    .line 1490
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoCalling:Z

    .line 1491
    invoke-direct {p0, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->showOverlayForDirection(Ljava/lang/String;)V

    .line 1492
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoCalling:Z

    .line 1494
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-direct {p0, p1, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->showRedOverlayOn(Landroid/view/View;Ljava/lang/String;)V

    .line 1496
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyBsdLeftConfigIfPresent()V

    goto :goto_a9

    .line 1500
    :cond_8b
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;

    if-eqz p1, :cond_9b

    invoke-virtual {p1}, Lcom/xiaopeng/qa/camera/SignalGate;->snapshot()Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    move-result-object p1

    iget-boolean p1, p1, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdLeft:Z

    if-eqz p1, :cond_9b

    .line 1501
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->showBsdRightOverlay()V

    goto :goto_a9

    .line 1503
    :cond_9b
    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoActiveDir:Ljava/lang/String;

    .line 1504
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoCalling:Z

    .line 1505
    invoke-direct {p0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->showOverlayForDirection(Ljava/lang/String;)V

    .line 1506
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoCalling:Z

    .line 1508
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-direct {p0, p1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->showRedOverlayOn(Landroid/view/View;Ljava/lang/String;)V

    .line 1511
    :goto_a9
    return-void
.end method

.method private onBsdEdgeForTurn(Ljava/lang/String;Z)V
    .registers 7

    .line 2562
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-eqz v0, :cond_7d

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    if-nez v0, :cond_a

    goto/16 :goto_7d

    .line 2563
    :cond_a
    const-string v1, "MANUAL"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    return-void

    .line 2564
    :cond_13
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoActiveDir:Ljava/lang/String;

    if-eqz v0, :cond_18

    return-void

    .line 2565
    :cond_18
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    return-void

    .line 2566
    :cond_21
    const-string v0, "\u5de6"

    const-string v1, "\u53f3"

    const-string v2, "LEFT"

    if-eqz p2, :cond_53

    .line 2567
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-direct {p0, p2, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->showRedOverlayOn(Landroid/view/View;Ljava/lang/String;)V

    .line 2568
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "BSD \u53d8\u9053\u63d0\u9192: \u6253"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_40

    goto :goto_41

    :cond_40
    move-object v0, v1

    :goto_41
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u8f6c\u5411\u706f\u671f\u95f4\u5bf9\u5e94\u4fa7 BSD \u6709\u8f66\uff0c\u6d6e\u7a97\u53e0\u52a0\u7ea2\u8272\u6e10\u53d8\u5149\u5e26"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    goto :goto_7c

    .line 2571
    :cond_53
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-direct {p0, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideRedOverlayOn(Landroid/view/View;)V

    .line 2572
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "BSD \u53d8\u9053\u63d0\u9192: "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6a

    goto :goto_6b

    :cond_6a
    move-object v0, v1

    :goto_6b
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u4fa7 BSD \u4fe1\u53f7\u6d88\u5931\uff0c\u79fb\u9664\u6253\u706f\u6d6e\u7a97\u7ea2\u8272\u5149\u5e26"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 2575
    :goto_7c
    return-void

    .line 2562
    :cond_7d
    :goto_7d
    return-void
.end method

.method private openCamera()V
    .registers 11

    .line 4291
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    const-string v1, "CameraAssist"

    if-eqz v0, :cond_c

    .line 4292
    const-string v0, "openCamera: \u76f8\u673a\u5df2\u6253\u5f00\uff0c\u8df3\u8fc7\u91cd\u590d\u6253\u5f00"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4293
    return-void

    .line 4296
    :cond_c
    iget-wide v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastCameraClosedMs:J

    .line 4297
    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-lez v0, :cond_63

    .line 4298
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, v2

    .line 4299
    cmp-long v0, v8, v4

    if-ltz v0, :cond_63

    if-gez v0, :cond_63

    .line 4300
    sub-long/2addr v4, v8

    .line 4301
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraReopenPending:Z

    if-nez v0, :cond_62

    .line 4302
    iput-boolean v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraReopenPending:Z

    .line 4303
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;

    if-eqz v0, :cond_2d

    goto :goto_2f

    :cond_2d
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeHandler:Landroid/os/Handler;

    .line 4304
    :goto_2f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "openCamera: \u8ddd\u4e0a\u6b21\u76f8\u673a\u91ca\u653e\u4ec5 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "ms\uff0c\u5ef6\u540e "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "ms \u518d\u6253\u5f00"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4305
    if-eqz v0, :cond_60

    .line 4306
    new-instance v1, Lcom/xiaopeng/qa/camera/CameraOverlayService$24;

    invoke-direct {v1, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$24;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_62

    .line 4316
    :cond_60
    iput-boolean v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraReopenPending:Z

    .line 4319
    :cond_62
    :goto_62
    return-void

    .line 4322
    :cond_63
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 4323
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraOpening:Z

    if-eqz v0, :cond_7b

    iget-wide v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraOpeningAtMs:J

    sub-long v4, v2, v4

    const-wide/16 v8, 0xbb8

    cmp-long v0, v4, v8

    if-gez v0, :cond_7b

    .line 4324
    const-string v0, "openCamera: \u6b63\u5728\u6253\u5f00\u4e2d\uff0c\u5ffd\u7565\u91cd\u590d\u8bf7\u6c42"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4325
    return-void

    .line 4327
    :cond_7b
    iput-boolean v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraOpening:Z

    .line 4328
    iput-wide v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraOpeningAtMs:J

    .line 4331
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayLastStallMs:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x4e20

    cmp-long v0, v2, v4

    if-lez v0, :cond_90

    .line 4332
    iput-boolean v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayDisabled:Z

    .line 4333
    iput v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayStallCount:I

    .line 4335
    :cond_90
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayDisabled:Z

    xor-int/2addr v0, v6

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayMode:Z

    .line 4336
    const-string v0, "android.permission.CAMERA"

    invoke-virtual {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_a5

    .line 4338
    iput-boolean v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraOpening:Z

    .line 4339
    const-string v0, "no CAMERA permission"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4340
    return-void

    .line 4343
    :cond_a5
    :try_start_a5
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v0

    .line 4344
    array-length v2, v0

    if-nez v2, :cond_b4

    .line 4345
    const-string v0, "no camera device"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4346
    return-void

    .line 4348
    :cond_b4
    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pickCameraId([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraId:Ljava/lang/String;

    .line 4349
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openedDirection:Ljava/lang/String;

    .line 4350
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openedCameraId:Ljava/lang/String;

    .line 4351
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraManager:Landroid/hardware/camera2/CameraManager;

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->deviceCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;

    invoke-virtual {v2, v0, v3, v4}, Landroid/hardware/camera2/CameraManager;->openCamera(Ljava/lang/String;Landroid/hardware/camera2/CameraDevice$StateCallback;Landroid/os/Handler;)V
    :try_end_c9
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_a5 .. :try_end_c9} :catch_ca
    .catch Ljava/lang/SecurityException; {:try_start_a5 .. :try_end_c9} :catch_ca

    .line 4361
    goto :goto_dc

    .line 4352
    :catch_ca
    move-exception v0

    .line 4353
    iput-boolean v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraOpening:Z

    .line 4354
    const-string v2, "openCamera failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 4356
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->scheduleOpenRetry()Z

    move-result v0

    if-eqz v0, :cond_d9

    .line 4357
    return-void

    .line 4360
    :cond_d9
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->tryCamera1Fallback()V

    .line 4362
    :goto_dc
    return-void
.end method

.method private openSlotEditFromUi(Ljava/lang/String;)V
    .registers 4

    .line 6726
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditActive:Z

    if-eqz v0, :cond_8

    .line 6727
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeSlotEditInternal()V

    .line 6728
    return-void

    .line 6730
    :cond_8
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->normSide(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openSlotEditor(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 6731
    return-void
.end method

.method private openSlotEditor(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 15

    invoke-static {p0}, Lcom/p7/addons/BranchFisheyeHook;->blockSlotEditor(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 6740
    :cond_7
    invoke-static {p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->normSide(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 6741
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditActive:Z

    if-eqz v0, :cond_10

    .line 6742
    return-void

    .line 6744
    :cond_10
    const/4 v6, 0x1

    iput-boolean v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditActive:Z

    .line 6745
    iput-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditSide:Ljava/lang/String;

    .line 6746
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditSlot:Ljava/lang/String;

    .line 6747
    const-string v0, "P"

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideSlotWindow(Ljava/lang/String;)V

    .line 6748
    const-string v7, "S"

    invoke-direct {p0, v7}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideSlotWindow(Ljava/lang/String;)V

    .line 6749
    const-string v1, "LEFT"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    const-string v1, "\u5de6\u72b6\u6001"

    goto :goto_2e

    :cond_2c
    const-string v1, "\u53f3\u72b6\u6001"

    :goto_2e
    move-object v8, v1

    .line 6750
    const/4 v9, 0x0

    if-nez p3, :cond_38

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_79

    .line 6751
    :cond_38
    new-instance v10, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-direct {p0, v0, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->framePrefixOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->geoPrefixOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u4f18\u5148\u7a97 \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v0, v10

    move-object v1, p0

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v10, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditP:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    .line 6752
    invoke-virtual {v10}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->addToWindow()V

    .line 6753
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditP:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->closeView:Landroid/view/View;

    if-eqz v0, :cond_79

    .line 6754
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditP:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->closeView:Landroid/view/View;

    invoke-virtual {v0, v9}, Landroid/view/View;->setVisibility(I)V

    .line 6755
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditP:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->closeView:Landroid/view/View;

    new-instance v1, Lcom/xiaopeng/qa/camera/CameraOverlayService$39;

    invoke-direct {v1, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$39;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6763
    :cond_79
    if-nez p3, :cond_81

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c2

    .line 6764
    :cond_81
    new-instance p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-direct {p0, v7, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->framePrefixOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v7}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->geoPrefixOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u6b21\u7ea7\u7a97 \u00b7 "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v0, p1

    move-object v1, p0

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditS:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    .line 6765
    invoke-virtual {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->addToWindow()V

    .line 6766
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditS:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->closeView:Landroid/view/View;

    if-eqz p1, :cond_c2

    .line 6767
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditS:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->closeView:Landroid/view/View;

    invoke-virtual {p1, v9}, Landroid/view/View;->setVisibility(I)V

    .line 6768
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditS:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->closeView:Landroid/view/View;

    new-instance p3, Lcom/xiaopeng/qa/camera/CameraOverlayService$40;

    invoke-direct {p3, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$40;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    invoke-virtual {p1, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6778
    :cond_c2
    invoke-direct {p0, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getAvmBinding(Ljava/lang/String;)I

    move-result p1

    .line 6779
    const/4 p3, -0x1

    if-eq p1, p3, :cond_ec

    .line 6780
    iput-boolean v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->avmModeActive:Z

    .line 6781
    iput v9, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->avmRefreshCount:I

    .line 6782
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sendAvmMode(I)V

    .line 6783
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u7f16\u8f91\u9884\u89c8 AVM \u89c6\u89d2\u4e0b\u53d1\uff1adisplay-mode="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\uff08\u56db\u8def\u9c7c\u773c\uff09"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 6785
    :cond_ec
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz p1, :cond_f4

    .line 6786
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->createPreviewSession()V

    goto :goto_ff

    .line 6788
    :cond_f4
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->savedDirectionBeforeEdit:Ljava/lang/String;

    .line 6789
    iput-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    .line 6790
    iput-boolean v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditPreviewActive:Z

    .line 6791
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openCamera()V

    .line 6793
    :goto_ff
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u6d6e\u7a97\u7f16\u8f91\u5df2\u8fdb\u5165\uff08"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\uff09\uff1a\u62d6\u52a8\u6539\u4f4d\u7f6e\uff0c\u62d6\u8fb9\u6539\u5927\u5c0f\uff0c\u53cc\u6307\u7f29\u653e\u753b\u9762\uff0c\u70b9 \u2715 \u4fdd\u5b58\u9000\u51fa"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 6794
    return-void
.end method

.method private pickCameraId([Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    .line 4416
    const-string v0, "cameraassist"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 4419
    iget-boolean v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditActive:Z

    const/4 v3, 0x0

    const-string v4, "LEFT"

    if-eqz v2, :cond_31

    .line 4420
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    const-string v2, "bsd_left_camera_id"

    goto :goto_1b

    :cond_19
    const-string v2, "bsd_right_camera_id"

    .line 4421
    :goto_1b
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 4422
    if-eqz v2, :cond_31

    .line 4423
    array-length v5, p1

    move v6, v1

    :goto_23
    if-ge v6, v5, :cond_31

    aget-object v7, p1, v6

    .line 4424
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2e

    return-object v7

    .line 4423
    :cond_2e
    add-int/lit8 v6, v6, 0x1

    goto :goto_23

    .line 4428
    :cond_31
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3c

    const-string v2, "left_camera_id"

    goto :goto_3e

    :cond_3c
    const-string v2, "right_camera_id"

    .line 4429
    :goto_3e
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4430
    if-eqz v0, :cond_54

    .line 4431
    array-length v2, p1

    move v3, v1

    :goto_46
    if-ge v3, v2, :cond_54

    aget-object v4, p1, v3

    .line 4432
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_51

    return-object v4

    .line 4431
    :cond_51
    add-int/lit8 v3, v3, 0x1

    goto :goto_46

    .line 4438
    :cond_54
    array-length v0, p1

    move v2, v1

    :goto_56
    if-ge v2, v0, :cond_66

    aget-object v3, p1, v2

    .line 4439
    const-string v4, "2"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_63

    return-object v3

    .line 4438
    :cond_63
    add-int/lit8 v2, v2, 0x1

    goto :goto_56

    .line 4441
    :cond_66
    aget-object p1, p1, v1

    return-object p1
.end method

.method private postTurnEvent(Ljava/lang/String;Z)V
    .registers 9

    .line 1672
    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->manualVisible:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_17

    .line 1673
    const-string v1, "\u624b\u52a8\u6d6e\u7a97\u5728\u5c4f\uff0c\u6253\u706f\u63a5\u7ba1\uff1a\u5148\u6536\u8d77\u624b\u52a8\u6d6e\u7a97"

    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1674
    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1675
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    .line 1676
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->removeOverlay()V

    .line 1678
    :cond_17
    const-string v0, "LEFT"

    const/4 v1, 0x1

    if-eqz p2, :cond_24

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    move v3, v1

    goto :goto_25

    :cond_24
    move v3, v2

    .line 1679
    :goto_25
    if-eqz p2, :cond_31

    const-string v4, "RIGHT"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_31

    move v4, v1

    goto :goto_32

    :cond_31
    move v4, v2

    .line 1680
    :goto_32
    iget-boolean v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTurnLeft:Z

    if-ne v3, v5, :cond_3a

    iget-boolean v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTurnRight:Z

    if-eq v4, v5, :cond_3b

    :cond_3a
    move v2, v1

    .line 1681
    :cond_3b
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTurnLeft:Z

    .line 1682
    iput-boolean v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTurnRight:Z

    .line 1683
    if-eqz v2, :cond_61

    .line 1684
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6253\u706f\u7535\u5e73\u66f4\u65b0 L="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " R="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1686
    :cond_61
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6253\u706f "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz p2, :cond_7a

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_77

    const-string p1, "\u5de6\u4eae"

    goto :goto_7c

    :cond_77
    const-string p1, "\u53f3\u4eae"

    goto :goto_7c

    :cond_7a
    const-string p1, "\u5168\u706d"

    :goto_7c
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evaluateSlots(Ljava/lang/String;)V

    .line 1687
    return-void
.end method

.method private postTurnEventBilateral()V
    .registers 4

    .line 1693
    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->manualVisible:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_17

    .line 1694
    const-string v1, "\u624b\u52a8\u6d6e\u7a97\u5728\u5c4f\uff0c\u53cc\u95ea\u63a5\u7ba1\uff1a\u5148\u6536\u8d77\u624b\u52a8\u6d6e\u7a97"

    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1695
    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1696
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    .line 1697
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->removeOverlay()V

    .line 1699
    :cond_17
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTurnLeft:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_20

    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTurnRight:Z

    if-nez v0, :cond_21

    :cond_20
    move v2, v1

    .line 1700
    :cond_21
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTurnLeft:Z

    .line 1701
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTurnRight:Z

    .line 1702
    if-eqz v2, :cond_2c

    .line 1703
    const-string v0, "\u6253\u706f\u7535\u5e73\u66f4\u65b0\uff08\u53cc\u95ea\uff09L=true R=true"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1705
    :cond_2c
    const-string v0, "\u6253\u706f \u53cc\u95ea"

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evaluateSlots(Ljava/lang/String;)V

    .line 1706
    return-void
.end method

.method private postWarnEvent(ZZ)V
    .registers 6

    .line 1710
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtWarnLeft:Z

    if-ne p1, v0, :cond_b

    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtWarnRight:Z

    if-eq p2, v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 v0, 0x1

    .line 1711
    :goto_c
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtWarnLeft:Z

    .line 1712
    iput-boolean p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtWarnRight:Z

    .line 1713
    const-string v1, " R="

    if-eqz v0, :cond_32

    .line 1714
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BSD \u9884\u8b66\u7535\u5e73\u66f4\u65b0 L="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1716
    :cond_32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u9884\u8b66 L="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evaluateSlots(Ljava/lang/String;)V

    .line 1717
    return-void
.end method

.method private readCamScale()F
    .registers 7

    .line 3080
    const-string v0, "MANUAL"

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_d

    return v1

    .line 3081
    :cond_d
    const-string v0, "cameraassist"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 3084
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->curFramePrefix()Ljava/lang/String;

    move-result-object v2

    .line 3085
    const-string v3, "LEFT"

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_25

    const-string v3, "left_"

    goto :goto_27

    :cond_25
    const-string v3, "right_"

    .line 3086
    :goto_27
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "cam_scale"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_56

    .line 3087
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    goto :goto_6b

    .line 3088
    :cond_56
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    .line 3089
    :goto_6b
    const v1, 0x3e4ccccd    # 0.2f

    cmpg-float v2, v0, v1

    if-gez v2, :cond_73

    move v0, v1

    .line 3090
    :cond_73
    const/high16 v1, 0x40800000    # 4.0f

    cmpl-float v2, v0, v1

    if-lez v2, :cond_7a

    move v0, v1

    .line 3091
    :cond_7a
    return v0
.end method

.method private readOverlayH(I)I
    .registers 6

    .line 3065
    const-string v0, "cameraassist"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 3066
    const-string v1, "LEFT"

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const-string v1, "left_"

    goto :goto_16

    :cond_14
    const-string v1, "right_"

    .line 3067
    :goto_16
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 3068
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 3069
    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v2, v2

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    .line 3070
    int-to-float v2, v2

    const/high16 v3, 0x41100000    # 9.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x41800000    # 16.0f

    div-float/2addr v2, v3

    float-to-int v2, v2

    .line 3071
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "overlay_h"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 3072
    int-to-float v1, p1

    const v2, 0x3e19999a    # 0.15f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 3073
    if-ge v0, v1, :cond_54

    move v0, v1

    .line 3074
    :cond_54
    if-le v0, p1, :cond_57

    goto :goto_58

    :cond_57
    move p1, v0

    .line 3075
    :goto_58
    return p1
.end method

.method private readOverlayScale()F
    .registers 4

    .line 3044
    const-string v0, "cameraassist"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 3045
    const-string v1, "overlay_scale"

    const v2, 0x3ecccccd    # 0.4f

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    .line 3046
    const v1, 0x3e4ccccd    # 0.2f

    cmpg-float v2, v0, v1

    if-gez v2, :cond_18

    move v0, v1

    .line 3047
    :cond_18
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v2, v0, v1

    if-lez v2, :cond_1f

    move v0, v1

    .line 3048
    :cond_1f
    return v0
.end method

.method private readOverlayW(I)I
    .registers 7

    .line 3053
    const-string v0, "cameraassist"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 3054
    const-string v1, "LEFT"

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const-string v1, "left_"

    goto :goto_16

    :cond_14
    const-string v1, "right_"

    .line 3055
    :goto_16
    int-to-float v2, p1

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v2

    float-to-int v3, v3

    .line 3056
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "overlay_w"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 3057
    const v1, 0x3e19999a    # 0.15f

    mul-float/2addr v2, v1

    float-to-int v1, v2

    .line 3058
    if-ge v0, v1, :cond_3b

    move v0, v1

    .line 3059
    :cond_3b
    if-le v0, p1, :cond_3e

    goto :goto_3f

    :cond_3e
    move p1, v0

    .line 3060
    :goto_3f
    return p1
.end method

.method private readPanX()F
    .registers 7

    .line 3097
    const-string v0, "MANUAL"

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    return v1

    .line 3098
    :cond_c
    const-string v0, "cameraassist"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 3099
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->curFramePrefix()Ljava/lang/String;

    move-result-object v2

    .line 3100
    const-string v3, "LEFT"

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    const-string v3, "left_"

    goto :goto_26

    :cond_24
    const-string v3, "right_"

    .line 3101
    :goto_26
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "pan_x"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_55

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    goto :goto_6a

    .line 3102
    :cond_55
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    .line 3101
    :goto_6a
    return v0
.end method

.method private readPanY()F
    .registers 7

    .line 3107
    const-string v0, "MANUAL"

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    return v1

    .line 3108
    :cond_c
    const-string v0, "cameraassist"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 3109
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->curFramePrefix()Ljava/lang/String;

    move-result-object v2

    .line 3110
    const-string v3, "LEFT"

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    const-string v3, "left_"

    goto :goto_26

    :cond_24
    const-string v3, "right_"

    .line 3111
    :goto_26
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "pan_y"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_55

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    goto :goto_6a

    .line 3112
    :cond_55
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    .line 3111
    :goto_6a
    return v0
.end method

.method private readRawAdbKey()[B
    .registers 7

    .line 951
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060001

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v1

    .line 952
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 953
    const/16 v3, 0x1000

    new-array v3, v3, [B

    .line 955
    :goto_15
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_20

    .line 956
    invoke-virtual {v2, v3, v0, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_15

    .line 958
    :cond_20
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 959
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_27} :catch_28

    return-object v0

    .line 960
    :catch_28
    move-exception v1

    .line 961
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8bfb\u53d6\u5185\u7f6e\u5bc6\u94a5\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 962
    new-array v0, v0, [B

    return-object v0
.end method

.method private readSlotGeo(Ljava/lang/String;Landroid/util/DisplayMetrics;)[I
    .registers 13

    .line 1914
    const-string v0, "cameraassist"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1915
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->geoPrefixOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1916
    iget v3, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v3, v3

    const v4, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    .line 1917
    int-to-float v4, v3

    const/high16 v5, 0x41100000    # 9.0f

    mul-float/2addr v4, v5

    const/high16 v5, 0x41800000    # 16.0f

    div-float/2addr v4, v5

    float-to-int v4, v4

    .line 1918
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "overlay_w"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 1919
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "overlay_h"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 1920
    iget v6, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v6, v6

    const v7, 0x3e19999a    # 0.15f

    mul-float/2addr v6, v7

    float-to-int v6, v6

    .line 1921
    iget v8, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v8, v8

    mul-float/2addr v8, v7

    float-to-int v7, v8

    .line 1922
    if-ge v5, v6, :cond_59

    move v5, v6

    .line 1923
    :cond_59
    iget v6, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    if-le v5, v6, :cond_5f

    iget v5, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1924
    :cond_5f
    if-ge v4, v7, :cond_62

    move v4, v7

    .line 1925
    :cond_62
    iget v6, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v4, v6, :cond_68

    iget v4, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 1927
    :cond_68
    const-string v6, "P"

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_80

    .line 1929
    const/16 p1, 0x18

    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->dp(I)I

    move-result p1

    iget v3, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr v3, v5

    div-int/lit8 v3, v3, 0x2

    invoke-static {p1, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    goto :goto_9a

    .line 1931
    :cond_80
    add-int/lit8 v3, v3, 0x78

    const/16 p1, 0x8

    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->dp(I)I

    move-result p1

    add-int/2addr p1, v3

    .line 1932
    add-int v3, p1, v5

    iget v6, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    if-le v3, v6, :cond_9a

    .line 1933
    iget p1, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr p1, v5

    add-int/lit8 p1, p1, -0x78

    const/16 v3, 0x10

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1936
    :cond_9a
    :goto_9a
    iget v3, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    sub-int/2addr v3, v4

    add-int/lit8 v3, v3, -0x78

    .line 1939
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "overlay_pos_recorded"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    .line 1946
    if-eqz v6, :cond_e7

    .line 1947
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "overlay_pos_x"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6, p1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 1948
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, "overlay_pos_y"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_147

    .line 1949
    :cond_e7
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "last_pos_x"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_144

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "last_pos_y"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_144

    .line 1950
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6, p1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 1951
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_147

    .line 1953
    :cond_144
    nop

    .line 1954
    move v6, p1

    move v0, v3

    .line 1961
    :goto_147
    iget v2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr v2, v5

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 1962
    iget v7, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    sub-int/2addr v7, v4

    invoke-static {v1, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 1963
    const/4 v8, 0x4

    invoke-direct {p0, v8}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->dp(I)I

    .line 1968
    const/16 v8, -0x7530

    if-le v6, v8, :cond_163

    iget v9, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    if-le v6, v9, :cond_162

    goto :goto_163

    :cond_162
    move p1, v6

    .line 1969
    :cond_163
    :goto_163
    if-le v0, v8, :cond_16b

    iget p2, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v0, p2, :cond_16a

    goto :goto_16b

    :cond_16a
    move v3, v0

    .line 1970
    :cond_16b
    :goto_16b
    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 1971
    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p2, v7}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 1972
    filled-new-array {v5, v4, p1, p2}, [I

    move-result-object p1

    return-object p1
.end method

.method public static recordCurrentPosition(Landroid/content/Context;)V
    .registers 3

    .line 522
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 523
    const-string v1, "com.xiaopeng.qa.camera.RECORD_POS"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 524
    invoke-static {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 525
    return-void
.end method

.method private recordPositionInternal()V
    .registers 10

    .line 3143
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 3144
    const-string v0, "\u8bf7\u5148\u6253\u5f00\u6d6e\u7a97\u5e76\u62d6\u52a8\u5230\u4f4d"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3145
    const-string v0, "\u8bb0\u5f55\u4f4d\u7f6e\u5931\u8d25\uff1a\u6d6e\u7a97\u672a\u663e\u793a"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 3146
    return-void

    .line 3148
    :cond_14
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    .line 3149
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    const/16 v3, -0x7530

    if-le v2, v3, :cond_115

    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    if-gt v2, v3, :cond_26

    goto/16 :goto_115

    .line 3153
    :cond_26
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    const-string v3, "MANUAL"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33

    const-string v2, ""

    goto :goto_42

    :cond_33
    const-string v2, "LEFT"

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_40

    const-string v2, "left_"

    goto :goto_42

    :cond_40
    const-string v2, "right_"

    .line 3154
    :goto_42
    const-string v4, "cameraassist"

    invoke-virtual {p0, v4, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 3156
    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v5, 0x1

    if-nez v3, :cond_92

    .line 3157
    const-string v3, "pa_overlay_pos_x"

    iget v6, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-interface {v4, v3, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3158
    const-string v3, "pa_overlay_pos_y"

    iget v6, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-interface {v4, v3, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3159
    const-string v3, "pa_overlay_pos_recorded"

    invoke-interface {v4, v3, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 3160
    const-string v3, "pa_last_pos_x"

    iget v6, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-interface {v4, v3, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3161
    const-string v3, "pa_last_pos_y"

    iget v6, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-interface {v4, v3, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3162
    const-string v3, "pa_overlay_w"

    iget v6, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-interface {v4, v3, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3163
    const-string v3, "pa_overlay_h"

    iget v6, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    invoke-interface {v4, v3, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3164
    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    iget v6, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    iget v7, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v8, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    filled-new-array {v3, v6, v7, v8}, [I

    move-result-object v3

    iput-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastPGeom:[I

    .line 3166
    :cond_92
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "overlay_pos_x"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v6, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-interface {v4, v3, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3167
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "overlay_pos_y"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v6, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-interface {v4, v3, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3168
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "overlay_pos_recorded"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v2, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 3169
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3170
    const-string v2, "\u4f4d\u7f6e\u5df2\u8bb0\u5f55"

    invoke-static {p0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 3171
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6d6e\u7a97\u4f4d\u7f6e\u5df2\u8bb0\u5f55 x="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " y="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " dir="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 3172
    return-void

    .line 3150
    :cond_115
    :goto_115
    const-string v0, "\u6d6e\u7a97\u5904\u4e8e\u9690\u85cf\u72b6\u6001\uff0c\u8bf7\u5148\u6253\u706f\u663e\u793a\u540e\u518d\u8bb0\u5f55"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3151
    return-void
.end method

.method private static recordProbe(Ljava/lang/String;)V
    .registers 5

    .line 5343
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "HH:mm:ss"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    .line 5344
    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5345
    const-string v1, "CameraAssist"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u63a2\u9488 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 5346
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u63a2\u9488 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 5347
    sget-object p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->probeRecords:Ljava/util/List;

    monitor-enter p0

    .line 5348
    const/4 v1, 0x0

    :try_start_5b
    invoke-interface {p0, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 5349
    :goto_5e
    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->probeRecords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0xc

    if-le v1, v2, :cond_72

    .line 5350
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_5e

    .line 5352
    :cond_72
    monitor-exit p0

    .line 5353
    return-void

    .line 5352
    :catchall_74
    move-exception v0

    monitor-exit p0
    :try_end_76
    .catchall {:try_start_5b .. :try_end_76} :catchall_74

    throw v0
.end method

.method private recoverOverlayTexture(Ljava/lang/String;)V
    .registers 4

    .line 5896
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionFailStreak:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionFailStreak:I

    .line 5897
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u4f1a\u8bdd\u5f02\u5e38\u7d2f\u8ba1="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionFailStreak:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\uff09"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 5898
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionFailStreak:I

    const/4 v0, 0x3

    if-ge p1, v0, :cond_34

    .line 5899
    return-void

    .line 5901
    :cond_34
    const/4 p1, 0x0

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionFailStreak:I

    .line 5902
    const-string p1, "\u8fde\u7eed 3 \u6b21\u4f1a\u8bdd\u5f02\u5e38\uff0c\u5f3a\u5236\u91cd\u5efa\u4e3b\u7a97\u7a97\u53e3\u4e0e\u7eb9\u7406"

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 5903
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainHandler:Landroid/os/Handler;

    if-nez p1, :cond_41

    return-void

    .line 5904
    :cond_41
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$38;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$38;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 5915
    return-void
.end method

.method private recoverStalledOutput(Ljava/lang/String;)V
    .registers 4

    .line 5132
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainHandler:Landroid/os/Handler;

    if-nez v0, :cond_5

    return-void

    .line 5133
    :cond_5
    new-instance v1, Lcom/xiaopeng/qa/camera/CameraOverlayService$33;

    invoke-direct {v1, p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$33;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 5172
    return-void
.end method

.method private refreshRelayOutputs()V
    .registers 5

    .line 5010
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayMode:Z

    if-eqz v0, :cond_3a

    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayDisabled:Z

    if-eqz v0, :cond_9

    goto :goto_3a

    .line 5011
    :cond_9
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;

    .line 5012
    if-nez v0, :cond_e

    return-void

    .line 5013
    :cond_e
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_21

    .line 5014
    new-instance v1, Lcom/xiaopeng/qa/camera/CameraOverlayService$31;

    invoke-direct {v1, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$31;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 5020
    return-void

    .line 5022
    :cond_21
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    .line 5023
    if-eqz v0, :cond_39

    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->isAlive()Z

    move-result v1

    if-nez v1, :cond_2c

    goto :goto_39

    .line 5024
    :cond_2c
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->buildRelayOutputs()Ljava/util/ArrayList;

    move-result-object v1

    .line 5025
    const-wide/16 v2, 0x0

    invoke-virtual {v0, v2, v3}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->setBaseIntervalMs(J)V

    .line 5026
    invoke-virtual {v0, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->setOutputs(Ljava/util/List;)V

    .line 5027
    return-void

    .line 5023
    :cond_39
    :goto_39
    return-void

    .line 5010
    :cond_3a
    :goto_3a
    return-void
.end method

.method private refreshSeq()V
    .registers 9

    .line 1721
    const-string v0, "LEFT"

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTypeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_c

    move v0, v1

    goto :goto_d

    :cond_c
    move v0, v2

    .line 1722
    :goto_d
    const-string v3, "RIGHT"

    invoke-direct {p0, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTypeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_16

    goto :goto_17

    :cond_16
    move v1, v2

    .line 1723
    :goto_17
    const-wide/16 v2, 0x1

    const-wide/16 v4, 0x0

    if-eqz v0, :cond_35

    if-eqz v1, :cond_35

    iget-wide v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqLeft:J

    cmp-long v6, v6, v4

    if-nez v6, :cond_35

    iget-wide v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqRight:J

    cmp-long v6, v6, v4

    if-nez v6, :cond_35

    .line 1724
    iget-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqGen:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqGen:J

    .line 1725
    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqLeft:J

    .line 1726
    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqRight:J

    .line 1727
    return-void

    .line 1729
    :cond_35
    if-eqz v0, :cond_44

    iget-wide v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqLeft:J

    cmp-long v6, v6, v4

    if-nez v6, :cond_44

    iget-wide v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqGen:J

    add-long/2addr v6, v2

    iput-wide v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqGen:J

    iput-wide v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqLeft:J

    .line 1730
    :cond_44
    if-nez v0, :cond_48

    iput-wide v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqLeft:J

    .line 1731
    :cond_48
    if-eqz v1, :cond_57

    iget-wide v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqRight:J

    cmp-long v0, v6, v4

    if-nez v0, :cond_57

    iget-wide v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqGen:J

    add-long/2addr v6, v2

    iput-wide v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqGen:J

    iput-wide v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqRight:J

    .line 1732
    :cond_57
    if-nez v1, :cond_5b

    iput-wide v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqRight:J

    .line 1733
    :cond_5b
    return-void
.end method

.method private relayoutTextureView()V
    .registers 1

    .line 3576
    return-void
.end method

.method private releaseBsdAutoOverlay()V
    .registers 3

    .line 1515
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideBsdRightOverlay()V

    .line 1516
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoActiveDir:Ljava/lang/String;

    if-eqz v0, :cond_19

    .line 1517
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoActiveDir:Ljava/lang/String;

    .line 1518
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastActiveDir:Ljava/lang/String;

    if-eqz v0, :cond_16

    const-string v1, "MANUAL"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 1519
    :cond_16
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideOverlayAndCamera()V

    .line 1522
    :cond_19
    return-void
.end method

.method private releaseCamera()V
    .registers 4

    .line 5810
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastCameraClosedMs:J

    .line 5811
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraReopenPending:Z

    .line 5813
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cancelCameraLinger()V

    .line 5815
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreating:Z

    .line 5816
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreatingSinceMs:J

    .line 5817
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRebuildPending:Z

    .line 5819
    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I

    .line 5820
    const-string v1, ""

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;

    .line 5821
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraOpening:Z

    .line 5822
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;

    if-eqz v0, :cond_29

    .line 5823
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRebuildRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 5825
    :cond_29
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->flushPendingSurfaceRelease()V

    .line 5827
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->camera1Preview:Lcom/xiaopeng/qa/camera/Camera1Preview;

    const/4 v1, 0x0

    if-eqz v0, :cond_36

    .line 5828
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/Camera1Preview;->close()V

    .line 5829
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->camera1Preview:Lcom/xiaopeng/qa/camera/Camera1Preview;

    .line 5831
    :cond_36
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v0, :cond_3f

    .line 5832
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    .line 5833
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 5835
    :cond_3f
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz v0, :cond_48

    .line 5836
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraDevice;->close()V

    .line 5837
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    .line 5839
    :cond_48
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurface:Landroid/view/Surface;

    if-eqz v0, :cond_51

    .line 5840
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 5841
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurface:Landroid/view/Surface;

    .line 5843
    :cond_51
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurfaceTex:Landroid/graphics/SurfaceTexture;

    .line 5845
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurface:Landroid/view/Surface;

    if-eqz v0, :cond_5c

    .line 5846
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 5847
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurface:Landroid/view/Surface;

    .line 5849
    :cond_5c
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurfaceTex:Landroid/graphics/SurfaceTexture;

    .line 5851
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditLeft:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v0, :cond_65

    .line 5852
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->releaseSurface()V

    .line 5854
    :cond_65
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditRight:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v0, :cond_6c

    .line 5855
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->releaseSurface()V

    .line 5863
    :cond_6c
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-nez v0, :cond_86

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    if-eqz v0, :cond_86

    .line 5864
    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 5865
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    .line 5866
    if-eqz v0, :cond_84

    .line 5868
    :try_start_7f
    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_7f .. :try_end_82} :catch_83

    .line 5870
    goto :goto_84

    .line 5869
    :catch_83
    move-exception v0

    .line 5872
    :cond_84
    :goto_84
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    .line 5878
    :cond_86
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-eqz v0, :cond_bf

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    if-eqz v0, :cond_bf

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_bf

    .line 5879
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    .line 5880
    if-eqz v0, :cond_bf

    .line 5882
    const/16 v1, 0x500

    const/16 v2, 0x2d0

    :try_start_a0
    invoke-virtual {v0, v1, v2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 5883
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurfaceTex:Landroid/graphics/SurfaceTexture;

    .line 5884
    new-instance v1, Landroid/view/Surface;

    invoke-direct {v1, v0}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurface:Landroid/view/Surface;

    .line 5885
    const-wide/16 v0, 0x50

    invoke-direct {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->requestSessionRebuild(J)V

    .line 5886
    const-string v0, "releaseCamera\uff1a\u4e3b\u7a97\u4ecd\u5728\uff0c\u5df2\u91cd\u5efa\u7eb9\u7406\u76ee\u6807\u5e76\u8bf7\u6c42\u91cd\u8fde\u4f1a\u8bdd"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    :try_end_b6
    .catch Ljava/lang/Exception; {:try_start_a0 .. :try_end_b6} :catch_b7

    .line 5889
    goto :goto_bf

    .line 5887
    :catch_b7
    move-exception v0

    .line 5888
    const-string v1, "CameraAssist"

    const-string v2, "releaseCamera \u91cd\u5efa\u4e3b\u7a97 Surface \u5931\u8d25"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 5892
    :cond_bf
    :goto_bf
    return-void
.end method

.method private releaseDeviceAndRetry(Landroid/hardware/camera2/CameraDevice;Ljava/lang/String;)V
    .registers 6

    .line 4715
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u76f8\u673a\u56de\u8c03 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\uff0c\u91ca\u653e\u8bbe\u5907\u5e76\u6309\u9700\u91cd\u5f00"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "CameraAssist"

    invoke-static {v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4716
    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraOpening:Z

    .line 4717
    const-string v1, ""

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;

    .line 4718
    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I

    .line 4720
    :try_start_2b
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_2e} :catch_2f

    .line 4722
    goto :goto_30

    .line 4721
    :catch_2f
    move-exception v1

    .line 4723
    :goto_30
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    const/4 v2, 0x0

    if-ne v1, p1, :cond_39

    .line 4724
    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    .line 4725
    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openedCameraId:Ljava/lang/String;

    .line 4727
    :cond_39
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz p1, :cond_44

    .line 4729
    :try_start_3d
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraCaptureSession;->close()V
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_40} :catch_41

    .line 4731
    goto :goto_42

    .line 4730
    :catch_41
    move-exception p1

    .line 4732
    :goto_42
    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 4734
    :cond_44
    iput-boolean p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreating:Z

    .line 4735
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->scheduleOpenRetry()Z

    move-result p1

    if-nez p1, :cond_51

    .line 4736
    const-string p1, "\u76f8\u673a\u4e0d\u53ef\u7528\u4e14\u91cd\u8bd5\u5df2\u8017\u5c3d\uff0c\u7b49\u5f85\u91cd\u65b0\u6253\u706f/\u91cd\u5f00\u6d6e\u7a97"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4738
    :cond_51
    return-void
.end method

.method private removeOverlay()V
    .registers 5

    .line 4194
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_34

    .line 4196
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->editMode:Z

    if-eqz v0, :cond_18

    const-string v0, "MANUAL"

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 4197
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->saveEditConfigInternal()V

    .line 4198
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->editMode:Z

    .line 4206
    :cond_18
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    const/4 v2, 0x0

    if-eqz v0, :cond_24

    .line 4208
    :try_start_1d
    const-string v3, "P"

    invoke-virtual {v0, v3, v2}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->detachOutput(Ljava/lang/String;Landroid/graphics/SurfaceTexture;)V
    :try_end_22
    .catchall {:try_start_1d .. :try_end_22} :catchall_23

    .line 4210
    goto :goto_24

    .line 4209
    :catchall_23
    move-exception v0

    .line 4213
    :cond_24
    :goto_24
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideRedOverlayOn(Landroid/view/View;)V

    .line 4215
    :try_start_29
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-interface {v0, v3}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_30} :catch_31

    .line 4217
    goto :goto_32

    .line 4216
    :catch_31
    move-exception v0

    .line 4218
    :goto_32
    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    .line 4220
    :cond_34
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPShown:Z

    .line 4221
    return-void
.end method

.method private renderSlot(Ljava/lang/String;)V
    .registers 6

    .line 2075
    const-string v0, "P"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;

    goto :goto_d

    :cond_b
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSSide:Ljava/lang/String;

    .line 2076
    :goto_d
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPType:Ljava/lang/String;

    goto :goto_18

    :cond_16
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSType:Ljava/lang/String;

    .line 2077
    :goto_18
    if-nez v1, :cond_1e

    .line 2078
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideSlotWindow(Ljava/lang/String;)V

    .line 2079
    return-void

    .line 2081
    :cond_1e
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    .line 2082
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-nez v0, :cond_43

    .line 2085
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    .line 2086
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    .line 2087
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->ensureOverlay()V

    .line 2088
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    .line 2089
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-nez v0, :cond_36

    .line 2090
    return-void

    .line 2092
    :cond_36
    goto :goto_43

    .line 2094
    :cond_37
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    if-nez v0, :cond_43

    .line 2095
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->ensureSecondaryWindow()V

    .line 2096
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    if-nez v0, :cond_43

    return-void

    .line 2100
    :cond_43
    :goto_43
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotHost(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 2101
    if-nez v0, :cond_4a

    return-void

    .line 2103
    :cond_4a
    const/4 v3, 0x1

    invoke-direct {p0, p1, v0, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->setSlotVisible(Ljava/lang/String;Landroid/view/View;Z)V

    .line 2104
    invoke-direct {p0, p1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applySlotGeometry(Ljava/lang/String;Landroid/view/View;)V

    .line 2106
    invoke-direct {p0, p1, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applySlotTransform(Ljava/lang/String;Ljava/lang/String;)V

    .line 2107
    invoke-direct {p0, p1, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->updateSlotLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2108
    invoke-direct {p0, p1, v0, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->syncSlotRedFrame(Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 2109
    return-void
.end method

.method private replaceSlotTexture(Z)V
    .registers 8

    .line 5179
    if-eqz p1, :cond_5

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    goto :goto_7

    :cond_5
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    .line 5180
    :goto_7
    if-eqz p1, :cond_c

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    goto :goto_e

    :cond_c
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightTextureView:Landroid/view/TextureView;

    .line 5181
    :goto_e
    instance-of v2, v0, Landroid/widget/FrameLayout;

    if-eqz v2, :cond_ce

    if-nez v1, :cond_16

    goto/16 :goto_ce

    .line 5182
    :cond_16
    check-cast v0, Landroid/widget/FrameLayout;

    .line 5184
    if-eqz p1, :cond_1d

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->surfaceListener:Landroid/view/TextureView$SurfaceTextureListener;

    goto :goto_1f

    :cond_1d
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurfaceListener:Landroid/view/TextureView$SurfaceTextureListener;

    .line 5186
    :goto_1f
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 5188
    invoke-virtual {v1}, Landroid/view/TextureView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    .line 5189
    instance-of v5, v4, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v5, :cond_30

    .line 5190
    move-object v3, v4

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 5193
    :cond_30
    new-instance v4, Landroid/view/TextureView;

    invoke-direct {v4, p0}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    .line 5194
    invoke-virtual {v4, v3}, Landroid/view/TextureView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 5195
    invoke-virtual {v1}, Landroid/view/TextureView;->isOpaque()Z

    move-result v3

    invoke-virtual {v4, v3}, Landroid/view/TextureView;->setOpaque(Z)V

    .line 5196
    invoke-virtual {v1}, Landroid/view/TextureView;->getAlpha()F

    move-result v3

    invoke-virtual {v4, v3}, Landroid/view/TextureView;->setAlpha(F)V

    .line 5197
    invoke-virtual {v1}, Landroid/view/TextureView;->getVisibility()I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/view/TextureView;->setVisibility(I)V

    .line 5198
    invoke-virtual {v1}, Landroid/view/TextureView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_5a

    invoke-virtual {v1}, Landroid/view/TextureView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/view/TextureView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 5199
    :cond_5a
    invoke-virtual {v4, v2}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 5202
    invoke-virtual {v1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/ViewGroup;

    if-eqz v2, :cond_6c

    .line 5203
    invoke-virtual {v1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    goto :goto_6d

    :cond_6c
    move-object v2, v0

    .line 5204
    :goto_6d
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v3

    .line 5205
    if-gez v3, :cond_74

    const/4 v3, 0x0

    :cond_74
    invoke-virtual {v2, v4, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 5209
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    if-eqz v2, :cond_8b

    .line 5211
    if-eqz p1, :cond_80

    :try_start_7d
    const-string v3, "P"

    goto :goto_82

    :cond_80
    const-string v3, "S"

    :goto_82
    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->detachOutput(Ljava/lang/String;Landroid/graphics/SurfaceTexture;)V
    :try_end_89
    .catchall {:try_start_7d .. :try_end_89} :catchall_8a

    .line 5213
    goto :goto_8b

    .line 5212
    :catchall_8a
    move-exception v2

    .line 5216
    :cond_8b
    :goto_8b
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 5217
    invoke-virtual {v1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    if-nez v2, :cond_98

    goto :goto_9e

    .line 5218
    :cond_98
    invoke-virtual {v1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    :goto_9e
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 5220
    if-eqz p1, :cond_a6

    .line 5221
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    goto :goto_a8

    .line 5223
    :cond_a6
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightTextureView:Landroid/view/TextureView;

    .line 5225
    :goto_a8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_b2

    const-string p1, "\u4e3b\u7a97"

    goto :goto_b4

    :cond_b2
    const-string p1, "\u6b21\u7ea7\u7a97"

    :goto_b4
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\u7eb9\u7406\u5df2\u66f4\u6362\uff08\u8f93\u51fa\u963b\u585e\u81ea\u6108\uff09"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 5227
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->refreshRelayOutputs()V

    .line 5228
    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->requestSessionRebuild(J)V

    .line 5229
    return-void

    .line 5181
    :cond_ce
    :goto_ce
    return-void
.end method

.method private requestSessionRebuild(J)V
    .registers 5

    .line 4776
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-nez v0, :cond_e

    .line 4777
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hasAnyPreviewTarget()Z

    move-result p1

    if-eqz p1, :cond_d

    .line 4778
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openCamera()V

    .line 4780
    :cond_d
    return-void

    .line 4782
    :cond_e
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRebuildPending:Z

    .line 4783
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;

    if-nez v0, :cond_16

    return-void

    .line 4784
    :cond_16
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRebuildRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 4785
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRebuildRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 4786
    return-void
.end method

.method private resetAvmSendMemo()V
    .registers 2

    .line 1881
    const/4 v0, -0x1

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastSentAvmMode:I

    .line 1882
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastAvmLeadSide:Ljava/lang/String;

    .line 1883
    return-void
.end method

.method public static resetBsdPositions(Landroid/content/Context;)V
    .registers 3

    .line 604
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 605
    const-string v1, "com.xiaopeng.qa.camera.RESET_BSD_POS"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 606
    invoke-static {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 607
    return-void
.end method

.method private resetBsdPositionsInternal()V
    .registers 2

    .line 2615
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sideWarning:Lcom/xiaopeng/qa/camera/SideWarning;

    if-eqz v0, :cond_7

    .line 2616
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SideWarning;->resetPositions()V

    .line 2618
    :cond_7
    const-string v0, "BSD \u5e38\u663e\u7a84\u6761\u4f4d\u7f6e\u5df2\u4e00\u952e\u590d\u4f4d\u4e3a\u9ed8\u8ba4\uff08x=8dp, y=90dp\uff09"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 2619
    return-void
.end method

.method public static resetOverlayDefaults(Landroid/content/Context;)V
    .registers 3

    .line 536
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 537
    const-string v1, "com.xiaopeng.qa.camera.RESET_OVERLAY"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 538
    invoke-static {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 539
    return-void
.end method

.method private resetOverlayDefaultsInternal()V
    .registers 8

    .line 4048
    const-string v0, "cameraassist"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 4049
    const-string v2, "left_overlay_w"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4050
    const-string v2, "left_overlay_h"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4051
    const-string v2, "left_cam_scale"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4052
    const-string v2, "left_overlay_scale"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4053
    const-string v2, "left_overlay_pos_recorded"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4054
    const-string v2, "left_overlay_pos_x"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4055
    const-string v2, "left_overlay_pos_y"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4056
    const-string v2, "left_crop_l"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4057
    const-string v2, "left_crop_t"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4058
    const-string v2, "left_crop_r"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4059
    const-string v2, "left_crop_b"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4060
    const-string v2, "left_pan_x"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4061
    const-string v2, "left_pan_y"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4062
    const-string v2, "right_overlay_w"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4063
    const-string v2, "right_overlay_h"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4064
    const-string v2, "right_cam_scale"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4065
    const-string v2, "right_overlay_scale"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4066
    const-string v2, "right_overlay_pos_recorded"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4067
    const-string v2, "right_overlay_pos_x"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4068
    const-string v2, "right_overlay_pos_y"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4069
    const-string v2, "right_crop_l"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4070
    const-string v2, "right_crop_t"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4071
    const-string v2, "right_crop_r"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4072
    const-string v2, "right_crop_b"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4073
    const-string v2, "right_pan_x"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4074
    const-string v2, "right_pan_y"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4076
    const-string v2, "left_avm_mode"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4077
    const-string v2, "right_avm_mode"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4080
    const-string v2, "pa_"

    const-string v3, "pb_"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    move v3, v1

    :goto_a0
    const/4 v4, 0x2

    if-ge v3, v4, :cond_185

    aget-object v4, v2, v3

    .line 4081
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "overlay_w"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4082
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "overlay_h"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4083
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "overlay_pos_x"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4084
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "overlay_pos_y"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4085
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "overlay_pos_recorded"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4086
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "last_pos_x"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4087
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "last_pos_y"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4088
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "cam_scale"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4089
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "pan_x"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4090
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "pan_y"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4080
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_a0

    .line 4092
    :cond_185
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastPGeom:[I

    .line 4093
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4094
    const-string v0, "\u6d6e\u7a97\u914d\u7f6e\u5df2\u8fd8\u539f\u9ed8\u8ba4\uff08LEFT/RIGHT \u4f4d\u7f6e/\u5f62\u72b6/\u753b\u9762\uff09"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 4096
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;

    new-instance v2, Lcom/xiaopeng/qa/camera/CameraOverlayService$22;

    invoke-direct {v2, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$22;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 4102
    const-string v0, "\u7ed1\u5b9a\u89c6\u89d2\u5df2\u5f52\u4f4d display-mode=8"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 4103
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-eqz v0, :cond_235

    .line 4104
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->editMode:Z

    const-string v2, "MANUAL"

    if-eqz v0, :cond_1e1

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e1

    .line 4105
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->editMode:Z

    .line 4106
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->borderView:Landroid/view/View;

    const/16 v3, 0x8

    if-eqz v0, :cond_1bc

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 4107
    :cond_1bc
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleL:Landroid/view/View;

    if-eqz v0, :cond_1c3

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 4108
    :cond_1c3
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleR:Landroid/view/View;

    if-eqz v0, :cond_1ca

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 4109
    :cond_1ca
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleT:Landroid/view/View;

    if-eqz v0, :cond_1d1

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 4110
    :cond_1d1
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleB:Landroid/view/View;

    if-eqz v0, :cond_1d8

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 4111
    :cond_1d8
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->editHintView:Landroid/widget/TextView;

    if-eqz v0, :cond_1e1

    const-string v3, "\u53ef\u62d6\u52a8"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4113
    :cond_1e1
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->camScale:F

    .line 4114
    const/4 v0, 0x0

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->panX:F

    .line 4115
    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->panY:F

    .line 4116
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyOverlaySizeInternal()V

    .line 4117
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 4118
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 4119
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/view/WindowManager$LayoutParams;

    .line 4120
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_229

    .line 4121
    const-string v2, "LEFT"

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/16 v4, 0x78

    if-eqz v2, :cond_219

    move v2, v4

    goto :goto_21f

    :cond_219
    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v5, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    sub-int/2addr v2, v5

    sub-int/2addr v2, v4

    :goto_21f
    iput v2, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 4122
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v2, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    sub-int/2addr v0, v2

    sub-int/2addr v0, v4

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 4125
    :cond_229
    :try_start_229
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-interface {v0, v2, v3}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_230
    .catch Ljava/lang/Exception; {:try_start_229 .. :try_end_230} :catch_231

    .line 4127
    goto :goto_232

    .line 4126
    :catch_231
    move-exception v0

    .line 4128
    :goto_232
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyRenderTransform()V

    .line 4130
    :cond_235
    const-string v0, "\u6d6e\u7a97\u5df2\u8fd8\u539f\u9ed8\u8ba4\u4f4d\u7f6e/\u5f62\u72b6/\u753b\u9762"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 4131
    return-void
.end method

.method public static resetSlotGeometry(Landroid/content/Context;)V
    .registers 3

    .line 633
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 634
    const-string v1, "com.xiaopeng.qa.camera.RESET_OVERLAY"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 635
    invoke-static {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 636
    return-void
.end method

.method private resetSlotGeometryInternal()V
    .registers 10

    .line 6878
    const-string v0, "cameraassist"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 6879
    const-string v2, "pa_"

    const-string v3, "pb_"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 6880
    const-string v3, "overlay_pos_y"

    const-string v4, "overlay_pos_recorded"

    const-string v5, "overlay_w"

    const-string v6, "overlay_h"

    const-string v7, "overlay_pos_x"

    filled-new-array {v5, v6, v7, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 6882
    move v4, v1

    :goto_22
    const/4 v5, 0x2

    if-ge v4, v5, :cond_47

    aget-object v5, v2, v4

    .line 6883
    move v6, v1

    :goto_28
    const/4 v7, 0x5

    if-ge v6, v7, :cond_44

    aget-object v7, v3, v6

    .line 6884
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 6883
    add-int/lit8 v6, v6, 0x1

    goto :goto_28

    .line 6882
    :cond_44
    add-int/lit8 v4, v4, 0x1

    goto :goto_22

    .line 6887
    :cond_47
    const-string v2, "pb_l_"

    const-string v3, "pb_r_"

    const-string v4, "pa_l_"

    const-string v5, "pa_r_"

    filled-new-array {v4, v5, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 6888
    const-string v3, "pan_x"

    const-string v4, "pan_y"

    const-string v5, "cam_scale"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 6889
    move v4, v1

    :goto_5e
    const/4 v5, 0x4

    if-ge v4, v5, :cond_83

    aget-object v5, v2, v4

    .line 6890
    move v6, v1

    :goto_64
    const/4 v7, 0x3

    if-ge v6, v7, :cond_80

    aget-object v7, v3, v6

    .line 6891
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 6890
    add-int/lit8 v6, v6, 0x1

    goto :goto_64

    .line 6889
    :cond_80
    add-int/lit8 v4, v4, 0x1

    goto :goto_5e

    .line 6894
    :cond_83
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6895
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-eqz v0, :cond_98

    .line 6896
    const-string v1, "P"

    invoke-direct {p0, v1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applySlotGeometry(Ljava/lang/String;Landroid/view/View;)V

    .line 6897
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;

    if-nez v0, :cond_95

    const-string v0, "LEFT"

    :cond_95
    invoke-direct {p0, v1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applySlotTransform(Ljava/lang/String;Ljava/lang/String;)V

    .line 6899
    :cond_98
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    if-eqz v0, :cond_aa

    .line 6900
    const-string v1, "S"

    invoke-direct {p0, v1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applySlotGeometry(Ljava/lang/String;Landroid/view/View;)V

    .line 6901
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSSide:Ljava/lang/String;

    if-nez v0, :cond_a7

    const-string v0, "RIGHT"

    :cond_a7
    invoke-direct {p0, v1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applySlotTransform(Ljava/lang/String;Ljava/lang/String;)V

    .line 6903
    :cond_aa
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditP:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v0, :cond_b1

    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->reloadFromPrefs()V

    .line 6904
    :cond_b1
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditS:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v0, :cond_b8

    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->reloadFromPrefs()V

    .line 6905
    :cond_b8
    const-string v0, "\u6d6e\u7a97\u4f4d\u7f6e/\u5927\u5c0f/\u753b\u9762\u5df2\u590d\u4f4d\u4e3a\u9ed8\u8ba4"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 6906
    return-void
.end method

.method private resetSlotStateOnStop()V
    .registers 5

    .line 2381
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTurnLeft:Z

    .line 2382
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtTurnRight:Z

    .line 2383
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqLeft:J

    .line 2384
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->evtSeqRight:J

    .line 2385
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;

    .line 2386
    iput-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPType:Ljava/lang/String;

    .line 2387
    iput-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSSide:Ljava/lang/String;

    .line 2388
    iput-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSType:Ljava/lang/String;

    .line 2389
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPShown:Z

    .line 2390
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSShown:Z

    .line 2391
    iput-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeSuppressedDir:Ljava/lang/String;

    .line 2392
    iput-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastAvmLeadSide:Ljava/lang/String;

    .line 2393
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pStallRecorded:Z

    .line 2394
    sput-wide v1, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastPUpdatedMs:J

    .line 2395
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeAnchorMs:J

    .line 2396
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeGateSince:J

    .line 2397
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeGateLoggedAt:J

    .line 2398
    return-void
.end method

.method private restoreAfterNarrowExit(Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;)V
    .registers 5

    .line 1577
    const-string v0, "\u7a84\u8def\u8f85\u52a9\u7a97\u53e3\u6d88\u5931\uff0c\u6309\u5f53\u524d\u72b6\u6001\u6062\u590d\u6d6e\u7a97"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1579
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowTurnStillOn:Z

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowTurnDirSnapshot:Ljava/lang/String;

    if-eqz v0, :cond_2d

    .line 1580
    nop

    .line 1581
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7a84\u8def\u6062\u590d\uff1a\u6253\u706f\u4fe1\u53f7\u4ecd\u4eae\uff08"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff09\uff0c\u6062\u590d\u6253\u706f\u6d6e\u7a97 + display-mode=8"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1582
    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->showOverlayForDirection(Ljava/lang/String;)V

    .line 1585
    :cond_2d
    iget-boolean v0, p1, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdLeft:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_3c

    .line 1586
    const-string v0, "\u7a84\u8def\u6062\u590d\uff1aBSD \u5de6\u4fa7\u4fe1\u53f7\u4ecd\u4e3a 1\uff0c\u6309\u5f53\u524d\u7535\u5e73\u6062\u590d\u5f39\u7a97"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1587
    const-string v0, "LEFT"

    invoke-direct {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->onBsdEdge(Ljava/lang/String;Z)V

    .line 1589
    :cond_3c
    iget-boolean v0, p1, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdRight:Z

    if-eqz v0, :cond_4a

    .line 1590
    const-string v0, "\u7a84\u8def\u6062\u590d\uff1aBSD \u53f3\u4fa7\u4fe1\u53f7\u4ecd\u4e3a 1\uff0c\u6309\u5f53\u524d\u7535\u5e73\u6062\u590d\u5f39\u7a97"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1591
    const-string v0, "RIGHT"

    invoke-direct {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->onBsdEdge(Ljava/lang/String;Z)V

    .line 1595
    :cond_4a
    iget-boolean v0, p1, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdLeft:Z

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastBsdLeft:Z

    .line 1596
    iget-boolean p1, p1, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdRight:Z

    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastBsdRight:Z

    .line 1598
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowTurnDirSnapshot:Ljava/lang/String;

    .line 1599
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowTurnStillOn:Z

    .line 1600
    return-void
.end method

.method private runPendingSessionRebuild()V
    .registers 3

    .line 5792
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRebuildPending:Z

    if-nez v0, :cond_5

    return-void

    .line 5793
    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRebuildPending:Z

    .line 5794
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-nez v0, :cond_d

    return-void

    .line 5795
    :cond_d
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;

    new-instance v1, Lcom/xiaopeng/qa/camera/CameraOverlayService$37;

    invoke-direct {v1, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$37;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 5801
    return-void
.end method

.method private static safeStart(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 665
    nop

    .line 666
    :try_start_1
    invoke-virtual {p0, p1}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_4} :catch_5

    .line 675
    goto :goto_27

    .line 670
    :catch_5
    move-exception p0

    .line 671
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u542f\u52a8\u524d\u53f0\u670d\u52a1\u88ab\u62d2\u7edd: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CameraAssist"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 674
    const-string p0, "\u542f\u52a8\u670d\u52a1\u88ab\u7cfb\u7edf\u62d2\u7edd\uff0c\u8bf7\u4ece\u4e3b\u754c\u9762\u91cd\u65b0\u5f00\u542f"

    invoke-static {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 676
    :goto_27
    return-void
.end method

.method private static sameStr(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    .line 1644
    if-nez p0, :cond_8

    if-nez p1, :cond_6

    const/4 p0, 0x1

    goto :goto_c

    :cond_6
    const/4 p0, 0x0

    goto :goto_c

    :cond_8
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    :goto_c
    return p0
.end method

.method private saveEditConfigInternal()V
    .registers 11

    .line 3510
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-eqz v0, :cond_111

    const-string v0, "MANUAL"

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    goto/16 :goto_111

    .line 3511
    :cond_10
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    .line 3516
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 3517
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 3518
    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 3519
    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 3522
    const/4 v4, 0x4

    invoke-direct {p0, v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->dp(I)I

    move-result v4

    neg-int v4, v4

    .line 3523
    const/4 v5, 0x1

    const/4 v6, 0x0

    const-string v7, ")"

    const-string v8, ","

    if-lt v3, v4, :cond_36

    if-lt v0, v4, :cond_36

    const/16 v9, -0x7530

    if-le v3, v9, :cond_36

    if-gt v0, v9, :cond_72

    .line 3525
    :cond_36
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastPGeom:[I

    if-eqz v1, :cond_ee

    const/4 v2, 0x2

    aget v2, v1, v2

    if-lt v2, v4, :cond_ee

    const/4 v9, 0x3

    aget v9, v1, v9

    if-ge v9, v4, :cond_46

    goto/16 :goto_ee

    .line 3529
    :cond_46
    aget v0, v1, v6

    .line 3530
    aget v1, v1, v5

    .line 3531
    nop

    .line 3532
    nop

    .line 3533
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5f53\u524d\u4e3a\u9690\u85cf\u5750\u6807\uff0c\u6539\u7528\u6700\u8fd1\u4e00\u6b21\u771f\u5b9e\u51e0\u4f55\u843d\u76d8 pos=("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    move v3, v2

    move v2, v1

    move v1, v0

    move v0, v9

    .line 3535
    :cond_72
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;

    if-eqz v4, :cond_77

    goto :goto_7d

    :cond_77
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-static {v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->normSide(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 3536
    :goto_7d
    const-string v9, "cameraassist"

    invoke-virtual {p0, v9, v6}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 3537
    const-string v9, "pa_overlay_w"

    invoke-interface {v6, v9, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3538
    const-string v9, "pa_overlay_h"

    invoke-interface {v6, v9, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3539
    const-string v9, "pa_overlay_pos_x"

    invoke-interface {v6, v9, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3540
    const-string v9, "pa_overlay_pos_y"

    invoke-interface {v6, v9, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3541
    const-string v9, "pa_overlay_pos_recorded"

    invoke-interface {v6, v9, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 3542
    const-string v5, "pa_last_pos_x"

    invoke-interface {v6, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3543
    const-string v5, "pa_last_pos_y"

    invoke-interface {v6, v5, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3547
    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3548
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u4f18\u5148\u7a97\u51e0\u4f55\u5df2\u4fdd\u5b58 side="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " w="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " h="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " pos=("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 3550
    return-void

    .line 3526
    :cond_ee
    :goto_ee
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8df3\u8fc7\u4f4d\u7f6e\u843d\u76d8\uff1a\u5f53\u524d\u4e3a\u9690\u85cf/\u975e\u6cd5\u5750\u6807 pos=("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 3527
    return-void

    .line 3510
    :cond_111
    :goto_111
    return-void
.end method

.method private scheduleCameraLinger()V
    .registers 6

    .line 2791
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-nez v0, :cond_9

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-nez v0, :cond_9

    .line 2792
    return-void

    .line 2794
    :cond_9
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerActive:Z

    if-eqz v0, :cond_e

    .line 2796
    return-void

    .line 2798
    :cond_e
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainHandler:Landroid/os/Handler;

    if-eqz v0, :cond_13

    goto :goto_15

    :cond_13
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeHandler:Landroid/os/Handler;

    .line 2799
    :goto_15
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2800
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerActive:Z

    .line 2801
    const/4 v1, 0x0

    iput v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerReuseCount:I

    .line 2802
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerRunnable:Ljava/lang/Runnable;

    const-wide/16 v3, 0x4b0

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v0

    if-nez v0, :cond_35

    .line 2803
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerActive:Z

    .line 2804
    const-string v0, "\u5ef6\u8fdf\u91ca\u653e postDelayed \u5931\u8d25\uff1a\u6539\u4e3a\u7acb\u5373\u91ca\u653e\u76f8\u673a"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 2805
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->releaseCamera()V

    .line 2806
    return-void

    .line 2808
    :cond_35
    const-string v0, "\u7184\u706f/\u9884\u8b66\u7ed3\u675f\uff1a\u7a97\u53e3\u5df2\u6536\uff0c\u76f8\u673a\u4e0e\u4f1a\u8bdd\u4fdd\u7559 1200ms \u5f85\u590d\u7528"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 2809
    return-void
.end method

.method private scheduleOpenRetry()Z
    .registers 8

    .line 4366
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openRetryCount:I

    const/4 v1, 0x3

    const-string v2, "CameraAssist"

    if-lt v0, v1, :cond_e

    .line 4367
    const-string v0, "openCamera \u91cd\u8bd5\u6b21\u6570\u5df2\u8fbe\u4e0a\u9650 3\uff0c\u653e\u5f03"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4368
    const/4 v0, 0x0

    return v0

    .line 4370
    :cond_e
    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openRetryCount:I

    .line 4371
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "openCamera \u5931\u8d25\uff0c\u5c06\u8fdb\u884c\u7b2c "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openRetryCount:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u6b21\u5ef6\u8fdf\u91cd\u8bd5"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4372
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;

    new-instance v2, Lcom/xiaopeng/qa/camera/CameraOverlayService$25;

    invoke-direct {v2, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$25;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    iget v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openRetryCount:I

    int-to-long v3, v3

    const-wide/16 v5, 0x12c

    mul-long/2addr v3, v5

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 4380
    return v1
.end method

.method private sendAvmMode(I)V
    .registers 5

    .line 4481
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowActive:Z

    const-string v1, "CameraAssist"

    if-nez v0, :cond_8f

    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->factoryCameraActive:Z

    if-nez v0, :cond_8f

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;

    if-eqz v0, :cond_1f

    .line 4482
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SignalGate;->snapshot()Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->narrowAssistActive:Z

    if-nez v0, :cond_8f

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;

    .line 4483
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SignalGate;->refreshNarrowNow()Z

    move-result v0

    if-eqz v0, :cond_1f

    goto :goto_8f

    .line 4491
    :cond_1f
    const/16 v0, 0x8

    if-ne p1, v0, :cond_44

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;

    if-eqz v0, :cond_44

    .line 4492
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SignalGate;->snapshot()Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    move-result-object v0

    iget v0, v0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->avmDisplayMode:I

    .line 4493
    const/16 v2, 0x15

    if-ne v0, v2, :cond_44

    .line 4497
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;

    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SignalGate;->refreshNarrowNow()Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 4498
    const-string p1, "AVM: mode=21\u4e14\u7a84\u8def\u7a97\u53e3\u5728\u5c4f\uff0c\u8df3\u8fc7\u6211\u65b9mode=8\u4e0b\u53d1"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4499
    return-void

    .line 4501
    :cond_3f
    const-string v0, "AVM: mode=21\u4f46\u7a84\u8def\u7a97\u53e3\u4e0d\u5728\u5c4f(\u8fc7\u671f\u72b6\u6001)\uff0c\u6062\u590d\u4e0b\u53d1mode=8"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4504
    :cond_44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AVM: \u8f6c\u5411\u706f\u4e0b\u53d1\u89c6\u89d2 mode="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4505
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->callGetCmdControlParameters()Ljava/lang/Object;

    move-result-object v0

    .line 4506
    if-nez v0, :cond_66

    .line 4507
    const-string p1, "AVM: getCmdControlParameters \u8fd4\u56de null/\u8c03\u7528\u5931\u8d25\uff0c\u8f6c\u5411\u706f AVM \u4e0b\u53d1\u5931\u8d25"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4508
    return-void

    .line 4510
    :cond_66
    invoke-direct {p0, v0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->writeAvmDisplayMode(Ljava/lang/Object;I)Z

    move-result v2

    .line 4511
    if-nez v2, :cond_83

    .line 4512
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AVM: \u4e09\u4f18\u5148\u7ea7\u5199\u5165\u5747\u5931\u8d25\uff0c\u65e0\u6cd5\u4e0b\u53d1 display-mode="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4513
    return-void

    .line 4515
    :cond_83
    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->callSetCmdControlParameters(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8e

    .line 4516
    const-string p1, "AVM: setCmdControlParameters \u8c03\u7528\u5931\u8d25\uff0c\u8f6c\u5411\u706f AVM \u4e0b\u53d1\u5931\u8d25"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4518
    :cond_8e
    return-void

    .line 4484
    :cond_8f
    :goto_8f
    const-string p1, "AVM: \u7cfb\u7edf\u5f71\u50cf\u5728\u5c4f\uff0c\u8df3\u8fc7\u6211\u65b9mode\u4e0b\u53d1(\u907f\u514d\u8986\u76d6\u7a84\u8def\u89c6\u89d2 mode=21)"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4485
    return-void
.end method

.method private sendAvmModeForced(I)V
    .registers 5

    .line 4459
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->callGetCmdControlParameters()Ljava/lang/Object;

    move-result-object v0

    .line 4460
    const-string v1, "CameraAssist"

    if-nez v0, :cond_e

    .line 4461
    const-string p1, "AVM: \u5f3a\u5236\u4e0b\u53d1 getCmdControlParameters \u5931\u8d25"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4462
    return-void

    .line 4464
    :cond_e
    invoke-direct {p0, v0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->writeAvmDisplayMode(Ljava/lang/Object;I)Z

    move-result v2

    .line 4465
    if-nez v2, :cond_1a

    .line 4466
    const-string p1, "AVM: \u5f3a\u5236\u4e0b\u53d1 writeAvmDisplayMode \u5931\u8d25"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4467
    return-void

    .line 4469
    :cond_1a
    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->callSetCmdControlParameters(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26

    .line 4470
    const-string p1, "AVM: \u5f3a\u5236\u4e0b\u53d1 setCmdControlParameters \u5931\u8d25"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_42

    .line 4472
    :cond_26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AVM: \u5f3a\u5236\u4e0b\u53d1 display-mode="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\uff08\u7cfb\u7edf\u5f71\u50cf\u9000\u51fa\u6062\u590d\uff09"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4474
    :goto_42
    return-void
.end method

.method private static serviceLog(Ljava/lang/String;)V
    .registers 3

    .line 706
    const-string v0, "CameraAssist"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 707
    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->recentLogs:Ljava/util/List;

    monitor-enter v0

    .line 708
    :try_start_8
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 709
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    const/16 v1, 0x32

    if-le p0, v1, :cond_17

    .line 710
    const/4 p0, 0x0

    invoke-interface {v0, p0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 712
    :cond_17
    monitor-exit v0

    .line 713
    return-void

    .line 712
    :catchall_19
    move-exception p0

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_8 .. :try_end_1b} :catchall_19

    throw p0
.end method

.method public static setDowAutoOverlay(Landroid/content/Context;Z)V
    .registers 4

    .line 573
    const-string v0, "cameraassist"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 574
    const-string v1, "dow_auto_overlay"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 575
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 576
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 577
    const-string v0, "com.xiaopeng.qa.camera.APPLY_CONFIG"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 578
    invoke-static {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 579
    return-void
.end method

.method private setEditMode(Z)V
    .registers 6

    .line 3490
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->editMode:Z

    .line 3491
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->borderView:Landroid/view/View;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_11

    if-eqz p1, :cond_d

    move v3, v1

    goto :goto_e

    :cond_d
    move v3, v2

    :goto_e
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 3492
    :cond_11
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleL:Landroid/view/View;

    if-eqz v0, :cond_1d

    if-eqz p1, :cond_19

    move v3, v1

    goto :goto_1a

    :cond_19
    move v3, v2

    :goto_1a
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 3493
    :cond_1d
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleR:Landroid/view/View;

    if-eqz v0, :cond_29

    if-eqz p1, :cond_25

    move v3, v1

    goto :goto_26

    :cond_25
    move v3, v2

    :goto_26
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 3494
    :cond_29
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleT:Landroid/view/View;

    if-eqz v0, :cond_35

    if-eqz p1, :cond_31

    move v3, v1

    goto :goto_32

    :cond_31
    move v3, v2

    :goto_32
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 3495
    :cond_35
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleB:Landroid/view/View;

    if-eqz v0, :cond_41

    if-eqz p1, :cond_3d

    move v3, v1

    goto :goto_3e

    :cond_3d
    move v3, v2

    :goto_3e
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 3496
    :cond_41
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleTL:Landroid/view/View;

    if-eqz v0, :cond_4d

    if-eqz p1, :cond_49

    move v3, v1

    goto :goto_4a

    :cond_49
    move v3, v2

    :goto_4a
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 3497
    :cond_4d
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleTR:Landroid/view/View;

    if-eqz v0, :cond_59

    if-eqz p1, :cond_55

    move v3, v1

    goto :goto_56

    :cond_55
    move v3, v2

    :goto_56
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 3498
    :cond_59
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleBL:Landroid/view/View;

    if-eqz v0, :cond_65

    if-eqz p1, :cond_61

    move v3, v1

    goto :goto_62

    :cond_61
    move v3, v2

    :goto_62
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 3499
    :cond_65
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cropHandleBR:Landroid/view/View;

    if-eqz v0, :cond_70

    if-eqz p1, :cond_6c

    goto :goto_6d

    :cond_6c
    move v1, v2

    :goto_6d
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 3500
    :cond_70
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->editHintView:Landroid/widget/TextView;

    if-eqz v0, :cond_7e

    .line 3501
    if-eqz p1, :cond_79

    const-string v1, "\u7f16\u8f91\u6a21\u5f0f \u00b7 \u5355\u6307\u5e73\u79fb\u753b\u9762\uff0c\u53cc\u6307\u7f29\u653e\uff0c\u62d6\u8fb9\u6539\u5f62\u72b6"

    goto :goto_7b

    :cond_79
    const-string v1, "\u53ef\u62d6\u52a8"

    :goto_7b
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3503
    :cond_7e
    if-eqz p1, :cond_83

    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyRenderTransform()V

    .line 3504
    :cond_83
    return-void
.end method

.method public static setHazardDualEnabled(Landroid/content/Context;Z)V
    .registers 4

    .line 594
    const-string v0, "cameraassist"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 595
    const-string v1, "hazard_dual_enabled"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 596
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 597
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 598
    const-string v0, "com.xiaopeng.qa.camera.APPLY_CONFIG"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 599
    invoke-static {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 600
    return-void
.end method

.method private setSlotVisible(Ljava/lang/String;Landroid/view/View;Z)V
    .registers 5

    .line 2013
    if-nez p2, :cond_3

    return-void

    .line 2014
    :cond_3
    if-nez p3, :cond_9

    .line 2016
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideSlotWindow(Ljava/lang/String;)V

    .line 2017
    return-void

    .line 2019
    :cond_9
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    check-cast p3, Landroid/view/WindowManager$LayoutParams;

    .line 2020
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p2, v0}, Landroid/view/View;->setAlpha(F)V

    .line 2021
    iget v0, p3, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v0, v0, -0x11

    iput v0, p3, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 2023
    :try_start_1a
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, p2, p3}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1f} :catch_20

    .line 2025
    goto :goto_21

    .line 2024
    :catch_20
    move-exception p2

    .line 2026
    :goto_21
    const-string p2, "P"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_2d

    .line 2027
    iput-boolean p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPShown:Z

    goto :goto_2f

    .line 2029
    :cond_2d
    iput-boolean p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSShown:Z

    .line 2033
    :goto_2f
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->refreshRelayOutputs()V

    .line 2034
    return-void
.end method

.method public static setSoundAlertEnabled(Landroid/content/Context;Z)V
    .registers 4

    .line 583
    const-string v0, "cameraassist"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 584
    const-string v1, "sound_alert_enabled"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 585
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 586
    const-string v0, "com.xiaopeng.qa.camera.APPLY_CONFIG"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 587
    invoke-static {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 588
    return-void
.end method

.method private setupSlotPInteraction(Landroid/view/View;)V
    .registers 3

    .line 2174
    if-nez p1, :cond_3

    return-void

    .line 2175
    :cond_3
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$12;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$12;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 2201
    return-void
.end method

.method private setupSlotSInteraction(Landroid/view/View;)V
    .registers 3

    .line 2205
    if-nez p1, :cond_3

    return-void

    .line 2206
    :cond_3
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$13;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$13;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 2231
    return-void
.end method

.method private setupWindowCornerHandle(Landroid/view/View;Ljava/lang/String;)V
    .registers 4

    .line 3899
    if-nez p1, :cond_3

    return-void

    .line 3900
    :cond_3
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;

    invoke-direct {v0, p0, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 4003
    return-void
.end method

.method private setupWindowEdgeHandle(Landroid/view/View;Ljava/lang/String;)V
    .registers 4

    .line 3809
    if-nez p1, :cond_3

    return-void

    .line 3810
    :cond_3
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;

    invoke-direct {v0, p0, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 3887
    return-void
.end method

.method private shouldSuppressBsdAuto()Z
    .registers 4

    .line 1432
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;

    const/4 v1, 0x1

    if-eqz v0, :cond_1e

    .line 1433
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SignalGate;->snapshot()Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    move-result-object v0

    .line 1434
    iget-boolean v2, v0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->narrowAssistActive:Z

    if-eqz v2, :cond_13

    .line 1435
    const-string v0, "BSD \u81ea\u52a8\u5f39\u7a97\uff1a\u7a84\u8def\u8f85\u52a9\u52a8\u6001\u7a97\u53e3\u5728\u5c4f\uff0c\u6291\u5236\u4e0d\u5f39\u6d6e\u7a97"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1436
    return v1

    .line 1438
    :cond_13
    iget v0, v0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->gearLevel:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_1e

    .line 1439
    const-string v0, "BSD \u81ea\u52a8\u5f39\u7a97\uff1aR \u6321\u5012\u8f66\u663e\u793a\u4e2d\uff08gearLevel=3\uff09\uff0c\u6291\u5236\u4e0d\u5f39\u6d6e\u7a97"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1440
    return v1

    .line 1443
    :cond_1e
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastActiveDir:Ljava/lang/String;

    if-eqz v0, :cond_49

    const-string v2, "MANUAL"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_49

    .line 1444
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BSD \u81ea\u52a8\u5f39\u7a97\uff1a\u6253\u706f/\u5176\u5b83\u65b9\u5411\u6d6e\u7a97\u6fc0\u6d3b\u4e2d\uff08"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastActiveDir:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\uff09\uff0c\u6291\u5236\u4e0d\u5f39\u6d6e\u7a97"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1445
    return v1

    .line 1447
    :cond_49
    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->manualVisible:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_57

    .line 1448
    const-string v0, "BSD \u81ea\u52a8\u5f39\u7a97\uff1a\u624b\u52a8\u6d6e\u7a97\u663e\u793a\u4e2d\uff0c\u6291\u5236\u4e0d\u5f39\u6d6e\u7a97"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1449
    return v1

    .line 1451
    :cond_57
    const/4 v0, 0x0

    return v0
.end method

.method private showBsdRightOverlay()V
    .registers 2

    .line 2239
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->ensureSecondaryWindow()V

    .line 2240
    const-string v0, "S"

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->renderSlot(Ljava/lang/String;)V

    .line 2241
    return-void
.end method

.method public static showManual(Landroid/content/Context;)V
    .registers 3

    .line 508
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 509
    const-string v1, "com.xiaopeng.qa.camera.SHOW_MANUAL"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 510
    invoke-static {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 511
    return-void
.end method

.method private showOverlayForDirection(Ljava/lang/String;)V
    .registers 8

    .line 2625
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoCalling:Z

    .line 2628
    const-string v1, "MANUAL"

    if-nez v0, :cond_5b

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5b

    .line 2631
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;

    if-eqz v2, :cond_1e

    invoke-virtual {v2}, Lcom/xiaopeng/qa/camera/SignalGate;->snapshot()Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    move-result-object v2

    iget-boolean v2, v2, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->narrowAssistActive:Z

    if-eqz v2, :cond_1e

    .line 2632
    const-string p1, "\u7a84\u8def\u8f85\u52a9\u52a8\u6001\u7a97\u53e3\u5728\u5c4f\uff0c\u6253\u706f\u6291\u5236\u4e0d\u5f39\u6d6e\u7a97"

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 2633
    return-void

    .line 2637
    :cond_1e
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;

    if-eqz v2, :cond_31

    invoke-virtual {v2}, Lcom/xiaopeng/qa/camera/SignalGate;->snapshot()Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    move-result-object v2

    iget v2, v2, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->gearLevel:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_31

    .line 2638
    const-string p1, "R \u6321\u8fdb\u884c\u4e2d\uff08gearLevel=3\uff09\uff0c\u6253\u706f\u6291\u5236\u4e0d\u5f39\u6d6e\u7a97"

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 2639
    return-void

    .line 2641
    :cond_31
    iget-wide v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->rExitSuppressUntilMs:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v2, v4

    .line 2642
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_5b

    .line 2643
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "R \u6321\u9000\u51fa\u5ef6\u65f6\u6291\u5236\u7a97\u53e3\u5185\uff08\u5269\u4f59 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "ms\uff09\uff0c\u6253\u706f\u4e0d\u5f39\u6d6e\u7a97"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 2644
    return-void

    .line 2649
    .line 2655
    :cond_5b
    if-nez v0, :cond_73

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastActiveDir:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_73

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-eqz v2, :cond_73

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz v2, :cond_73

    .line 2656
    const-string p1, "\u540c\u65b9\u5411\u4fe1\u53f7\u6301\u7eed\u4eae\u8d77\uff0c\u5ffd\u7565\u91cd\u590d\u89e6\u53d1\uff0c\u4e0d\u91cd\u53d1 AVM \u89c6\u89d2"

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 2657
    return-void

    .line 2664
    :cond_73
    if-nez v0, :cond_9f

    .line 2665
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoActiveDir:Ljava/lang/String;

    if-eqz v2, :cond_9a

    .line 2666
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6253\u706f/\u624b\u52a8\u63a5\u7ba1\u6d6e\u7a97\uff0c\u6e05\u7406 BSD \u5f52\u5c5e\u6807\u8bb0\uff08"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoActiveDir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 2667
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoActiveDir:Ljava/lang/String;

    .line 2669
    :cond_9a
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-direct {p0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideRedOverlayOn(Landroid/view/View;)V

    .line 2671
    :cond_9f
    if-nez v0, :cond_a3

    .line 2672
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastActiveDir:Ljava/lang/String;

    .line 2674
    :cond_a3
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    .line 2679
    iget-boolean v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditActive:Z

    if-eqz v2, :cond_be

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-eqz v2, :cond_be

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_be

    if-eqz v0, :cond_be

    .line 2680
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_be

    .line 2681
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->saveEditConfigInternal()V

    .line 2683
    :cond_be
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    .line 2686
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-eqz v2, :cond_cd

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_cd

    .line 2687
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyOverlayConfigForDirection()V

    .line 2691
    :cond_cd
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_118

    .line 2692
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getAvmBinding(Ljava/lang/String;)I

    move-result v0

    .line 2693
    const/4 v2, -0x1

    if-eq v0, v2, :cond_118

    .line 2694
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->avmModeActive:Z

    .line 2695
    iput v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->avmRefreshCount:I

    .line 2696
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-nez p1, :cond_eb

    .line 2697
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->startForegroundCompat()V

    .line 2698
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->ensureOverlay()V

    goto :goto_ee

    .line 2700
    :cond_eb
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->updateLabel()V

    .line 2706
    :goto_ee
    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sendAvmMode(I)V

    .line 2707
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz p1, :cond_111

    .line 2708
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->canReuseOpenedCamera()Z

    move-result p1

    if-eqz p1, :cond_10a

    .line 2709
    const-string p1, "\u76f8\u673a\u5df2\u6253\u5f00\u4e14\u753b\u9762\u6e90\u4e00\u81f4\uff0c\u8df3\u8fc7\u91cd\u5f00\uff0c\u4ec5\u91cd\u5efa\u9884\u89c8\u4f1a\u8bdd"

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 2710
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hasAnyPreviewTarget()Z

    move-result p1

    if-eqz p1, :cond_114

    .line 2711
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->createPreviewSession()V

    goto :goto_114

    .line 2714
    :cond_10a
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeCameraOnly()V

    .line 2715
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openCamera()V

    goto :goto_114

    .line 2720
    :cond_111
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openCamera()V

    .line 2723
    :cond_114
    :goto_114
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->syncTurnBsdRedOverlay()V

    .line 2724
    return-void

    .line 2727
    :cond_118
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->avmModeActive:Z

    .line 2728
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-nez v0, :cond_128

    .line 2729
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->startForegroundCompat()V

    .line 2730
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->ensureOverlay()V

    .line 2731
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openCamera()V

    goto :goto_148

    .line 2732
    :cond_128
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-nez v0, :cond_133

    .line 2734
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->startForegroundCompat()V

    .line 2735
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openCamera()V

    goto :goto_148

    .line 2736
    :cond_133
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openedDirection:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_145

    .line 2738
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->startForegroundCompat()V

    .line 2739
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeCameraOnly()V

    .line 2740
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openCamera()V

    goto :goto_148

    .line 2742
    :cond_145
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->updateLabel()V

    .line 2744
    :goto_148
    return-void
.end method

.method private showRedOverlayOn(Landroid/view/View;Ljava/lang/String;)V
    .registers 8

    .line 2508
    if-eqz p1, :cond_6f

    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRedOverlay:Z

    if-eqz v0, :cond_6f

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_b

    goto :goto_6f

    .line 2509
    :cond_b
    check-cast p1, Landroid/view/ViewGroup;

    .line 2510
    const-string v0, "bsd_red_overlay"

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_16

    return-void

    .line 2512
    :cond_16
    const-string v1, "RIGHT"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 2513
    new-instance v2, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;

    invoke-direct {v2, p0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;-><init>(Landroid/content/Context;Z)V

    .line 2514
    invoke-virtual {v2, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;->setTag(Ljava/lang/Object;)V

    .line 2515
    const v0, 0x7f03003a

    invoke-virtual {v2, v0, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;->setTag(ILjava/lang/Object;)V

    .line 2516
    const/4 p2, 0x0

    invoke-virtual {v2, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;->setClickable(Z)V

    .line 2517
    invoke-virtual {v2, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;->setFocusable(Z)V

    .line 2519
    new-instance p2, Lcom/xiaopeng/qa/camera/CameraOverlayService$16;

    invoke-direct {p2, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$16;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    invoke-virtual {v2, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 2526
    const/4 p2, 0x1

    invoke-virtual {v2, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;->setClipToOutline(Z)V

    .line 2528
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 2529
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v2, p2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 2533
    const/4 p1, 0x2

    new-array p2, p1, [F

    fill-array-data p2, :array_70

    const-string v0, "alpha"

    invoke-static {v2, v0, p2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p2

    .line 2534
    const-wide/16 v3, 0x2bc

    invoke-virtual {p2, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 2535
    invoke-virtual {p2, p1}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    .line 2536
    invoke-virtual {p2, v1}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 2537
    invoke-virtual {p2}, Landroid/animation/ObjectAnimator;->start()V

    .line 2538
    const p1, 0x7f030036

    invoke-virtual {v2, p1, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;->setTag(ILjava/lang/Object;)V

    .line 2539
    return-void

    .line 2508
    :cond_6f
    :goto_6f
    return-void

    :array_70
    .array-data 4
        0x3e800000    # 0.25f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static sideOf(Ljava/lang/String;)I
    .registers 2

    .line 3680
    const-string v0, "LEFT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x1

    goto :goto_15

    :cond_a
    const-string v0, "RIGHT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x2

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method private slotHost(Ljava/lang/String;)Landroid/view/View;
    .registers 3

    .line 1887
    const-string v0, "P"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    goto :goto_d

    :cond_b
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    :goto_d
    return-object p1
.end method

.method private slotLabelView(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 3

    .line 1895
    const-string v0, "P"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->labelView:Landroid/widget/TextView;

    goto :goto_d

    :cond_b
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightLabelView:Landroid/widget/TextView;

    :goto_d
    return-object p1
.end method

.method private slotTexture(Ljava/lang/String;)Landroid/view/TextureView;
    .registers 3

    .line 1891
    const-string v0, "P"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    goto :goto_d

    :cond_b
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightTextureView:Landroid/view/TextureView;

    :goto_d
    return-object p1
.end method

.method private snapToNearestEdge(Landroid/view/WindowManager$LayoutParams;)V
    .registers 9

    .line 3416
    if-eqz p1, :cond_85

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    if-nez v0, :cond_8

    goto/16 :goto_85

    .line 3417
    :cond_8
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 3418
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 3419
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 3420
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 3421
    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->dp(I)I

    move-result v2

    .line 3423
    int-to-float v3, v1

    const v4, 0x3da3d70a    # 0.08f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    .line 3424
    iget v4, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    sub-int/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    .line 3425
    iget v5, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v6, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    add-int/2addr v5, v6

    sub-int/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    .line 3426
    if-gt v4, v2, :cond_46

    if-gt v5, v2, :cond_46

    .line 3427
    if-gt v4, v5, :cond_40

    iput v3, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    goto :goto_52

    .line 3428
    :cond_40
    iget v3, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    sub-int/2addr v1, v3

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    goto :goto_52

    .line 3429
    :cond_46
    if-gt v4, v2, :cond_4b

    .line 3430
    iput v3, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    goto :goto_52

    .line 3431
    :cond_4b
    if-gt v5, v2, :cond_52

    .line 3432
    iget v3, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    sub-int/2addr v1, v3

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 3435
    :cond_52
    :goto_52
    int-to-float v0, v0

    const v1, 0x3f6b851f    # 0.92f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    .line 3436
    iget v1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    .line 3437
    iget v3, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iget v4, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    add-int/2addr v3, v4

    sub-int/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    .line 3438
    const/4 v4, 0x0

    if-gt v1, v2, :cond_78

    if-gt v3, v2, :cond_78

    .line 3439
    if-gt v1, v3, :cond_72

    iput v4, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_84

    .line 3440
    :cond_72
    iget v1, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    sub-int/2addr v0, v1

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_84

    .line 3441
    :cond_78
    if-gt v1, v2, :cond_7d

    .line 3442
    iput v4, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_84

    .line 3443
    :cond_7d
    if-gt v3, v2, :cond_84

    .line 3444
    iget v1, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    sub-int/2addr v0, v1

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 3446
    :cond_84
    :goto_84
    return-void

    .line 3416
    :cond_85
    :goto_85
    return-void
.end method

.method private startForegroundCompat()V
    .registers 6

    .line 981
    nop

    .line 982
    new-instance v0, Landroid/app/Notification$Builder;

    const-string v1, "cameraassist_overlay"

    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 984
    const-string v1, "CameraAssist"

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 985
    sget-object v2, Lcom/xiaopeng/qa/camera/CameraOverlayService;->linkActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_19

    const-string v2, "\u8054\u52a8\u8f6e\u8be2\u8fd0\u884c\u4e2d \u00b7 \u8f6c\u5411\u706f\u5f39\u7a97\u5c31\u7eea"

    goto :goto_1b

    .line 986
    :cond_19
    const-string v2, "\u4fa7\u8fb9\u6444\u50cf\u5934\u9884\u89c8\u8fd0\u884c\u4e2d"

    .line 985
    :goto_1b
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 987
    const v2, 0x7f020003

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 988
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    .line 989
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lcom/p7/addons/SettingsActivity;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 990
    const/4 v3, 0x0

    const/high16 v4, 0x4000000

    invoke-static {p0, v3, v1, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 991
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 992
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 993
    nop

    .line 994
    const/16 v1, 0x40

    invoke-virtual {p0, v2, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->startForeground(ILandroid/app/Notification;I)V

    .line 999
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->startMainWatchdog()V

    .line 1000
    return-void
.end method

.method public static startLink(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 5

    .line 492
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 493
    const-string v1, "com.xiaopeng.qa.camera.START_LINK"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 494
    const-string v1, "host"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 495
    const-string p1, "port"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 496
    invoke-static {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 497
    return-void
.end method

.method private startLinkInternal(Ljava/lang/String;I)V
    .registers 9

    .line 866
    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->linkActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    const-string v2, ":"

    if-eqz v1, :cond_29

    .line 868
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8054\u52a8\u5df2\u5728\u8fd0\u884c\uff0c\u66f4\u65b0 ADB \u53c2\u6570 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 869
    return-void

    .line 871
    :cond_29
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readRawAdbKey()[B

    move-result-object v1

    .line 872
    array-length v3, v1

    if-nez v3, :cond_36

    .line 873
    const-string p1, "\u5185\u7f6e\u5bc6\u94a5\u8bfb\u53d6\u5931\u8d25\uff0c\u65e0\u6cd5\u5efa\u7acb ADB \u8fde\u63a5"

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 874
    return-void

    .line 877
    :cond_36
    :try_start_36
    new-instance v3, Lcom/xiaopeng/qa/camera/AdbClient;

    invoke-direct {v3, p1, p2, v1}, Lcom/xiaopeng/qa/camera/AdbClient;-><init>(Ljava/lang/String;I[B)V

    iput-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->adb:Lcom/xiaopeng/qa/camera/AdbClient;

    .line 878
    new-instance v1, Lcom/xiaopeng/qa/camera/SignalMonitor;

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->adb:Lcom/xiaopeng/qa/camera/AdbClient;

    const-wide/16 v4, 0x12c

    invoke-direct {v1, v3, p0, v4, v5}, Lcom/xiaopeng/qa/camera/SignalMonitor;-><init>(Lcom/xiaopeng/qa/camera/AdbClient;Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;J)V

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->monitor:Lcom/xiaopeng/qa/camera/SignalMonitor;

    .line 879
    invoke-virtual {v1}, Lcom/xiaopeng/qa/camera/SignalMonitor;->start()Z

    move-result v1

    if-eqz v1, :cond_b0

    .line 880
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 882
    const-string v0, "cameraassist"

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "link_enabled"

    .line 883
    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "host"

    .line 884
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "port"

    .line 885
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 888
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;

    if-eqz v0, :cond_7b

    .line 889
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->adb:Lcom/xiaopeng/qa/camera/AdbClient;

    invoke-virtual {v0, v1}, Lcom/xiaopeng/qa/camera/SignalGate;->start(Lcom/xiaopeng/qa/camera/AdbClient;)Z

    .line 892
    :cond_7b
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdWarningEnabled:Z

    if-eqz v0, :cond_86

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sideWarning:Lcom/xiaopeng/qa/camera/SideWarning;

    if-eqz v0, :cond_86

    .line 893
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SideWarning;->attach()V

    .line 895
    :cond_86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8054\u52a8\u5df2\u5f00\u542f\uff0cADB \u8f6e\u8be2\u542f\u52a8 ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 896
    const-string p1, "\u8054\u52a8\u8f6e\u8be2\u8fd0\u884c\u4e2d \u00b7 \u8f6c\u5411\u706f\u5f39\u7a97\u5c31\u7eea"

    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->updateNotificationText(Ljava/lang/String;)V

    goto :goto_ba

    .line 898
    :cond_b0
    const-string p1, "\u65e7\u8f6e\u8be2\u7ebf\u7a0b\u4ecd\u5728\u9000\u51fa\uff08Socket read \u6700\u957f 15s\uff09\uff0c\u8bf7\u7a0d\u540e\u91cd\u65b0\u5f00\u542f\u8054\u52a8"

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 899
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->adb:Lcom/xiaopeng/qa/camera/AdbClient;

    .line 900
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->monitor:Lcom/xiaopeng/qa/camera/SignalMonitor;
    :try_end_ba
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_ba} :catch_bb

    .line 904
    :goto_ba
    goto :goto_d6

    .line 902
    :catch_bb
    move-exception p1

    .line 903
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u521d\u59cb\u5316\u5931\u8d25: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 905
    :goto_d6
    return-void
.end method

.method private startMainWatchdog()V
    .registers 6

    .line 1007
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->svcWatchdogStarted:Z

    if-eqz v0, :cond_5

    return-void

    .line 1008
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->svcWatchdogStarted:Z

    .line 1009
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainLoopTickMs:J

    .line 1010
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainTick:Ljava/lang/Runnable;

    const-wide/16 v3, 0x7d0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1011
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/xiaopeng/qa/camera/CameraOverlayService$6;

    invoke-direct {v2, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$6;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    const-string v3, "svc-watchdog"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1041
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1042
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 1043
    return-void
.end method

.method private startPFrameProbe()V
    .registers 5

    .line 5382
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeRunning:Z

    if-eqz v0, :cond_5

    return-void

    .line 5383
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeRunning:Z

    .line 5384
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeWatchdog:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 5385
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeRunning:Z

    .line 5386
    const-string v0, "\u4e3b\u7a97\u63a2\u9488\u542f\u52a8\u5931\u8d25\uff08\u4e3b\u7ebf\u7a0b Handler \u62d2\u7edd\u6295\u9012\uff09"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 5387
    return-void

    .line 5389
    :cond_1d
    const-string v0, "\u4e3b\u7a97\u63a2\u9488\u5df2\u542f\u52a8\uff08\u5468\u671f 5s\uff09"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 5390
    return-void
.end method

.method private startRelayWatchdog()V
    .registers 5

    .line 5427
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;

    if-nez v0, :cond_5

    return-void

    .line 5428
    :cond_5
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayStallWatchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 5429
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayStallWatchdog:Ljava/lang/Runnable;

    const-wide/16 v2, 0x320

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 5431
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->startPFrameProbe()V

    .line 5432
    return-void
.end method

.method private startSession(Ljava/util/ArrayList;Ljava/lang/String;I)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/Surface;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 5676
    :try_start_0
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    .line 5677
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v0

    .line 5678
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/Surface;

    .line 5679
    invoke-virtual {v0, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    .line 5680
    goto :goto_b

    .line 5681
    :cond_1b
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 5682
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    new-instance v2, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;

    invoke-direct {v2, p0, p3, p2, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;ILjava/lang/String;Landroid/hardware/camera2/CaptureRequest$Builder;)V

    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;

    invoke-virtual {v1, p1, v2, p2}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_30} :catch_31

    .line 5769
    goto :goto_80

    .line 5758
    :catch_31
    move-exception p1

    .line 5763
    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreating:Z

    .line 5764
    const-wide/16 p2, 0x0

    iput-wide p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreatingSinceMs:J

    .line 5765
    const-string p2, ""

    iput-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;

    .line 5766
    const-string p2, "CameraAssist"

    const-string p3, "createCaptureSession failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 5767
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u4f1a\u8bdd\u521b\u5efa\u5f02\u5e38\uff0c\u5df2\u590d\u4f4d\u91cd\u5efa\u6807\u5fd7\uff1a"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 5768
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "createCaptureSession "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->recoverOverlayTexture(Ljava/lang/String;)V

    .line 5770
    :goto_80
    return-void
.end method

.method public static stopLink(Landroid/content/Context;)V
    .registers 3

    .line 501
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 502
    const-string v1, "com.xiaopeng.qa.camera.STOP_LINK"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 503
    invoke-static {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 504
    return-void
.end method

.method private stopLinkInternal()V
    .registers 4

    .line 909
    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->linkActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 911
    const-string v0, "cameraassist"

    invoke-virtual {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 912
    const-string v2, "link_enabled"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 913
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->monitor:Lcom/xiaopeng/qa/camera/SignalMonitor;

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    .line 914
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SignalMonitor;->stop()V

    .line 915
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->monitor:Lcom/xiaopeng/qa/camera/SignalMonitor;

    .line 918
    :cond_23
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;

    if-eqz v0, :cond_2a

    .line 919
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SignalGate;->stop()V

    .line 921
    :cond_2a
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sideWarning:Lcom/xiaopeng/qa/camera/SideWarning;

    if-eqz v0, :cond_31

    .line 922
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SideWarning;->detach()V

    .line 924
    :cond_31
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->adb:Lcom/xiaopeng/qa/camera/AdbClient;

    if-eqz v0, :cond_37

    .line 925
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->adb:Lcom/xiaopeng/qa/camera/AdbClient;

    .line 927
    :cond_37
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideOverlayAndCamera()V

    .line 928
    const-string v0, "\u8054\u52a8\u5df2\u5173\u95ed\uff0c\u8f6e\u8be2\u505c\u6b62"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 929
    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->manualVisible:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_4a

    .line 930
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->stopSelfInternal()V

    .line 932
    :cond_4a
    return-void
.end method

.method private stopSelfInternal()V
    .registers 2

    .line 936
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideOverlayAndCamera()V

    .line 939
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->resetSlotStateOnStop()V

    .line 940
    nop

    .line 941
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->stopForeground(I)V

    .line 945
    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->stopSelf()V

    .line 946
    return-void
.end method

.method private syncAvmMode(Ljava/lang/String;)V
    .registers 4

    .line 1859
    if-nez p1, :cond_15

    .line 1860
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastSentAvmMode:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_c

    .line 1861
    const-string p1, "AVM \u4e0b\u53d1\u590d\u4f4d\uff1a\u65e0\u6d3b\u8dc3\u69fd\u4f4d"

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1863
    :cond_c
    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastSentAvmMode:I

    .line 1864
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastAvmLeadSide:Ljava/lang/String;

    .line 1865
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->avmModeActive:Z

    .line 1866
    return-void

    .line 1868
    :cond_15
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->avmModeActive:Z

    .line 1869
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastAvmLeadSide:Ljava/lang/String;

    invoke-static {p1, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sameStr(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    .line 1870
    xor-int/2addr v0, v1

    const/16 v1, 0x8

    if-nez v0, :cond_28

    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastSentAvmMode:I

    if-ne v0, v1, :cond_28

    .line 1871
    return-void

    .line 1873
    :cond_28
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastAvmLeadSide:Ljava/lang/String;

    .line 1874
    iput v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastSentAvmMode:I

    .line 1875
    invoke-direct {p0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sendAvmMode(I)V

    .line 1876
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AVM \u4e0b\u53d1 display-mode=8\uff08lead="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\uff09"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1877
    return-void
.end method

.method public static syncBsdToTurn(Landroid/content/Context;)V
    .registers 3

    .line 648
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 649
    const-string v1, "com.xiaopeng.qa.camera.SYNC_BSD_TO_TURN"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 650
    invoke-static {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 651
    return-void
.end method

.method private syncBsdToTurnInternal()V
    .registers 14

    .line 6965
    const-string v0, "cameraassist"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 6966
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 6967
    const-string v3, "left_"

    const-string v4, "right_"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 6968
    const-string v4, "bsd_left_"

    const-string v5, "bsd_right_"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 6969
    const-string v5, "overlay_w"

    const-string v6, "overlay_h"

    const-string v7, "overlay_pos_x"

    const-string v8, "overlay_pos_y"

    const-string v9, "cam_scale"

    const-string v10, "pan_x"

    const-string v11, "pan_y"

    const-string v12, "camera_id"

    filled-new-array/range {v5 .. v12}, [Ljava/lang/String;

    move-result-object v5

    .line 6971
    move v6, v1

    :goto_30
    const/4 v7, 0x2

    if-ge v6, v7, :cond_15a

    .line 6972
    move v7, v1

    :goto_34
    const/16 v8, 0x8

    if-ge v7, v8, :cond_13d

    aget-object v8, v5, v7

    .line 6973
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v10, v3, v6

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0, v9}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_139

    .line 6974
    const-string v9, "overlay_pos_x"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_10c

    const-string v9, "overlay_pos_y"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_65

    goto/16 :goto_10c

    .line 6976
    :cond_65
    const-string v9, "overlay_w"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_de

    const-string v9, "overlay_h"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_76

    goto :goto_de

    .line 6978
    :cond_76
    const-string v9, "camera_id"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_af

    .line 6979
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v10, v4, v6

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v11, v3, v6

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v10, "8"

    invoke-interface {v0, v8, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v2, v9, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_139

    .line 6981
    :cond_af
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v10, v4, v6

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v11, v3, v6

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x0

    invoke-interface {v0, v8, v10}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v8

    invoke-interface {v2, v9, v8}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    goto :goto_139

    .line 6977
    :cond_de
    :goto_de
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v10, v4, v6

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v11, v3, v6

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    invoke-interface {v2, v9, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_139

    .line 6975
    :cond_10c
    :goto_10c
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v10, v4, v6

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v11, v3, v6

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    invoke-interface {v2, v9, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 6972
    :cond_139
    :goto_139
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_34

    .line 6985
    :cond_13d
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v8, v4, v6

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "overlay_pos_recorded"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x1

    invoke-interface {v2, v7, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 6971
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_30

    .line 6987
    :cond_15a
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6988
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditLeft:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v0, :cond_164

    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->reloadFromPrefs()V

    .line 6989
    :cond_164
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditRight:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v0, :cond_16b

    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->reloadFromPrefs()V

    .line 6990
    :cond_16b
    const-string v0, "BSD \u9884\u8b66\u6d6e\u7a97\u5df2\u540c\u6b65\u8f6c\u5411\u706f\u6d6e\u7a97\u914d\u7f6e\uff08\u5de6\u5bf9\u5de6/\u53f3\u5bf9\u53f3\uff1a\u4f4d\u7f6e/\u5927\u5c0f/\u753b\u9762/cameraId\uff09"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 6991
    return-void
.end method

.method private syncSlotLpFromPrefs(Ljava/lang/String;)V
    .registers 13

    .line 6836
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotHost(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 6837
    if-nez v0, :cond_7

    return-void

    .line 6838
    :cond_7
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 6839
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 6840
    invoke-direct {p0, p1, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readSlotGeo(Ljava/lang/String;Landroid/util/DisplayMetrics;)[I

    move-result-object v1

    .line 6841
    const-string v2, "P"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v3, :cond_33

    .line 6842
    aget v3, v1, v7

    aget v8, v1, v6

    aget v9, v1, v5

    aget v10, v1, v4

    filled-new-array {v3, v8, v9, v10}, [I

    move-result-object v3

    iput-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastPGeom:[I

    .line 6844
    :cond_33
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/view/WindowManager$LayoutParams;

    .line 6845
    aget v7, v1, v7

    iput v7, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 6846
    aget v6, v1, v6

    iput v6, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 6848
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4c

    iget-boolean v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPShown:Z

    if-eqz v2, :cond_58

    goto :goto_50

    :cond_4c
    iget-boolean v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSShown:Z

    if-eqz v2, :cond_58

    .line 6849
    :goto_50
    aget v2, v1, v5

    iput v2, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 6850
    aget v1, v1, v4

    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 6853
    :cond_58
    :try_start_58
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v1, v0, v3}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_5d} :catch_5e

    .line 6855
    goto :goto_5f

    .line 6854
    :catch_5e
    move-exception v0

    .line 6856
    :goto_5f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u69fd\u4f4d\u5185\u5b58\u51e0\u4f55\u5df2\u540c\u6b65["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "] pos=("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 6857
    return-void
.end method

.method private syncSlotRedFrame(Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 2126
    if-nez p2, :cond_3

    return-void

    .line 2127
    :cond_3
    const-string v0, "RIGHT"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->rawBsdRight:Z

    goto :goto_10

    :cond_e
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->rawBsdLeft:Z

    .line 2128
    :goto_10
    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRedOverlay:Z

    if-eqz v1, :cond_20

    const-string v1, "TURN"

    invoke-virtual {v1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_20

    if-eqz v0, :cond_20

    const/4 p4, 0x1

    goto :goto_21

    :cond_20
    const/4 p4, 0x0

    .line 2129
    :goto_21
    const-string v0, "bsd_red_overlay"

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 2130
    const-string v1, "BSD \u53d8\u9053\u63d0\u9192["

    if-eqz p4, :cond_90

    .line 2132
    if-eqz v0, :cond_3e

    const p4, 0x7f03003a

    invoke-virtual {v0, p4}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_3e

    .line 2133
    invoke-direct {p0, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideRedOverlayOn(Landroid/view/View;)V

    .line 2134
    const/4 v0, 0x0

    .line 2136
    :cond_3e
    if-nez v0, :cond_af

    .line 2137
    invoke-direct {p0, p2, p3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->showRedOverlayOn(Landroid/view/View;Ljava/lang/String;)V

    .line 2139
    iget-boolean p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->soundAlertEnabled:Z

    if-eqz p2, :cond_51

    .line 2140
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->ensureSoundAlert()V

    .line 2141
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->soundAlert:Lcom/xiaopeng/qa/camera/SoundAlert;

    if-eqz p2, :cond_51

    invoke-virtual {p2, p3}, Lcom/xiaopeng/qa/camera/SoundAlert;->play(Ljava/lang/String;)V

    .line 2143
    :cond_51
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "]\uff1a"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "LEFT"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6f

    const-string p2, "\u5de6"

    goto :goto_71

    :cond_6f
    const-string p2, "\u53f3"

    :goto_71
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u4fa7\u540e\u65b9\u76f2\u533a\u6709\u8f66\uff0c\u6d6e\u7a97\u53e0\u52a0\u7ea2\u8272\u6e10\u53d8\u5149\u5e26"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 2145
    iget-boolean p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->soundAlertEnabled:Z

    if-eqz p2, :cond_82

    const-string p2, " + \u6ef4\u58f0\u63d0\u9192"

    goto :goto_84

    :cond_82
    const-string p2, ""

    :goto_84
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2143
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    goto :goto_af

    .line 2147
    :cond_90
    if-eqz v0, :cond_af

    .line 2148
    invoke-direct {p0, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideRedOverlayOn(Landroid/view/View;)V

    .line 2149
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "]\uff1a\u79fb\u9664\u7ea2\u8272\u5149\u5e26"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 2151
    :cond_af
    :goto_af
    return-void
.end method

.method public static syncSlotSize(Landroid/content/Context;)V
    .registers 3

    .line 626
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 627
    const-string v1, "com.xiaopeng.qa.camera.SYNC_BSD_TO_TURN"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 628
    invoke-static {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->safeStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 629
    return-void
.end method

.method private syncSlotSizeInternal()V
    .registers 7

    .line 6861
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 6862
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 6863
    const-string v1, "P"

    invoke-direct {p0, v1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readSlotGeo(Ljava/lang/String;Landroid/util/DisplayMetrics;)[I

    move-result-object v0

    .line 6864
    const-string v1, "cameraassist"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 6865
    const-string v3, "pb_overlay_w"

    aget v4, v0, v2

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 6866
    const/4 v3, 0x1

    aget v4, v0, v3

    const-string v5, "pb_overlay_h"

    invoke-interface {v1, v5, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 6867
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6868
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightOverlayView:Landroid/view/View;

    if-eqz v1, :cond_43

    .line 6869
    const-string v4, "S"

    invoke-direct {p0, v4, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applySlotGeometry(Ljava/lang/String;Landroid/view/View;)V

    .line 6870
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSSide:Ljava/lang/String;

    if-nez v1, :cond_40

    const-string v1, "RIGHT"

    :cond_40
    invoke-direct {p0, v4, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applySlotTransform(Ljava/lang/String;Ljava/lang/String;)V

    .line 6872
    :cond_43
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotEditS:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v1, :cond_4a

    invoke-virtual {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->reloadFromPrefs()V

    .line 6873
    :cond_4a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u4e00\u952e\u540c\u6b65\u5927\u5c0f\uff1a\u6b21\u7ea7\u7a97 S \u5df2\u540c\u6b65\u4e3a "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v2, v0, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v0, v0, v3

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 6874
    return-void
.end method

.method private syncTurnBsdGlow()V
    .registers 5

    .line 2167
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRedOverlay:Z

    if-nez v0, :cond_5

    return-void

    .line 2168
    :cond_5
    const-string v0, "P"

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotHost(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPType:Ljava/lang/String;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->syncSlotRedFrame(Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 2169
    const-string v0, "S"

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotHost(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSSide:Ljava/lang/String;

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSType:Ljava/lang/String;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->syncSlotRedFrame(Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 2170
    return-void
.end method

.method private syncTurnBsdRedOverlay()V
    .registers 5

    .line 2580
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-eqz v0, :cond_8e

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    if-eqz v0, :cond_8e

    const-string v1, "MANUAL"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto/16 :goto_8e

    .line 2581
    :cond_12
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoActiveDir:Ljava/lang/String;

    if-eqz v0, :cond_17

    return-void

    .line 2582
    :cond_17
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRedOverlay:Z

    if-nez v0, :cond_1c

    return-void

    .line 2583
    :cond_1c
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;

    if-nez v0, :cond_21

    return-void

    .line 2584
    :cond_21
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SignalGate;->snapshot()Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    move-result-object v0

    .line 2585
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    const-string v2, "LEFT"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_32

    iget-boolean v0, v0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdLeft:Z

    goto :goto_34

    :cond_32
    iget-boolean v0, v0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdRight:Z

    .line 2586
    :goto_34
    if-eqz v0, :cond_88

    .line 2587
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    const-string v1, "bsd_red_overlay"

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 2588
    if-eqz v0, :cond_55

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    const v3, 0x7f03003a

    invoke-virtual {v0, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_55

    .line 2589
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideRedOverlayOn(Landroid/view/View;)V

    .line 2590
    const/4 v0, 0x0

    .line 2592
    :cond_55
    if-nez v0, :cond_87

    .line 2593
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->showRedOverlayOn(Landroid/view/View;Ljava/lang/String;)V

    .line 2594
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BSD \u53d8\u9053\u63d0\u9192: \u6253"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_74

    const-string v1, "\u5de6"

    goto :goto_76

    :cond_74
    const-string v1, "\u53f3"

    :goto_76
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u8f6c\u5411\u706f\u6d6e\u7a97\u663e\u793a\u671f\u95f4\u5bf9\u5e94\u4fa7 BSD \u5df2\u6709\u8f66\uff0c\u53e0\u52a0\u7ea2\u8272\u6e10\u53d8\u5149\u5e26"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 2597
    :cond_87
    goto :goto_8d

    .line 2598
    :cond_88
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideRedOverlayOn(Landroid/view/View;)V

    .line 2600
    :goto_8d
    return-void

    .line 2580
    :cond_8e
    :goto_8e
    return-void
.end method

.method private toggleEditMode()V
    .registers 6

    .line 3463
    const-string v0, "MANUAL"

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b5

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;

    if-nez v0, :cond_10

    goto/16 :goto_b5

    .line 3464
    :cond_10
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->editMode:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    .line 3465
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->saveEditConfigInternal()V

    .line 3466
    invoke-direct {p0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->setEditMode(Z)V

    .line 3467
    const-string v0, "\u7f16\u8f91\u6a21\u5f0f\u9000\u51fa\uff0c\u914d\u7f6e\u5df2\u4fdd\u5b58"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    goto/16 :goto_b4

    .line 3469
    :cond_22
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readCamScale()F

    move-result v0

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->camScale:F

    .line 3470
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readPanX()F

    move-result v0

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->panX:F

    .line 3471
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->readPanY()F

    move-result v0

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->panY:F

    .line 3473
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    const-string v2, "LEFT"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    const-string v0, "left_"

    goto :goto_43

    :cond_41
    const-string v0, "right_"

    .line 3474
    :goto_43
    const-string v3, "cameraassist"

    invoke-virtual {p0, v3, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "cam_scale"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_92

    .line 3475
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 3476
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 3477
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    const v1, 0x3ecccccd    # 0.4f

    mul-float/2addr v0, v1

    .line 3478
    const/high16 v1, 0x41100000    # 9.0f

    mul-float/2addr v1, v0

    const/high16 v3, 0x41800000    # 16.0f

    div-float/2addr v1, v3

    .line 3479
    const/high16 v3, 0x40000000    # 2.0f

    iput v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->camScale:F

    .line 3480
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8a

    goto :goto_8b

    :cond_8a
    neg-float v0, v0

    :goto_8b
    div-float/2addr v0, v3

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->panX:F

    .line 3481
    neg-float v0, v1

    div-float/2addr v0, v3

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->panY:F

    .line 3483
    :cond_92
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->setEditMode(Z)V

    .line 3484
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7f16\u8f91\u6a21\u5f0f\u8fdb\u5165\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09\uff0c\u53cc\u51fb\u4fdd\u5b58\u9000\u51fa"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 3486
    :goto_b4
    return-void

    .line 3463
    :cond_b5
    :goto_b5
    return-void
.end method

.method private tryCamera1Fallback()V
    .registers 7

    .line 1406
    const-string v0, "cameraassist"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "camera1_fallback"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_10

    .line 1407
    return-void

    .line 1409
    :cond_10
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    const-string v1, "CameraAssist"

    if-eqz v0, :cond_4c

    invoke-virtual {v0}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    if-nez v0, :cond_1d

    goto :goto_4c

    .line 1414
    :cond_1d
    const/4 v0, 0x0

    :try_start_1e
    new-instance v2, Lcom/xiaopeng/qa/camera/Camera1Preview;

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->textureView:Landroid/view/TextureView;

    invoke-virtual {v3}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v3

    const/16 v4, 0x500

    const/16 v5, 0x2d0

    invoke-direct {v2, v3, v4, v5}, Lcom/xiaopeng/qa/camera/Camera1Preview;-><init>(Landroid/graphics/SurfaceTexture;II)V

    iput-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->camera1Preview:Lcom/xiaopeng/qa/camera/Camera1Preview;

    .line 1415
    invoke-virtual {v2}, Lcom/xiaopeng/qa/camera/Camera1Preview;->open()Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 1416
    const-string v2, "Camera2 \u6253\u5f00\u5931\u8d25\uff0c\u5df2\u56de\u9000 Camera1 \u9884\u89c8\uff08Phase 2 \u9a8c\u8bc1\u6001\uff09"

    invoke-static {v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    goto :goto_42

    .line 1418
    :cond_3b
    const-string v2, "Camera1 \u56de\u9000\u5931\u8d25\uff0c\u6d6e\u7a97\u4ec5\u4fdd\u7559\u9759\u6001\u753b\u9762"

    invoke-static {v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1419
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->camera1Preview:Lcom/xiaopeng/qa/camera/Camera1Preview;
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_42} :catch_43

    .line 1424
    :goto_42
    goto :goto_4b

    .line 1421
    :catch_43
    move-exception v2

    .line 1422
    const-string v3, "camera1 fallback error"

    invoke-static {v1, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1423
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->camera1Preview:Lcom/xiaopeng/qa/camera/Camera1Preview;

    .line 1425
    :goto_4b
    return-void

    .line 1410
    :cond_4c
    :goto_4c
    const-string v0, "camera1 fallback: textureView not ready"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1411
    return-void
.end method

.method private varargs tryInvokeSet(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Z
    .registers 6

    .line 4592
    const-string v0, "CameraAssist"

    :try_start_2
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {p1, v1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 4593
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AVM: setCmdControlParameters \u547d\u4e2d\u91cd\u8f7d "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->buildMethodSig(Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_21} :catch_23

    .line 4594
    const/4 p1, 0x1

    return p1

    .line 4595
    :catch_23
    move-exception p2

    .line 4596
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AVM: setCmdControlParameters \u91cd\u8f7d "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->buildMethodSig(Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u8c03\u7528\u5931\u8d25: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4598
    const/4 p1, 0x0

    return p1
.end method

.method private updateCameraForSlots()V
    .registers 6

    .line 1802
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;

    if-eqz v0, :cond_5

    goto :goto_7

    :cond_5
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSSide:Ljava/lang/String;

    .line 1805
    :goto_7
    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerActive:Z

    .line 1806
    const/4 v2, 0x1

    if-eqz v0, :cond_32

    if-eqz v1, :cond_32

    .line 1807
    iget v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerReuseCount:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerReuseCount:I

    .line 1808
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cancelCameraLinger()V

    .line 1809
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5ef6\u8fdf\u7a97\u53e3\u5185\u590d\u89e6\u53d1\uff08lead="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uff09\uff1a\u53d6\u6d88\u91ca\u653e\u8ba1\u65f6\uff0c\u590d\u7528\u5df2\u5c31\u7eea\u7684\u76f8\u673a\u4e0e\u4f1a\u8bdd"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1814
    :cond_32
    const/4 v3, 0x0

    if-eqz v0, :cond_3b

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastAvmLeadSide:Ljava/lang/String;

    if-nez v4, :cond_3b

    move v4, v2

    goto :goto_3c

    :cond_3b
    move v4, v3

    .line 1815
    :goto_3c
    if-eqz v4, :cond_41

    .line 1816
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->resetAvmSendMemo()V

    .line 1818
    :cond_41
    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->syncAvmMode(Ljava/lang/String;)V

    .line 1819
    if-nez v0, :cond_5d

    .line 1822
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz v0, :cond_4c

    move v0, v2

    goto :goto_4d

    :cond_4c
    move v0, v3

    .line 1823
    :goto_4d
    if-eqz v0, :cond_5c

    .line 1824
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->canLingerCamera()Z

    move-result v1

    if-eqz v1, :cond_59

    .line 1826
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->scheduleCameraLinger()V

    goto :goto_5c

    .line 1830
    :cond_59
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeCameraOnly()V

    .line 1833
    .line 1838
    :cond_5c
    :goto_5c
    return-void

    .line 1840
    :cond_5d
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-nez v2, :cond_65

    .line 1841
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openCamera()V

    goto :goto_a9

    .line 1843
    :cond_65
    if-eqz v4, :cond_a4

    .line 1844
    const-string v2, "\uff09"

    if-eqz v1, :cond_86

    .line 1845
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6253\u706f/\u9884\u8b66\u91cd\u65b0\u62c9\u8d77\uff08\u5ef6\u8fdf\u7a97\u53e3\u5185\uff09\uff1a\u5df2\u91cd\u4e0b\u53d1 display-mode\uff0c\u4f1a\u8bdd\u4ecd\u6709\u6548\u4e0d\u91cd\u5efa\uff08lead="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    goto :goto_a4

    .line 1848
    :cond_86
    const-string v1, ""

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;

    .line 1849
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6253\u706f/\u9884\u8b66\u91cd\u65b0\u62c9\u8d77\uff1a\u5df2\u91cd\u4e0b\u53d1 display-mode \u5e76\u5f3a\u5236\u91cd\u5efa\u9884\u89c8\u4f1a\u8bdd\uff08lead="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1852
    :cond_a4
    :goto_a4
    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->requestSessionRebuild(J)V

    .line 1854
    .line 1855
    :goto_a9
    return-void
.end method

.method private updateLabel()V
    .registers 4

    .line 3221
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->labelView:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 3222
    :cond_5
    const-string v0, "MANUAL"

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 3223
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->labelView:Landroid/widget/TextView;

    const-string v1, "\u624b\u52a8\u9884\u89c8 \u00b7 \u53ef\u62d6\u52a8"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3224
    return-void

    .line 3226
    :cond_17
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;

    if-eqz v0, :cond_1c

    goto :goto_22

    :cond_1c
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->normSide(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3227
    :goto_22
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPType:Ljava/lang/String;

    if-eqz v1, :cond_27

    goto :goto_29

    :cond_27
    const-string v1, "TURN"

    .line 3228
    :goto_29
    const-string v2, "P"

    invoke-direct {p0, v2, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->updateSlotLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3229
    return-void
.end method

.method private updateNotificationText(Ljava/lang/String;)V
    .registers 6

    .line 967
    nop

    .line 968
    new-instance v0, Landroid/app/Notification$Builder;

    const-string v1, "cameraassist_overlay"

    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 970
    const-string v1, "CameraAssist"

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 971
    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 972
    const v1, 0x7f020003

    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 973
    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    .line 974
    new-instance p1, Landroid/content/Intent;

    const-class v2, Lcom/p7/addons/SettingsActivity;

    invoke-direct {p1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 975
    const/4 v2, 0x0

    const/high16 v3, 0x4000000

    invoke-static {p0, v2, p1, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 976
    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 977
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->startForeground(ILandroid/app/Notification;)V

    .line 978
    return-void
.end method

.method private updateSlotLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 2113
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotLabelView(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    .line 2114
    if-nez p1, :cond_7

    return-void

    .line 2115
    :cond_7
    const-string v0, "LEFT"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    .line 2116
    const-string v0, "TURN"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_20

    .line 2117
    if-eqz p2, :cond_1a

    const-string p2, "\u5de6\u8f6c\u5411 \u00b7 AVM \u89c6\u89d2"

    goto :goto_1c

    :cond_1a
    const-string p2, "\u53f3\u8f6c\u5411 \u00b7 AVM \u89c6\u89d2"

    :goto_1c
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2a

    .line 2119
    :cond_20
    if-eqz p2, :cond_25

    const-string p2, "BSD \u5de6\u9884\u8b66"

    goto :goto_27

    :cond_25
    const-string p2, "BSD \u53f3\u9884\u8b66"

    :goto_27
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2121
    :goto_2a
    return-void
.end method

.method private writeAvmDisplayMode(Ljava/lang/Object;I)Z
    .registers 12

    .line 4613
    const-string v0, "display-mode"

    const-string v1, "CameraAssist"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 4615
    const/4 v3, 0x0

    const/4 v4, 0x1

    :try_start_a
    const-string v5, "setAvmDisplayMode"

    new-array v6, v4, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v3

    invoke-virtual {v2, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 4616
    new-array v6, v4, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v3

    invoke-virtual {v5, p1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 4617
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "AVM: \u4f18\u5148\u7ea71 setAvmDisplayMode(int) \u8c03\u7528\u6210\u529f = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_37} :catch_38

    .line 4618
    return v4

    .line 4619
    :catch_38
    move-exception v5

    .line 4620
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "AVM: \u4f18\u5148\u7ea71 setAvmDisplayMode(int) \u5931\u8d25: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4623
    const/4 v5, 0x2

    :try_start_50
    const-string v6, "set"

    new-array v7, v5, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    aput-object v8, v7, v3

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v4

    invoke-virtual {v2, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 4624
    new-array v7, v5, [Ljava/lang/Object;

    aput-object v0, v7, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v4

    invoke-virtual {v6, p1, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 4625
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "AVM: \u4f18\u5148\u7ea72 set(String,int) \u8c03\u7528\u6210\u529f display-mode="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_83
    .catch Ljava/lang/Exception; {:try_start_50 .. :try_end_83} :catch_84

    .line 4626
    return v4

    .line 4627
    :catch_84
    move-exception v6

    .line 4628
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "AVM: \u4f18\u5148\u7ea72 set(String,int) \u5931\u8d25: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4631
    :try_start_9b
    const-string v6, "put"

    new-array v7, v5, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    aput-object v8, v7, v3

    const-class v8, Ljava/lang/String;

    aput-object v8, v7, v4

    invoke-virtual {v2, v6, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 4632
    invoke-virtual {v2, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 4633
    new-array v5, v5, [Ljava/lang/Object;

    aput-object v0, v5, v3

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v5, v4

    invoke-virtual {v2, p1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 4634
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "AVM: \u4f18\u5148\u7ea73 \u79c1\u6709 put(String,String) \u8c03\u7528\u6210\u529f display-mode="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d1
    .catch Ljava/lang/Exception; {:try_start_9b .. :try_end_d1} :catch_d2

    .line 4635
    return v4

    .line 4636
    :catch_d2
    move-exception p1

    .line 4637
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "AVM: \u4f18\u5148\u7ea73 \u79c1\u6709 put(String,String) \u5931\u8d25: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4639
    return v3
.end method


# virtual methods
.method public onAdbConnected()V
    .registers 6

    .line 1144
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1145
    return-void

    .line 1147
    :cond_7
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->adb:Lcom/xiaopeng/qa/camera/AdbClient;

    .line 1148
    if-nez v0, :cond_c

    .line 1149
    return-void

    .line 1152
    :cond_c
    :try_start_c
    const-string v1, "ADB \u5df2\u8fde\u63a5\uff0c\u68c0\u6d4b\u5230\u60ac\u6d6e\u7a97\u672a\u6388\u6743\uff0c\u81ea\u52a8\u7533\u8bf7\u6743\u9650\u2026"

    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1153
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "appops set "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " SYSTEM_ALERT_WINDOW allow"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xiaopeng/qa/camera/AdbClient;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1154
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ADB \u6388\u6743\u60ac\u6d6e\u7a97(appops)\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_3d} :catch_bd

    const-string v3, "\u5df2\u6267\u884c\uff08\u65e0\u8f93\u51fa\uff09"

    if-eqz v1, :cond_51

    :try_start_41
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4c

    goto :goto_51

    :cond_4c
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    goto :goto_52

    :cond_51
    :goto_51
    move-object v1, v3

    :goto_52
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1155
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_ab

    .line 1156
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pm grant "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " android.permission.SYSTEM_ALERT_WINDOW"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xiaopeng/qa/camera/AdbClient;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1157
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ADB \u6388\u6743\u60ac\u6d6e\u7a97(pm grant)\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v0, :cond_a0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9c

    goto :goto_a0

    :cond_9c
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    :cond_a0
    :goto_a0
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1159
    :cond_ab
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_b7

    .line 1160
    const-string v0, "\u60ac\u6d6e\u7a97\u6743\u9650\u5df2\u751f\u6548\uff0c\u6d6e\u7a97\u53ef\u6b63\u5e38\u5f39\u51fa"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    goto :goto_bc

    .line 1162
    :cond_b7
    const-string v0, "\u60ac\u6d6e\u7a97\u6388\u6743\u547d\u4ee4\u5df2\u6267\u884c\uff0c\u4f46\u5c1a\u672a\u751f\u6548\uff0c\u8bf7\u786e\u8ba4\u8f66\u673a\u5141\u8bb8"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    :try_end_bc
    .catch Ljava/lang/Exception; {:try_start_41 .. :try_end_bc} :catch_bd

    .line 1166
    :goto_bc
    goto :goto_d8

    .line 1164
    :catch_bd
    move-exception v0

    .line 1165
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ADB \u81ea\u52a8\u6388\u6743\u60ac\u6d6e\u7a97\u5931\u8d25\uff08\u4e0d\u5f71\u54cd\u8054\u52a8\uff09\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 1167
    :goto_d8
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    .line 7103
    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .registers 3

    .line 717
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 718
    sput-object p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sProbeOwner:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 719
    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    .line 720
    const-string v0, "camera"

    invoke-virtual {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraManager:Landroid/hardware/camera2/CameraManager;

    .line 721
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainHandler:Landroid/os/Handler;

    .line 722
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "camera-bg"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgThread:Landroid/os/HandlerThread;

    .line 723
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 724
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;

    .line 740
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->createNotificationChannel()V

    .line 742
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->migrateV158()V

    .line 744
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->loadConfigPrefs()V

    .line 745
    new-instance v0, Lcom/xiaopeng/qa/camera/SignalGate;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/SignalGate;-><init>(Lcom/xiaopeng/qa/camera/SignalGate$Listener;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;

    .line 746
    new-instance v0, Lcom/xiaopeng/qa/camera/SideWarning;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;

    invoke-direct {v0, p0, v1}, Lcom/xiaopeng/qa/camera/SideWarning;-><init>(Landroid/content/Context;Landroid/view/WindowManager;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sideWarning:Lcom/xiaopeng/qa/camera/SideWarning;

    .line 747
    const-string v0, "\u524d\u53f0\u670d\u52a1\u5df2\u5e38\u9a7b\uff08\u540e\u53f0\u53ef\u5f39\u7a97\uff09"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 748
    return-void
.end method

.method public onDestroy()V
    .registers 5

    .line 5919
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->monitor:Lcom/xiaopeng/qa/camera/SignalMonitor;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 5920
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SignalMonitor;->stop()V

    .line 5921
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->monitor:Lcom/xiaopeng/qa/camera/SignalMonitor;

    .line 5924
    :cond_a
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;

    if-eqz v0, :cond_11

    .line 5925
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SignalGate;->stop()V

    .line 5927
    :cond_11
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sideWarning:Lcom/xiaopeng/qa/camera/SideWarning;

    if-eqz v0, :cond_18

    .line 5928
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SideWarning;->detach()V

    .line 5930
    :cond_18
    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->linkActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 5931
    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->manualVisible:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 5933
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditLeft:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v0, :cond_2c

    .line 5934
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->removeFromWindow()V

    .line 5935
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditLeft:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    .line 5937
    :cond_2c
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditRight:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    if-eqz v0, :cond_35

    .line 5938
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->removeFromWindow()V

    .line 5939
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdEditRight:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    .line 5941
    :cond_35
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->releaseCamera()V

    .line 5942
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->soundAlert:Lcom/xiaopeng/qa/camera/SoundAlert;

    if-eqz v0, :cond_41

    .line 5943
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SoundAlert;->release()V

    .line 5944
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->soundAlert:Lcom/xiaopeng/qa/camera/SoundAlert;

    .line 5946
    :cond_41
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;

    if-eqz v0, :cond_4a

    .line 5947
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->relayStallWatchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 5950
    :cond_4a
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    if-eqz v0, :cond_53

    .line 5951
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->release()V

    .line 5952
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    .line 5954
    :cond_53
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->removeOverlay()V

    .line 5957
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->destroySecondaryWindow()V

    .line 5958
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->resetSlotStateOnStop()V

    .line 5960
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 5961
    iput-boolean v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeRunning:Z

    .line 5962
    sget-object v0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sProbeOwner:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    if-ne v0, p0, :cond_69

    sput-object v1, Lcom/xiaopeng/qa/camera/CameraOverlayService;->sProbeOwner:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 5963
    :cond_69
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgThread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_70

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 5964
    :cond_70
    const-string v0, "\u524d\u53f0\u670d\u52a1\u5df2\u505c\u6b62"

    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 5965
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 5966
    return-void
.end method

.method public onLog(Ljava/lang/String;)V
    .registers 4

    .line 1066
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/xiaopeng/qa/camera/CameraOverlayService$8;

    invoke-direct {v1, p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$8;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1072
    return-void
.end method

.method public onSignalChanged(Ljava/lang/String;Z)V
    .registers 5

    .line 1076
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;

    invoke-direct {v1, p0, p2, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;ZLjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1134
    return-void
.end method

.method public onSignalTick(Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;)V
    .registers 4

    .line 1260
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;

    invoke-direct {v1, p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1402
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 15

    .line 752
    const/16 p2, 0x13ba

    const-string p3, "port"

    const-string v0, "host"

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_58

    .line 756
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->startForegroundCompat()V

    .line 757
    const-string p1, "cameraassist"

    invoke-virtual {p0, p1, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 758
    const-string v3, "link_enabled"

    invoke-interface {p1, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_52

    .line 759
    const-string v1, "127.0.0.1"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 760
    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 761
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u7cfb\u7edf\u91cd\u542f\u670d\u52a1\uff0c\u6309\u4e0a\u6b21\u72b6\u6001\u81ea\u52a8\u6062\u590d\u8054\u52a8 "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ":"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 762
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainHandler:Landroid/os/Handler;

    new-instance p3, Lcom/xiaopeng/qa/camera/CameraOverlayService$4;

    invoke-direct {p3, p0, v0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$4;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;I)V

    const-wide/16 v0, 0x4b0

    invoke-virtual {p2, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 767
    goto :goto_57

    .line 768
    :cond_52
    const-string p1, "\u7cfb\u7edf\u91cd\u542f\u670d\u52a1\uff08\u4e0a\u6b21\u8054\u52a8\u672a\u5f00\u542f\uff0c\u4e0d\u81ea\u52a8\u6062\u590d\uff09"

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 770
    :goto_57
    return v2

    .line 772
    :cond_58
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    .line 773
    if-nez v3, :cond_60

    const-string v3, ""

    .line 774
    .line 778
    :cond_60
    const-string v4, "com.xiaopeng.qa.camera.START_LINK"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_78

    .line 779
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->startForegroundCompat()V

    .line 780
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 781
    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 782
    invoke-direct {p0, v0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->startLinkInternal(Ljava/lang/String;I)V

    .line 783
    goto/16 :goto_241

    :cond_78
    const-string p2, "com.xiaopeng.qa.camera.STOP_LINK"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_85

    .line 784
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->stopLinkInternal()V

    goto/16 :goto_241

    .line 785
    :cond_85
    const-string p2, "com.xiaopeng.qa.camera.SHOW_MANUAL"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_9c

    .line 786
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->startForegroundCompat()V

    .line 787
    sget-object p1, Lcom/xiaopeng/qa/camera/CameraOverlayService;->manualVisible:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 788
    const-string p1, "MANUAL"

    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->showOverlayForDirection(Ljava/lang/String;)V

    goto/16 :goto_241

    .line 789
    :cond_9c
    const-string p2, "com.xiaopeng.qa.camera.HIDE_MANUAL"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_b9

    .line 790
    sget-object p1, Lcom/xiaopeng/qa/camera/CameraOverlayService;->manualVisible:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 791
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideOverlayAndCamera()V

    .line 792
    sget-object p1, Lcom/xiaopeng/qa/camera/CameraOverlayService;->linkActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_241

    .line 793
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->stopSelfInternal()V

    goto/16 :goto_241

    .line 795
    :cond_b9
    const-string p2, "com.xiaopeng.qa.camera.HIDE_ALL"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_c6

    .line 796
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->stopLinkInternal()V

    goto/16 :goto_241

    .line 797
    :cond_c6
    const-string p2, "com.xiaopeng.qa.camera.RECORD_POS"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_d3

    .line 798
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->recordPositionInternal()V

    goto/16 :goto_241

    .line 799
    :cond_d3
    const-string p2, "com.xiaopeng.qa.camera.APPLY_SIZE"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_e0

    .line 800
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyOverlaySizeInternal()V

    goto/16 :goto_241

    .line 801
    :cond_e0
    const-string p2, "com.xiaopeng.qa.camera.RESET_OVERLAY"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_ed

    .line 802
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->resetSlotGeometryInternal()V

    goto/16 :goto_241

    .line 803
    :cond_ed
    const-string p2, "com.xiaopeng.qa.camera.ALIGN_RIGHT_TO_LEFT"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_fa

    .line 804
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->syncSlotSizeInternal()V

    goto/16 :goto_241

    .line 805
    :cond_fa
    const-string p2, "com.xiaopeng.qa.camera.APPLY_CONFIG"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_107

    .line 806
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyConfigInternal()V

    goto/16 :goto_241

    .line 807
    :cond_107
    const-string p2, "com.xiaopeng.qa.camera.RESET_BSD_POS"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_114

    .line 808
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->resetBsdPositionsInternal()V

    goto/16 :goto_241

    .line 809
    :cond_114
    const-string p2, "com.xiaopeng.qa.camera.EDIT_BSD_WARNING"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_127

    .line 810
    const-string p2, "bsd_side"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->openSlotEditFromUi(Ljava/lang/String;)V

    goto/16 :goto_241

    .line 811
    :cond_127
    const-string p2, "com.xiaopeng.qa.camera.SYNC_BSD_TO_TURN"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_134

    .line 812
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->syncSlotSizeInternal()V

    goto/16 :goto_241

    .line 813
    :cond_134
    const-string p2, "com.xiaopeng.qa.camera.CLOSE_BSD_WINDOW"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_141

    .line 814
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeSlotEditInternal()V

    goto/16 :goto_241

    .line 815
    :cond_141
    const-string p2, "com.xiaopeng.qa.camera.TEST_INJECT"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_241

    .line 816
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->startForegroundCompat()V

    .line 817
    const-string p2, "side"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 818
    const-string p3, "duration"

    const/16 v0, 0x1f40

    invoke-virtual {p1, p3, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p3

    .line 819
    const/16 v3, 0x1f4

    if-ge p3, v3, :cond_15f

    goto :goto_160

    :cond_15f
    move v0, p3

    .line 820
    :goto_160
    const-string p3, "dow"

    invoke-virtual {p1, p3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p3

    iput-boolean p3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectDow:Z

    .line 821
    const-string p3, "bsd"

    invoke-virtual {p1, p3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectBsd:Z

    .line 822
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    int-to-long v5, v0

    add-long/2addr v3, v5

    .line 823
    const-string p1, "LEFT"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p3

    const-string v7, "RIGHT"

    const-string v8, "BOTH"

    const-wide/16 v9, 0x0

    if-eqz p3, :cond_189

    .line 824
    iput-wide v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectLeftUntilMs:J

    .line 825
    iput-wide v9, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectRightUntilMs:J

    goto :goto_1a3

    .line 826
    :cond_189
    invoke-virtual {v7, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_194

    .line 827
    iput-wide v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectRightUntilMs:J

    .line 828
    iput-wide v9, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectLeftUntilMs:J

    goto :goto_1a3

    .line 829
    :cond_194
    invoke-virtual {v8, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_19f

    .line 830
    iput-wide v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectLeftUntilMs:J

    .line 831
    iput-wide v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectRightUntilMs:J

    goto :goto_1a3

    .line 834
    :cond_19f
    iput-wide v9, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectLeftUntilMs:J

    .line 835
    iput-wide v9, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectRightUntilMs:J

    .line 839
    :goto_1a3
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1b2

    invoke-virtual {v8, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1b0

    goto :goto_1b2

    :cond_1b0
    move p1, v1

    goto :goto_1b3

    :cond_1b2
    :goto_1b2
    move p1, v2

    .line 840
    :goto_1b3
    invoke-virtual {v7, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_1c2

    invoke-virtual {v8, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_1c0

    goto :goto_1c2

    :cond_1c0
    move p3, v1

    goto :goto_1c3

    :cond_1c2
    :goto_1c2
    move p3, v2

    .line 841
    :goto_1c3
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;

    const/4 v4, -0x1

    if-eqz v3, :cond_1cf

    invoke-virtual {v3}, Lcom/xiaopeng/qa/camera/SignalGate;->snapshot()Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    move-result-object v3

    iget v3, v3, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->gearLevel:I

    goto :goto_1d0

    :cond_1cf
    move v3, v4

    .line 842
    :goto_1d0
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u6d4b\u8bd5\u6ce8\u5165: side="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v7, " duration="

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "ms dow="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectDow:Z

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " bsd="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectBsd:Z

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " gear="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V

    .line 847
    iget-boolean p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectDow:Z

    if-eqz p2, :cond_21d

    const/4 p2, 0x4

    if-eq v3, p2, :cond_21b

    if-ne v3, v4, :cond_21d

    :cond_21b
    move p2, v2

    goto :goto_21e

    :cond_21d
    move p2, v1

    .line 848
    :goto_21e
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectBsd:Z

    if-eqz v0, :cond_224

    if-nez p1, :cond_228

    :cond_224
    if-eqz p2, :cond_22a

    if-eqz p1, :cond_22a

    :cond_228
    move p1, v2

    goto :goto_22b

    :cond_22a
    move p1, v1

    .line 849
    :goto_22b
    if-eqz v0, :cond_22f

    if-nez p3, :cond_233

    :cond_22f
    if-eqz p2, :cond_234

    if-eqz p3, :cond_234

    :cond_233
    move v1, v2

    .line 850
    :cond_234
    invoke-direct {p0, p1, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->postWarnEvent(ZZ)V

    .line 851
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainHandler:Landroid/os/Handler;

    new-instance p2, Lcom/xiaopeng/qa/camera/CameraOverlayService$5;

    invoke-direct {p2, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$5;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    invoke-virtual {p1, p2, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 861
    :cond_241
    :goto_241
    return v2
.end method
