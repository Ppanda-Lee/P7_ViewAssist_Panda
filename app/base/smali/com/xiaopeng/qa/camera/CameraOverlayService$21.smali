.class Lcom/xiaopeng/qa/camera/CameraOverlayService$21;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->setupWindowCornerHandle(Landroid/view/View;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private startH:I

.field private startRawX:I

.field private startRawY:I

.field private startW:I

.field private startX:I

.field private startY:I

.field final synthetic this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

.field final synthetic val$corner:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3900
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iput-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->val$corner:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3901
    const/4 p1, 0x0

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startRawX:I

    .line 3902
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startRawY:I

    .line 3903
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startW:I

    .line 3904
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startH:I

    .line 3905
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startX:I

    .line 3906
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startY:I

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 12

    .line 3910
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1b4

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->editMode:Z
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result p1

    if-nez p1, :cond_13

    goto/16 :goto_1b4

    .line 3911
    :cond_13
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_1b6

    .line 4000
    return v0

    .line 3923
    :pswitch_1c
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    float-to-int p1, p1

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startRawX:I

    sub-int/2addr p1, v2

    .line 3924
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startRawY:I

    sub-int/2addr p2, v2

    .line 3925
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 3926
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 3927
    iget v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startW:I

    int-to-float v3, v3

    iget v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startH:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    .line 3928
    nop

    .line 3929
    nop

    .line 3930
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v4

    iget v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startH:I

    mul-int/2addr v4, v5

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v5

    iget v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startW:I

    mul-int/2addr v5, v6

    if-lt v4, v5, :cond_59

    move v4, v1

    goto :goto_5a

    :cond_59
    move v4, v0

    .line 3931
    :goto_5a
    if-eqz v4, :cond_6e

    .line 3933
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->val$corner:Ljava/lang/String;

    const-string v4, "r"

    invoke-virtual {p2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_6a

    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startW:I

    add-int/2addr p2, p1

    goto :goto_6d

    .line 3934
    :cond_6a
    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startW:I

    sub-int/2addr p2, p1

    .line 3935
    :goto_6d
    goto :goto_82

    .line 3938
    :cond_6e
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->val$corner:Ljava/lang/String;

    const-string v4, "b"

    invoke-virtual {p1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_7c

    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startH:I

    add-int/2addr p1, p2

    goto :goto_7f

    .line 3939
    :cond_7c
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startH:I

    sub-int/2addr p1, p2

    .line 3940
    :goto_7f
    int-to-float p1, p1

    mul-float/2addr p1, v3

    float-to-int p2, p1

    .line 3942
    :goto_82
    if-ge p2, v1, :cond_85

    move p2, v1

    .line 3943
    :cond_85
    nop

    .line 3945
    iget p1, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p1, p1

    const v4, 0x3e19999a    # 0.15f

    mul-float/2addr p1, v4

    iget v5, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v5, v5

    mul-float/2addr v5, v4

    mul-float/2addr v5, v3

    invoke-static {p1, v5}, Ljava/lang/Math;->max(FF)F

    move-result p1

    float-to-int p1, p1

    .line 3947
    iget v4, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v2, v2

    mul-float/2addr v2, v3

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    float-to-int v2, v2

    .line 3948
    if-ge p2, p1, :cond_a6

    move p2, p1

    .line 3949
    :cond_a6
    if-le p2, v2, :cond_a9

    goto :goto_aa

    :cond_a9
    move v2, p2

    .line 3950
    :goto_aa
    int-to-float p1, v2

    div-float/2addr p1, v3

    float-to-int p1, p1

    .line 3951
    if-ge p1, v1, :cond_b0

    move p1, v1

    .line 3952
    :cond_b0
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 3953
    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;
    invoke-static {p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/view/WindowManager$LayoutParams;

    .line 3954
    iput v2, p2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 3955
    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 3957
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->val$corner:Ljava/lang/String;

    const-string v5, "tl"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v6, "bl"

    const-string v7, "tr"

    if-eqz v4, :cond_df

    .line 3958
    iget v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startX:I

    iget v8, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startW:I

    add-int/2addr v4, v8

    sub-int/2addr v4, v2

    iput v4, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 3959
    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startY:I

    iget v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startH:I

    add-int/2addr v2, v4

    sub-int/2addr v2, p1

    iput v2, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_111

    .line 3960
    :cond_df
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->val$corner:Ljava/lang/String;

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f4

    .line 3961
    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startX:I

    iput v2, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 3962
    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startY:I

    iget v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startH:I

    add-int/2addr v2, v4

    sub-int/2addr v2, p1

    iput v2, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_111

    .line 3963
    :cond_f4
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->val$corner:Ljava/lang/String;

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_109

    .line 3964
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startX:I

    iget v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startW:I

    add-int/2addr p1, v4

    sub-int/2addr p1, v2

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 3965
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startY:I

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_111

    .line 3967
    :cond_109
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startX:I

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 3968
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startY:I

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 3971
    :goto_111
    iget p1, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    if-gez p1, :cond_141

    .line 3972
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startX:I

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startW:I

    add-int/2addr p1, v2

    .line 3973
    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 3974
    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 3975
    int-to-float p1, p1

    div-float/2addr p1, v3

    float-to-int p1, p1

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 3977
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->val$corner:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_137

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->val$corner:Ljava/lang/String;

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_134

    goto :goto_137

    .line 3978
    :cond_134
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startY:I

    goto :goto_13f

    :cond_137
    :goto_137
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startY:I

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startH:I

    add-int/2addr p1, v2

    iget v2, p2, Landroid/view/WindowManager$LayoutParams;->height:I

    sub-int/2addr p1, v2

    :goto_13f
    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 3981
    :cond_141
    iget p1, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    if-gez p1, :cond_171

    .line 3982
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startY:I

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startH:I

    add-int/2addr p1, v2

    .line 3983
    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 3984
    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 3985
    int-to-float p1, p1

    mul-float/2addr p1, v3

    float-to-int p1, p1

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 3987
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->val$corner:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_167

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->val$corner:Ljava/lang/String;

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_164

    goto :goto_167

    .line 3988
    :cond_164
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startX:I

    goto :goto_16f

    :cond_167
    :goto_167
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startX:I

    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startW:I

    add-int/2addr p1, v0

    iget v0, p2, Landroid/view/WindowManager$LayoutParams;->width:I

    sub-int/2addr p1, v0

    :goto_16f
    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 3991
    :cond_171
    :try_start_171
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/View;

    move-result-object v0

    invoke-interface {p1, v0, p2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_180
    .catch Ljava/lang/Exception; {:try_start_171 .. :try_end_180} :catch_181

    .line 3993
    goto :goto_182

    .line 3992
    :catch_181
    move-exception p1

    .line 3994
    :goto_182
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->applyRenderTransform()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 3995
    return v1

    .line 3998
    :pswitch_188
    return v1

    .line 3913
    :pswitch_189
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 3914
    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->overlayView:Landroid/view/View;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager$LayoutParams;

    .line 3915
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startRawX:I

    .line 3916
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    iput p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startRawY:I

    .line 3917
    iget p2, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    iput p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startW:I

    .line 3918
    iget p2, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    iput p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startH:I

    .line 3919
    iget p2, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startX:I

    .line 3920
    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$21;->startY:I

    .line 3921
    return v1

    .line 3910
    :cond_1b4
    :goto_1b4
    return v0

    nop

    :pswitch_data_1b6
    .packed-switch 0x0
        :pswitch_189
        :pswitch_188
        :pswitch_1c
        :pswitch_188
    .end packed-switch
.end method
