.class Lcom/xiaopeng/qa/camera/CameraOverlayService$35;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 2

    .line 5492
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$35;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 5495
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$35;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/os/Handler;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 5497
    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$35;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->checkRelayStall()V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$10700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 5498
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$35;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->handleRelayLeakPressure()V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$10800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    :try_end_13
    .catchall {:try_start_9 .. :try_end_13} :catchall_14

    .line 5501
    goto :goto_2b

    .line 5499
    :catchall_14
    move-exception v0

    .line 5500
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u4e2d\u8f6c\u770b\u95e8\u72d7\u5f02\u5e38\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 5504
    :goto_2b
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$35;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_4e

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$35;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayMode:Z
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v0

    if-eqz v0, :cond_4e

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$35;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayDisabled:Z
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$10900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v0

    if-nez v0, :cond_4e

    .line 5505
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$35;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x320

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 5507
    :cond_4e
    return-void
.end method
