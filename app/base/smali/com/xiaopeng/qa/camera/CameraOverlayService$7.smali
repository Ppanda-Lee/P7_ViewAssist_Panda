.class Lcom/xiaopeng/qa/camera/CameraOverlayService$7;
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

    .line 1046
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$7;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1048
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$7;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-static {v0}, Lcom/p7/addons/BranchBrightnessHook;->tick(Ljava/lang/Object;)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainLoopTickMs:J
    invoke-static {v0, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1302(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)J

    .line 1049
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$7;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1050
    return-void
.end method
