.class Lcom/xiaopeng/qa/camera/CameraTestActivity$SurfaceTextureListener;
.super Ljava/lang/Object;
.source "CameraTestActivity.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaopeng/qa/camera/CameraTestActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SurfaceTextureListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/CameraTestActivity;

.field private final win:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraTestActivity;Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V
    .registers 3

    .line 485
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$SurfaceTextureListener;->this$0:Lcom/xiaopeng/qa/camera/CameraTestActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 486
    iput-object p2, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$SurfaceTextureListener;->win:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    .line 487
    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 491
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$SurfaceTextureListener;->win:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz p1, :cond_d

    .line 492
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$SurfaceTextureListener;->this$0:Lcom/xiaopeng/qa/camera/CameraTestActivity;

    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$SurfaceTextureListener;->win:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    # invokes: Lcom/xiaopeng/qa/camera/CameraTestActivity;->createPreviewSessionFor(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V
    invoke-static {p1, p2}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->access$100(Lcom/xiaopeng/qa/camera/CameraTestActivity;Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V

    .line 494
    :cond_d
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 3

    .line 502
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$SurfaceTextureListener;->this$0:Lcom/xiaopeng/qa/camera/CameraTestActivity;

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$SurfaceTextureListener;->win:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    # invokes: Lcom/xiaopeng/qa/camera/CameraTestActivity;->closeCameraFor(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V
    invoke-static {p1, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->access$300(Lcom/xiaopeng/qa/camera/CameraTestActivity;Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V

    .line 503
    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 498
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 2

    .line 508
    return-void
.end method
