.class Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$3;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;)V
    .registers 2

    .line 6196
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$3;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 6199
    const/16 p2, 0x500

    const/16 p3, 0x2d0

    invoke-virtual {p1, p2, p3}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 6200
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$3;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-virtual {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->applyRenderTransform()V

    .line 6204
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$3;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/hardware/camera2/CameraDevice;

    move-result-object p1

    if-eqz p1, :cond_26

    .line 6208
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$3;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string p2, ""

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;
    invoke-static {p1, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9702(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)Ljava/lang/String;

    .line 6209
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$3;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->createPreviewSession()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 6211
    :cond_26
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 4

    .line 6222
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$3;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v0, "EDIT_P"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->detachRelayOutput(Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$11600(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V

    .line 6223
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$3;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v0, "EDIT_S"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->detachRelayOutput(Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$11600(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V

    .line 6226
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$3;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-virtual {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->releaseSurface()V

    .line 6227
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$3;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v0, ""

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;
    invoke-static {p1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9702(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)Ljava/lang/String;

    .line 6228
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$3;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/hardware/camera2/CameraDevice;

    move-result-object p1

    if-eqz p1, :cond_3d

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$3;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->hasAnyPreviewTarget()Z
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result p1

    if-eqz p1, :cond_3d

    .line 6229
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$3;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-wide/16 v0, 0x50

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->requestSessionRebuild(J)V
    invoke-static {p1, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6200(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)V

    .line 6231
    :cond_3d
    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 6215
    const/16 p2, 0x500

    const/16 p3, 0x2d0

    invoke-virtual {p1, p2, p3}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 6216
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$3;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-virtual {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->applyRenderTransform()V

    .line 6217
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 2

    .line 6236
    return-void
.end method
