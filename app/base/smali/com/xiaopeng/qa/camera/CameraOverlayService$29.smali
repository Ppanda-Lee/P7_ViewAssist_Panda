.class Lcom/xiaopeng/qa/camera/CameraOverlayService$29;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->doRebuildSession()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

.field final synthetic val$retrySeq:I


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4863
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$29;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iput p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$29;->val$retrySeq:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 4866
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$29;->val$retrySeq:I

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$29;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)I

    move-result v1

    if-eq v0, v1, :cond_b

    return-void

    .line 4867
    :cond_b
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$29;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/hardware/camera2/CameraDevice;

    move-result-object v0

    if-nez v0, :cond_14

    return-void

    .line 4868
    :cond_14
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$29;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-wide/16 v1, 0x3c

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->requestSessionRebuild(J)V
    invoke-static {v0, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6200(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)V

    .line 4869
    return-void
.end method
