.class Lcom/xiaopeng/qa/camera/CameraOverlayService$25;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->scheduleOpenRetry()Z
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

    .line 4372
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$25;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 4375
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$25;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/hardware/camera2/CameraDevice;

    move-result-object v0

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$25;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->hasAnyPreviewTarget()Z
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 4376
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$25;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->openCamera()V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$8700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 4378
    :cond_15
    return-void
.end method
