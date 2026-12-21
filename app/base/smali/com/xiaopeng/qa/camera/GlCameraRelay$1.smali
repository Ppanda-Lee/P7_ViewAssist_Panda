.class Lcom/xiaopeng/qa/camera/GlCameraRelay$1;
.super Ljava/lang/Object;
.source "GlCameraRelay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/GlCameraRelay;->obtainInputSurface()Landroid/view/Surface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

.field final synthetic val$latch:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/GlCameraRelay;Ljava/util/concurrent/CountDownLatch;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 398
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$1;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    iput-object p2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 402
    :try_start_0
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$1;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # getter for: Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$100(Lcom/xiaopeng/qa/camera/GlCameraRelay;)Landroid/opengl/EGLDisplay;

    move-result-object v0

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-ne v0, v1, :cond_f

    .line 403
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$1;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # invokes: Lcom/xiaopeng/qa/camera/GlCameraRelay;->initGl()V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$200(Lcom/xiaopeng/qa/camera/GlCameraRelay;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_15

    .line 410
    :cond_f
    :goto_f
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 411
    goto :goto_2b

    .line 405
    :catchall_15
    move-exception v0

    .line 406
    :try_start_16
    const-string v1, "CameraRelay"

    const-string v2, "initGl failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 407
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$1;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    # setter for: Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$102(Lcom/xiaopeng/qa/camera/GlCameraRelay;Landroid/opengl/EGLDisplay;)Landroid/opengl/EGLDisplay;

    .line 408
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$1;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    const/4 v1, 0x1

    # setter for: Lcom/xiaopeng/qa/camera/GlCameraRelay;->displayPoisoned:Z
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$302(Lcom/xiaopeng/qa/camera/GlCameraRelay;Z)Z
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_2c

    goto :goto_f

    .line 412
    :goto_2b
    return-void

    .line 410
    :catchall_2c
    move-exception v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 411
    throw v0
.end method
