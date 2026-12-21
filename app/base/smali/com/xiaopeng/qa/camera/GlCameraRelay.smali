.class public Lcom/xiaopeng/qa/camera/GlCameraRelay;
.super Ljava/lang/Object;
.source "GlCameraRelay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;,
        Lcom/xiaopeng/qa/camera/GlCameraRelay$OutputStallListener;,
        Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;,
        Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;,
        Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;
    }
.end annotation


# static fields
.field private static final FRAGMENT_SHADER:Ljava/lang/String; = "#extension GL_OES_EGL_image_external : require\nprecision mediump float;\nvarying vec2 vTexCoord;\nvarying vec2 vBufferCoord;\nuniform samplerExternalOES uTexture;\nuniform mediump mat4 uTexMatrix;\nuniform vec4 uDewarp;\nvoid main() {\n    vec2 p = vec2(vBufferCoord.x * 1.7777778, 1.0 - vBufferCoord.y);\n    vec2 d = (p - uDewarp.xy) / uDewarp.z;\n    float rr = dot(d, d);\n    vec2 c = uDewarp.xy + d * (1.0 + uDewarp.w * rr) * uDewarp.z;\n    vec2 q = vec2(c.x / 1.7777778, 1.0 - c.y);\n    gl_FragColor = texture2D(uTexture, (uTexMatrix * vec4(q, 0.0, 1.0)).xy);\n}\n"

.field private static final NEW_OUTPUT_STALL_GRACE_MS:J = 0x1194L

.field private static final QUAD:[F

.field private static final REVIVE_NOTIFY_MAX:I = 0x4

.field private static final SILENT_STALL_MS:J = 0x4b0L

.field private static final SLOW_SWAP_MS:J = 0xc8L

.field private static final STALL_MS:J = 0x2bcL

.field private static final TAG:Ljava/lang/String; = "CameraRelay"

.field private static final VERTEX_SHADER:Ljava/lang/String; = "precision mediump float;\nattribute vec4 aPosition;\nattribute vec4 aTexCoord;\nuniform mediump mat4 uTexMatrix;\nvarying vec2 vTexCoord;\nvarying vec2 vBufferCoord;\nvoid main() {\n    gl_Position = aPosition;\n    vTexCoord = (uTexMatrix * aTexCoord).xy;\n    vBufferCoord = aTexCoord.xy;\n}\n"

.field private static final WATCH_MS:J = 0xfaL

.field private static final ZOMBIE_MAX:I = 0x8

.field private static final ZOMBIE_TTL_MS:J = 0x2710L

.field public static volatile selfHealV2:Z


# instance fields
.field private volatile alive:Z

.field private volatile baseIntervalMs:J

.field private final bufH:I

.field private final bufW:I

.field private displayPoisoned:Z

.field private eglConfig:Landroid/opengl/EGLConfig;

.field private eglContext:Landroid/opengl/EGLContext;

.field private eglDisplay:Landroid/opengl/EGLDisplay;

.field private eglIdle:Landroid/opengl/EGLSurface;

.field private volatile frameCount:J

.field private handler:Landroid/os/Handler;

.field private inputSurface:Landroid/view/Surface;

.field private inputTexId:I

.field private inputTexture:Landroid/graphics/SurfaceTexture;

.field private lastDumpMs:J

.field private volatile lastFrameMs:J

.field private volatile lastPtsNs:J

.field private lastSlowLogMs:J

.field private lastStallCheckFrame:J

.field private final lastSwapSnapshot:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private volatile leakedOutputs:I

.field private volatile liveCount:I

.field private volatile needFullRebuild:Z

.field private final outputs:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;",
            ">;"
        }
    .end annotation
.end field

.field private pendingOutputs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;",
            ">;"
        }
    .end annotation
.end field

.field private releaseIneffective:I

.field private final reviveCount:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private volatile stallListener:Lcom/xiaopeng/qa/camera/GlCameraRelay$OutputStallListener;

.field private volatile surfaceReleaseWorks:Z

