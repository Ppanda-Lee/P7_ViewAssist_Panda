.class Lcom/xiaopeng/qa/camera/CameraOverlayService$34;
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

    .line 5404
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$34;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 5408
    const/4 v0, 0x0

    const-wide/16 v1, 0x1388

    :try_start_3
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$34;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->checkPFrameProbe()V
    invoke-static {v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$10300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_1a

    .line 5418
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$34;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeHandler:Landroid/os/Handler;
    invoke-static {v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$10500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v1

    if-nez v1, :cond_73

    .line 5419
    :goto_14
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$34;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeRunning:Z
    invoke-static {v1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$10602(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    goto :goto_73

    .line 5409
    :catchall_1a
    move-exception v3

    .line 5410
    :try_start_1b
    const-string v4, "CameraAssist"

    const-string v5, "\u4e3b\u7a97\u63a2\u9488\u5f02\u5e38"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_22
    .catchall {:try_start_1b .. :try_end_22} :catchall_74

    .line 5413
    :try_start_22
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u63a2\u9488\u5de1\u68c0\u5f02\u5e38\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 5414
    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_57

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_59

    :cond_57
    const-string v3, ""

    :goto_59
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 5413
    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->recordProbe(Ljava/lang/String;)V
    invoke-static {v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$10400(Ljava/lang/String;)V
    :try_end_64
    .catchall {:try_start_22 .. :try_end_64} :catchall_65

    .line 5416
    goto :goto_66

    .line 5415
    :catchall_65
    move-exception v3

    .line 5418
    :goto_66
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$34;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeHandler:Landroid/os/Handler;
    invoke-static {v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$10500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v1

    if-nez v1, :cond_73

    .line 5419
    goto :goto_14

    .line 5422
    :cond_73
    :goto_73
    return-void

    .line 5418
    :catchall_74
    move-exception v3

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$34;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeHandler:Landroid/os/Handler;
    invoke-static {v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$10500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/os/Handler;

    move-result-object v4

    invoke-virtual {v4, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v1

    if-nez v1, :cond_86

    .line 5419
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$34;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->pProbeRunning:Z
    invoke-static {v1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$10602(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    .line 5421
    :cond_86
    throw v3
.end method
