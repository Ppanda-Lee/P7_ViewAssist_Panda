.class Lcom/xiaopeng/qa/camera/CameraOverlayService$33;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->recoverStalledOutput(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 5133
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$33;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iput-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$33;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 16

    .line 5141
    :try_start_0
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$33;->val$key:Ljava/lang/String;

    if-nez v0, :cond_6

    const-string v0, "?"

    .line 5142
    :cond_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 5143
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$33;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->stallHealHistory:Ljava/util/HashMap;
    invoke-static {v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$10100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/util/HashMap;

    move-result-object v3

    monitor-enter v3
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_101

    .line 5144
    :try_start_11
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$33;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->stallHealHistory:Ljava/util/HashMap;
    invoke-static {v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$10100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/util/HashMap;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [J

    .line 5145
    const-wide/16 v5, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v4, :cond_2e

    aget-wide v10, v4, v8

    sub-long v10, v1, v10

    const-wide/16 v12, 0x7530

    cmp-long v10, v10, v12

    if-lez v10, :cond_3d

    .line 5146
    :cond_2e
    new-array v4, v7, [J

    aput-wide v1, v4, v8

    aput-wide v5, v4, v9

    .line 5147
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$33;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->stallHealHistory:Ljava/util/HashMap;
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$10100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v1, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5149
    :cond_3d
    aget-wide v1, v4, v9

    const-wide/16 v10, 0x2

    cmp-long v10, v1, v10

    const-wide/16 v11, 0x1e

    if-ltz v10, :cond_7b

    .line 5150
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8f93\u51fa "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u81ea\u6108\u51b7\u5374\u4e2d\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "s \u5185\u5df2\u4fee "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-wide v1, v4, v9

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u6b21\uff09\uff0c\u672c\u6b21\u53ea\u8bb0\u5f55\u4e0d\u52a8\u624b"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 5152
    monitor-exit v3

    return-void

    .line 5154
    :cond_7b
    const-wide/16 v13, 0x1

    add-long/2addr v1, v13

    aput-wide v1, v4, v9

    .line 5155
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8f93\u51fa "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u81ea\u6108\u7b2c "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-wide v1, v4, v9

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u6b21\uff08\u7a97\u53e3 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "s \u5185\u9650 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u6b21\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 5157
    monitor-exit v3
    :try_end_bd
    .catchall {:try_start_11 .. :try_end_bd} :catchall_fe

    .line 5158
    :try_start_bd
    const-string v0, "P"

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$33;->val$key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cd

    .line 5159
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$33;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->replaceSlotTexture(Z)V
    invoke-static {v0, v9}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$10200(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)V

    goto :goto_fd

    .line 5160
    :cond_cd
    const-string v0, "S"

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$33;->val$key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_dd

    .line 5161
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$33;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->replaceSlotTexture(Z)V
    invoke-static {v0, v8}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$10200(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)V

    goto :goto_fd

    .line 5162
    :cond_dd
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$33;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Lcom/xiaopeng/qa/camera/GlCameraRelay;

    move-result-object v0

    if-eqz v0, :cond_fd

    .line 5163
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$33;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->glRelay:Lcom/xiaopeng/qa/camera/GlCameraRelay;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Lcom/xiaopeng/qa/camera/GlCameraRelay;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$33;->val$key:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->detachOutput(Ljava/lang/String;Landroid/graphics/SurfaceTexture;)V

    .line 5164
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$33;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v1, ""

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9702(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)Ljava/lang/String;

    .line 5165
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$33;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->requestSessionRebuild(J)V
    invoke-static {v0, v5, v6}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6200(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)V
    :try_end_fd
    .catchall {:try_start_bd .. :try_end_fd} :catchall_101

    .line 5169
    :cond_fd
    :goto_fd
    goto :goto_118

    .line 5157
    :catchall_fe
    move-exception v0

    :try_start_ff
    monitor-exit v3
    :try_end_100
    .catchall {:try_start_ff .. :try_end_100} :catchall_fe

    :try_start_100
    throw v0
    :try_end_101
    .catchall {:try_start_100 .. :try_end_101} :catchall_101

    .line 5167
    :catchall_101
    move-exception v0

    .line 5168
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u91cd\u542f\u53d7\u963b\u8f93\u51fa\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 5170
    :goto_118
    return-void
.end method
