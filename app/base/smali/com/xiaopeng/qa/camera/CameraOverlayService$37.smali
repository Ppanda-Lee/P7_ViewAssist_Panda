.class Lcom/xiaopeng/qa/camera/CameraOverlayService$37;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->runPendingSessionRebuild()V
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

    .line 5795
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$37;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 5798
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$37;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->createPreviewSession()V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 5799
    return-void
.end method
