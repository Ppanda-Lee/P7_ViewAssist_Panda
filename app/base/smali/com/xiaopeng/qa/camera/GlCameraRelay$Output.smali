.class final Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;
.super Ljava/lang/Object;
.source "GlCameraRelay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaopeng/qa/camera/GlCameraRelay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Output"
.end annotation


# instance fields
.field aPosition:I

.field aTexCoord:I

.field volatile busy:Z

.field volatile busySinceMs:J

.field counted:Z

.field createdMs:J

.field ctx:Landroid/opengl/EGLContext;

.field volatile dead:Z

.field eglSurface:Landroid/opengl/EGLSurface;

.field failStreak:I

.field volatile framePtsNs:J

.field handler:Landroid/os/Handler;

.field height:I

.field final identity:Ljava/lang/String;

.field lastSwapMs:J

.field minIntervalMs:J

.field ownedSurface:Landroid/view/Surface;

.field volatile paused:Z

.field program:I

.field final quadBuf:Ljava/nio/FloatBuffer;

.field volatile recoverCount:I

.field silentStreak:I

.field slowStreak:I

.field stallCount:I

.field volatile swapCostMs:J

.field volatile swapMaxMs:J

.field volatile swapOver700:I

.field final target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

.field final texMatrix:[F

.field thread:Landroid/os/HandlerThread;

.field uTexMatrix:I

.field uTexture:I

.field width:I


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;Ljava/lang/String;)V
    .registers 8

    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 143
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    .line 144
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    .line 145
    const/4 v0, 0x0

    iput v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->width:I

    .line 146
    iput v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->height:I

    .line 150
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ctx:Landroid/opengl/EGLContext;

    .line 152
    iput v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->program:I

    .line 153
    const/4 v1, -0x1

    iput v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->aPosition:I

    .line 154
    iput v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->aTexCoord:I

    .line 155
    iput v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->uTexMatrix:I

    .line 156
    iput v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->uTexture:I

    .line 159
    const/16 v1, 0x10

    new-array v1, v1, [F

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->texMatrix:[F

    .line 160
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->framePtsNs:J

    .line 163
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busy:Z

    .line 164
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busySinceMs:J

    .line 166
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->dead:Z

    .line 168
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->lastSwapMs:J

    .line 170
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->createdMs:J

    .line 171
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->minIntervalMs:J

    .line 172
    iput v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->slowStreak:I

    .line 173
    iput v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->failStreak:I

    .line 174
    iput v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->stallCount:I

    .line 176
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->swapCostMs:J

    .line 178
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->swapMaxMs:J

    .line 180
    iput v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->swapOver700:I

    .line 182
    iput v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->recoverCount:I

    .line 184
    iput v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->silentStreak:I

    .line 186
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->counted:Z

    .line 188
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->paused:Z

    .line 191
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    .line 192
    iput-object p2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->identity:Ljava/lang/String;

    .line 193
    # getter for: Lcom/xiaopeng/qa/camera/GlCameraRelay;->QUAD:[F
    invoke-static {}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$000()[F

    move-result-object p1

    array-length p1, p1

    mul-int/lit8 p1, p1, 0x4

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 194
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->quadBuf:Ljava/nio/FloatBuffer;

    .line 195
    # getter for: Lcom/xiaopeng/qa/camera/GlCameraRelay;->QUAD:[F
    invoke-static {}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$000()[F

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 196
    return-void
.end method
