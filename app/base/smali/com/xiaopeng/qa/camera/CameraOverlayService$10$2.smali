.class Lcom/xiaopeng/qa/camera/CameraOverlayService$10$2;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$10;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService$10;)V
    .registers 2

    .line 1331
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10$2;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1337
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10$2;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$10;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowActive:Z
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$2100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10$2;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$10;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 1338
    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Lcom/xiaopeng/qa/camera/SignalGate;

    move-result-object v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10$2;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$10;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Lcom/xiaopeng/qa/camera/SignalGate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SignalGate;->snapshot()Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->narrowAssistActive:Z

    if-eqz v0, :cond_25

    goto :goto_27

    :cond_25
    const/4 v0, 0x0

    goto :goto_28

    :cond_27
    :goto_27
    const/4 v0, 0x1

    .line 1339
    :goto_28
    if-eqz v0, :cond_34

    .line 1340
    const-string v0, "\u7a84\u8def\u5728 350ms \u5185\u518d\u6b21\u6fc0\u6d3b\uff0c\u53d6\u6d88\u9000\u51fa\u6062\u590d\uff08\u907f\u514d\u51b2\u7a81\uff09"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 1341
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10$2;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$10;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 1342
    return-void

    .line 1345
    :cond_34
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10$2;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$10;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const/16 v1, 0x8

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sendAvmModeForced(I)V
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$3400(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)V

    .line 1346
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10$2;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$10;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v1, "\u7cfb\u7edf\u5f71\u50cf\u9000\u51fa\u6062\u590d"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->evaluateSlots(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$3500(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V

    .line 1354
    return-void
.end method
