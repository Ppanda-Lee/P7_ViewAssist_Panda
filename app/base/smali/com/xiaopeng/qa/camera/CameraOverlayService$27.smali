.class Lcom/xiaopeng/qa/camera/CameraOverlayService$27;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 4788
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$27;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 4791
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$27;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRebuildPending:Z
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9200(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 4792
    :cond_9
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$27;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreating:Z
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5e

    .line 4797
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$27;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreatingSinceMs:J
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_52

    .line 4798
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$27;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreatingSinceMs:J
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)J

    move-result-wide v6

    sub-long/2addr v2, v6

    const-wide/16 v6, 0x4b0

    cmp-long v0, v2, v6

    if-lez v0, :cond_52

    .line 4799
    const-string v0, "\u4f1a\u8bdd\u914d\u7f6e\u8d85\u65f6\u672a\u56de\u8c03\uff08>1200ms\uff09\uff0c\u5f3a\u5236\u590d\u4f4d\u5e76\u91cd\u5efa\uff08\u81ea\u6108\uff09"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 4800
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$27;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v2, "onConfigured \u8d85\u65f6"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->recoverOverlayTexture(Ljava/lang/String;)V
    invoke-static {v0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9500(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V

    .line 4801
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$27;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreating:Z
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9302(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    .line 4802
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$27;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreatingSinceMs:J
    invoke-static {v0, v4, v5}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9402(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)J

    .line 4803
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$27;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # operator++ for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9608(Lcom/xiaopeng/qa/camera/CameraOverlayService;)I

    .line 4804
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$27;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v2, ""

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;
    invoke-static {v0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9702(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_5e

    .line 4806
    :cond_52
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$27;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3c

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 4807
    return-void

    .line 4810
    :cond_5e
    :goto_5e
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$27;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRebuildPending:Z
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9202(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    .line 4811
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$27;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->doRebuildSession()V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 4812
    return-void
.end method
