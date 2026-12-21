.class Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->makeDraggable2(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private doubleTapConsumed:Z

.field private downX:I

.field private downY:I

.field private dragging:Z

.field private initPanX:F

.field private initPanY:F

.field private initX:I

.field private initY:I

.field private lastTapTime:J

.field private pinchActive:Z

.field private startCamScale:F

.field private startSpan:F

.field final synthetic this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;)V
    .registers 4

    .line 6417
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6424
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->dragging:Z

    .line 6425
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->lastTapTime:J

    .line 6426
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->doubleTapConsumed:Z

    .line 6427
    const/4 v0, 0x0

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->startSpan:F

    .line 6428
    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->startCamScale:F

    .line 6429
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->pinchActive:Z

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 10

    .line 6433
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->rootView:Landroid/view/View;

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    .line 6434
    :cond_8
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v1, 0x2

    const/4 v2, 0x1

    packed-switch p1, :pswitch_data_2aa

    .line 6541
    :pswitch_11
    return v0

    .line 6455
    :pswitch_12
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-boolean p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editMode:Z

    if-eqz p1, :cond_32

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p1

    if-lt p1, v1, :cond_32

    .line 6456
    iput-boolean v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->pinchActive:Z

    .line 6457
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->dragging:Z

    .line 6458
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->computeSpan(Landroid/view/MotionEvent;)F
    invoke-static {p1, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7400(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/view/MotionEvent;)F

    move-result p1

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->startSpan:F

    .line 6459
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->camScale:F

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->startCamScale:F

    .line 6461
    :cond_32
    return v2

    .line 6463
    :pswitch_33
    iget-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->pinchActive:Z

    if-eqz p1, :cond_63

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p1

    if-lt p1, v1, :cond_63

    .line 6464
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->computeSpan(Landroid/view/MotionEvent;)F
    invoke-static {p1, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7400(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/view/MotionEvent;)F

    move-result p1

    .line 6465
    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->startSpan:F

    const/4 v0, 0x0

    cmpl-float v1, p2, v0

    if-lez v1, :cond_62

    cmpl-float v0, p1, v0

    if-lez v0, :cond_62

    .line 6466
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->startCamScale:F

    mul-float/2addr v0, p1

    div-float/2addr v0, p2

    .line 6467
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iput v0, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->camScale:F

    .line 6468
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-virtual {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->clampCamScale()V

    .line 6469
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-virtual {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->applyRenderTransform()V

    .line 6471
    :cond_62
    return v2

    .line 6473
    :cond_63
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-boolean p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editMode:Z

    const/4 v1, 0x4

    if-eqz p1, :cond_a2

    .line 6474
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    float-to-int p1, p1

    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->downX:I

    sub-int/2addr p1, v0

    .line 6475
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->downY:I

    sub-int/2addr p2, v0

    .line 6476
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-gt v0, v1, :cond_86

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-le v0, v1, :cond_88

    .line 6477
    :cond_86
    iput-boolean v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->dragging:Z

    .line 6479
    :cond_88
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->dragging:Z

    if-eqz v0, :cond_a1

    .line 6480
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->initPanX:F

    int-to-float p1, p1

    add-float/2addr v1, p1

    iput v1, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panX:F

    .line 6481
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->initPanY:F

    int-to-float p2, p2

    add-float/2addr v0, p2

    iput v0, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panY:F

    .line 6482
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-virtual {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->applyRenderTransform()V

    .line 6484
    :cond_a1
    return v2

    .line 6487
    :cond_a2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    float-to-int p1, p1

    iget v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->downX:I

    sub-int/2addr p1, v3

    .line 6488
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    iget v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->downY:I

    sub-int/2addr p2, v3

    .line 6489
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-gt v3, v1, :cond_be

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-le v3, v1, :cond_c0

    .line 6490
    :cond_be
    iput-boolean v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->dragging:Z

    .line 6492
    :cond_c0
    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->dragging:Z

    if-eqz v1, :cond_129

    .line 6496
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 6497
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v3, v3, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 6498
    iget v3, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v4, v4, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v4, v4, Landroid/view/WindowManager$LayoutParams;->width:I

    sub-int/2addr v3, v4

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 6499
    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v4, v4, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v4, v4, Landroid/view/WindowManager$LayoutParams;->height:I

    sub-int/2addr v1, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 6500
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v4, v4, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->initX:I

    add-int/2addr v5, p1

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, v4, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 6501
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->initY:I

    add-int/2addr v3, p2

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 6503
    :try_start_114
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p2, p2, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->rootView:Landroid/view/View;

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_127
    .catch Ljava/lang/Exception; {:try_start_114 .. :try_end_127} :catch_128

    .line 6505
    goto :goto_129

    .line 6504
    :catch_128
    move-exception p1

    .line 6507
    :cond_129
    :goto_129
    return v2

    .line 6511
    :pswitch_12a
    iget-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->pinchActive:Z

    if-eqz p1, :cond_131

    .line 6512
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->pinchActive:Z

    .line 6513
    return v2

    .line 6515
    :cond_131
    iget-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->dragging:Z

    .line 6516
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->dragging:Z

    .line 6517
    if-eqz p1, :cond_24f

    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-boolean p2, p2, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editMode:Z

    if-nez p2, :cond_24f

    .line 6518
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-virtual {p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->clampLpToScreen()V

    .line 6523
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p2, p2, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v1, "cameraassist"

    invoke-virtual {p2, v1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 6524
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v3, v3, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->geoPrefix:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "overlay_pos_x"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v4, v4, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v4, v4, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-interface {p2, v1, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 6525
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v4, v4, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->geoPrefix:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "overlay_pos_y"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v5, v5, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v5, v5, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-interface {p2, v1, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 6526
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v5, v5, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->geoPrefix:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "overlay_pos_recorded"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 6528
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v6, v6, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->bsdPrefix:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v3, v3, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-interface {p2, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 6529
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v3, v3, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->bsdPrefix:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v3, v3, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-interface {p2, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 6530
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v3, v3, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->bsdPrefix:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 6531
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6532
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7f16\u8f91\u7a97\u4f4d\u7f6e\u62d6\u52a8\u5df2\u4fdd\u5b58["

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->titleText:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "] geo="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->geoPrefix:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " pos=("

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, ","

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, ")"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 6535
    :cond_24f
    if-nez p1, :cond_25b

    iget-boolean p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->doubleTapConsumed:Z

    if-nez p2, :cond_25b

    .line 6536
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->lastTapTime:J

    .line 6538
    :cond_25b
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->doubleTapConsumed:Z

    .line 6539
    return p1

    .line 6436
    :pswitch_25e
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->downX:I

    .line 6437
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->downY:I

    .line 6438
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->initX:I

    .line 6439
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->initY:I

    .line 6440
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panX:F

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->initPanX:F

    .line 6441
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panY:F

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->initPanY:F

    .line 6442
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->dragging:Z

    .line 6443
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->pinchActive:Z

    .line 6444
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 6445
    iget-wide v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->lastTapTime:J

    sub-long/2addr p1, v3

    const-wide/16 v3, 0x190

    cmp-long p1, p1, v3

    const-wide/16 v3, 0x0

    if-gez p1, :cond_2a5

    .line 6446
    iput-wide v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->lastTapTime:J

    .line 6447
    iput-boolean v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->doubleTapConsumed:Z

    .line 6448
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-virtual {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->toggleEditMode2()V

    goto :goto_2a9

    .line 6450
    :cond_2a5
    iput-wide v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->lastTapTime:J

    .line 6451
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;->doubleTapConsumed:Z

    .line 6453
    :goto_2a9
    return v2

    :pswitch_data_2aa
    .packed-switch 0x0
        :pswitch_25e
        :pswitch_12a
        :pswitch_33
        :pswitch_12a
        :pswitch_11
        :pswitch_12
    .end packed-switch
.end method
