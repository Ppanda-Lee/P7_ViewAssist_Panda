.class Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->setupWindowCornerHandle2(Landroid/view/View;Ljava/lang/String;)V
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

.field final synthetic this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

.field final synthetic val$corner:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 6625
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iput-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->val$corner:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6626
    const/4 p1, 0x0

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startRawX:I

    .line 6627
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startRawY:I

    .line 6628
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startW:I

    .line 6629
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startH:I

    .line 6630
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startX:I

    .line 6631
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startY:I

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 12

    .line 6635
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-boolean p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editMode:Z

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    .line 6636
    :cond_8
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_200

    .line 6713
    return v0

    .line 6646
    :pswitch_11
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    float-to-int p1, p1

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startRawX:I

    sub-int/2addr p1, v2

    .line 6647
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startRawY:I

    sub-int/2addr p2, v2

    .line 6648
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 6649
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v3, v3, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 6650
    iget v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startW:I

    int-to-float v3, v3

    iget v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startH:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    .line 6651
    nop

    .line 6652
    nop

    .line 6653
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v4

    iget v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startH:I

    mul-int/2addr v4, v5

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v5

    iget v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startW:I

    mul-int/2addr v5, v6

    if-lt v4, v5, :cond_50

    move v4, v1

    goto :goto_51

    :cond_50
    move v4, v0

    .line 6654
    :goto_51
    if-eqz v4, :cond_65

    .line 6655
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->val$corner:Ljava/lang/String;

    const-string v4, "r"

    invoke-virtual {p2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_61

    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startW:I

    add-int/2addr p2, p1

    goto :goto_64

    .line 6656
    :cond_61
    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startW:I

    sub-int/2addr p2, p1

    .line 6657
    :goto_64
    goto :goto_79

    .line 6659
    :cond_65
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->val$corner:Ljava/lang/String;

    const-string v4, "b"

    invoke-virtual {p1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_73

    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startH:I

    add-int/2addr p1, p2

    goto :goto_76

    .line 6660
    :cond_73
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startH:I

    sub-int/2addr p1, p2

    .line 6661
    :goto_76
    int-to-float p1, p1

    mul-float/2addr p1, v3

    float-to-int p2, p1

    .line 6663
    :goto_79
    if-ge p2, v1, :cond_7c

    move p2, v1

    .line 6664
    :cond_7c
    nop

    .line 6665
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

    .line 6667
    iget v4, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v2, v2

    mul-float/2addr v2, v3

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    float-to-int v2, v2

    .line 6668
    if-ge p2, p1, :cond_9d

    move p2, p1

    .line 6669
    :cond_9d
    if-le p2, v2, :cond_a0

    goto :goto_a1

    :cond_a0
    move v2, p2

    .line 6670
    :goto_a1
    int-to-float p1, v2

    div-float/2addr p1, v3

    float-to-int p1, p1

    .line 6671
    if-ge p1, v1, :cond_a7

    move p1, v1

    .line 6672
    :cond_a7
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p2, p2, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iput v2, p2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 6673
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p2, p2, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 6674
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->val$corner:Ljava/lang/String;

    const-string v4, "tl"

    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const-string v5, "bl"

    const-string v6, "tr"

    if-eqz p2, :cond_da

    .line 6675
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p2, p2, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startX:I

    iget v8, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startW:I

    add-int/2addr v7, v8

    sub-int/2addr v7, v2

    iput v7, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 6676
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p2, p2, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startY:I

    iget v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startH:I

    add-int/2addr v2, v7

    sub-int/2addr v2, p1

    iput v2, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_124

    .line 6677
    :cond_da
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->val$corner:Ljava/lang/String;

    invoke-virtual {v6, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_f7

    .line 6678
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p2, p2, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startX:I

    iput v2, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 6679
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p2, p2, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startY:I

    iget v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startH:I

    add-int/2addr v2, v7

    sub-int/2addr v2, p1

    iput v2, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_124

    .line 6680
    :cond_f7
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->val$corner:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_114

    .line 6681
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startX:I

    iget v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startW:I

    add-int/2addr p2, v7

    sub-int/2addr p2, v2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 6682
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startY:I

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_124

    .line 6684
    :cond_114
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startX:I

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 6685
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startY:I

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 6687
    :goto_124
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    if-gez p1, :cond_16c

    .line 6688
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startX:I

    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startW:I

    add-int/2addr p1, p2

    .line 6689
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p2, p2, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 6690
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p2, p2, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 6691
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p2, p2, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    int-to-float p1, p1

    div-float/2addr p1, v3

    float-to-int p1, p1

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 6692
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->val$corner:Ljava/lang/String;

    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_15e

    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->val$corner:Ljava/lang/String;

    invoke-virtual {v6, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_15b

    goto :goto_15e

    .line 6693
    :cond_15b
    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startY:I

    goto :goto_16a

    :cond_15e
    :goto_15e
    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startY:I

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startH:I

    add-int/2addr p2, v2

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v2, v2, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    sub-int/2addr p2, v2

    :goto_16a
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 6695
    :cond_16c
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    if-gez p1, :cond_1b4

    .line 6696
    iget p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startY:I

    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startH:I

    add-int/2addr p1, p2

    .line 6697
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p2, p2, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 6698
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p2, p2, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 6699
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p2, p2, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    int-to-float p1, p1

    mul-float/2addr p1, v3

    float-to-int p1, p1

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 6700
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->val$corner:Ljava/lang/String;

    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1a6

    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->val$corner:Ljava/lang/String;

    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1a3

    goto :goto_1a6

    .line 6701
    :cond_1a3
    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startX:I

    goto :goto_1b2

    :cond_1a6
    :goto_1a6
    iget p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startX:I

    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startW:I

    add-int/2addr p2, v0

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    sub-int/2addr p2, v0

    :goto_1b2
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 6704
    :cond_1b4
    :try_start_1b4
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p2, p2, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->rootView:Landroid/view/View;

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1c7
    .catch Ljava/lang/Exception; {:try_start_1b4 .. :try_end_1c7} :catch_1c8

    .line 6706
    goto :goto_1c9

    .line 6705
    :catch_1c8
    move-exception p1

    .line 6707
    :goto_1c9
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    invoke-virtual {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->applyRenderTransform()V

    .line 6708
    return v1

    .line 6711
    :pswitch_1cf
    return v1

    .line 6638
    :pswitch_1d0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startRawX:I

    .line 6639
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startRawY:I

    .line 6640
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startW:I

    .line 6641
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startH:I

    .line 6642
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startX:I

    .line 6643
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->this$1:Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;->startY:I

    .line 6644
    return v1

    nop

    :pswitch_data_200
    .packed-switch 0x0
        :pswitch_1d0
        :pswitch_1cf
        :pswitch_11
        :pswitch_1cf
    .end packed-switch
.end method
