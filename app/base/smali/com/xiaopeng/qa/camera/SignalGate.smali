.class public final Lcom/xiaopeng/qa/camera/SignalGate;
.super Ljava/lang/Object;
.source "SignalGate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaopeng/qa/camera/SignalGate$Listener;,
        Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;
    }
.end annotation


# static fields
.field private static final CMD:Ljava/lang/String; = "dumpsys car_service | grep -E \'lastEvent: ?Property=(SCU_BSD_LEFT_WARNING|SCU_BSD_RIGHT_WARNING|SCU_DOW_LWARNING|SCU_DOW_RWARNING|AVM_DISPLAY_MODE|VCU_CURRENT_GEARLEV)\'; dumpsys window | grep -E \'mCurrentFocus|mResumedActivity\'"

.field private static final MIN_POLL_INTERVAL_MS:J = 0x190L

.field private static final NARROW_CMD:Ljava/lang/String; = "dumpsys window windows | grep -E \'Window #[0-9]+ Window\\{.*com\\.xiaopeng\\.xmart\\.camera\'"

.field private static final NARROW_POLL_EVERY:I = 0x1

.field private static final PATTERN_AVM:Ljava/util/regex/Pattern;

.field private static final PATTERN_BSD_LEFT:Ljava/util/regex/Pattern;

.field private static final PATTERN_BSD_RIGHT:Ljava/util/regex/Pattern;

.field private static final PATTERN_DOW_LEFT:Ljava/util/regex/Pattern;

.field private static final PATTERN_DOW_RIGHT:Ljava/util/regex/Pattern;

.field private static final PATTERN_FOCUS:Ljava/util/regex/Pattern;

.field private static final PATTERN_GEAR:Ljava/util/regex/Pattern;

.field private static final PATTERN_NARROW_WINDOW:Ljava/util/regex/Pattern;

.field public static final POLL_PERIOD_MS:J = 0x1f4L

.field private static final TAG:Ljava/lang/String; = "SignalGate"


# instance fields
.field private volatile adbRef:Lcom/xiaopeng/qa/camera/AdbClient;

.field private volatile avmDisplayMode:I

.field private volatile bsdLeft:Z

.field private volatile bsdRight:Z

.field private volatile bsdUnknown:Z

.field private volatile dowLeft:Z

.field private volatile dowRight:Z

.field private volatile factoryCameraForeground:Z

