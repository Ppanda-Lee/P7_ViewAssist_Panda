.class Lcom/xiaopeng/qa/camera/CameraOverlayService$26;
.super Landroid/hardware/camera2/CameraDevice$StateCallback;
.source "CameraOverlayService.java"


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

    .line 4687
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$26;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraDevice$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisconnected(Landroid/hardware/camera2/CameraDevice;)V
    .registers 4

    .line 4703
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$26;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v1, "onDisconnected"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->releaseDeviceAndRetry(Landroid/hardware/camera2/CameraDevice;Ljava/lang/String;)V
    invoke-static {v0, p1, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9100(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/hardware/camera2/CameraDevice;Ljava/lang/String;)V

    .line 4704
    return-void
.end method

.method public onError(Landroid/hardware/camera2/CameraDevice;I)V
    .registers 6

    .line 4709
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$26;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onError error="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->releaseDeviceAndRetry(Landroid/hardware/camera2/CameraDevice;Ljava/lang/String;)V
    invoke-static {v0, p1, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9100(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/hardware/camera2/CameraDevice;Ljava/lang/String;)V

    .line 4710
    return-void
.end method

.method public onOpened(Landroid/hardware/camera2/CameraDevice;)V
    .registers 3

    .line 4690
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$26;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;
    invoke-static {v0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$302(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/hardware/camera2/CameraDevice;)Landroid/hardware/camera2/CameraDevice;

    .line 4691
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$26;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const/4 v0, 0x0

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraOpening:Z
    invoke-static {p1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$8802(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    .line 4692
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$26;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->openRetryCount:I
    invoke-static {p1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$8902(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)I

    .line 4693
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$26;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRetryCount:I
    invoke-static {p1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9002(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)I

    .line 4695
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$26;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->hasAnyPreviewTarget()Z
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result p1

    if-eqz p1, :cond_22

    .line 4696
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$26;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->createPreviewSession()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 4698
    :cond_22
    return-void
.end method
