.class Lcom/xiaopeng/qa/camera/GlCameraRelay$7;
.super Ljava/lang/Object;
.source "GlCameraRelay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/GlCameraRelay;->createOutput(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

.field final synthetic val$latch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

.field final synthetic val$okFlag:[Z


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/GlCameraRelay;[ZLcom/xiaopeng/qa/camera/GlCameraRelay$Output;Ljava/util/concurrent/CountDownLatch;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 847
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$7;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    iput-object p2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$7;->val$okFlag:[Z

    iput-object p3, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$7;->val$o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput-object p4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$7;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 851
    :try_start_0
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$7;->val$okFlag:[Z

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$7;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$7;->val$o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    # invokes: Lcom/xiaopeng/qa/camera/GlCameraRelay;->initOutputGl(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)Z
    invoke-static {v1, v2}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$1400(Lcom/xiaopeng/qa/camera/GlCameraRelay;Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)Z

    move-result v1

    const/4 v2, 0x0

    aput-boolean v1, v0, v2
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_13

    .line 855
    :goto_d
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$7;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 856
    goto :goto_33

    .line 852
    :catchall_13
    move-exception v0

    .line 853
    :try_start_14
    const-string v1, "CameraRelay"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "initOutputGl \u5f02\u5e38 key="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$7;->val$o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v3, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v3, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_32
    .catchall {:try_start_14 .. :try_end_32} :catchall_34

    goto :goto_d

    .line 857
    :goto_33
    return-void

    .line 855
    :catchall_34
    move-exception v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$7;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 856
    throw v0
.end method
