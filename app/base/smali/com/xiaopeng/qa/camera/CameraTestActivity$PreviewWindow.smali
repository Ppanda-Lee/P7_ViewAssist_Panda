.class Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;
.super Ljava/lang/Object;
.source "CameraTestActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaopeng/qa/camera/CameraTestActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PreviewWindow"
.end annotation


# instance fields
.field btnApply:Landroid/widget/Button;

.field cameraDevice:Landroid/hardware/camera2/CameraDevice;

.field cameraId:Ljava/lang/String;

.field captureSession:Landroid/hardware/camera2/CameraCaptureSession;

.field deviceCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

.field etCamId:Landroid/widget/EditText;

.field previewSize:Landroid/util/Size;

.field previewSurface:Landroid/view/Surface;

.field surfaceListener:Lcom/xiaopeng/qa/camera/CameraTestActivity$SurfaceTextureListener;

.field textureView:Landroid/view/TextureView;

.field tvInfo:Landroid/widget/TextView;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/xiaopeng/qa/camera/CameraTestActivity$1;)V
    .registers 2

    .line 87
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;-><init>()V

    return-void
.end method
