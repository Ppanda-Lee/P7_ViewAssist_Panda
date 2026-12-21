.class Lcom/xiaopeng/qa/camera/CameraOverlayService$30;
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

.field final synthetic val$newSig:Ljava/lang/String;

.field final synthetic val$seq:I

.field final synthetic val$tgts:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;ILjava/util/ArrayList;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4899
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$30;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iput p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$30;->val$seq:I

    iput-object p3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$30;->val$tgts:Ljava/util/ArrayList;

    iput-object p4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$30;->val$newSig:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 4902
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$30;->val$seq:I

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$30;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)I

    move-result v1

    if-eq v0, v1, :cond_b

    return-void

    .line 4903
    :cond_b
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$30;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/hardware/camera2/CameraDevice;

    move-result-object v0

    if-nez v0, :cond_1a

    .line 4904
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$30;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const/4 v1, 0x0

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreating:Z
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9302(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    .line 4905
    return-void

    .line 4907
    :cond_1a
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$30;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$30;->val$tgts:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$30;->val$newSig:Ljava/lang/String;

    iget v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$30;->val$seq:I

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->startSession(Ljava/util/ArrayList;Ljava/lang/String;I)V
    invoke-static {v0, v1, v2, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9900(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/util/ArrayList;Ljava/lang/String;I)V

    .line 4908
    return-void
.end method
