.class Lcom/xiaopeng/qa/camera/CameraOverlayService$11;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideSlotWindow(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

.field final synthetic val$slot:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2053
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$11;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iput-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$11;->val$slot:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 2056
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$11;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$11;->val$slot:Ljava/lang/String;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideSlotWindow(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$4800(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V

    .line 2057
    return-void
.end method
