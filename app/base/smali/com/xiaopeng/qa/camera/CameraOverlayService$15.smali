.class Lcom/xiaopeng/qa/camera/CameraOverlayService$15;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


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

    .line 2401
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 2404
    const/16 p2, 0x500

    const/16 p3, 0x2d0

    invoke-virtual {p1, p2, p3}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 2406
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyBsdRightRenderTransform()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 2410
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->refreshRelayOutputs()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 2411
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/hardware/camera2/CameraDevice;

    move-result-object p1

    if-eqz p1, :cond_1e

    .line 2412
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->createPreviewSession()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 2414
    :cond_1e
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 8

    .line 2426
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayMode:Z
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v0

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Lcom/xiaopeng/qa/camera/GlCameraRelay;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 2427
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Lcom/xiaopeng/qa/camera/GlCameraRelay;

    move-result-object v0

    const-string v4, "S"

    invoke-virtual {v0, v4, p1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->detachOutput(Ljava/lang/String;Landroid/graphics/SurfaceTexture;)V

    .line 2428
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->requestSessionRebuild(J)V
    invoke-static {p1, v2, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6200(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)V

    .line 2429
    return v1

    .line 2433
    :cond_24
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurfaceTex:Landroid/graphics/SurfaceTexture;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/graphics/SurfaceTexture;

    move-result-object v0

    if-eqz v0, :cond_7b

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurfaceTex:Landroid/graphics/SurfaceTexture;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/graphics/SurfaceTexture;

    move-result-object v0

    if-ne v0, p1, :cond_7b

    .line 2434
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurface:Landroid/view/Surface;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/Surface;

    move-result-object v0

    const/4 v4, 0x0

    if-eqz v0, :cond_51

    .line 2435
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingSurfaceRelease:Ljava/util/ArrayList;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurface:Landroid/view/Surface;
    invoke-static {v5}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/Surface;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2436
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurface:Landroid/view/Surface;
    invoke-static {v0, v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6402(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/view/Surface;)Landroid/view/Surface;

    .line 2438
    :cond_51
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingTexRelease:Ljava/util/ArrayList;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2439
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdRightSurfaceTex:Landroid/graphics/SurfaceTexture;
    invoke-static {p1, v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6302(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/graphics/SurfaceTexture;)Landroid/graphics/SurfaceTexture;

    .line 2443
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->hasAnyPreviewTarget()Z
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result p1

    if-eqz p1, :cond_6d

    .line 2444
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->requestSessionRebuild(J)V
    invoke-static {p1, v2, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6200(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)V

    goto :goto_7a

    .line 2445
    :cond_6d
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/hardware/camera2/CameraDevice;

    move-result-object p1

    if-eqz p1, :cond_7a

    .line 2446
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->releaseCamera()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 2448
    :cond_7a
    :goto_7a
    return v1

    .line 2450
    :cond_7b
    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 2418
    const/16 p2, 0x500

    const/16 p3, 0x2d0

    invoke-virtual {p1, p2, p3}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 2420
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$15;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyBsdRightRenderTransform()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 2421
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 2

    .line 2455
    return-void
.end method
