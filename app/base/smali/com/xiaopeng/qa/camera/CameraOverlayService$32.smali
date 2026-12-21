.class Lcom/xiaopeng/qa/camera/CameraOverlayService$32;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Lcom/xiaopeng/qa/camera/GlCameraRelay$OutputStallListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->ensureRelay()Lcom/xiaopeng/qa/camera/GlCameraRelay;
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

    .line 5103
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$32;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOutputStalled(Ljava/lang/String;)V
    .registers 3

    .line 5106
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$32;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->recoverStalledOutput(Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$10000(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V

    .line 5107
    return-void
.end method
