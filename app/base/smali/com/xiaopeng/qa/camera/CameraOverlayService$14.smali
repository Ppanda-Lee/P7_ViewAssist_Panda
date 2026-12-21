.class Lcom/xiaopeng/qa/camera/CameraOverlayService$14;
.super Landroid/view/ViewOutlineProvider;
.source "CameraOverlayService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->ensureSecondaryWindow()V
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

    .line 2252
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$14;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .registers 9

    .line 2255
    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$14;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const/16 v0, 0x18

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->dp(I)I
    invoke-static {p1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5600(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)I

    move-result p1

    int-to-float v5, p1

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    .line 2256
    return-void
.end method
