.class Lcom/xiaopeng/qa/camera/CameraOverlayService$36;
.super Landroid/hardware/camera2/CameraCaptureSession$StateCallback;
.source "CameraOverlayService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->startSession(Ljava/util/ArrayList;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

.field final synthetic val$builder:Landroid/hardware/camera2/CaptureRequest$Builder;

.field final synthetic val$newSig:Ljava/lang/String;

.field final synthetic val$seq:I


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;ILjava/lang/String;Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .registers 5

    .line 5683
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iput p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->val$seq:I

    iput-object p3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->val$newSig:Ljava/lang/String;

    iput-object p4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->val$builder:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onClosed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .registers 2

    .line 5755
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->runPendingSessionRebuild()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$11200(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 5756
    return-void
.end method

.method public onConfigureFailed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .registers 5

    .line 5719
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const/4 v0, 0x0

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreating:Z
    invoke-static {p1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9302(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    .line 5720
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-wide/16 v1, 0x0

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreatingSinceMs:J
    invoke-static {p1, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9402(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)J

    .line 5721
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->val$seq:I

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)I

    move-result v1

    if-eq p1, v1, :cond_18

    return-void

    .line 5722
    :cond_18
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "camera configure failed, targets="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->val$newSig:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "CameraAssist"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5723
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v2, ""

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;
    invoke-static {p1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9702(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)Ljava/lang/String;

    .line 5724
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRetryCount:I
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)I

    move-result p1

    const/4 v2, 0x2

    if-ge p1, v2, :cond_7a

    .line 5725
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # operator++ for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRetryCount:I
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9008(Lcom/xiaopeng/qa/camera/CameraOverlayService;)I

    .line 5726
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u4f1a\u8bdd configure \u5931\u8d25\uff0c300ms \u540e\u7b2c "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 5727
    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRetryCount:I
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u6b21\u91cd\u5efa"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 5726
    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 5728
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36$1;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$36$1;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService$36;)V

    const-wide/16 v1, 0x12c

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_99

    .line 5738
    :cond_7a
    const-string p1, "\u4f1a\u8bdd configure \u91cd\u8bd5\u7528\u5c3d\uff0c\u91cd\u542f\u76f8\u673a\u81ea\u6108"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5739
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRetryCount:I
    invoke-static {p1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9002(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)I

    .line 5740
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->releaseCamera()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 5741
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36$2;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$36$2;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService$36;)V

    const-wide/16 v1, 0x15e

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 5750
    :goto_99
    return-void
.end method

.method public onConfigured(Landroid/hardware/camera2/CameraCaptureSession;)V
    .registers 6

    .line 5686
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-wide/16 v1, 0x0

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreatingSinceMs:J
    invoke-static {v0, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9402(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)J

    .line 5687
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const/4 v1, 0x0

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionFailStreak:I
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$11002(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)I

    .line 5688
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->val$seq:I

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I
    invoke-static {v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)I

    move-result v2

    if-eq v0, v2, :cond_1d

    .line 5691
    :try_start_17
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraCaptureSession;->close()V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_1a} :catch_1b

    .line 5693
    goto :goto_1c

    .line 5692
    :catch_1b
    move-exception p1

    .line 5694
    :goto_1c
    return-void

    .line 5696
    :cond_1d
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreating:Z
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9302(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    .line 5697
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/hardware/camera2/CameraDevice;

    move-result-object v0

    if-nez v0, :cond_30

    .line 5699
    :try_start_2a
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraCaptureSession;->close()V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2d} :catch_2e

    .line 5701
    goto :goto_2f

    .line 5700
    :catch_2e
    move-exception p1

    .line 5702
    :goto_2f
    return-void

    .line 5704
    :cond_30
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;
    invoke-static {v0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$402(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;

    .line 5705
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->val$newSig:Ljava/lang/String;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;
    invoke-static {v0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9702(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)Ljava/lang/String;

    .line 5707
    :try_start_3c
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->val$builder:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;
    invoke-static {v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/os/Handler;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v2}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_4c
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_3c .. :try_end_4c} :catch_4d

    .line 5710
    goto :goto_55

    .line 5708
    :catch_4d
    move-exception p1

    .line 5709
    const-string v0, "CameraAssist"

    const-string v2, "setRepeatingRequest failed"

    invoke-static {v0, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 5711
    :goto_55
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRetryCount:I
    invoke-static {p1, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9002(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)I

    .line 5713
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->flushPendingSurfaceRelease()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$11100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 5714
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$36;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->runPendingSessionRebuild()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$11200(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 5715
    return-void
.end method
