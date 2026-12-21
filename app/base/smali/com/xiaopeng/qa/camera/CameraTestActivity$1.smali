.class Lcom/xiaopeng/qa/camera/CameraTestActivity$1;
.super Landroid/hardware/camera2/CameraCaptureSession$StateCallback;
.source "CameraTestActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraTestActivity;->createPreviewSessionFor(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/CameraTestActivity;

.field final synthetic val$builder:Landroid/hardware/camera2/CaptureRequest$Builder;

.field final synthetic val$win:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraTestActivity;Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .registers 4

    .line 411
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$1;->this$0:Lcom/xiaopeng/qa/camera/CameraTestActivity;

    iput-object p2, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$1;->val$win:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    iput-object p3, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$1;->val$builder:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigureFailed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .registers 4

    .line 424
    const-string p1, "CameraAssist"

    const-string v0, "camera configure failed"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 425
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$1;->this$0:Lcom/xiaopeng/qa/camera/CameraTestActivity;

    const-string v0, "\u9884\u89c8\u4f1a\u8bdd\u914d\u7f6e\u5931\u8d25"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 426
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 427
    return-void
.end method

.method public onConfigured(Landroid/hardware/camera2/CameraCaptureSession;)V
    .registers 5

    .line 414
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$1;->val$win:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    iput-object p1, v0, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 416
    :try_start_4
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$1;->val$builder:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$1;->this$0:Lcom/xiaopeng/qa/camera/CameraTestActivity;

    # getter for: Lcom/xiaopeng/qa/camera/CameraTestActivity;->bgHandler:Landroid/os/Handler;
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->access$200(Lcom/xiaopeng/qa/camera/CameraTestActivity;)Landroid/os/Handler;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_14
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_4 .. :try_end_14} :catch_15

    .line 419
    goto :goto_1d

    .line 417
    :catch_15
    move-exception p1

    .line 418
    const-string v0, "CameraAssist"

    const-string v1, "setRepeatingRequest failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 420
    :goto_1d
    return-void
.end method
