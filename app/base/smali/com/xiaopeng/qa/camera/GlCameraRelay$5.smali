.class Lcom/xiaopeng/qa/camera/GlCameraRelay$5;
.super Ljava/lang/Object;
.source "GlCameraRelay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/GlCameraRelay;->release()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

.field final synthetic val$latch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$task:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/GlCameraRelay;Ljava/lang/Runnable;Ljava/util/concurrent/CountDownLatch;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 495
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$5;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    iput-object p2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$5;->val$task:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$5;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 499
    :try_start_0
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$5;->val$task:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_c

    .line 501
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$5;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 502
    nop

    .line 503
    return-void

    .line 501
    :catchall_c
    move-exception v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$5;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 502
    throw v0
.end method
