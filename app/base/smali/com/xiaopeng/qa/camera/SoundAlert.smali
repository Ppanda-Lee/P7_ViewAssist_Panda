.class public Lcom/xiaopeng/qa/camera/SoundAlert;
.super Ljava/lang/Object;
.source "SoundAlert.java"


# static fields
.field private static final FIXED_VOL:F = 1.0f

.field private static final TAG:Ljava/lang/String; = "CameraAssist"


# instance fields
.field private final audioManager:Landroid/media/AudioManager;

.field private final context:Landroid/content/Context;

.field private generation:I

.field private lastStreamId:I

.field private loaded:Z

.field private final mainHandler:Landroid/os/Handler;

.field private final pool:Landroid/media/SoundPool;

.field private final soundId:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->mainHandler:Landroid/os/Handler;

    .line 28
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->loaded:Z

    .line 29
    iput v0, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->generation:I

    .line 30
    iput v0, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->lastStreamId:I

    .line 33
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->context:Landroid/content/Context;

    .line 34
    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->audioManager:Landroid/media/AudioManager;

    .line 35
    new-instance v0, Landroid/media/SoundPool$Builder;

    invoke-direct {v0}, Landroid/media/SoundPool$Builder;-><init>()V

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/media/SoundPool$Builder;->setMaxStreams(I)Landroid/media/SoundPool$Builder;

    move-result-object v0

    .line 36
    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 37
    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    .line 38
    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    .line 39
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setFlags(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    .line 40
    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    .line 41
    invoke-virtual {v0, v1}, Landroid/media/SoundPool$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/SoundPool$Builder;

    .line 42
    invoke-virtual {v0}, Landroid/media/SoundPool$Builder;->build()Landroid/media/SoundPool;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->pool:Landroid/media/SoundPool;

    .line 43
    new-instance v1, Lcom/xiaopeng/qa/camera/SoundAlert$1;

    invoke-direct {v1, p0}, Lcom/xiaopeng/qa/camera/SoundAlert$1;-><init>(Lcom/xiaopeng/qa/camera/SoundAlert;)V

    invoke-virtual {v0, v1}, Landroid/media/SoundPool;->setOnLoadCompleteListener(Landroid/media/SoundPool$OnLoadCompleteListener;)V

    .line 50
    const v1, 0x7f060002

    invoke-virtual {v0, p1, v1, v2}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result p1

    iput p1, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->soundId:I

    .line 51
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/SoundAlert;->logVolumeGroup()V

    .line 52
    return-void
.end method

.method static synthetic access$000(Lcom/xiaopeng/qa/camera/SoundAlert;)Z
    .registers 1

    .line 19
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->loaded:Z

    return p0
.end method

.method static synthetic access$002(Lcom/xiaopeng/qa/camera/SoundAlert;Z)Z
    .registers 2

    .line 19
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->loaded:Z

    return p1
.end method

.method static synthetic access$100(Lcom/xiaopeng/qa/camera/SoundAlert;)I
    .registers 1

    .line 19
    iget p0, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->generation:I

    return p0
.end method

.method static synthetic access$200(Lcom/xiaopeng/qa/camera/SoundAlert;Ljava/lang/String;)V
    .registers 2

    .line 19
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/SoundAlert;->doPlay(Ljava/lang/String;)V

    return-void
.end method

.method private doPlay(Ljava/lang/String;)V
    .registers 11

    .line 97
    const-string v0, "LEFT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 98
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/SoundAlert;->readSafetyVolumeRatio()F

    move-result v0

    .line 99
    const/4 v1, 0x0

    cmpg-float v2, v0, v1

    if-gez v2, :cond_11

    const/high16 v0, 0x3f800000    # 1.0f

    .line 100
    :cond_11
    if-eqz p1, :cond_15

    move v4, v0

    goto :goto_16

    :cond_15
    move v4, v1

    .line 101
    :goto_16
    if-eqz p1, :cond_1a

    move v5, v1

    goto :goto_1b

    :cond_1a
    move v5, v0

    .line 102
    :goto_1b
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->pool:Landroid/media/SoundPool;

    iget v3, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->soundId:I

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-virtual/range {v2 .. v8}, Landroid/media/SoundPool;->play(IFFIIF)I

    move-result v1

    iput v1, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->lastStreamId:I

    .line 103
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u53d8\u9053\u63d0\u9192\u97f3\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u5de6"

    const-string v3, "\u53f3"

    if-eqz p1, :cond_3c

    move-object v4, v2

    goto :goto_3d

    :cond_3c
    move-object v4, v3

    :goto_3d
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "\u4fa7\u6709\u8f66 \u2192 "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 104
    if-eqz p1, :cond_4a

    goto :goto_4b

    :cond_4a
    move-object v2, v3

    :goto_4b
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\u58f0\u9053\u54cd\u4e00\u6b21\uff0c\u97f3\u91cf="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "%"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 103
    const-string v0, "CameraAssist"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    return-void
.end method

.method private logVolumeGroup()V
    .registers 3

    .line 76
    const-string v0, "CameraAssist"

    const-string v1, "\u63d0\u793a\u97f3\u97f3\u91cf\uff1a\u8ddf\u968f\u8f66\u673a\u300c\u5b89\u5168\u63d0\u793a\u97f3\u300d\u8bbe\u7f6e\uff08\u540c\u97f3\u91cf\u7ec4 BUS01_SYS_NOTIFICATION\uff09"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    return-void
.end method

.method private readSafetyVolumeRatio()F
    .registers 7

    .line 61
    const-string v0, "CameraAssist"

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->context:Landroid/content/Context;

    const/high16 v2, -0x40800000    # -1.0f

    if-nez v1, :cond_9

    return v2

    .line 63
    :cond_9
    nop

    .line 64
    :try_start_a
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v3, "DangerousSoundEffectVolLevel"

    .line 63
    const/4 v4, -0x1

    invoke-static {v1, v3, v4}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 65
    if-gez v1, :cond_18

    return v2

    .line 66
    :cond_18
    int-to-float v3, v1

    const/high16 v4, 0x42480000    # 50.0f

    div-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 67
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5b89\u5168\u63d0\u793a\u97f3\u6863\u4f4d="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " \u2192 \u97f3\u91cf "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v4, v3

    float-to-int v4, v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "%"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4c
    .catchall {:try_start_a .. :try_end_4c} :catchall_4d

    .line 68
    return v3

    .line 69
    :catchall_4d
    move-exception v1

    .line 70
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u8bfb\u53d6\u5b89\u5168\u63d0\u793a\u97f3\u6863\u4f4d\u5931\u8d25: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    return v2
.end method


# virtual methods
.method public cancel()V
    .registers 3

    .line 109
    iget v0, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->generation:I

    .line 110
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->mainHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 111
    iget v0, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->lastStreamId:I

    if-lez v0, :cond_21

    .line 113
    :try_start_10
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->pool:Landroid/media/SoundPool;

    invoke-virtual {v1, v0}, Landroid/media/SoundPool;->stop(I)V
    :try_end_15
    .catchall {:try_start_10 .. :try_end_15} :catchall_16

    .line 115
    goto :goto_17

    .line 114
    :catchall_16
    move-exception v0

    .line 116
    :goto_17
    const/4 v0, 0x0

    iput v0, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->lastStreamId:I

    .line 117
    const-string v0, "CameraAssist"

    const-string v1, "\u53d8\u9053\u63d0\u9192\u97f3\uff1a\u95ea\u7ea2\u6d88\u5931\uff0c\u58f0\u97f3\u540c\u6b65\u505c\u6b62"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    :cond_21
    return-void
.end method

.method public play(Ljava/lang/String;)V
    .registers 7

    .line 81
    iget v0, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->generation:I

    .line 82
    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->loaded:Z

    if-nez v1, :cond_13

    .line 83
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->mainHandler:Landroid/os/Handler;

    new-instance v2, Lcom/xiaopeng/qa/camera/SoundAlert$2;

    invoke-direct {v2, p0, v0, p1}, Lcom/xiaopeng/qa/camera/SoundAlert$2;-><init>(Lcom/xiaopeng/qa/camera/SoundAlert;ILjava/lang/String;)V

    const-wide/16 v3, 0xfa

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 91
    return-void

    .line 93
    :cond_13
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/SoundAlert;->doPlay(Ljava/lang/String;)V

    .line 94
    return-void
.end method

.method public release()V
    .registers 2

    .line 123
    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/SoundAlert;->cancel()V

    .line 125
    :try_start_3
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SoundAlert;->pool:Landroid/media/SoundPool;

    invoke-virtual {v0}, Landroid/media/SoundPool;->release()V
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_9

    .line 127
    goto :goto_a

    .line 126
    :catchall_9
    move-exception v0

    .line 128
    :goto_a
    return-void
.end method
