.class Lcom/xiaopeng/qa/camera/CameraOverlayService$28;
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

    .line 4820
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$28;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 4823
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$28;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreating:Z
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v0

    if-eqz v0, :cond_7c

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$28;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreatingSinceMs:J
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_15

    goto :goto_7c

    .line 4826
    :cond_15
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$28;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreatingSinceMs:J
    invoke-static {v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)J

    move-result-wide v4

    sub-long/2addr v0, v4

    .line 4827
    const-wide/16 v4, 0x4b0

    cmp-long v4, v0, v4

    if-gez v4, :cond_3a

    .line 4828
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$28;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_39

    .line 4829
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$28;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->bgHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 4831
    :cond_39
    return-void

    .line 4833
    :cond_3a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u4f1a\u8bdd\u914d\u7f6e\u770b\u95e8\u72d7\uff1a\u7b49\u5f85 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ms \u4ecd\u65e0\u56de\u8c03\uff0c\u5f3a\u5236\u590d\u4f4d\u5e76\u91cd\u5efa"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 4834
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$28;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const/4 v1, 0x0

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreating:Z
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9302(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    .line 4835
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$28;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionCreatingSinceMs:J
    invoke-static {v0, v2, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9402(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)J

    .line 4836
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$28;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # operator++ for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionReqSeq:I
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9608(Lcom/xiaopeng/qa/camera/CameraOverlayService;)I

    .line 4837
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$28;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v1, ""

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9702(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)Ljava/lang/String;

    .line 4838
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$28;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v1, "\u770b\u95e8\u72d7\u8d85\u65f6"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->recoverOverlayTexture(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9500(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V

    .line 4839
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$28;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-wide/16 v1, 0x3c

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->requestSessionRebuild(J)V
    invoke-static {v0, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6200(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)V

    .line 4840
    return-void

    .line 4824
    :cond_7c
    :goto_7c
    return-void
.end method
