.class Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->setupWindowEdgeHandle2(Landroid/view/View;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private startH:I

.field private startRaw:I

.field private startW:I

.field private startX:I

.field private startY:I

.field final synthetic this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

.field final synthetic val$sside:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 6549
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iput-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->val$sside:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6550
    const/4 p1, 0x0

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startRaw:I

    .line 6551
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startW:I

    .line 6552
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startH:I

    .line 6553
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startX:I

    .line 6554
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startY:I

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 10

    .line 6558
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-boolean p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editMode:Z

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    .line 6559
    :cond_8
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const-string v1, "right"

    const-string v2, "left"

    const/4 v3, 0x1

    packed-switch p1, :pswitch_data_16a

    .line 6617
    return v0

    .line 6569
    :pswitch_15
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->val$sside:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_28

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->val$sside:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_26

    goto :goto_28

    :cond_26
    move p1, v0

    goto :goto_29

    :cond_28
    :goto_28
    move p1, v3

    .line 6570
    :goto_29
    if-eqz p1, :cond_30

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    goto :goto_34

    :cond_30
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    :goto_34
    float-to-int p1, p1

    .line 6571
    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startRaw:I

    sub-int/2addr p1, p2

    .line 6572
    new-instance p2, Landroid/util/DisplayMetrics;

    invoke-direct {p2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 6573
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v4, v4, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object v4

    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v4

    invoke-virtual {v4, p2}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 6574
    iget v4, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    const v5, 0x3e19999a    # 0.15f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 6575
    iget v6, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v6, v6

    mul-float/2addr v6, v5

    float-to-int v5, v6

    .line 6576
    iget-object v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->val$sside:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9b

    .line 6577
    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startW:I

    sub-int/2addr v1, p1

    .line 6578
    if-ge v1, v4, :cond_67

    goto :goto_68

    :cond_67
    move v4, v1

    .line 6579
    :goto_68
    iget p1, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    if-le v4, p1, :cond_6e

    iget v4, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 6580
    :cond_6e
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iput v4, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 6581
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startX:I

    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startW:I

    sub-int/2addr v1, v4

    add-int/2addr p2, v1

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 6582
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    if-gez p1, :cond_99

    .line 6583
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 6584
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startX:I

    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startW:I

    add-int/2addr p2, v0

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 6586
    :cond_99
    goto/16 :goto_10d

    :cond_9b
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->val$sside:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b7

    .line 6587
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startW:I

    add-int/2addr v0, p1

    .line 6588
    if-ge v0, v4, :cond_a9

    goto :goto_aa

    :cond_a9
    move v4, v0

    .line 6589
    :goto_aa
    iget p1, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    if-le v4, p1, :cond_b0

    iget v4, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 6590
    :cond_b0
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iput v4, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 6591
    goto :goto_10d

    :cond_b7
    const-string v1, "top"

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->val$sside:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_fa

    .line 6592
    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startH:I

    sub-int/2addr v1, p1

    .line 6593
    if-ge v1, v5, :cond_c7

    goto :goto_c8

    :cond_c7
    move v5, v1

    .line 6594
    :goto_c8
    iget p1, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v5, p1, :cond_ce

    iget v5, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 6595
    :cond_ce
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iput v5, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 6596
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startY:I

    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startH:I

    sub-int/2addr v1, v5

    add-int/2addr p2, v1

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 6597
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    if-gez p1, :cond_f9

    .line 6598
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 6599
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startY:I

    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startH:I

    add-int/2addr p2, v0

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 6601
    :cond_f9
    goto :goto_10d

    .line 6602
    :cond_fa
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startH:I

    add-int/2addr v0, p1

    .line 6603
    if-ge v0, v5, :cond_100

    goto :goto_101

    :cond_100
    move v5, v0

    .line 6604
    :goto_101
    iget p1, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v5, p1, :cond_107

    iget v5, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 6605
    :cond_107
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iput v5, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 6608
    :goto_10d
    :try_start_10d
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p2, p2, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->rootView:Landroid/view/View;

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_120
    .catch Ljava/lang/Exception; {:try_start_10d .. :try_end_120} :catch_121

    .line 6610
    goto :goto_122

    .line 6609
    :catch_121
    move-exception p1

    .line 6611
    :goto_122
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-virtual {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->applyRenderTransform()V

    .line 6612
    return v3

    .line 6615
    :pswitch_128
    return v3

    .line 6561
    :pswitch_129
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startW:I

    .line 6562
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startH:I

    .line 6563
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startX:I

    .line 6564
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startY:I

    .line 6565
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->val$sside:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_159

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->val$sside:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15a

    :cond_159
    move v0, v3

    .line 6566
    :cond_15a
    if-eqz v0, :cond_161

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    goto :goto_165

    :cond_161
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    :goto_165
    float-to-int p1, p1

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;->startRaw:I

    .line 6567
    return v3

    nop

    :pswitch_data_16a
    .packed-switch 0x0
        :pswitch_129
        :pswitch_128
        :pswitch_15
        :pswitch_128
    .end packed-switch
.end method
