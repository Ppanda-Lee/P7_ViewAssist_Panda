.class Lcom/xiaopeng/qa/camera/GlCameraRelay$8;
.super Ljava/lang/Object;
.source "GlCameraRelay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/GlCameraRelay;->destroyOutput(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

.field final synthetic val$o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/GlCameraRelay;Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 980
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$8;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    iput-object p2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$8;->val$o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 984
    :try_start_0
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$8;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$8;->val$o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    # invokes: Lcom/xiaopeng/qa/camera/GlCameraRelay;->releaseOutputGl(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$1500(Lcom/xiaopeng/qa/camera/GlCameraRelay;Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_18

    .line 986
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$8;->val$o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->thread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_17

    .line 988
    :try_start_d
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$8;->val$o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z
    :try_end_14
    .catchall {:try_start_d .. :try_end_14} :catchall_15

    goto :goto_16

    .line 989
    :catchall_15
    move-exception v0

    .line 990
    :goto_16
    nop

    .line 993
    :cond_17
    return-void

    .line 986
    :catchall_18
    move-exception v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$8;->val$o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->thread:Landroid/os/HandlerThread;

    if-eqz v1, :cond_28

    .line 988
    :try_start_1f
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$8;->val$o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->quitSafely()Z
    :try_end_26
    .catchall {:try_start_1f .. :try_end_26} :catchall_27

    .line 990
    goto :goto_28

    .line 989
    :catchall_27
    move-exception v1

    .line 992
    :cond_28
    :goto_28
    throw v0
.end method
