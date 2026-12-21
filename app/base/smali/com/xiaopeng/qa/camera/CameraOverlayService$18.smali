.class Lcom/xiaopeng/qa/camera/CameraOverlayService$18;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->ensureOverlay()V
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

    .line 2971
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$18;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 2974
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$18;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeOverlayFromButton()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 2975
    return-void
.end method
