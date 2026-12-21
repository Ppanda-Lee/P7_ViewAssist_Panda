.class Lcom/xiaopeng/qa/camera/CameraOverlayService$5;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->onStartCommand(Landroid/content/Intent;II)I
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

    .line 851
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$5;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 854
    const-string v0, "\u6d4b\u8bd5\u6ce8\u5165\u7ed3\u675f\uff0c\u6e05\u9664\u9884\u8b66\u7535\u5e73"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 855
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$5;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-wide/16 v1, 0x0

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectLeftUntilMs:J
    invoke-static {v0, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1002(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)J

    .line 856
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$5;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectRightUntilMs:J
    invoke-static {v0, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1102(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)J

    .line 857
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$5;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const/4 v1, 0x0

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->postWarnEvent(ZZ)V
    invoke-static {v0, v1, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1200(Lcom/xiaopeng/qa/camera/CameraOverlayService;ZZ)V

    .line 858
    return-void
.end method
