.class Lcom/xiaopeng/qa/camera/CameraOverlayService$4;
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

.field final synthetic val$h:Ljava/lang/String;

.field final synthetic val$pt:I


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 762
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$4;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iput-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$4;->val$h:Ljava/lang/String;

    iput p3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$4;->val$pt:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 764
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$4;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$4;->val$h:Ljava/lang/String;

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$4;->val$pt:I

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->startLinkInternal(Ljava/lang/String;I)V
    invoke-static {v0, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$900(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;I)V

    .line 765
    return-void
.end method
