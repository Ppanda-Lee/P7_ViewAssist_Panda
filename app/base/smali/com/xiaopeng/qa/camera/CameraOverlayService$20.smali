.class Lcom/xiaopeng/qa/camera/CameraOverlayService$20;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->setupWindowEdgeHandle(Landroid/view/View;Ljava/lang/String;)V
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

.field final synthetic this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

.field final synthetic val$side:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3810
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iput-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->val$side:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3811
    const/4 p1, 0x0

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startRaw:I

    .line 3812
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startW:I

    .line 3813
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startH:I

    .line 3814
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startX:I

    .line 3815
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startY:I

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 11

    .line 3819
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_145

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->editMode:Z
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result p1

    if-nez p1, :cond_13

    goto/16 :goto_145

    .line 3820
    :cond_13
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const-string v1, "right"

    const-string v2, "left"

    const/4 v3, 0x1

    packed-switch p1, :pswitch_data_146

    .line 3884
    return v0

    .line 3832
    :pswitch_20
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->val$side:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_33

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->val$side:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_31

    goto :goto_33

    :cond_31
    move p1, v0

    goto :goto_34

    :cond_33
    :goto_33
    move p1, v3

    .line 3833
    :goto_34
    if-eqz p1, :cond_3b

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    goto :goto_3f

    :cond_3b
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    :goto_3f
    float-to-int p1, p1

    .line 3834
    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startRaw:I

    sub-int/2addr p1, p2

    .line 3835
    new-instance p2, Landroid/util/DisplayMetrics;

    invoke-direct {p2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 3836
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object v4

    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v4

    invoke-virtual {v4, p2}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 3837
    iget v4, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    const v5, 0x3e19999a    # 0.15f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 3838
    iget v6, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v6, v6

    mul-float/2addr v6, v5

    float-to-int v5, v6

    .line 3839
    iget-object v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 3840
    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;
    invoke-static {v6}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/view/WindowManager$LayoutParams;

    .line 3841
    iget-object v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->val$side:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9b

    .line 3842
    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startW:I

    sub-int/2addr v1, p1

    .line 3843
    if-ge v1, v4, :cond_7c

    goto :goto_7d

    :cond_7c
    move v4, v1

    .line 3844
    :goto_7d
    iget p1, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    if-le v4, p1, :cond_83

    iget v4, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 3846
    :cond_83
    iput v4, v6, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 3847
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startX:I

    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startW:I

    sub-int/2addr p2, v4

    add-int/2addr p1, p2

    iput p1, v6, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 3848
    iget p1, v6, Landroid/view/WindowManager$LayoutParams;->x:I

    if-gez p1, :cond_9a

    .line 3849
    iput v0, v6, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 3850
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startX:I

    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startW:I

    add-int/2addr p1, p2

    iput p1, v6, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 3852
    :cond_9a
    goto :goto_f1

    :cond_9b
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->val$side:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b3

    .line 3853
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startW:I

    add-int/2addr v0, p1

    .line 3854
    if-ge v0, v4, :cond_a9

    goto :goto_aa

    :cond_a9
    move v4, v0

    .line 3855
    :goto_aa
    iget p1, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    if-le v4, p1, :cond_b0

    iget v4, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 3856
    :cond_b0
    iput v4, v6, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 3857
    goto :goto_f1

    :cond_b3
    const-string v1, "top"

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->val$side:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e2

    .line 3858
    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startH:I

    sub-int/2addr v1, p1

    .line 3859
    if-ge v1, v5, :cond_c3

    goto :goto_c4

    :cond_c3
    move v5, v1

    .line 3860
    :goto_c4
    iget p1, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v5, p1, :cond_ca

    iget v5, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 3862
    :cond_ca
    iput v5, v6, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 3863
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startY:I

    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startH:I

    sub-int/2addr p2, v5

    add-int/2addr p1, p2

    iput p1, v6, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 3864
    iget p1, v6, Landroid/view/WindowManager$LayoutParams;->y:I

    if-gez p1, :cond_e1

    .line 3865
    iput v0, v6, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 3866
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startY:I

    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startH:I

    add-int/2addr p1, p2

    iput p1, v6, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 3868
    :cond_e1
    goto :goto_f1

    .line 3869
    :cond_e2
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startH:I

    add-int/2addr v0, p1

    .line 3870
    if-ge v0, v5, :cond_e8

    goto :goto_e9

    :cond_e8
    move v5, v0

    .line 3871
    :goto_e9
    iget p1, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v5, p1, :cond_ef

    iget v5, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 3872
    :cond_ef
    iput v5, v6, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 3875
    :goto_f1
    :try_start_f1
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;
    invoke-static {p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/View;

    move-result-object p2

    invoke-interface {p1, p2, v6}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_100
    .catch Ljava/lang/Exception; {:try_start_f1 .. :try_end_100} :catch_101

    .line 3877
    goto :goto_102

    .line 3876
    :catch_101
    move-exception p1

    .line 3878
    :goto_102
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyRenderTransform()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 3879
    return v3

    .line 3882
    :pswitch_108
    return v3

    .line 3822
    :pswitch_109
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 3823
    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager$LayoutParams;

    .line 3824
    iget v4, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    iput v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startW:I

    .line 3825
    iget v4, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    iput v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startH:I

    .line 3826
    iget v4, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startX:I

    .line 3827
    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startY:I

    .line 3828
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->val$side:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_135

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->val$side:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_136

    :cond_135
    move v0, v3

    .line 3829
    :cond_136
    if-eqz v0, :cond_13d

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    goto :goto_141

    :cond_13d
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    :goto_141
    float-to-int p1, p1

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$20;->startRaw:I

    .line 3830
    return v3

    .line 3819
    :cond_145
    :goto_145
    return v0

    :pswitch_data_146
    .packed-switch 0x0
        :pswitch_109
        :pswitch_108
        :pswitch_20
        :pswitch_108
    .end packed-switch
.end method
