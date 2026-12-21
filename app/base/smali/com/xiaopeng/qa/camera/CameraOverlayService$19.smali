.class Lcom/xiaopeng/qa/camera/CameraOverlayService$19;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->makeDraggable(Landroid/view/View;)V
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

.field final synthetic this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 4

    .line 3239
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3247
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->dragging:Z

    .line 3249
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->lastTapTime:J

    .line 3250
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->doubleTapConsumed:Z

    .line 3252
    const/4 v0, 0x0

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->startSpan:F

    .line 3253
    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->startCamScale:F

    .line 3254
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->pinchActive:Z

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 15

    .line 3258
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_a

    return v0

    .line 3259
    :cond_a
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 3260
    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager$LayoutParams;

    .line 3261
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x2

    const-string v3, "MANUAL"

    const/4 v4, 0x1

    packed-switch v1, :pswitch_data_30a

    .line 3406
    :pswitch_21
    return v0

    .line 3286
    :pswitch_22
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->editMode:Z
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result p1

    if-eqz p1, :cond_44

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p1

    if-lt p1, v2, :cond_44

    .line 3287
    iput-boolean v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->pinchActive:Z

    .line 3288
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->dragging:Z

    .line 3289
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->computeSpan(Landroid/view/MotionEvent;)F
    invoke-static {p1, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7400(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/view/MotionEvent;)F

    move-result p1

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->startSpan:F

    .line 3290
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->camScale:F
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)F

    move-result p1

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->startCamScale:F

    .line 3292
    :cond_44
    return v4

    .line 3294
    :pswitch_45
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->pinchActive:Z

    if-eqz v0, :cond_6a

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-lt v0, v2, :cond_6a

    .line 3295
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->computeSpan(Landroid/view/MotionEvent;)F
    invoke-static {p1, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7400(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/view/MotionEvent;)F

    move-result p1

    .line 3296
    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->startSpan:F

    const/4 v0, 0x0

    cmpl-float v1, p2, v0

    if-lez v1, :cond_69

    cmpl-float v0, p1, v0

    if-lez v0, :cond_69

    .line 3297
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->startCamScale:F

    mul-float/2addr v0, p1

    div-float/2addr v0, p2

    .line 3298
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyCamScale(F)V
    invoke-static {p1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7600(Lcom/xiaopeng/qa/camera/CameraOverlayService;F)V

    .line 3300
    :cond_69
    return v4

    .line 3302
    :cond_6a
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->editMode:Z
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_ad

    .line 3304
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    float-to-int p1, p1

    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->downX:I

    sub-int/2addr p1, v0

    .line 3305
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->downY:I

    sub-int/2addr p2, v0

    .line 3306
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-gt v0, v1, :cond_8f

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-le v0, v1, :cond_91

    .line 3307
    :cond_8f
    iput-boolean v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->dragging:Z

    .line 3309
    :cond_91
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->dragging:Z

    if-eqz v0, :cond_ac

    .line 3310
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->initPanX:F

    int-to-float p1, p1

    add-float/2addr v1, p1

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->panX:F
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7002(Lcom/xiaopeng/qa/camera/CameraOverlayService;F)F

    .line 3311
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->initPanY:F

    int-to-float p2, p2

    add-float/2addr v0, p2

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->panY:F
    invoke-static {p1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7102(Lcom/xiaopeng/qa/camera/CameraOverlayService;F)F

    .line 3312
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyRenderTransform()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 3314
    :cond_ac
    return v4

    .line 3316
    :cond_ad
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f7

    .line 3318
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->downX:I

    sub-int/2addr v0, v2

    .line 3319
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->downY:I

    sub-int/2addr p2, v2

    .line 3320
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-gt v2, v1, :cond_d5

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-le v2, v1, :cond_d7

    .line 3321
    :cond_d5
    iput-boolean v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->dragging:Z

    .line 3323
    :cond_d7
    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->dragging:Z

    if-eqz v1, :cond_f6

    .line 3324
    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->initX:I

    add-int/2addr v1, v0

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 3325
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->initY:I

    add-int/2addr v0, p2

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 3327
    :try_start_e5
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object p2

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/View;

    move-result-object v0

    invoke-interface {p2, v0, p1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_f4
    .catch Ljava/lang/Exception; {:try_start_e5 .. :try_end_f4} :catch_f5

    .line 3329
    goto :goto_f6

    .line 3328
    :catch_f5
    move-exception p1

    .line 3331
    :cond_f6
    :goto_f6
    return v4

    .line 3335
    :cond_f7
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->downX:I

    sub-int/2addr v0, v2

    .line 3336
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->downY:I

    sub-int/2addr p2, v2

    .line 3337
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-gt v2, v1, :cond_113

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-le v2, v1, :cond_115

    .line 3338
    :cond_113
    iput-boolean v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->dragging:Z

    .line 3340
    :cond_115
    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->dragging:Z

    if-eqz v1, :cond_134

    .line 3341
    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->initX:I

    add-int/2addr v1, v0

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 3342
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->initY:I

    add-int/2addr v0, p2

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 3344
    :try_start_123
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object p2

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/View;

    move-result-object v0

    invoke-interface {p2, v0, p1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_132
    .catch Ljava/lang/Exception; {:try_start_123 .. :try_end_132} :catch_133

    .line 3346
    goto :goto_134

    .line 3345
    :catch_133
    move-exception p1

    .line 3348
    :cond_134
    :goto_134
    return v4

    .line 3352
    :pswitch_135
    iget-boolean p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->pinchActive:Z

    if-eqz p2, :cond_13c

    .line 3353
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->pinchActive:Z

    .line 3354
    return v4

    .line 3356
    :cond_13c
    iget-boolean p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->dragging:Z

    .line 3357
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->dragging:Z

    .line 3359
    if-eqz p2, :cond_29b

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->editMode:Z
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v1

    if-nez v1, :cond_29b

    .line 3360
    iget v1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 3361
    iget v2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 3362
    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->snapToNearestEdge(Landroid/view/WindowManager$LayoutParams;)V
    invoke-static {v5, p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7900(Lcom/xiaopeng/qa/camera/CameraOverlayService;Landroid/view/WindowManager$LayoutParams;)V

    .line 3363
    iget v5, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    if-ne v5, v1, :cond_15b

    iget v1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    if-eq v1, v2, :cond_16c

    .line 3365
    :cond_15b
    :try_start_15b
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object v1

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;
    invoke-static {v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/View;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_16a
    .catch Ljava/lang/Exception; {:try_start_15b .. :try_end_16a} :catch_16b

    .line 3367
    goto :goto_16c

    .line 3366
    :catch_16b
    move-exception v1

    .line 3369
    :cond_16c
    :goto_16c
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, ")"

    const-string v5, ","

    const-string v6, "overlay_pos_recorded"

    const-string v7, "overlay_pos_y"

    const-string v8, "overlay_pos_x"

    const-string v9, "cameraassist"

    if-nez v1, :cond_25b

    .line 3374
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;

    move-result-object v1

    const-string v10, "LEFT"

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_195

    const-string v1, "left_"

    goto :goto_197

    :cond_195
    const-string v1, "right_"

    .line 3375
    :goto_197
    iget-object v10, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-virtual {v10, v9, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    .line 3376
    const-string v10, "pa_overlay_pos_x"

    iget v11, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-interface {v9, v10, v11}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3377
    const-string v10, "pa_overlay_pos_y"

    iget v11, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-interface {v9, v10, v11}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3378
    const-string v10, "pa_overlay_pos_recorded"

    invoke-interface {v9, v10, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 3379
    const-string v10, "pa_last_pos_x"

    iget v11, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-interface {v9, v10, v11}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3380
    const-string v10, "pa_last_pos_y"

    iget v11, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-interface {v9, v10, v11}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3381
    const-string v10, "pa_overlay_w"

    iget v11, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-interface {v9, v10, v11}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3382
    const-string v10, "pa_overlay_h"

    iget v11, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    invoke-interface {v9, v10, v11}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3383
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iget v10, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-interface {v9, v8, v10}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3384
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget v8, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-interface {v9, v7, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3385
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v9, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 3386
    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3387
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iget v4, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    iget v6, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    iget v7, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v8, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    filled-new-array {v4, v6, v7, v8}, [I

    move-result-object v4

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastPGeom:[I
    invoke-static {v1, v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$8002(Lcom/xiaopeng/qa/camera/CameraOverlayService;[I)[I

    .line 3388
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u6d6e\u7a97\u4f4d\u7f6e\u62d6\u52a8\u81ea\u52a8\u4fdd\u5b58 dir="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;
    invoke-static {v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " pos=("

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v4, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 3389
    goto :goto_29b

    .line 3391
    :cond_25b
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-virtual {v1, v9, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 3392
    iget v9, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-interface {v1, v8, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3393
    iget v8, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-interface {v1, v7, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 3394
    invoke-interface {v1, v6, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 3395
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3396
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u624b\u52a8\u6d6e\u7a97\u4f4d\u7f6e\u62d6\u52a8\u81ea\u52a8\u4fdd\u5b58 pos=("

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v4, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 3400
    :cond_29b
    :goto_29b
    if-nez p2, :cond_2b3

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2b3

    iget-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->doubleTapConsumed:Z

    if-nez p1, :cond_2b3

    .line 3401
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->lastTapTime:J

    .line 3403
    :cond_2b3
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->doubleTapConsumed:Z

    .line 3404
    return p2

    .line 3263
    :pswitch_2b6
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->downX:I

    .line 3264
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    iput p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->downY:I

    .line 3265
    iget p2, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->initX:I

    .line 3266
    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->initY:I

    .line 3267
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->panX:F
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)F

    move-result p1

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->initPanX:F

    .line 3268
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->panY:F
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)F

    move-result p1

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->initPanY:F

    .line 3269
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->dragging:Z

    .line 3270
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->pinchActive:Z

    .line 3272
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_309

    .line 3273
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 3274
    iget-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->lastTapTime:J

    sub-long/2addr p1, v1

    const-wide/16 v1, 0x190

    cmp-long p1, p1, v1

    const-wide/16 v1, 0x0

    if-gez p1, :cond_305

    .line 3275
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->lastTapTime:J

    .line 3276
    iput-boolean v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->doubleTapConsumed:Z

    .line 3277
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->toggleEditMode()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7200(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    goto :goto_309

    .line 3279
    :cond_305
    iput-wide v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->lastTapTime:J

    .line 3280
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$19;->doubleTapConsumed:Z

    .line 3283
    :cond_309
    :goto_309
    return v4

    :pswitch_data_30a
    .packed-switch 0x0
        :pswitch_2b6
        :pswitch_135
        :pswitch_45
        :pswitch_135
        :pswitch_21
        :pswitch_22
    .end packed-switch
.end method