.field private final texMatrix:[F

.field private thread:Landroid/os/HandlerThread;

.field private final watchdog:Ljava/lang/Runnable;

.field private final zombies:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 110
    const/16 v0, 0x10

    new-array v0, v0, [F

    fill-array-data v0, :array_e

    sput-object v0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->QUAD:[F

    .line 243
    const/4 v0, 0x1

    sput-boolean v0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->selfHealV2:Z

    return-void

    nop

    :array_e
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x0
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(II)V
    .registers 9

    .line 275
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 207
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    .line 208
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglContext:Landroid/opengl/EGLContext;

    .line 209
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglConfig:Landroid/opengl/EGLConfig;

    .line 210
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglIdle:Landroid/opengl/EGLSurface;

    .line 214
    const/4 v1, 0x0

    iput v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputTexId:I

    .line 216
    const/16 v2, 0x10

    new-array v2, v2, [F

    iput-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->texMatrix:[F

    .line 217
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastPtsNs:J

    .line 219
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    .line 221
    iput v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->liveCount:I

    .line 223
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->reviveCount:Ljava/util/HashMap;

    .line 225
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->pendingOutputs:Ljava/util/ArrayList;

    .line 227
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->alive:Z

    .line 228
    iput-wide v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->frameCount:J

    .line 229
    iput-wide v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastFrameMs:J

    .line 230
    iput-wide v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastSlowLogMs:J

    .line 232
    iput-wide v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->baseIntervalMs:J

    .line 234
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->stallListener:Lcom/xiaopeng/qa/camera/GlCameraRelay$OutputStallListener;

    .line 236
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastSwapSnapshot:Ljava/util/concurrent/ConcurrentHashMap;

    .line 239
    const-wide/16 v4, -0x1

    iput-wide v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastStallCheckFrame:J

    .line 249
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->zombies:Ljava/util/ArrayList;

    .line 251
    iput v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->leakedOutputs:I

    .line 253
    iput v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->releaseIneffective:I

    .line 255
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->surfaceReleaseWorks:Z

    .line 257
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->needFullRebuild:Z

    .line 259
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->displayPoisoned:Z

    .line 1213
    iput-wide v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastDumpMs:J

    .line 1240
    new-instance v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$9;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/GlCameraRelay$9;-><init>(Lcom/xiaopeng/qa/camera/GlCameraRelay;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->watchdog:Ljava/lang/Runnable;

    .line 276
    if-lez p1, :cond_65

    goto :goto_67

    :cond_65
    const/16 p1, 0x500

    :goto_67
    iput p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->bufW:I

    .line 277
    if-lez p2, :cond_6c

    goto :goto_6e

    :cond_6c
    const/16 p2, 0x2d0

    :goto_6e
    iput p2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->bufH:I

    .line 278
    return-void
.end method

.method static synthetic access$000()[F
    .registers 1

    .line 48
    sget-object v0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->QUAD:[F

    return-object v0
.end method

.method static synthetic access$100(Lcom/xiaopeng/qa/camera/GlCameraRelay;)Landroid/opengl/EGLDisplay;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/xiaopeng/qa/camera/GlCameraRelay;Ljava/lang/String;)V
    .registers 2

    .line 48
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->notifyStall(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$102(Lcom/xiaopeng/qa/camera/GlCameraRelay;Landroid/opengl/EGLDisplay;)Landroid/opengl/EGLDisplay;
    .registers 2

    .line 48
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/xiaopeng/qa/camera/GlCameraRelay;)I
    .registers 1

    .line 48
    iget p0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputTexId:I

    return p0
.end method

.method static synthetic access$1200(Lcom/xiaopeng/qa/camera/GlCameraRelay;)Ljava/util/concurrent/ConcurrentHashMap;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastSwapSnapshot:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/xiaopeng/qa/camera/GlCameraRelay;)J
    .registers 3

    .line 48
    iget-wide v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastSlowLogMs:J

    return-wide v0
.end method

.method static synthetic access$1302(Lcom/xiaopeng/qa/camera/GlCameraRelay;J)J
    .registers 3

    .line 48
    iput-wide p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastSlowLogMs:J

    return-wide p1
.end method

.method static synthetic access$1400(Lcom/xiaopeng/qa/camera/GlCameraRelay;Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)Z
    .registers 2

    .line 48
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->initOutputGl(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1500(Lcom/xiaopeng/qa/camera/GlCameraRelay;Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V
    .registers 2

    .line 48
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->releaseOutputGl(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/xiaopeng/qa/camera/GlCameraRelay;J)V
    .registers 3

    .line 48
    invoke-direct {p0, p1, p2}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->reapZombies(J)V

    return-void
.end method

.method static synthetic access$1700(Lcom/xiaopeng/qa/camera/GlCameraRelay;)V
    .registers 1

    .line 48
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->checkOutputStalls()V

    return-void
.end method

.method static synthetic access$1800(Lcom/xiaopeng/qa/camera/GlCameraRelay;J)V
    .registers 3

    .line 48
    invoke-direct {p0, p1, p2}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->dumpOutputStatus(J)V

    return-void
.end method

.method static synthetic access$1900(Lcom/xiaopeng/qa/camera/GlCameraRelay;)Landroid/os/Handler;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Lcom/xiaopeng/qa/camera/GlCameraRelay;)V
    .registers 1

    .line 48
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->initGl()V

    return-void
.end method

.method static synthetic access$302(Lcom/xiaopeng/qa/camera/GlCameraRelay;Z)Z
    .registers 2

    .line 48
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->displayPoisoned:Z

    return p1
.end method

.method static synthetic access$400(Lcom/xiaopeng/qa/camera/GlCameraRelay;Ljava/util/ArrayList;)V
    .registers 2

    .line 48
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->applyOutputs(Ljava/util/ArrayList;)V

    return-void
.end method

.method static synthetic access$500(Lcom/xiaopeng/qa/camera/GlCameraRelay;)Ljava/util/LinkedHashMap;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    return-object p0
.end method

.method static synthetic access$600(Lcom/xiaopeng/qa/camera/GlCameraRelay;Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V
    .registers 2

    .line 48
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->destroyOutput(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V

    return-void
.end method

.method static synthetic access$700(Lcom/xiaopeng/qa/camera/GlCameraRelay;)V
    .registers 1

    .line 48
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->releaseGl()V

    return-void
.end method

.method static synthetic access$800(Lcom/xiaopeng/qa/camera/GlCameraRelay;)V
    .registers 1

    .line 48
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->drawFrame()V

    return-void
.end method

.method static synthetic access$900(Lcom/xiaopeng/qa/camera/GlCameraRelay;)Z
    .registers 1

    .line 48
    iget-boolean p0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->alive:Z

    return p0
.end method

.method private applyOutputs(Ljava/util/ArrayList;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;",
            ">;)V"
        }
    .end annotation

    .line 767
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->alive:Z

    if-nez v0, :cond_c

    .line 768
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->pendingOutputs:Ljava/util/ArrayList;

    .line 769
    return-void

    .line 772
    :cond_c
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 773
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_5c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 774
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    .line 775
    nop

    .line 776
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_34
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4f

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    .line 777
    invoke-virtual {v7}, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->identity()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v5, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->identity:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4e

    .line 778
    nop

    .line 779
    goto :goto_50

    .line 781
    :cond_4e
    goto :goto_34

    .line 776
    :cond_4f
    move v3, v4

    .line 782
    :goto_50
    if-nez v3, :cond_5b

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 783
    :cond_5b
    goto :goto_1b

    .line 784
    :cond_5c
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_60
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 785
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    .line 786
    if-eqz v1, :cond_79

    invoke-direct {p0, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->destroyOutput(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V

    .line 787
    :cond_79
    goto :goto_60

    .line 788
    :cond_7a
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    iput v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->liveCount:I

    .line 790
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_86
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    .line 791
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    iget-object v2, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    .line 792
    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->identity()Ljava/lang/String;

    move-result-object v2

    .line 793
    if-eqz v1, :cond_ac

    iget-object v5, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->identity:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ac

    move v5, v3

    goto :goto_ad

    :cond_ac
    move v5, v4

    .line 794
    :goto_ad
    if-eqz v5, :cond_be

    iget-boolean v6, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->dead:Z

    if-nez v6, :cond_be

    iget-object v6, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    sget-object v7, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v6, v7, :cond_be

    .line 796
    iget-boolean v0, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->paused:Z

    iput-boolean v0, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->paused:Z

    .line 797
    goto :goto_86

    .line 803
    :cond_be
    nop

    .line 804
    if-eqz v5, :cond_d5

    .line 805
    iget-object v5, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->reviveCount:Ljava/util/HashMap;

    iget-object v6, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 806
    if-nez v5, :cond_cf

    move v5, v4

    goto :goto_d3

    :cond_cf
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    :goto_d3
    add-int/2addr v5, v3

    goto :goto_d6

    .line 804
    :cond_d5
    move v5, v4

    .line 808
    :goto_d6
    if-eqz v1, :cond_e2

    .line 809
    iget-object v6, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    iget-object v7, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 810
    invoke-direct {p0, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->destroyOutput(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V

    .line 812
    :cond_e2
    const/4 v1, 0x4

    const-string v6, "CameraRelay"

    if-lt v5, v1, :cond_115

    .line 814
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u8f93\u51fa "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v7, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " \u540c\u4e00\u7eb9\u7406\u8fde\u7eed\u91cd\u5efa "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " \u6b21\u4ecd\u5f02\u5e38\uff0c\u8bf7\u6c42\u4e0a\u5c42\u6362\u7eb9\u7406"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 815
    iget-object v1, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->notifyStall(Ljava/lang/String;)V

    .line 816
    move v5, v4

    .line 818
    :cond_115
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->reviveCount:Ljava/util/HashMap;

    iget-object v7, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v1, v7, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 819
    new-instance v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    invoke-direct {v1, v0, v2}, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;-><init>(Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;Ljava/lang/String;)V

    .line 820
    iget-boolean v2, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->paused:Z

    iput-boolean v2, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->paused:Z

    .line 821
    invoke-direct {p0, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->createOutput(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)Z

    move-result v2

    if-eqz v2, :cond_196

    .line 822
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    iget-object v5, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v2, v5, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 823
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->size()I

    move-result v2

    iput v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->liveCount:I

    .line 824
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8f93\u51fa\u5df2\u5c31\u7eea key="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->width:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->height:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u7ebf\u7a0b="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 825
    iget-object v2, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->thread:Landroid/os/HandlerThread;

    if-nez v2, :cond_174

    const-string v1, "-"

    goto :goto_17a

    :cond_174
    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getName()Ljava/lang/String;

    move-result-object v1

    :goto_17a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u8f93\u51fa\u8868="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    .line 826
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 824
    invoke-static {v6, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1ae

    .line 828
    :cond_196
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8f93\u51fa\u521b\u5efa\u5931\u8d25 key="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 830
    :goto_1ae
    goto/16 :goto_86

    .line 831
    :cond_1b0
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->handler:Landroid/os/Handler;

    if-eqz p1, :cond_1cb

    iget-boolean p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->alive:Z

    if-eqz p1, :cond_1cb

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result p1

    if-nez p1, :cond_1cb

    .line 836
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->watchdog:Ljava/lang/Runnable;

    const-wide/16 v1, 0xfa

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 838
    :cond_1cb
    return-void
.end method

.method private checkOutputStalls()V
    .registers 19

    .line 1263
    move-object/from16 v0, p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 1266
    iget-wide v3, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->frameCount:J

    iget-wide v5, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastStallCheckFrame:J

    cmp-long v3, v3, v5

    const/4 v4, 0x0

    if-eqz v3, :cond_11

    const/4 v3, 0x1

    goto :goto_12

    :cond_11
    move v3, v4

    .line 1267
    :goto_12
    iget-wide v6, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->frameCount:J

    iput-wide v6, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastStallCheckFrame:J

    .line 1268
    nop

    .line 1269
    iget-object v6, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v6}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v7, 0x0

    :goto_22
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_103

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    .line 1270
    iget-boolean v9, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->dead:Z

    if-eqz v9, :cond_33

    goto :goto_22

    .line 1272
    :cond_33
    iget-boolean v9, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->paused:Z

    if-eqz v9, :cond_3a

    .line 1273
    iput v4, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->silentStreak:I

    .line 1274
    goto :goto_22

    .line 1276
    :cond_3a
    iget-boolean v9, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busy:Z

    const-wide/16 v10, 0x0

    if-eqz v9, :cond_45

    iget-wide v12, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busySinceMs:J

    sub-long v12, v1, v12

    goto :goto_46

    :cond_45
    move-wide v12, v10

    .line 1277
    :goto_46
    iget-boolean v9, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busy:Z

    if-eqz v9, :cond_52

    const-wide/16 v14, 0x2bc

    cmp-long v9, v12, v14

    if-ltz v9, :cond_52

    const/4 v9, 0x1

    goto :goto_53

    :cond_52
    move v9, v4

    .line 1278
    :goto_53
    if-nez v9, :cond_8d

    if-eqz v3, :cond_8d

    .line 1284
    iget-wide v14, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->lastSwapMs:J

    cmp-long v14, v14, v10

    if-lez v14, :cond_60

    iget-wide v14, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->lastSwapMs:J

    goto :goto_62

    :cond_60
    iget-wide v14, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->createdMs:J

    .line 1285
    :goto_62
    iget-wide v4, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->lastSwapMs:J

    cmp-long v4, v4, v10

    if-lez v4, :cond_6b

    const-wide/16 v4, 0x4b0

    goto :goto_6d

    :cond_6b
    const-wide/16 v4, 0x1194

    .line 1286
    :goto_6d
    sub-long v16, v1, v14

    .line 1287
    cmp-long v10, v14, v10

    if-lez v10, :cond_8a

    cmp-long v4, v16, v4

    if-ltz v4, :cond_8a

    .line 1288
    iget v4, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->silentStreak:I

    const/4 v5, 0x1

    add-int/2addr v4, v5

    iput v4, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->silentStreak:I

    .line 1289
    iget v4, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->silentStreak:I

    const/4 v5, 0x2

    if-lt v4, v5, :cond_88

    .line 1290
    nop

    .line 1291
    move-wide/from16 v12, v16

    const/4 v4, 0x0

    const/4 v9, 0x1

    goto :goto_8d

    .line 1289
    :cond_88
    const/4 v4, 0x0

    goto :goto_8d

    .line 1294
    :cond_8a
    const/4 v4, 0x0

    iput v4, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->silentStreak:I

    .line 1297
    :cond_8d
    :goto_8d
    if-nez v9, :cond_90

    goto :goto_22

    .line 1298
    :cond_90
    const/4 v5, 0x1

    iput-boolean v5, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->dead:Z

    .line 1299
    iget v9, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->stallCount:I

    add-int/2addr v9, v5

    iput v9, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->stallCount:I

    .line 1300
    iget v9, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->recoverCount:I

    add-int/2addr v9, v5

    iput v9, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->recoverCount:I

    .line 1301
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u8f93\u51fa "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v10, v10, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u963b\u585e/\u9759\u9ed8 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "ms\uff0c\u5df2\u9694\u79bb\u8be5\u8def\uff08\u5176\u4ed6\u8f93\u51fa\u7ee7\u7eed\uff09 \u672c\u8def\u5224\u6b7b="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v10, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->stallCount:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u672c\u6b21swap="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-wide v10, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->swapCostMs:J

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "ms \u5cf0\u503c="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-wide v10, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->swapMaxMs:J

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "ms \u8d85700="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v10, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->swapOver700:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "CameraRelay"

    invoke-static {v10, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1304
    if-nez v7, :cond_fa

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 1305
    :cond_fa
    iget-object v8, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v8, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1306
    goto/16 :goto_22

    .line 1307
    :cond_103
    if-nez v7, :cond_106

    return-void

    .line 1308
    :cond_106
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_130

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1309
    iget-object v3, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    .line 1313
    if-eqz v3, :cond_124

    .line 1314
    invoke-direct {v0, v3}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->discardOutput(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V

    goto :goto_12c

    .line 1316
    :cond_124
    iget-object v3, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->size()I

    move-result v3

    iput v3, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->liveCount:I

    .line 1318
    :goto_12c
    invoke-direct {v0, v2}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->notifyStall(Ljava/lang/String;)V

    .line 1319
    goto :goto_10a

    .line 1320
    :cond_130
    iget-object v1, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    iput v1, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->liveCount:I

    .line 1321
    return-void
.end method

.method private compileShader(ILjava/lang/String;)I
    .registers 6

    .line 953
    invoke-static {p1}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p1

    .line 954
    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    .line 955
    :cond_8
    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 956
    invoke-static {p1}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 957
    const/4 p2, 0x1

    new-array v1, p2, [I

    .line 958
    const v2, 0x8b81

    invoke-static {p1, v2, v1, v0}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 959
    aget v1, v1, v0

    if-eq v1, p2, :cond_3b

    .line 960
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "shader \u7f16\u8bd1\u5931\u8d25: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v1, "CameraRelay"

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 961
    invoke-static {p1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 962
    return v0

    .line 964
    :cond_3b
    return p1
.end method

.method private createExternalTexture()I
    .registers 6

    .line 597
    const/4 v0, 0x1

    new-array v1, v0, [I

    .line 598
    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 599
    aget v0, v1, v2

    if-nez v0, :cond_c

    return v2

    .line 600
    :cond_c
    const v3, 0x8d65

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 601
    const/16 v0, 0x2801

    const v4, 0x46180400    # 9729.0f

    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    .line 603
    const/16 v0, 0x2800

    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    .line 605
    const/16 v0, 0x2802

    const v4, 0x812f

    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 607
    const/16 v0, 0x2803

    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 609
    aget v0, v1, v2

    return v0
.end method

.method private createOutput(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)Z
    .registers 9

    .line 842
    new-instance v0, Landroid/os/HandlerThread;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RelayOut-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v2, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->thread:Landroid/os/HandlerThread;

    .line 843
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 844
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->handler:Landroid/os/Handler;

    .line 845
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 846
    new-array v2, v1, [Z

    const/4 v3, 0x0

    aput-boolean v3, v2, v3

    .line 847
    new-instance v4, Lcom/xiaopeng/qa/camera/GlCameraRelay$7;

    invoke-direct {v4, p0, v2, p1, v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay$7;-><init>(Lcom/xiaopeng/qa/camera/GlCameraRelay;[ZLcom/xiaopeng/qa/camera/GlCameraRelay$Output;Ljava/util/concurrent/CountDownLatch;)V

    .line 859
    iget-object v5, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->handler:Landroid/os/Handler;

    invoke-virtual {v5, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 861
    :try_start_45
    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x4b0

    invoke-virtual {v0, v5, v6, v4}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_4c
    .catch Ljava/lang/InterruptedException; {:try_start_45 .. :try_end_4c} :catch_4d

    .line 863
    goto :goto_4e

    .line 862
    :catch_4d
    move-exception v0

    .line 864
    :goto_4e
    aget-boolean v0, v2, v3

    if-nez v0, :cond_56

    .line 865
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->destroyOutput(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V

    .line 866
    return v3

    .line 868
    :cond_56
    return v1
.end method

.method private destroyEglNow(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V
    .registers 4

    .line 1069
    if-nez p1, :cond_3

    return-void

    .line 1071
    :cond_3
    :try_start_3
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    if-eqz v0, :cond_1a

    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v0, v1, :cond_1a

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v0, v1, :cond_1a

    .line 1073
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_1b

    .line 1076
    :cond_1a
    goto :goto_1c

    .line 1075
    :catchall_1b
    move-exception v0

    .line 1077
    :goto_1c
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    .line 1079
    :try_start_20
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ctx:Landroid/opengl/EGLContext;

    if-eqz v0, :cond_37

    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ctx:Landroid/opengl/EGLContext;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v0, v1, :cond_37

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v0, v1, :cond_37

    .line 1081
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ctx:Landroid/opengl/EGLContext;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z
    :try_end_37
    .catchall {:try_start_20 .. :try_end_37} :catchall_38

    .line 1084
    :cond_37
    goto :goto_39

    .line 1083
    :catchall_38
    move-exception v0

    .line 1085
    :goto_39
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ctx:Landroid/opengl/EGLContext;

    .line 1086
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    if-eqz v0, :cond_4b

    .line 1088
    :try_start_41
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V
    :try_end_46
    .catchall {:try_start_41 .. :try_end_46} :catchall_47

    .line 1090
    goto :goto_48

    .line 1089
    :catchall_47
    move-exception v0

    .line 1091
    :goto_48
    const/4 v0, 0x0

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    .line 1093
    :cond_4b
    iget-boolean v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->counted:Z

    if-eqz v0, :cond_5c

    .line 1094
    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->counted:Z

    .line 1095
    iget p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->leakedOutputs:I

    add-int/lit8 p1, p1, -0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->leakedOutputs:I

    .line 1097
    :cond_5c
    return-void
.end method

.method private destroyOutput(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V
    .registers 4

    .line 969
    if-nez p1, :cond_3

    return-void

    .line 970
    :cond_3
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->dead:Z

    .line 971
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastSwapSnapshot:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 972
    sget-boolean v0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->selfHealV2:Z

    if-nez v0, :cond_28

    .line 974
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_27

    iget-boolean v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busy:Z

    if-eqz v0, :cond_1c

    goto :goto_27

    .line 980
    :cond_1c
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$8;

    invoke-direct {v1, p0, p1}, Lcom/xiaopeng/qa/camera/GlCameraRelay$8;-><init>(Lcom/xiaopeng/qa/camera/GlCameraRelay;Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 995
    return-void

    .line 974
    :cond_27
    :goto_27
    return-void

    .line 977
    :cond_28
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->discardOutput(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V

    .line 978
    return-void
.end method

.method private discardOutput(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V
    .registers 8

    .line 1030
    if-nez p1, :cond_3

    return-void

    .line 1031
    :cond_3
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->dead:Z

    .line 1032
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastSwapSnapshot:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v2, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v2, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1033
    nop

    .line 1034
    iget-object v1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    const/4 v2, 0x0

    if-eqz v1, :cond_23

    .line 1036
    :try_start_15
    iget-object v1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    invoke-virtual {v1}, Landroid/view/Surface;->release()V
    :try_end_1a
    .catchall {:try_start_15 .. :try_end_1a} :catchall_1d

    .line 1037
    nop

    .line 1039
    move v1, v0

    goto :goto_1f

    .line 1038
    :catchall_1d
    move-exception v1

    move v1, v2

    .line 1040
    :goto_1f
    const/4 v3, 0x0

    iput-object v3, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    goto :goto_24

    .line 1034
    :cond_23
    move v1, v2

    .line 1042
    :goto_24
    iget-object v3, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->thread:Landroid/os/HandlerThread;

    if-eqz v3, :cond_2f

    .line 1044
    :try_start_28
    iget-object v3, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->quitSafely()Z
    :try_end_2d
    .catchall {:try_start_28 .. :try_end_2d} :catchall_2e

    .line 1046
    goto :goto_2f

    .line 1045
    :catchall_2e
    move-exception v3

    .line 1048
    :cond_2f
    :goto_2f
    iget-object v3, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->thread:Landroid/os/HandlerThread;

    if-eqz v3, :cond_3b

    iget-object v3, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v3

    if-nez v3, :cond_3c

    :cond_3b
    move v2, v0

    .line 1049
    :cond_3c
    if-eqz v2, :cond_46

    iget-boolean v2, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busy:Z

    if-nez v2, :cond_46

    .line 1051
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->destroyEglNow(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V

    .line 1052
    return-void

    .line 1054
    :cond_46
    iget-boolean v2, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->counted:Z

    if-nez v2, :cond_51

    .line 1055
    iput-boolean v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->counted:Z

    .line 1056
    iget v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->leakedOutputs:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->leakedOutputs:I

    .line 1058
    :cond_51
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->zombies:Ljava/util/ArrayList;

    new-instance v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-direct {v3, p1, v4, v5, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;-><init>(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;JZ)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1059
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8f93\u51fa "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " \u5df2\u6458\u8868\u5e76\u8fdb\u5165\u50f5\u5c38\u961f\u5217\uff08\u627f\u8f7d\u9762\u5df2\u91ca\u653e="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\uff09\u3001\u5f53\u524d\u50f5\u5c38="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->zombies:Ljava/util/ArrayList;

    .line 1060
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u6cc4\u6f0f="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->leakedOutputs:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1059
    const-string v1, "CameraRelay"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1061
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->zombies:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v2, 0x8

    if-le p1, v2, :cond_d9

    .line 1062
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->needFullRebuild:Z

    .line 1063
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u50f5\u5c38\u8f93\u51fa "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->zombies:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u8def\uff0c\u8d85\u8fc7\u4e0a\u9650 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\uff0c\u8bf7\u6c42\u6574\u5b9e\u4f8b\u91cd\u5efa"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1065
    :cond_d9
    return-void
.end method

.method private drawFrame()V
    .registers 13

    .line 618
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->alive:Z

    if-eqz v0, :cond_b0

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputTexture:Landroid/graphics/SurfaceTexture;

    if-nez v0, :cond_a

    goto/16 :goto_b0

    .line 620
    :cond_a
    :try_start_a
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglContext:Landroid/opengl/EGLContext;

    if-eq v0, v1, :cond_19

    .line 621
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglIdle:Landroid/opengl/EGLSurface;

    invoke-static {v0, v2, v2, v1}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 623
    :cond_19
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 624
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputTexture:Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->texMatrix:[F

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V
    :try_end_25
    .catchall {:try_start_a .. :try_end_25} :catchall_ae

    .line 627
    nop

    .line 628
    iget-wide v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->frameCount:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->frameCount:J

    .line 629
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastFrameMs:J

    .line 630
    nop

    .line 632
    const-wide/16 v0, 0x0

    :try_start_36
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v2}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    move-result-wide v2
    :try_end_3c
    .catchall {:try_start_36 .. :try_end_3c} :catchall_3d

    .line 634
    goto :goto_3f

    .line 633
    :catchall_3d
    move-exception v2

    move-wide v2, v0

    .line 635
    :goto_3f
    iput-wide v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastPtsNs:J

    .line 638
    :try_start_41
    invoke-static {}, Landroid/opengl/GLES20;->glFlush()V
    :try_end_44
    .catchall {:try_start_41 .. :try_end_44} :catchall_45

    .line 640
    goto :goto_46

    .line 639
    :catchall_45
    move-exception v4

    .line 641
    :goto_46
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4f

    return-void

    .line 642
    :cond_4f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 643
    iget-object v6, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v6}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_5d
    :goto_5d
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_ad

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    .line 644
    iget-boolean v8, v7, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->dead:Z

    if-nez v8, :cond_5d

    iget-object v8, v7, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->handler:Landroid/os/Handler;

    if-nez v8, :cond_72

    goto :goto_5d

    .line 645
    :cond_72
    iget-boolean v8, v7, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busy:Z

    if-eqz v8, :cond_77

    goto :goto_5d

    .line 648
    :cond_77
    iget-boolean v8, v7, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->paused:Z

    if-eqz v8, :cond_7c

    goto :goto_5d

    .line 649
    :cond_7c
    iget-wide v8, v7, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->minIntervalMs:J

    iget-wide v10, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->baseIntervalMs:J

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    .line 650
    cmp-long v10, v8, v0

    if-lez v10, :cond_91

    iget-wide v10, v7, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->lastSwapMs:J

    sub-long v10, v4, v10

    cmp-long v8, v10, v8

    if-gez v8, :cond_91

    goto :goto_5d

    .line 651
    :cond_91
    const/4 v8, 0x1

    iput-boolean v8, v7, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busy:Z

    .line 652
    iput-wide v4, v7, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busySinceMs:J

    .line 653
    iget-object v8, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->texMatrix:[F

    iget-object v9, v7, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->texMatrix:[F

    const/16 v10, 0x10

    const/4 v11, 0x0

    invoke-static {v8, v11, v9, v11, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 654
    iput-wide v2, v7, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->framePtsNs:J

    .line 655
    iget-object v8, v7, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->handler:Landroid/os/Handler;

    new-instance v9, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;

    invoke-direct {v9, p0, v7}, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;-><init>(Lcom/xiaopeng/qa/camera/GlCameraRelay;Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V

    invoke-virtual {v8, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 656
    goto :goto_5d

    .line 657
    :cond_ad
    return-void

    .line 625
    :catchall_ae
    move-exception v0

    .line 626
    return-void

    .line 618
    :cond_b0
    :goto_b0
    return-void
.end method

.method private dumpOutputStatus(J)V
    .registers 13

    .line 1217
    iget-wide v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastDumpMs:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-gez v0, :cond_b

    return-void

    .line 1218
    :cond_b
    iput-wide p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastDumpMs:J

    .line 1219
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1220
    const-string v1, "\u8f93\u51fa\u72b6\u6001 \u8868="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1221
    const-string v2, " \u6d3b="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputCountActive()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1222
    const-string v2, " \u50f5\u5c38="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->zombies:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1223
    const-string v2, " \u6cc4\u6f0f="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->leakedOutputs:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1224
    const-string v2, " \u5e27="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->frameCount:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 1225
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_61
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_12c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    .line 1226
    const-string v3, " || "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v4, v4, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1227
    const-string v4, " busy="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busy:Z

    const-string v5, "ms"

    if-eqz v4, :cond_9d

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v6, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busySinceMs:J

    sub-long v6, p1, v6

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_9f

    :cond_9d
    const-string v4, "-"

    :goto_9f
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1228
    const-string v4, " \u6682\u505c="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->paused:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1229
    const-string v4, " \u6b7b="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->dead:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1230
    const-string v4, " \u672b\u6b21swap="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v6, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->lastSwapMs:J

    const-wide/16 v8, 0x0

    cmp-long v4, v6, v8

    if-lez v4, :cond_e1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v6, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->lastSwapMs:J

    sub-long v6, p1, v6

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "ms\u524d"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_e3

    :cond_e1
    const-string v4, "\u4ece\u672a"

    :goto_e3
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1231
    const-string v4, " \u672c\u6b21="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v6, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->swapCostMs:J

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1232
    const-string v4, " \u5cf0\u503c="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v6, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->swapMaxMs:J

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1233
    const-string v4, " \u8d85700="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->swapOver700:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1234
    const-string v4, " \u5224\u6b7b="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->stallCount:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1235
    const-string v4, " \u6551="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v2, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->recoverCount:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1236
    goto/16 :goto_61

    .line 1237
    :cond_12c
    const-string p1, "CameraRelay"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1238
    return-void
.end method

.method private ensureThread()V
    .registers 3

    .line 519
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->thread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_5

    return-void

    .line 520
    :cond_5
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "CameraGlRelayIn"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->thread:Landroid/os/HandlerThread;

    .line 521
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 522
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->handler:Landroid/os/Handler;

    .line 523
    return-void
.end method

.method private initGl()V
    .registers 15

    .line 526
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v1

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    .line 527
    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    const-string v3, "CameraRelay"

    if-ne v1, v2, :cond_13

    .line 528
    const-string v0, "eglGetDisplay \u5931\u8d25"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 529
    return-void

    .line 531
    :cond_13
    const/4 v1, 0x2

    new-array v2, v1, [I

    .line 532
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    const/4 v5, 0x1

    invoke-static {v4, v2, v0, v2, v5}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    move-result v2

    if-nez v2, :cond_29

    .line 533
    const-string v0, "eglInitialize \u5931\u8d25"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    .line 535
    return-void

    .line 537
    :cond_29
    const/16 v2, 0xd

    new-array v7, v2, [I

    fill-array-data v7, :array_11a

    .line 546
    new-array v2, v5, [Landroid/opengl/EGLConfig;

    .line 547
    new-array v4, v5, [I

    .line 548
    iget-object v6, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v13, 0x0

    move-object v9, v2

    move-object v12, v4

    invoke-static/range {v6 .. v13}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    move-result v6

    if-eqz v6, :cond_113

    aget v4, v4, v0

    if-gtz v4, :cond_48

    goto/16 :goto_113

    .line 553
    :cond_48
    aget-object v2, v2, v0

    iput-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglConfig:Landroid/opengl/EGLConfig;

    .line 554
    const/16 v4, 0x3098

    const/16 v6, 0x3038

    filled-new-array {v4, v1, v6}, [I

    move-result-object v1

    .line 555
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v7, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v4, v2, v7, v1, v0}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v1

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglContext:Landroid/opengl/EGLContext;

    .line 557
    if-eqz v1, :cond_10d

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-ne v1, v2, :cond_66

    goto/16 :goto_10d

    .line 561
    :cond_66
    const/16 v1, 0x3057

    const/16 v2, 0x3056

    filled-new-array {v1, v5, v2, v5, v6}, [I

    move-result-object v1

    .line 562
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglConfig:Landroid/opengl/EGLConfig;

    invoke-static {v2, v4, v1, v0}, Landroid/opengl/EGL14;->eglCreatePbufferSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;[II)Landroid/opengl/EGLSurface;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglIdle:Landroid/opengl/EGLSurface;

    .line 563
    if-eqz v0, :cond_107

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-ne v0, v1, :cond_80

    goto/16 :goto_107

    .line 567
    :cond_80
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglIdle:Landroid/opengl/EGLSurface;

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglContext:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v1, v2}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v0

    if-nez v0, :cond_92

    .line 568
    const-string v0, "eglMakeCurrent(idle) \u5931\u8d25"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 569
    return-void

    .line 571
    :cond_92
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->createExternalTexture()I

    move-result v0

    iput v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputTexId:I

    .line 572
    if-nez v0, :cond_a0

    .line 573
    const-string v0, "\u5916\u90e8\u7eb9\u7406\u521b\u5efa\u5931\u8d25"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 574
    return-void

    .line 576
    :cond_a0
    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputTexId:I

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputTexture:Landroid/graphics/SurfaceTexture;

    .line 577
    iget v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->bufW:I

    iget v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->bufH:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 578
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputTexture:Landroid/graphics/SurfaceTexture;

    new-instance v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$6;

    invoke-direct {v1, p0}, Lcom/xiaopeng/qa/camera/GlCameraRelay$6;-><init>(Lcom/xiaopeng/qa/camera/GlCameraRelay;)V

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->handler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;Landroid/os/Handler;)V

    .line 584
    new-instance v0, Landroid/view/Surface;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputTexture:Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputSurface:Landroid/view/Surface;

    .line 585
    iput-boolean v5, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->alive:Z

    .line 586
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GL \u4e2d\u8f6c\u5c31\u7eea\uff08\u591a\u8f93\u51fa\u72ec\u7acb\u7ebf\u7a0b\uff09buffer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->bufW:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->bufH:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 587
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->pendingOutputs:Ljava/util/ArrayList;

    if-eqz v0, :cond_f6

    .line 588
    nop

    .line 589
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->pendingOutputs:Ljava/util/ArrayList;

    .line 590
    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->applyOutputs(Ljava/util/ArrayList;)V

    .line 592
    :cond_f6
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 593
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->watchdog:Ljava/lang/Runnable;

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 594
    return-void

    .line 564
    :cond_107
    :goto_107
    const-string v0, "eglCreatePbufferSurface \u5931\u8d25"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 565
    return-void

    .line 558
    :cond_10d
    :goto_10d
    const-string v0, "eglCreateContext \u5931\u8d25"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 559
    return-void

    .line 550
    :cond_113
    :goto_113
    const-string v0, "eglChooseConfig \u5931\u8d25"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 551
    return-void

    nop

    :array_11a
    .array-data 4
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3021
        0x0
        0x3040
        0x4
        0x3033
        0x5
        0x3038
    .end array-data
.end method

.method private initOutputGl(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)Z
    .registers 9

    .line 872
    const/16 v0, 0x3098

    const/4 v1, 0x2

    const/16 v2, 0x3038

    filled-new-array {v0, v1, v2}, [I

    move-result-object v0

    .line 873
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglConfig:Landroid/opengl/EGLConfig;

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglContext:Landroid/opengl/EGLContext;

    const/4 v5, 0x0

    invoke-static {v1, v3, v4, v0, v5}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v1

    iput-object v1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ctx:Landroid/opengl/EGLContext;

    .line 874
    iget-object v1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ctx:Landroid/opengl/EGLContext;

    const-string v3, "CameraRelay"

    if-eqz v1, :cond_102

    iget-object v1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ctx:Landroid/opengl/EGLContext;

    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-ne v1, v4, :cond_24

    goto/16 :goto_102

    .line 884
    :cond_24
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->texture:Landroid/graphics/SurfaceTexture;

    const/4 v1, 0x0

    if-eqz v0, :cond_4f

    .line 887
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->texture:Landroid/graphics/SurfaceTexture;

    iget v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->bufW:I

    iget v6, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->bufH:I

    invoke-virtual {v0, v4, v6}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 888
    new-instance v0, Landroid/view/Surface;

    iget-object v4, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v4, v4, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->texture:Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v4}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    .line 889
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_4c

    .line 890
    iput-object v1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    .line 891
    return v5

    .line 893
    :cond_4c
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    goto :goto_65

    .line 895
    :cond_4f
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_101

    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->surface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_61

    goto/16 :goto_101

    .line 896
    :cond_61
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->surface:Landroid/view/Surface;

    .line 898
    :goto_65
    filled-new-array {v2}, [I

    move-result-object v2

    .line 899
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v6, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglConfig:Landroid/opengl/EGLConfig;

    invoke-static {v4, v6, v0, v2, v5}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;

    move-result-object v0

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    .line 900
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    if-eqz v0, :cond_d5

    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-ne v0, v2, :cond_7e

    goto :goto_d5

    .line 912
    :cond_7e
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    iget-object v2, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    iget-object v4, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ctx:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v2, v4}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v0

    if-nez v0, :cond_a7

    .line 913
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8f93\u51fa\u4e0a\u4e0b\u6587 makeCurrent \u5931\u8d25 key="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 914
    return v5

    .line 916
    :cond_a7
    const/4 v0, 0x1

    new-array v1, v0, [I

    .line 917
    new-array v0, v0, [I

    .line 918
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v3, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    const/16 v4, 0x3057

    invoke-static {v2, v3, v4, v1, v5}, Landroid/opengl/EGL14;->eglQuerySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;I[II)Z

    .line 919
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v3, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    const/16 v4, 0x3056

    invoke-static {v2, v3, v4, v0, v5}, Landroid/opengl/EGL14;->eglQuerySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;I[II)Z

    .line 920
    aget v1, v1, v5

    if-lez v1, :cond_c3

    goto :goto_c5

    :cond_c3
    iget v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->bufW:I

    :goto_c5
    iput v1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->width:I

    .line 921
    aget v0, v0, v5

    if-lez v0, :cond_cc

    goto :goto_ce

    :cond_cc
    iget v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->bufH:I

    :goto_ce
    iput v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->height:I

    .line 922
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->initProgram(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)Z

    move-result p1

    return p1

    .line 901
    :cond_d5
    :goto_d5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "eglCreateWindowSurface \u5931\u8d25 key="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v2, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 902
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    .line 903
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    if-eqz v0, :cond_100

    .line 905
    :try_start_f7
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V
    :try_end_fc
    .catchall {:try_start_f7 .. :try_end_fc} :catchall_fd

    .line 907
    goto :goto_fe

    .line 906
    :catchall_fd
    move-exception v0

    .line 908
    :goto_fe
    iput-object v1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    .line 910
    :cond_100
    return v5

    .line 895
    :cond_101
    :goto_101
    return v5

    .line 875
    :cond_102
    :goto_102
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5171\u4eab\u4e0a\u4e0b\u6587\u521b\u5efa\u5931\u8d25 key="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v2, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff0c\u8be5\u8def\u6539\u7528\u72ec\u7acb\u4e0a\u4e0b\u6587"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 876
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglConfig:Landroid/opengl/EGLConfig;

    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v1, v2, v4, v0, v5}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v0

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ctx:Landroid/opengl/EGLContext;

    .line 878
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ctx:Landroid/opengl/EGLContext;

    if-eqz v0, :cond_154

    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ctx:Landroid/opengl/EGLContext;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-ne v0, v1, :cond_139

    goto :goto_154

    .line 880
    :cond_139
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u72ec\u7acb\u4e0a\u4e0b\u6587\u65e0\u6cd5\u5171\u4eab\u8f93\u5165\u7eb9\u7406\uff0c\u653e\u5f03\u8be5\u8def key="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 881
    return v5

    .line 878
    :cond_154
    :goto_154
    return v5
.end method

.method private initProgram(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)Z
    .registers 9

    .line 927
    const v0, 0x8b31

    const-string v1, "precision mediump float;\nattribute vec4 aPosition;\nattribute vec4 aTexCoord;\nuniform mediump mat4 uTexMatrix;\nvarying vec2 vTexCoord;\nvarying vec2 vBufferCoord;\nvoid main() {\n    gl_Position = aPosition;\n    vTexCoord = (uTexMatrix * aTexCoord).xy;\n    vBufferCoord = aTexCoord.xy;\n}\n"

    invoke-direct {p0, v0, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->compileShader(ILjava/lang/String;)I

    move-result v0

    .line 928
    const v1, 0x8b30

    const-string v2, "#extension GL_OES_EGL_image_external : require\nprecision mediump float;\nvarying vec2 vTexCoord;\nvarying vec2 vBufferCoord;\nuniform samplerExternalOES uTexture;\nuniform mediump mat4 uTexMatrix;\nuniform vec4 uDewarp;\nvoid main() {\n    vec2 p = vec2(vBufferCoord.x * 1.7777778, 1.0 - vBufferCoord.y);\n    vec2 d = (p - uDewarp.xy) / uDewarp.z;\n    float rr = dot(d, d);\n    vec2 c = uDewarp.xy + d * (1.0 + uDewarp.w * rr) * uDewarp.z;\n    vec2 q = vec2(c.x / 1.7777778, 1.0 - c.y);\n    gl_FragColor = texture2D(uTexture, (uTexMatrix * vec4(q, 0.0, 1.0)).xy);\n}\n"

    invoke-direct {p0, v1, v2}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->compileShader(ILjava/lang/String;)I

    move-result v1

    .line 929
    const/4 v2, 0x0

    if-eqz v0, :cond_7e

    if-nez v1, :cond_18

    goto :goto_7e

    .line 930
    :cond_18
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v3

    .line 931
    if-nez v3, :cond_1f

    return v2

    .line 932
    :cond_1f
    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 933
    invoke-static {v3, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 934
    invoke-static {v3}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 935
    const/4 v4, 0x1

    new-array v5, v4, [I

    .line 936
    const v6, 0x8b82

    invoke-static {v3, v6, v5, v2}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 937
    aget v5, v5, v2

    if-eq v5, v4, :cond_55

    .line 938
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "program link \u5931\u8d25: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v3}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CameraRelay"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 939
    invoke-static {v3}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 940
    return v2

    .line 942
    :cond_55
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 943
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 944
    iput v3, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->program:I

    .line 945
    const-string v0, "aPosition"

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->aPosition:I

    .line 946
    const-string v0, "aTexCoord"

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->aTexCoord:I

    .line 947
    const-string v0, "uTexMatrix"

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->uTexMatrix:I

    .line 948
    const-string v0, "uTexture"

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->uTexture:I

    .line 949
    return v4

    .line 929
    :cond_7e
    :goto_7e
    return v2
.end method

.method private notifyStall(Ljava/lang/String;)V
    .registers 3

    .line 1324
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->stallListener:Lcom/xiaopeng/qa/camera/GlCameraRelay$OutputStallListener;

    .line 1325
    if-nez v0, :cond_5

    return-void

    .line 1327
    :cond_5
    :try_start_5
    invoke-interface {v0, p1}, Lcom/xiaopeng/qa/camera/GlCameraRelay$OutputStallListener;->onOutputStalled(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 1329
    goto :goto_a

    .line 1328
    :catchall_9
    move-exception p1

    .line 1330
    :goto_a
    return-void
.end method

.method private reapZombies(J)V
    .registers 13

    .line 1105
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->zombies:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 1106
    :cond_9
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_128

    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->alive:Z

    if-nez v0, :cond_17

    goto/16 :goto_128

    .line 1117
    :cond_17
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->zombies:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v3

    :goto_1e
    if-ltz v0, :cond_127

    .line 1118
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->zombies:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;

    .line 1119
    iget-object v4, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v4, v4, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->thread:Landroid/os/HandlerThread;

    if-eqz v4, :cond_3b

    iget-object v4, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v4, v4, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v4}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v4

    if-nez v4, :cond_39

    goto :goto_3b

    :cond_39
    move v4, v2

    goto :goto_3c

    :cond_3b
    :goto_3b
    move v4, v3

    .line 1120
    :goto_3c
    const-string v5, "CameraRelay"

    if-eqz v4, :cond_8c

    .line 1121
    iget-object v4, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    invoke-direct {p0, v4}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->destroyEglNow(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V

    .line 1122
    iget-boolean v4, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->surfaceReleased:Z

    if-eqz v4, :cond_4b

    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->surfaceReleaseWorks:Z

    .line 1123
    :cond_4b
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->zombies:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1124
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u50f5\u5c38\u8f93\u51fa\u5df2\u56de\u6536 key="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v6, v6, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v6, v6, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " \u5b58\u6d3b "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v6, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->sinceMs:J

    sub-long v6, p1, v6

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "ms\uff0c\u5269\u4f59\u50f5\u5c38="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->zombies:Ljava/util/ArrayList;

    .line 1125
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1124
    invoke-static {v5, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1126
    goto/16 :goto_123

    .line 1128
    :cond_8c
    iget-wide v6, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->sinceMs:J

    sub-long v6, p1, v6

    .line 1129
    iget-boolean v4, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->surfaceReleased:Z

    if-eqz v4, :cond_e1

    const-wide/16 v8, 0x5dc

    cmp-long v4, v6, v8

    if-lez v4, :cond_e1

    iget-boolean v4, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->ineffectiveCounted:Z

    if-nez v4, :cond_e1

    .line 1130
    iput-boolean v3, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->ineffectiveCounted:Z

    .line 1131
    iget v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->releaseIneffective:I

    add-int/2addr v4, v3

    iput v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->releaseIneffective:I

    .line 1132
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "release \u627f\u8f7d Surface \u540e\u8f93\u51fa\u7ebf\u7a0b\u4ecd\u672a\u9000\u51fa key="

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v8, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v8, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v8, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, "\uff08\u7d2f\u8ba1 "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v8, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->releaseIneffective:I

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, " \u6b21\uff09"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1134
    iget v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->releaseIneffective:I

    const/4 v8, 0x3

    if-lt v4, v8, :cond_e1

    .line 1135
    iput-boolean v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->surfaceReleaseWorks:Z

    .line 1136
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->needFullRebuild:Z

    .line 1137
    const-string v4, "\u8fde\u7eed 3 \u6b21 release \u89e3\u5957\u65e0\u6548\uff0c\u5224\u5b9a\u8be5\u9a71\u52a8\u4e0d\u652f\u6301\u6b64\u8def\u5f84\uff0c\u8f6c\u6574\u5b9e\u4f8b\u91cd\u5efa"

    invoke-static {v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1140
    :cond_e1
    const-wide/16 v8, 0x2710

    cmp-long v4, v6, v8

    if-lez v4, :cond_123

    .line 1142
    iget-object v4, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-boolean v4, v4, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->counted:Z

    if-eqz v4, :cond_fa

    .line 1143
    iget-object v4, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput-boolean v2, v4, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->counted:Z

    .line 1144
    iget v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->leakedOutputs:I

    sub-int/2addr v4, v3

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->leakedOutputs:I

    .line 1146
    :cond_fa
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->zombies:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1147
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->needFullRebuild:Z

    .line 1148
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u50f5\u5c38\u8f93\u51fa\u8d85\u8fc7 10000ms \u4ecd\u672a\u9000\u51fa\uff0c\u653e\u5f03 key="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "\uff0c\u8bf7\u6c42\u6574\u5b9e\u4f8b\u91cd\u5efa"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1117
    :cond_123
    :goto_123
    add-int/lit8 v0, v0, -0x1

    goto/16 :goto_1e

    .line 1152
    :cond_127
    return-void

    .line 1108
    :cond_128
    :goto_128
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->zombies:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_12e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_14e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;

    .line 1109
    iget-object v0, p2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-boolean v0, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->counted:Z

    if-eqz v0, :cond_14d

    .line 1110
    iget-object p2, p2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput-boolean v2, p2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->counted:Z

    .line 1111
    iget p2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->leakedOutputs:I

    sub-int/2addr p2, v3

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->leakedOutputs:I

    .line 1113
    :cond_14d
    goto :goto_12e

    .line 1114
    :cond_14e
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->zombies:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 1115
    return-void
.end method

.method private releaseGl()V
    .registers 8

    .line 1335
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    .line 1336
    invoke-direct {p0, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->destroyOutput(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V

    .line 1337
    goto :goto_f

    .line 1338
    :cond_1f
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 1339
    const/4 v0, 0x0

    iput v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->liveCount:I

    .line 1340
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->reviveCount:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 1342
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->reapZombies(J)V

    .line 1346
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->zombies:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    .line 1347
    xor-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputSurface:Landroid/view/Surface;

    const/4 v3, 0x0

    if-eqz v2, :cond_47

    .line 1349
    :try_start_40
    invoke-virtual {v2}, Landroid/view/Surface;->release()V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_44

    .line 1351
    goto :goto_45

    .line 1350
    :catchall_44
    move-exception v2

    .line 1352
    :goto_45
    iput-object v3, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputSurface:Landroid/view/Surface;

    .line 1354
    :cond_47
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputTexture:Landroid/graphics/SurfaceTexture;

    if-eqz v2, :cond_57

    .line 1356
    :try_start_4b
    invoke-virtual {v2, v3}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 1357
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v2}, Landroid/graphics/SurfaceTexture;->release()V
    :try_end_53
    .catchall {:try_start_4b .. :try_end_53} :catchall_54

    .line 1359
    goto :goto_55

    .line 1358
    :catchall_54
    move-exception v2

    .line 1360
    :goto_55
    iput-object v3, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputTexture:Landroid/graphics/SurfaceTexture;

    .line 1362
    :cond_57
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v2, v4, :cond_9a

    .line 1364
    :try_start_5d
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v5, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v6, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v2, v4, v5, v6}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 1366
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglIdle:Landroid/opengl/EGLSurface;

    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v2, v4, :cond_75

    .line 1367
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglIdle:Landroid/opengl/EGLSurface;

    invoke-static {v2, v4}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 1369
    :cond_75
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglContext:Landroid/opengl/EGLContext;

    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v2, v4, :cond_82

    .line 1370
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglContext:Landroid/opengl/EGLContext;

    invoke-static {v2, v4}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    .line 1376
    :cond_82
    iget-boolean v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->displayPoisoned:Z

    if-nez v2, :cond_88

    if-eqz v1, :cond_98

    .line 1377
    :cond_88
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    invoke-static {v2}, Landroid/opengl/EGL14;->eglTerminate(Landroid/opengl/EGLDisplay;)Z

    .line 1378
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->displayPoisoned:Z

    .line 1379
    if-eqz v1, :cond_98

    .line 1380
    const-string v1, "CameraRelay"

    const-string v2, "\u5b58\u5728\u672a\u9000\u51fa\u50f5\u5c38\u8f93\u51fa\uff0c\u5df2 eglTerminate \u8fde\u6839\u91ca\u653e display"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_98
    .catchall {:try_start_5d .. :try_end_98} :catchall_99

    .line 1384
    :cond_98
    goto :goto_9a

    .line 1383
    :catchall_99
    move-exception v1

    .line 1386
    :cond_9a
    :goto_9a
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglIdle:Landroid/opengl/EGLSurface;

    .line 1387
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglContext:Landroid/opengl/EGLContext;

    .line 1388
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    .line 1389
    iput-object v3, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglConfig:Landroid/opengl/EGLConfig;

    .line 1390
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->alive:Z

    .line 1391
    return-void
.end method

.method private releaseOutputGl(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V
    .registers 6

    .line 999
    :try_start_0
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    if-eqz v0, :cond_20

    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v0, v1, :cond_20

    .line 1000
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 1002
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 1003
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    .line 1005
    :cond_20
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    if-eqz v0, :cond_2c

    .line 1006
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 1007
    const/4 v0, 0x0

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    .line 1009
    :cond_2c
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ctx:Landroid/opengl/EGLContext;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v0, v1, :cond_3d

    .line 1010
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ctx:Landroid/opengl/EGLContext;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    .line 1011
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ctx:Landroid/opengl/EGLContext;
    :try_end_3d
    .catchall {:try_start_0 .. :try_end_3d} :catchall_3e

    .line 1014
    :cond_3d
    goto :goto_3f

    .line 1013
    :catchall_3e
    move-exception p1

    .line 1015
    :goto_3f
    return-void
.end method


# virtual methods
.method public abandon()V
    .registers 7

    .line 344
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->alive:Z

    .line 346
    const/4 v1, 0x0

    :try_start_4
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputTexture:Landroid/graphics/SurfaceTexture;

    if-eqz v2, :cond_b

    .line 347
    invoke-virtual {v2, v1}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_c

    .line 350
    :cond_b
    goto :goto_d

    .line 349
    :catchall_c
    move-exception v2

    .line 351
    :goto_d
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->handler:Landroid/os/Handler;

    if-eqz v2, :cond_14

    .line 352
    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 354
    :cond_14
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_4f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    .line 355
    iput-boolean v4, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->dead:Z

    .line 356
    iget-object v4, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->handler:Landroid/os/Handler;

    if-eqz v4, :cond_36

    iget-object v4, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->handler:Landroid/os/Handler;

    invoke-virtual {v4, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 359
    :cond_36
    iget-object v4, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    if-eqz v4, :cond_43

    .line 361
    :try_start_3a
    iget-object v4, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    invoke-virtual {v4}, Landroid/view/Surface;->release()V
    :try_end_3f
    .catchall {:try_start_3a .. :try_end_3f} :catchall_40

    .line 363
    goto :goto_41

    .line 362
    :catchall_40
    move-exception v4

    .line 364
    :goto_41
    iput-object v1, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    .line 366
    :cond_43
    iget-object v4, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->thread:Landroid/os/HandlerThread;

    if-eqz v4, :cond_4e

    .line 368
    :try_start_47
    iget-object v3, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->quitSafely()Z
    :try_end_4c
    .catchall {:try_start_47 .. :try_end_4c} :catchall_4d

    .line 370
    goto :goto_4e

    .line 369
    :catchall_4d
    move-exception v3

    .line 372
    :cond_4e
    :goto_4e
    goto :goto_1e

    .line 373
    :cond_4f
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->clear()V

    .line 374
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->zombies:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;

    .line 375
    iget-object v5, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-boolean v5, v5, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->counted:Z

    if-eqz v5, :cond_79

    .line 376
    iget-object v3, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput-boolean v0, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->counted:Z

    .line 377
    iget v3, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->leakedOutputs:I

    sub-int/2addr v3, v4

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->leakedOutputs:I

    .line 379
    :cond_79
    goto :goto_5a

    .line 380
    :cond_7a
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->zombies:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 382
    :try_start_7f
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->thread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_86

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z
    :try_end_86
    .catchall {:try_start_7f .. :try_end_86} :catchall_87

    .line 384
    :cond_86
    goto :goto_88

    .line 383
    :catchall_87
    move-exception v0

    .line 385
    :goto_88
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->handler:Landroid/os/Handler;

    .line 386
    return-void
.end method

.method public consumeFullRebuildRequest()Z
    .registers 3

    .line 1166
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->needFullRebuild:Z

    .line 1167
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->needFullRebuild:Z

    .line 1168
    return v0
.end method

.method public detachOutput(Ljava/lang/String;Landroid/graphics/SurfaceTexture;)V
    .registers 4

    .line 453
    new-instance v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$3;

    invoke-direct {v0, p0, p1, p2}, Lcom/xiaopeng/qa/camera/GlCameraRelay$3;-><init>(Lcom/xiaopeng/qa/camera/GlCameraRelay;Ljava/lang/String;Landroid/graphics/SurfaceTexture;)V

    .line 471
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->handler:Landroid/os/Handler;

    if-nez p1, :cond_d

    .line 472
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 473
    return-void

    .line 475
    :cond_d
    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 476
    return-void
.end method

.method public getFrameCount()J
    .registers 3

    .line 285
    iget-wide v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->frameCount:J

    return-wide v0
.end method

.method public getLastFrameMs()J
    .registers 3

    .line 289
    iget-wide v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastFrameMs:J

    return-wide v0
.end method

.method public getLastSwapMs(Ljava/lang/String;)J
    .registers 4

    .line 302
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastSwapSnapshot:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    .line 303
    if-nez p1, :cond_d

    const-wide/16 v0, 0x0

    goto :goto_11

    :cond_d
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    :goto_11
    return-wide v0
.end method

.method public getLeakedOutputs()I
    .registers 2

    .line 1156
    iget v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->leakedOutputs:I

    return v0
.end method

.method public getOutputCount()I
    .registers 2

    .line 297
    iget v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->liveCount:I

    return v0
.end method

.method public hasOutput(Ljava/lang/String;)Z
    .registers 3

    .line 308
    if-eqz p1, :cond_c

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    :goto_d
    return p1
.end method

.method public isAlive()Z
    .registers 2

    .line 281
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->alive:Z

    return v0
.end method

.method public isSurfaceReleaseEffective()Z
    .registers 2

    .line 1208
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->surfaceReleaseWorks:Z

    return v0
.end method

.method public needsFullRebuild()Z
    .registers 2

    .line 1161
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->needFullRebuild:Z

    return v0
.end method

.method public obtainInputSurface()Landroid/view/Surface;
    .registers 6

    .line 392
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->ensureThread()V

    .line 393
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputSurface:Landroid/view/Surface;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 394
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputSurface:Landroid/view/Surface;

    return-object v0

    .line 396
    :cond_10
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    if-nez v0, :cond_16

    return-object v1

    .line 397
    :cond_16
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 398
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$1;

    invoke-direct {v3, p0, v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay$1;-><init>(Lcom/xiaopeng/qa/camera/GlCameraRelay;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 415
    :try_start_26
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x7d0

    invoke-virtual {v0, v3, v4, v2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_2d
    .catch Ljava/lang/InterruptedException; {:try_start_26 .. :try_end_2d} :catch_2e

    .line 417
    goto :goto_2f

    .line 416
    :catch_2e
    move-exception v0

    .line 418
    :goto_2f
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputSurface:Landroid/view/Surface;

    if-eqz v0, :cond_3c

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 419
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputSurface:Landroid/view/Surface;

    return-object v0

    .line 421
    :cond_3c
    return-object v1
.end method

.method public outputCount()I
    .registers 2

    .line 293
    iget v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->liveCount:I

    return v0
.end method

.method public outputCountActive()I
    .registers 5

    .line 1196
    nop

    .line 1198
    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    .line 1199
    iget-boolean v3, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->dead:Z

    if-nez v3, :cond_22

    iget-boolean v2, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->paused:Z
    :try_end_1e
    .catchall {:try_start_2 .. :try_end_1e} :catchall_24

    if-nez v2, :cond_22

    add-int/lit8 v0, v0, 0x1

    .line 1200
    :cond_22
    goto :goto_c

    .line 1202
    :cond_23
    goto :goto_25

    .line 1201
    :catchall_24
    move-exception v1

    .line 1203
    :goto_25
    return v0
.end method

.method public release()V
    .registers 5

    .line 480
    new-instance v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$4;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/GlCameraRelay$4;-><init>(Lcom/xiaopeng/qa/camera/GlCameraRelay;)V

    .line 490
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->handler:Landroid/os/Handler;

    if-nez v1, :cond_d

    .line 491
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 492
    return-void

    .line 494
    :cond_d
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 495
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$5;

    invoke-direct {v3, p0, v0, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay$5;-><init>(Lcom/xiaopeng/qa/camera/GlCameraRelay;Ljava/lang/Runnable;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 506
    :try_start_1d
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_24
    .catch Ljava/lang/InterruptedException; {:try_start_1d .. :try_end_24} :catch_25

    .line 508
    goto :goto_26

    .line 507
    :catch_25
    move-exception v0

    .line 509
    :goto_26
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->thread:Landroid/os/HandlerThread;

    const/4 v1, 0x0

    if-eqz v0, :cond_30

    .line 510
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 511
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->thread:Landroid/os/HandlerThread;

    .line 513
    :cond_30
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->handler:Landroid/os/Handler;

    .line 514
    return-void
.end method

.method public setBaseIntervalMs(J)V
    .registers 6

    .line 332
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_7

    goto :goto_8

    :cond_7
    move-wide p1, v0

    :goto_8
    iput-wide p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->baseIntervalMs:J

    .line 333
    return-void
.end method

.method public setOutputStallListener(Lcom/xiaopeng/qa/camera/GlCameraRelay$OutputStallListener;)V
    .registers 2

    .line 336
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->stallListener:Lcom/xiaopeng/qa/camera/GlCameraRelay$OutputStallListener;

    .line 337
    return-void
.end method

.method public setOutputs(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;",
            ">;)V"
        }
    .end annotation

    .line 426
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 427
    if-eqz p1, :cond_1d

    .line 428
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    .line 429
    if-eqz v1, :cond_1c

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 430
    :cond_1c
    goto :goto_b

    .line 432
    :cond_1d
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->handler:Landroid/os/Handler;

    if-nez p1, :cond_24

    .line 433
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->pendingOutputs:Ljava/util/ArrayList;

    .line 434
    return-void

    .line 436
    :cond_24
    new-instance v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$2;

    invoke-direct {v1, p0, v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay$2;-><init>(Lcom/xiaopeng/qa/camera/GlCameraRelay;Ljava/util/ArrayList;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 446
    return-void
.end method

.method public snapshotOutput(Ljava/lang/String;J)Ljava/lang/String;
    .registers 9

    .line 316
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    .line 317
    if-nez p1, :cond_d

    const-string p1, "\u8868\u5185\u65e0\u6b64\u8def"

    return-object p1

    .line 318
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6682\u505c="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->paused:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u6b7b="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 319
    iget-boolean v1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->dead:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " busy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 320
    iget-boolean v1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busy:Z

    if-eqz v1, :cond_4c

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v2, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busySinceMs:J

    sub-long v2, p2, v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "ms"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4e

    :cond_4c
    const-string v1, "-"

    :goto_4e
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u672b\u6b21swap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 321
    iget-wide v1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->lastSwapMs:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_77

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v2, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->lastSwapMs:J

    sub-long/2addr p2, v2

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "ms\u524d"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_79

    :cond_77
    const-string p2, "\u4ece\u672a"

    :goto_79
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u672c\u6b21="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-wide v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->swapCostMs:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "ms \u5cf0\u503c="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-wide v0, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->swapMaxMs:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "ms \u8d85700="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->swapOver700:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u5224\u6b7b="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->stallCount:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u6551="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->recoverCount:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u9762="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->width:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "x"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p1, p1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->height:I

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 318
    return-object p1
.end method

.method public viewOutputCount()I
    .registers 5

    .line 1181
    nop

    .line 1183
    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_c
    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_43

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    .line 1184
    iget-boolean v3, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->dead:Z

    if-nez v3, :cond_c

    iget-boolean v3, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->paused:Z

    if-eqz v3, :cond_21

    goto :goto_c

    .line 1185
    :cond_21
    iget-object v2, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v2, v2, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    .line 1186
    if-nez v2, :cond_28

    goto :goto_c

    .line 1187
    :cond_28
    const-string v3, "EDIT"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_40

    const-string v3, "P"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_40

    const-string v3, "S"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_3e
    .catchall {:try_start_2 .. :try_end_3e} :catchall_44

    if-eqz v2, :cond_42

    :cond_40
    add-int/lit8 v0, v0, 0x1

    .line 1188
    :cond_42
    goto :goto_c

    .line 1190
    :cond_43
    goto :goto_45

    .line 1189
    :catchall_44
    move-exception v1

    .line 1191
    :goto_45
    return v0
.end method
