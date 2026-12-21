.class Lcom/xiaopeng/qa/camera/GlCameraRelay$9;
.super Ljava/lang/Object;
.source "GlCameraRelay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaopeng/qa/camera/GlCameraRelay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/GlCameraRelay;)V
    .registers 2

    .line 1240
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$9;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1243
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$9;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # getter for: Lcom/xiaopeng/qa/camera/GlCameraRelay;->alive:Z
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$900(Lcom/xiaopeng/qa/camera/GlCameraRelay;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 1245
    :cond_9
    :try_start_9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1246
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$9;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # invokes: Lcom/xiaopeng/qa/camera/GlCameraRelay;->reapZombies(J)V
    invoke-static {v2, v0, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$1600(Lcom/xiaopeng/qa/camera/GlCameraRelay;J)V

    .line 1247
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$9;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # invokes: Lcom/xiaopeng/qa/camera/GlCameraRelay;->checkOutputStalls()V
    invoke-static {v2}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$1700(Lcom/xiaopeng/qa/camera/GlCameraRelay;)V

    .line 1248
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$9;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # invokes: Lcom/xiaopeng/qa/camera/GlCameraRelay;->dumpOutputStatus(J)V
    invoke-static {v2, v0, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$1800(Lcom/xiaopeng/qa/camera/GlCameraRelay;J)V
    :try_end_1c
    .catchall {:try_start_9 .. :try_end_1c} :catchall_1d

    .line 1251
    goto :goto_25

    .line 1249
    :catchall_1d
    move-exception v0

    .line 1250
    const-string v1, "CameraRelay"

    const-string v2, "\u770b\u95e8\u72d7\u5f02\u5e38"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1252
    :goto_25
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$9;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # getter for: Lcom/xiaopeng/qa/camera/GlCameraRelay;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$1900(Lcom/xiaopeng/qa/camera/GlCameraRelay;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_40

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$9;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # getter for: Lcom/xiaopeng/qa/camera/GlCameraRelay;->alive:Z
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$900(Lcom/xiaopeng/qa/camera/GlCameraRelay;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 1253
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$9;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # getter for: Lcom/xiaopeng/qa/camera/GlCameraRelay;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$1900(Lcom/xiaopeng/qa/camera/GlCameraRelay;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xfa

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1255
    :cond_40
    return-void
.end method
