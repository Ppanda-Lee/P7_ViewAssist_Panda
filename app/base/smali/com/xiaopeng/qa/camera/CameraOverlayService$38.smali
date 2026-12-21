.class Lcom/xiaopeng/qa/camera/CameraOverlayService$38;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->recoverOverlayTexture(Ljava/lang/String;)V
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

    .line 5904
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$38;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 5907
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$38;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    .line 5908
    :goto_b
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$38;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->removeOverlay()V
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$11300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 5909
    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$38;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1f

    .line 5910
    :cond_1a
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$38;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->ensureOverlay()V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$11400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 5912
    :cond_1f
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$38;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->openCamera()V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$8700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 5913
    return-void
.end method
