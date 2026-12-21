.class Lcom/xiaopeng/qa/camera/CameraOverlayService$24;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->openCamera()V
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

    .line 4306
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$24;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 4309
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$24;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const/4 v1, 0x0

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraReopenPending:Z
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$8602(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    .line 4310
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$24;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/hardware/camera2/CameraDevice;

    move-result-object v0

    if-nez v0, :cond_1b

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$24;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->hasAnyPreviewTarget()Z
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 4311
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$24;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->openCamera()V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$8700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 4313
    :cond_1b
    return-void
.end method
