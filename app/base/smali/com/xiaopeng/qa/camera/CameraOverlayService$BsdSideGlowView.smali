.class Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;
.super Landroid/view/View;
.source "CameraOverlayService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "BsdSideGlowView"
.end annotation


# instance fields
.field private gradient:Landroid/graphics/LinearGradient;

.field private final leftSide:Z

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;Z)V
    .registers 4

    .line 2475
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2470
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;->paint:Landroid/graphics/Paint;

    .line 2476
    iput-boolean p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;->leftSide:Z

    .line 2477
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 9

    .line 2500
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 2501
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;->gradient:Landroid/graphics/LinearGradient;

    if-eqz v0, :cond_19

    .line 2502
    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget-object v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;->paint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2504
    :cond_19
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 15

    .line 2481
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 2482
    if-gtz p1, :cond_6

    return-void

    .line 2483
    :cond_6
    int-to-float v1, p1

    const p1, 0x3de147ae    # 0.11f

    mul-float v5, v1, p1

    .line 2484
    nop

    .line 2485
    nop

    .line 2486
    nop

    .line 2487
    const/4 p1, 0x3

    new-array v8, p1, [F

    fill-array-data v8, :array_4e

    .line 2488
    iget-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;->leftSide:Z

    const/high16 p2, -0xe0000

    const p3, -0x3700dbe6

    const p4, 0xff241a

    if-eqz p1, :cond_33

    .line 2489
    new-instance p1, Landroid/graphics/LinearGradient;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    filled-new-array {p2, p3, p4}, [I

    move-result-object v7

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v2, p1

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;->gradient:Landroid/graphics/LinearGradient;

    goto :goto_46

    .line 2492
    :cond_33
    new-instance p1, Landroid/graphics/LinearGradient;

    const/4 v2, 0x0

    sub-float v3, v1, v5

    const/4 v4, 0x0

    filled-new-array {p2, p3, p4}, [I

    move-result-object v5

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v0, p1

    move-object v6, v8

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;->gradient:Landroid/graphics/LinearGradient;

    .line 2495
    :goto_46
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;->paint:Landroid/graphics/Paint;

    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdSideGlowView;->gradient:Landroid/graphics/LinearGradient;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2496
    return-void

    :array_4e
    .array-data 4
        0x0
        0x3ea3d70a    # 0.32f
        0x3f800000    # 1.0f
    .end array-data
.end method
