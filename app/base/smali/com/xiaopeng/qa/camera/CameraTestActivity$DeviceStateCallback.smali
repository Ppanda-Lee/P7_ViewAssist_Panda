.class Lcom/xiaopeng/qa/camera/CameraTestActivity$DeviceStateCallback;
.super Landroid/hardware/camera2/CameraDevice$StateCallback;
.source "CameraTestActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaopeng/qa/camera/CameraTestActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DeviceStateCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/CameraTestActivity;

.field private final win:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraTestActivity;Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V
    .registers 3

    .line 333
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$DeviceStateCallback;->this$0:Lcom/xiaopeng/qa/camera/CameraTestActivity;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraDevice$StateCallback;-><init>()V

    .line 334
    iput-object p2, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$DeviceStateCallback;->win:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    .line 335
    return-void
.end method


# virtual methods
.method public onDisconnected(Landroid/hardware/camera2/CameraDevice;)V
    .registers 3

    .line 347
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    .line 348
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$DeviceStateCallback;->win:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    .line 349
    return-void
.end method

.method public onError(Landroid/hardware/camera2/CameraDevice;I)V
    .registers 4

    .line 353
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    .line 354
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$DeviceStateCallback;->win:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    const/4 p2, 0x0

    iput-object p2, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    .line 355
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$DeviceStateCallback;->this$0:Lcom/xiaopeng/qa/camera/CameraTestActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u6444\u50cf\u5934\u6253\u5f00\u51fa\u9519: ID "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$DeviceStateCallback;->win:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraId:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 356
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 357
    return-void
.end method

.method public onOpened(Landroid/hardware/camera2/CameraDevice;)V
    .registers 3

    .line 339
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$DeviceStateCallback;->win:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    iput-object p1, v0, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    .line 340
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$DeviceStateCallback;->win:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->textureView:Landroid/view/TextureView;

    if-eqz p1, :cond_1b

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$DeviceStateCallback;->win:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->textureView:Landroid/view/TextureView;

    invoke-virtual {p1}, Landroid/view/TextureView;->isAvailable()Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 341
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$DeviceStateCallback;->this$0:Lcom/xiaopeng/qa/camera/CameraTestActivity;

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$DeviceStateCallback;->win:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    # invokes: Lcom/xiaopeng/qa/camera/CameraTestActivity;->createPreviewSessionFor(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V
    invoke-static {p1, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->access$100(Lcom/xiaopeng/qa/camera/CameraTestActivity;Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V

    .line 343
    :cond_1b
    return-void
.end method