.field private volatile factoryCameraPackages:[Ljava/lang/String;

.field private volatile gearLevel:I

.field private lastAvm:I

.field private lastBsdLeft:Z

.field private lastBsdRight:Z

.field private lastBsdUnknown:Z

.field private lastDowLeft:Z

.field private lastDowRight:Z

.field private volatile lastFocusHit:Z

.field private volatile lastFocusPkg:Ljava/lang/String;

.field private lastGear:I

.field private lastNarrowAssistActive:Z

.field private final listener:Lcom/xiaopeng/qa/camera/SignalGate$Listener;

.field private final lock:Ljava/lang/Object;

.field private volatile narrowAssistActive:Z

.field private final running:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private thread:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 49
    const-string v0, "lastEvent:\\s*Property=SCU_BSD_LEFT_WARNING.*?(?:value=(\\S+)|int32Values:\\s*\\[\\s*([^\\],\\s]+))"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/xiaopeng/qa/camera/SignalGate;->PATTERN_BSD_LEFT:Ljava/util/regex/Pattern;

    .line 51
    const-string v0, "lastEvent:\\s*Property=SCU_BSD_RIGHT_WARNING.*?(?:value=(\\S+)|int32Values:\\s*\\[\\s*([^\\],\\s]+))"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/xiaopeng/qa/camera/SignalGate;->PATTERN_BSD_RIGHT:Ljava/util/regex/Pattern;

    .line 54
    const-string v0, "lastEvent:\\s*Property=SCU_DOW_LWARNING.*?(?:value=(\\S+)|int32Values:\\s*\\[\\s*([^\\],\\s]+))"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/xiaopeng/qa/camera/SignalGate;->PATTERN_DOW_LEFT:Ljava/util/regex/Pattern;

    .line 56
    const-string v0, "lastEvent:\\s*Property=SCU_DOW_RWARNING.*?(?:value=(\\S+)|int32Values:\\s*\\[\\s*([^\\],\\s]+))"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/xiaopeng/qa/camera/SignalGate;->PATTERN_DOW_RIGHT:Ljava/util/regex/Pattern;

    .line 58
    const-string v0, "lastEvent:\\s*Property=AVM_DISPLAY_MODE.*?(?:value=(\\S+)|int32Values:\\s*\\[\\s*([^\\],\\s]+))"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/xiaopeng/qa/camera/SignalGate;->PATTERN_AVM:Ljava/util/regex/Pattern;

    .line 60
    const-string v0, "lastEvent:\\s*Property=VCU_CURRENT_GEARLEV.*?(?:value=(\\S+)|int32Values:\\s*\\[\\s*([^\\],\\s]+))"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/xiaopeng/qa/camera/SignalGate;->PATTERN_GEAR:Ljava/util/regex/Pattern;

    .line 62
    const-string v0, "mCurrentFocus=.*?(\\S+?)/(\\S+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/xiaopeng/qa/camera/SignalGate;->PATTERN_FOCUS:Ljava/util/regex/Pattern;

    .line 69
    const-string v0, "Window #\\d+ Window\\{[^}]*? com\\.xiaopeng\\.xmart\\.camera\\}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/xiaopeng/qa/camera/SignalGate;->PATTERN_NARROW_WINDOW:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Lcom/xiaopeng/qa/camera/SignalGate$Listener;)V
    .registers 5

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 125
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/SignalGate;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 127
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/SignalGate;->lock:Ljava/lang/Object;

    .line 132
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/SignalGate;->bsdUnknown:Z

    .line 136
    const/4 v2, -0x1

    iput v2, p0, Lcom/xiaopeng/qa/camera/SignalGate;->gearLevel:I

    .line 137
    iput v2, p0, Lcom/xiaopeng/qa/camera/SignalGate;->avmDisplayMode:I

    .line 139
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->narrowAssistActive:Z

    .line 144
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/SignalGate;->lastBsdUnknown:Z

    .line 147
    iput v2, p0, Lcom/xiaopeng/qa/camera/SignalGate;->lastGear:I

    .line 148
    iput v2, p0, Lcom/xiaopeng/qa/camera/SignalGate;->lastAvm:I

    .line 150
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/SignalGate;->lastFocusPkg:Ljava/lang/String;

    .line 151
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->lastFocusHit:Z

    .line 153
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->lastNarrowAssistActive:Z

    .line 158
    const-string v1, "com.xiaopeng.xmart.camera"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->factoryCameraPackages:[Ljava/lang/String;

    .line 163
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/SignalGate;->adbRef:Lcom/xiaopeng/qa/camera/AdbClient;

    .line 166
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->listener:Lcom/xiaopeng/qa/camera/SignalGate$Listener;

    .line 167
    return-void
.end method

.method static synthetic access$000(Lcom/xiaopeng/qa/camera/SignalGate;Lcom/xiaopeng/qa/camera/AdbClient;)V
    .registers 2

    .line 20
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/SignalGate;->loop(Lcom/xiaopeng/qa/camera/AdbClient;)V

    return-void
.end method

.method private isFactoryCameraPkg(Ljava/lang/String;)Z
    .registers 8

    .line 481
    const/4 v0, 0x0

    if-eqz p1, :cond_26

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_26

    .line 482
    :cond_a
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->factoryCameraPackages:[Ljava/lang/String;

    array-length v2, v1

    move v3, v0

    :goto_e
    if-ge v3, v2, :cond_25

    aget-object v4, v1, v3

    .line 483
    if-eqz v4, :cond_22

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_22

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_22

    .line 484
    const/4 p1, 0x1

    return p1

    .line 482
    :cond_22
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 487
    :cond_25
    return v0

    .line 481
    :cond_26
    :goto_26
    return v0
.end method

.method private loop(Lcom/xiaopeng/qa/camera/AdbClient;)V
    .registers 10

    .line 262
    nop

    .line 265
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 267
    :goto_4
    :try_start_4
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/SignalGate;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_e2

    if-eqz v3, :cond_cf

    .line 269
    const/4 v3, 0x1

    :try_start_d
    const-string v4, "dumpsys car_service | grep -E \'lastEvent: ?Property=(SCU_BSD_LEFT_WARNING|SCU_BSD_RIGHT_WARNING|SCU_DOW_LWARNING|SCU_DOW_RWARNING|AVM_DISPLAY_MODE|VCU_CURRENT_GEARLEV)\'; dumpsys window | grep -E \'mCurrentFocus|mResumedActivity\'"

    invoke-virtual {p1, v4}, Lcom/xiaopeng/qa/camera/AdbClient;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 270
    if-eqz v4, :cond_19

    .line 271
    invoke-direct {p0, v4}, Lcom/xiaopeng/qa/camera/SignalGate;->parse(Ljava/lang/String;)V

    goto :goto_3f

    .line 273
    :cond_19
    add-int/lit8 v1, v1, 0x1

    .line 274
    if-eq v1, v3, :cond_21

    rem-int/lit8 v4, v1, 0x14

    if-nez v4, :cond_3f

    .line 275
    :cond_21
    const-string v4, "SignalGate"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SignalGate \u8f6e\u8be2\u65e0\u8f93\u51fa(\u7b2c"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\u6b21)"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    :cond_3f
    :goto_3f
    rem-int/lit8 v4, v2, 0x1

    if-nez v4, :cond_4c

    .line 280
    const-string v4, "dumpsys window windows | grep -E \'Window #[0-9]+ Window\\{.*com\\.xiaopeng\\.xmart\\.camera\'"

    invoke-virtual {p1, v4}, Lcom/xiaopeng/qa/camera/AdbClient;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 281
    invoke-direct {p0, v4}, Lcom/xiaopeng/qa/camera/SignalGate;->parseNarrow(Ljava/lang/String;)V
    :try_end_4c
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_4c} :catch_4f
    .catchall {:try_start_d .. :try_end_4c} :catchall_e2

    .line 283
    :cond_4c
    add-int/lit8 v2, v2, 0x1

    .line 290
    goto :goto_99

    .line 284
    :catch_4f
    move-exception v4

    .line 285
    add-int/2addr v1, v3

    .line 286
    :try_start_51
    const-string v5, "SignalGate"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "SignalGate \u8f6e\u8be2\u5931\u8d25: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    if-eq v1, v3, :cond_73

    rem-int/lit8 v3, v1, 0x14

    if-nez v3, :cond_99

    .line 288
    :cond_73
    const-string v3, "SignalGate"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SignalGate \u8f6e\u8be2\u5931\u8d25(\u7b2c"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\u6b21): "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_99
    .catchall {:try_start_51 .. :try_end_99} :catchall_e2

    .line 293
    :cond_99
    :goto_99
    :try_start_99
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/SignalGate;->listener:Lcom/xiaopeng/qa/camera/SignalGate$Listener;

    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/SignalGate;->snapshot()Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/xiaopeng/qa/camera/SignalGate$Listener;->onSignalTick(Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;)V
    :try_end_a2
    .catch Ljava/lang/Exception; {:try_start_99 .. :try_end_a2} :catch_a3
    .catchall {:try_start_99 .. :try_end_a2} :catchall_e2

    .line 296
    goto :goto_c0

    .line 294
    :catch_a3
    move-exception v3

    .line 295
    :try_start_a4
    const-string v4, "SignalGate"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onSignalTick \u56de\u8c03\u5f02\u5e38: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c0
    .catchall {:try_start_a4 .. :try_end_c0} :catchall_e2

    .line 298
    :goto_c0
    const-wide/16 v3, 0x1f4

    const-wide/16 v5, 0x190

    :try_start_c4
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_cb
    .catch Ljava/lang/InterruptedException; {:try_start_c4 .. :try_end_cb} :catch_cd
    .catchall {:try_start_c4 .. :try_end_cb} :catchall_e2

    .line 301
    goto/16 :goto_4

    .line 299
    :catch_cd
    move-exception p1

    .line 300
    nop

    .line 304
    :cond_cf
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 305
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 306
    :try_start_d7
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SignalGate;->lock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 307
    monitor-exit p1

    .line 308
    nop

    .line 309
    return-void

    .line 307
    :catchall_df
    move-exception v0

    monitor-exit p1
    :try_end_e1
    .catchall {:try_start_d7 .. :try_end_e1} :catchall_df

    throw v0

    .line 304
    :catchall_e2
    move-exception p1

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 305
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SignalGate;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 306
    :try_start_eb
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 307
    monitor-exit v0
    :try_end_f1
    .catchall {:try_start_eb .. :try_end_f1} :catchall_f2

    .line 308
    throw p1

    .line 307
    :catchall_f2
    move-exception p1

    :try_start_f3
    monitor-exit v0
    :try_end_f4
    .catchall {:try_start_f3 .. :try_end_f4} :catchall_f2

    throw p1
.end method

.method private matchedValue(Ljava/util/regex/Matcher;)Ljava/lang/String;
    .registers 4

    .line 451
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    .line 452
    if-eqz v0, :cond_d

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    :cond_d
    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    .line 453
    :cond_12
    return-object v0
.end method

.method private parse(Ljava/lang/String;)V
    .registers 25

    .line 313
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/xiaopeng/qa/camera/SignalGate;->lastBsdLeft:Z

    .line 314
    iget-boolean v2, v0, Lcom/xiaopeng/qa/camera/SignalGate;->lastBsdRight:Z

    .line 315
    nop

    .line 316
    iget-boolean v3, v0, Lcom/xiaopeng/qa/camera/SignalGate;->lastDowLeft:Z

    .line 317
    iget-boolean v4, v0, Lcom/xiaopeng/qa/camera/SignalGate;->lastDowRight:Z

    .line 318
    iget v5, v0, Lcom/xiaopeng/qa/camera/SignalGate;->lastGear:I

    .line 319
    iget v6, v0, Lcom/xiaopeng/qa/camera/SignalGate;->lastAvm:I

    .line 320
    nop

    .line 321
    nop

    .line 322
    nop

    .line 323
    nop

    .line 324
    nop

    .line 325
    nop

    .line 326
    nop

    .line 327
    nop

    .line 328
    nop

    .line 329
    nop

    .line 331
    const-string v7, "\\r?\\n"

    move-object/from16 v8, p1

    invoke-virtual {v8, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    array-length v8, v7

    const/4 v10, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    :goto_31
    move/from16 v20, v9

    if-ge v11, v8, :cond_12c

    aget-object v9, v7, v11

    .line 332
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v21

    if-eqz v21, :cond_41

    move-object/from16 v21, v7

    goto/16 :goto_124

    .line 334
    :cond_41
    if-nez v13, :cond_63

    .line 335
    move-object/from16 v21, v7

    sget-object v7, Lcom/xiaopeng/qa/camera/SignalGate;->PATTERN_FOCUS:Ljava/util/regex/Pattern;

    invoke-virtual {v7, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 336
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->find()Z

    move-result v22

    if-eqz v22, :cond_61

    .line 337
    const/4 v9, 0x1

    invoke-virtual {v7, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    .line 338
    nop

    .line 339
    invoke-direct {v0, v7}, Lcom/xiaopeng/qa/camera/SignalGate;->isFactoryCameraPkg(Ljava/lang/String;)Z

    move-result v10

    .line 340
    nop

    .line 341
    move v13, v9

    move v9, v10

    move-object v10, v7

    goto/16 :goto_126

    .line 336
    :cond_61
    const/4 v7, 0x1

    goto :goto_66

    .line 334
    :cond_63
    move-object/from16 v21, v7

    const/4 v7, 0x1

    .line 345
    :goto_66
    sget-object v7, Lcom/xiaopeng/qa/camera/SignalGate;->PATTERN_BSD_LEFT:Ljava/util/regex/Pattern;

    invoke-virtual {v7, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 346
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->find()Z

    move-result v22

    if-eqz v22, :cond_87

    .line 347
    invoke-direct {v0, v7}, Lcom/xiaopeng/qa/camera/SignalGate;->matchedValue(Ljava/util/regex/Matcher;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Lcom/xiaopeng/qa/camera/SignalGate;->parseOnOff(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v7

    .line 348
    if-eqz v7, :cond_124

    .line 349
    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .line 350
    nop

    .line 351
    move/from16 v9, v20

    const/4 v12, 0x1

    const/4 v14, 0x1

    goto/16 :goto_126

    .line 355
    :cond_87
    sget-object v7, Lcom/xiaopeng/qa/camera/SignalGate;->PATTERN_BSD_RIGHT:Ljava/util/regex/Pattern;

    invoke-virtual {v7, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 356
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->find()Z

    move-result v22

    if-eqz v22, :cond_a8

    .line 357
    invoke-direct {v0, v7}, Lcom/xiaopeng/qa/camera/SignalGate;->matchedValue(Ljava/util/regex/Matcher;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Lcom/xiaopeng/qa/camera/SignalGate;->parseOnOff(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v7

    .line 358
    if-eqz v7, :cond_124

    .line 359
    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    .line 360
    nop

    .line 361
    move/from16 v9, v20

    const/4 v12, 0x1

    const/4 v15, 0x1

    goto/16 :goto_126

    .line 365
    :cond_a8
    sget-object v7, Lcom/xiaopeng/qa/camera/SignalGate;->PATTERN_DOW_LEFT:Ljava/util/regex/Pattern;

    invoke-virtual {v7, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 366
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->find()Z

    move-result v22

    if-eqz v22, :cond_c7

    .line 367
    invoke-direct {v0, v7}, Lcom/xiaopeng/qa/camera/SignalGate;->matchedValue(Ljava/util/regex/Matcher;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Lcom/xiaopeng/qa/camera/SignalGate;->parseOnOff(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v7

    .line 368
    if-eqz v7, :cond_124

    .line 369
    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    .line 370
    move/from16 v9, v20

    const/16 v16, 0x1

    goto :goto_126

    .line 374
    :cond_c7
    sget-object v7, Lcom/xiaopeng/qa/camera/SignalGate;->PATTERN_DOW_RIGHT:Ljava/util/regex/Pattern;

    invoke-virtual {v7, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 375
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->find()Z

    move-result v22

    if-eqz v22, :cond_e6

    .line 376
    invoke-direct {v0, v7}, Lcom/xiaopeng/qa/camera/SignalGate;->matchedValue(Ljava/util/regex/Matcher;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Lcom/xiaopeng/qa/camera/SignalGate;->parseOnOff(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v7

    .line 377
    if-eqz v7, :cond_124

    .line 378
    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    .line 379
    move/from16 v9, v20

    const/16 v17, 0x1

    goto :goto_126

    .line 383
    :cond_e6
    sget-object v7, Lcom/xiaopeng/qa/camera/SignalGate;->PATTERN_GEAR:Ljava/util/regex/Pattern;

    invoke-virtual {v7, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 384
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->find()Z

    move-result v22

    if-eqz v22, :cond_105

    .line 385
    invoke-direct {v0, v7}, Lcom/xiaopeng/qa/camera/SignalGate;->matchedValue(Ljava/util/regex/Matcher;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Lcom/xiaopeng/qa/camera/SignalGate;->parseIntSafe(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    .line 386
    if-eqz v7, :cond_124

    .line 387
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 388
    move/from16 v9, v20

    const/16 v18, 0x1

    goto :goto_126

    .line 392
    :cond_105
    sget-object v7, Lcom/xiaopeng/qa/camera/SignalGate;->PATTERN_AVM:Ljava/util/regex/Pattern;

    invoke-virtual {v7, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 393
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    if-eqz v9, :cond_124

    .line 394
    invoke-direct {v0, v7}, Lcom/xiaopeng/qa/camera/SignalGate;->matchedValue(Ljava/util/regex/Matcher;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Lcom/xiaopeng/qa/camera/SignalGate;->parseIntSafe(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    .line 395
    if-eqz v7, :cond_124

    .line 396
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 397
    move/from16 v9, v20

    const/16 v19, 0x1

    goto :goto_126

    .line 331
    :cond_124
    :goto_124
    move/from16 v9, v20

    :goto_126
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v7, v21

    goto/16 :goto_31

    .line 403
    :cond_12c
    if-eqz v12, :cond_130

    .line 404
    const/4 v9, 0x0

    goto :goto_131

    .line 406
    :cond_130
    const/4 v9, 0x1

    .line 409
    :goto_131
    if-eqz v14, :cond_134

    const/4 v9, 0x0

    .line 410
    :cond_134
    if-eqz v15, :cond_137

    const/4 v9, 0x0

    .line 412
    :cond_137
    iput-boolean v1, v0, Lcom/xiaopeng/qa/camera/SignalGate;->bsdLeft:Z

    iput-boolean v1, v0, Lcom/xiaopeng/qa/camera/SignalGate;->lastBsdLeft:Z

    .line 413
    iput-boolean v2, v0, Lcom/xiaopeng/qa/camera/SignalGate;->bsdRight:Z

    iput-boolean v2, v0, Lcom/xiaopeng/qa/camera/SignalGate;->lastBsdRight:Z

    .line 414
    iput-boolean v9, v0, Lcom/xiaopeng/qa/camera/SignalGate;->bsdUnknown:Z

    iput-boolean v9, v0, Lcom/xiaopeng/qa/camera/SignalGate;->lastBsdUnknown:Z

    .line 415
    if-eqz v16, :cond_149

    iput-boolean v3, v0, Lcom/xiaopeng/qa/camera/SignalGate;->dowLeft:Z

    iput-boolean v3, v0, Lcom/xiaopeng/qa/camera/SignalGate;->lastDowLeft:Z

    .line 416
    :cond_149
    if-eqz v17, :cond_14f

    iput-boolean v4, v0, Lcom/xiaopeng/qa/camera/SignalGate;->dowRight:Z

    iput-boolean v4, v0, Lcom/xiaopeng/qa/camera/SignalGate;->lastDowRight:Z

    .line 417
    :cond_14f
    if-eqz v18, :cond_155

    .line 418
    iput v5, v0, Lcom/xiaopeng/qa/camera/SignalGate;->gearLevel:I

    iput v5, v0, Lcom/xiaopeng/qa/camera/SignalGate;->lastGear:I

    .line 420
    :cond_155
    if-eqz v19, :cond_15b

    .line 421
    iput v6, v0, Lcom/xiaopeng/qa/camera/SignalGate;->avmDisplayMode:I

    iput v6, v0, Lcom/xiaopeng/qa/camera/SignalGate;->lastAvm:I

    .line 425
    :cond_15b
    if-eqz v13, :cond_160

    move/from16 v9, v20

    goto :goto_161

    :cond_160
    const/4 v9, 0x0

    :goto_161
    iput-boolean v9, v0, Lcom/xiaopeng/qa/camera/SignalGate;->factoryCameraForeground:Z

    .line 426
    if-eqz v13, :cond_16b

    .line 427
    iput-object v10, v0, Lcom/xiaopeng/qa/camera/SignalGate;->lastFocusPkg:Ljava/lang/String;

    .line 428
    move/from16 v9, v20

    iput-boolean v9, v0, Lcom/xiaopeng/qa/camera/SignalGate;->lastFocusHit:Z

    .line 430
    :cond_16b
    return-void
.end method

.method private parseIntSafe(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 3

    .line 472
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 474
    :cond_4
    :try_start_4
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1
    :try_end_c
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_c} :catch_d

    return-object p1

    .line 475
    :catch_d
    move-exception p1

    .line 476
    return-object v0
.end method

.method private parseNarrow(Ljava/lang/String;)V
    .registers 7

    .line 436
    if-nez p1, :cond_3

    return-void

    .line 437
    :cond_3
    nop

    .line 438
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2d

    .line 439
    const-string v0, "\\r?\\n"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    move v2, v1

    :goto_17
    if-ge v2, v0, :cond_2d

    aget-object v3, p1, v2

    .line 440
    sget-object v4, Lcom/xiaopeng/qa/camera/SignalGate;->PATTERN_NARROW_WINDOW:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_2a

    .line 441
    nop

    .line 442
    const/4 v1, 0x1

    goto :goto_2d

    .line 439
    :cond_2a
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    .line 446
    :cond_2d
    :goto_2d
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->narrowAssistActive:Z

    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->lastNarrowAssistActive:Z

    .line 447
    return-void
.end method

.method private parseOnOff(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 4

    .line 458
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 459
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 460
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    return-object v0

    .line 461
    :cond_13
    const-string v1, "1"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_58

    const-string v1, "true"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_58

    const-string v1, "on"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    goto :goto_58

    .line 462
    :cond_2c
    const-string v1, "0"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_55

    const-string v1, "false"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_55

    const-string v1, "off"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    goto :goto_55

    .line 464
    :cond_45
    :try_start_45
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 465
    if-eqz p1, :cond_4d

    const/4 p1, 0x1

    goto :goto_4e

    :cond_4d
    const/4 p1, 0x0

    :goto_4e
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1
    :try_end_52
    .catch Ljava/lang/NumberFormatException; {:try_start_45 .. :try_end_52} :catch_53

    return-object p1

    .line 466
    :catch_53
    move-exception p1

    .line 467
    return-object v0

    .line 462
    :cond_55
    :goto_55
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    .line 461
    :cond_58
    :goto_58
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1
.end method


# virtual methods
.method public currentAvmModeNow()I
    .registers 8

    .line 188
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SignalGate;->adbRef:Lcom/xiaopeng/qa/camera/AdbClient;

    .line 189
    const/4 v1, -0x1

    if-nez v0, :cond_6

    return v1

    .line 191
    :cond_6
    :try_start_6
    const-string v2, "dumpsys car_service | grep \'AVM_DISPLAY_MODE\' | grep lastEvent"

    invoke-virtual {v0, v2}, Lcom/xiaopeng/qa/camera/AdbClient;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 192
    if-eqz v0, :cond_45

    .line 193
    const-string v2, "\\r?\\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :goto_16
    if-ge v3, v2, :cond_45

    aget-object v4, v0, v3

    .line 194
    sget-object v5, Lcom/xiaopeng/qa/camera/SignalGate;->PATTERN_AVM:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 195
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_42

    .line 196
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_32

    invoke-virtual {v4, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_37

    :cond_32
    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    .line 197
    :goto_37
    if-eqz v4, :cond_42

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_41
    .catchall {:try_start_6 .. :try_end_41} :catchall_46

    return v0

    .line 193
    :cond_42
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    .line 202
    :cond_45
    goto :goto_47

    .line 201
    :catchall_46
    move-exception v0

    .line 203
    :goto_47
    return v1
.end method

.method public refreshNarrowNow()Z
    .registers 3

    .line 173
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SignalGate;->adbRef:Lcom/xiaopeng/qa/camera/AdbClient;

    .line 174
    if-nez v0, :cond_7

    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/SignalGate;->narrowAssistActive:Z

    return v0

    .line 176
    :cond_7
    :try_start_7
    const-string v1, "dumpsys window windows | grep -E \'Window #[0-9]+ Window\\{.*com\\.xiaopeng\\.xmart\\.camera\'"

    invoke-virtual {v0, v1}, Lcom/xiaopeng/qa/camera/AdbClient;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 177
    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/SignalGate;->parseNarrow(Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_11

    .line 180
    goto :goto_12

    .line 178
    :catchall_11
    move-exception v0

    .line 181
    :goto_12
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/SignalGate;->narrowAssistActive:Z

    return v0
.end method

.method public setFactoryCameraPackages([Ljava/lang/String;)V
    .registers 2

    .line 258
    if-nez p1, :cond_5

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/String;

    :cond_5
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->factoryCameraPackages:[Ljava/lang/String;

    .line 259
    return-void
.end method

.method public snapshot()Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;
    .registers 14

    .line 251
    new-instance v12, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->bsdLeft:Z

    iget-boolean v2, p0, Lcom/xiaopeng/qa/camera/SignalGate;->bsdRight:Z

    iget-boolean v3, p0, Lcom/xiaopeng/qa/camera/SignalGate;->bsdUnknown:Z

    iget-boolean v4, p0, Lcom/xiaopeng/qa/camera/SignalGate;->dowLeft:Z

    iget-boolean v5, p0, Lcom/xiaopeng/qa/camera/SignalGate;->dowRight:Z

    iget-boolean v6, p0, Lcom/xiaopeng/qa/camera/SignalGate;->factoryCameraForeground:Z

    iget v7, p0, Lcom/xiaopeng/qa/camera/SignalGate;->gearLevel:I

    iget v8, p0, Lcom/xiaopeng/qa/camera/SignalGate;->avmDisplayMode:I

    iget-object v9, p0, Lcom/xiaopeng/qa/camera/SignalGate;->lastFocusPkg:Ljava/lang/String;

    iget-boolean v10, p0, Lcom/xiaopeng/qa/camera/SignalGate;->lastFocusHit:Z

    iget-boolean v11, p0, Lcom/xiaopeng/qa/camera/SignalGate;->narrowAssistActive:Z

    move-object v0, v12

    invoke-direct/range {v0 .. v11}, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;-><init>(ZZZZZZIILjava/lang/String;ZZ)V

    return-object v12
.end method

.method public declared-synchronized start(Lcom/xiaopeng/qa/camera/AdbClient;)Z
    .registers 6

    monitor-enter p0

    .line 208
    :try_start_1
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->adbRef:Lcom/xiaopeng/qa/camera/AdbClient;

    .line 209
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SignalGate;->lock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_4b

    .line 210
    :try_start_6
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_12

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_6 .. :try_end_10} :catchall_48

    monitor-exit p0

    return v2

    .line 211
    :cond_12
    :try_start_12
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->thread:Ljava/lang/Thread;

    if-eqz v1, :cond_27

    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_27

    .line 212
    const-string p1, "SignalGate"

    const-string v1, "\u65e7\u8f6e\u8be2\u7ebf\u7a0b\u672a\u9000\u51fa\uff0c\u6682\u4e0d\u542f\u52a8\u65b0\u7ebf\u7a0b"

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_12 .. :try_end_24} :catchall_48

    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 215
    :cond_27
    const/4 v1, 0x0

    :try_start_28
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->thread:Ljava/lang/Thread;

    .line 216
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 217
    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lcom/xiaopeng/qa/camera/SignalGate$1;

    invoke-direct {v3, p0, p1}, Lcom/xiaopeng/qa/camera/SignalGate$1;-><init>(Lcom/xiaopeng/qa/camera/SignalGate;Lcom/xiaopeng/qa/camera/AdbClient;)V

    const-string p1, "signal-gate"

    invoke-direct {v1, v3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->thread:Ljava/lang/Thread;

    .line 223
    invoke-virtual {v1, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 224
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->thread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 225
    monitor-exit v0
    :try_end_46
    .catchall {:try_start_28 .. :try_end_46} :catchall_48

    monitor-exit p0

    return v2

    .line 226
    :catchall_48
    move-exception p1

    :try_start_49
    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_49 .. :try_end_4a} :catchall_48

    :try_start_4a
    throw p1
    :try_end_4b
    .catchall {:try_start_4a .. :try_end_4b} :catchall_4b

    .line 207
    :catchall_4b
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized stop()V
    .registers 5

    monitor-enter p0

    .line 232
    :try_start_1
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SignalGate;->lock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_38

    .line 233
    :try_start_4
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 234
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->thread:Ljava/lang/Thread;

    .line 235
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_4 .. :try_end_d} :catchall_35

    .line 236
    if-eqz v1, :cond_33

    .line 237
    :try_start_f
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_38

    .line 239
    const-wide/16 v2, 0x7d0

    :try_start_14
    invoke-virtual {v1, v2, v3}, Ljava/lang/Thread;->join(J)V
    :try_end_17
    .catch Ljava/lang/InterruptedException; {:try_start_14 .. :try_end_17} :catch_18
    .catchall {:try_start_14 .. :try_end_17} :catchall_38

    .line 241
    goto :goto_19

    .line 240
    :catch_18
    move-exception v0

    .line 242
    :goto_19
    :try_start_19
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SignalGate;->lock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_38

    .line 243
    :try_start_1c
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/SignalGate;->thread:Ljava/lang/Thread;

    if-ne v2, v1, :cond_29

    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    move-result v1

    if-nez v1, :cond_29

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->thread:Ljava/lang/Thread;

    .line 244
    :cond_29
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SignalGate;->lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 245
    monitor-exit v0

    goto :goto_33

    :catchall_30
    move-exception v1

    monitor-exit v0
    :try_end_32
    .catchall {:try_start_1c .. :try_end_32} :catchall_30

    :try_start_32
    throw v1
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_38

    .line 247
    :cond_33
    :goto_33
    monitor-exit p0

    return-void

    .line 235
    :catchall_35
    move-exception v1

    :try_start_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_35

    :try_start_37
    throw v1
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_38

    .line 231
    :catchall_38
    move-exception v0

    monitor-exit p0

    throw v0
.end method
