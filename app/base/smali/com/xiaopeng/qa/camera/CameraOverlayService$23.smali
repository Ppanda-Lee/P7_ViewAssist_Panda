.class Lcom/xiaopeng/qa/camera/CameraOverlayService$23;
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

    .line 4223
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 7

    .line 4228
    const/16 v0, 0x500

    const/16 v1, 0x2d0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 4229
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RT view="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "x"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " buffer fixed="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 4231
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyRenderTransform()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 4236
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->refreshRelayOutputs()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 4237
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/hardware/camera2/CameraDevice;

    move-result-object p1

    if-eqz p1, :cond_50

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->createPreviewSession()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 4238
    :cond_50
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 8

    .line 4252
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelayMode:Z
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v0

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Lcom/xiaopeng/qa/camera/GlCameraRelay;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 4253
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Lcom/xiaopeng/qa/camera/GlCameraRelay;

    move-result-object v0

    const-string v4, "P"

    invoke-virtual {v0, v4, p1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->detachOutput(Ljava/lang/String;Landroid/graphics/SurfaceTexture;)V

    .line 4254
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->requestSessionRebuild(J)V
    invoke-static {p1, v2, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6200(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)V

    .line 4255
    return v1

    .line 4260
    :cond_24
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurfaceTex:Landroid/graphics/SurfaceTexture;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$8200(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/graphics/SurfaceTexture;

    move-result-object v0

    if-eqz v0, :cond_7b

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurfaceTex:Landroid/graphics/SurfaceTexture;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$8200(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/graphics/SurfaceTexture;

    move-result-object v0

    if-ne v0, p1, :cond_7b

    .line 4262
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurface:Landroid/view/Surface;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$8300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/Surface;

    move-result-object v0

    const/4 v4, 0x0

    if-eqz v0, :cond_51

    .line 4263
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingSurfaceRelease:Ljava/util/ArrayList;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurface:Landroid/view/Surface;
    invoke-static {v5}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$8300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/Surface;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4264
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurface:Landroid/view/Surface;
    invoke-static {v0, v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$8302(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/view/Surface;)Landroid/view/Surface;

    .line 4266
    :cond_51
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingTexRelease:Ljava/util/ArrayList;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4267
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->previewSurfaceTex:Landroid/graphics/SurfaceTexture;
    invoke-static {p1, v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$8202(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/graphics/SurfaceTexture;)Landroid/graphics/SurfaceTexture;

    .line 4268
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->hasAnyPreviewTarget()Z
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result p1

    if-eqz p1, :cond_6d

    .line 4269
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->requestSessionRebuild(J)V
    invoke-static {p1, v2, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6200(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)V

    goto :goto_7a

    .line 4270
    :cond_6d
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/hardware/camera2/CameraDevice;

    move-result-object p1

    if-eqz p1, :cond_7a

    .line 4271
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->releaseCamera()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 4273
    :cond_7a
    :goto_7a
    return v1

    .line 4275
    :cond_7b
    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 4245
    const/16 p2, 0x500

    const/16 p3, 0x2d0

    invoke-virtual {p1, p2, p3}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 4246
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$23;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyRenderTransform()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 4247
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 4

    .line 4283
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastPUpdatedMs:J
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$8402(J)J

    .line 4284
    # operator++ for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->pUpdatedTotal:J
    invoke-static {}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$8508()J

    .line 4285
    return-void
.end method
