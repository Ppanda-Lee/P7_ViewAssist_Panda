.class Lcom/xiaopeng/qa/camera/CameraOverlayService$2;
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

    .line 427
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$2;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 430
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$2;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerActive:Z
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$200(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v0

    .line 431
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$2;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const/4 v2, 0x0

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerActive:Z
    invoke-static {v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$202(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    .line 432
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$2;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/hardware/camera2/CameraDevice;

    move-result-object v1

    if-nez v1, :cond_1f

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$2;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object v1

    if-eqz v1, :cond_1d

    goto :goto_1f

    :cond_1d
    move v1, v2

    goto :goto_20

    :cond_1f
    :goto_1f
    const/4 v1, 0x1

    .line 433
    :goto_20
    if-nez v0, :cond_25

    if-nez v1, :cond_25

    .line 434
    return-void

    .line 436
    :cond_25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u76f8\u673a\u5ef6\u8fdf\u7a97\u53e3\u5230\u671f\uff081200ms\uff09\uff1a\u5b8c\u6574\u91ca\u653e\u76f8\u673a\u4e0e\u4f1a\u8bdd\uff0c\u671f\u95f4\u590d\u7528 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$2;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 437
    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerReuseCount:I
    invoke-static {v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u6b21"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 436
    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 438
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$2;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraLingerReuseCount:I
    invoke-static {v0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$502(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)I

    .line 439
    if-eqz v1, :cond_53

    .line 440
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$2;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->releaseCamera()V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 442
    :cond_53
    return-void
.end method
