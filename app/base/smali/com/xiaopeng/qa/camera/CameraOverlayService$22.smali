.class Lcom/xiaopeng/qa/camera/CameraOverlayService$22;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->resetOverlayDefaultsInternal()V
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

    .line 4096
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$22;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 4099
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$22;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const/16 v1, 0x8

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sendAvmMode(I)V
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$8100(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)V

    .line 4100
    return-void
.end method
