.class Lcom/xiaopeng/qa/camera/CameraOverlayService$16;
.super Landroid/view/ViewOutlineProvider;
.source "CameraOverlayService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->showRedOverlayOn(Landroid/view/View;Ljava/lang/String;)V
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

    .line 2519
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$16;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .registers 9

    .line 2522
    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    const/4 v3, 0x1

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 2523
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$16;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const/16 v3, 0x18

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->dp(I)I
    invoke-static {v0, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5600(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)I

    move-result v0

    int-to-float v5, v0

    .line 2522
    move-object v0, p2

    move v3, v4

    move v4, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    .line 2524
    return-void
.end method
