.class Lcom/xiaopeng/qa/camera/CameraOverlayService$31;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->refreshRelayOutputs()V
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

    .line 5014
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$31;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 5017
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$31;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->refreshRelayOutputs()V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 5018
    return-void
.end method
