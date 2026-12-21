.class Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BsdEditWindow"
.end annotation


# instance fields
.field final borderView:Landroid/view/View;

.field private final bsdEditSurfaceListener:Landroid/view/TextureView$SurfaceTextureListener;

.field final bsdPrefix:Ljava/lang/String;

.field camScale:F

.field final closeView:Landroid/view/View;

.field final cropHandleB:Landroid/view/View;

.field final cropHandleBL:Landroid/view/View;

.field final cropHandleBR:Landroid/view/View;

.field final cropHandleL:Landroid/view/View;

.field final cropHandleR:Landroid/view/View;

.field final cropHandleT:Landroid/view/View;

.field final cropHandleTL:Landroid/view/View;

.field final cropHandleTR:Landroid/view/View;

.field final editHintView:Landroid/widget/TextView;

.field editMode:Z

.field editSurface:Landroid/view/Surface;

.field editSurfaceTex:Landroid/graphics/SurfaceTexture;

.field final geoPrefix:Ljava/lang/String;

.field final lp:Landroid/view/WindowManager$LayoutParams;

.field panX:F

.field panY:F

.field final rootView:Landroid/view/View;

.field final side:Ljava/lang/String;

.field final textureView:Landroid/view/TextureView;

.field final synthetic this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

.field final titleText:Ljava/lang/String;

.field final turnPrefix:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)V
    .registers 11

    .line 6000
    const-string v0, "LEFT"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const-string v1, "bsd_left_"

    goto :goto_d

    :cond_b
    const-string v1, "bsd_right_"

    :goto_d
    move-object v5, v1

    .line 6001
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    const-string v1, "left_"

    goto :goto_19

    :cond_17
    const-string v1, "right_"

    :goto_19
    move-object v6, v1

    .line 6002
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    const-string v0, "BSD \u5de6\u9884\u8b66\u7f16\u8f91"

    goto :goto_25

    :cond_23
    const-string v0, "BSD \u53f3\u9884\u8b66\u7f16\u8f91"

    :goto_25
    move-object v7, v0

    .line 6000
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v2 .. v7}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 6003
    return-void
.end method

.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 28

    .line 6012
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    iput-object v1, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 5990
    const/4 v5, 0x0

    iput-boolean v5, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editMode:Z

    .line 5991
    const/high16 v6, 0x3f800000    # 1.0f

    iput v6, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->camScale:F

    .line 5992
    const/4 v7, 0x0

    iput v7, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panX:F

    .line 5993
    iput v7, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panY:F

    .line 5994
    const/4 v8, 0x0

    iput-object v8, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editSurface:Landroid/view/Surface;

    .line 5996
    iput-object v8, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editSurfaceTex:Landroid/graphics/SurfaceTexture;

    .line 6195
    new-instance v9, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$3;

    invoke-direct {v9, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$3;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;)V

    iput-object v9, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->bsdEditSurfaceListener:Landroid/view/TextureView$SurfaceTextureListener;

    .line 6013
    move-object/from16 v10, p2

    iput-object v10, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->side:Ljava/lang/String;

    .line 6014
    iput-object v2, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->bsdPrefix:Ljava/lang/String;

    .line 6015
    iput-object v3, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->turnPrefix:Ljava/lang/String;

    .line 6016
    iput-object v3, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->geoPrefix:Ljava/lang/String;

    .line 6017
    iput-object v4, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->titleText:Ljava/lang/String;

    .line 6018
    const-string v10, "layout_inflater"

    invoke-virtual {v1, v10}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/view/LayoutInflater;

    .line 6019
    const v11, 0x7f040003

    invoke-virtual {v10, v11, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v8

    iput-object v8, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->rootView:Landroid/view/View;

    .line 6020
    const v10, 0x7f03003a

    invoke-virtual {v8, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/view/TextureView;

    iput-object v10, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->textureView:Landroid/view/TextureView;

    .line 6021
    if-eqz v10, :cond_60

    .line 6022
    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Landroid/view/TextureView;->setClipToOutline(Z)V

    .line 6023
    new-instance v11, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$1;

    invoke-direct {v11, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$1;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    invoke-virtual {v10, v11}, Landroid/view/TextureView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 6029
    invoke-virtual {v10, v9}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 6031
    :cond_60
    const v9, 0x7f030039

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    .line 6032
    if-eqz v9, :cond_6e

    .line 6033
    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6035
    :cond_6e
    const v9, 0x7f030037

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    iput-object v9, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->closeView:Landroid/view/View;

    .line 6036
    if-eqz v9, :cond_81

    .line 6037
    new-instance v10, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$2;

    invoke-direct {v10, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$2;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    invoke-virtual {v9, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6044
    :cond_81
    const v9, 0x7f030036

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    iput-object v9, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->borderView:Landroid/view/View;

    .line 6045
    const v10, 0x7f030031

    invoke-virtual {v8, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    iput-object v10, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->cropHandleL:Landroid/view/View;

    .line 6046
    const v11, 0x7f030032

    invoke-virtual {v8, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    iput-object v11, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->cropHandleR:Landroid/view/View;

    .line 6047
    const v12, 0x7f030034

    invoke-virtual {v8, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v12

    iput-object v12, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->cropHandleT:Landroid/view/View;

    .line 6048
    const v13, 0x7f03002f

    invoke-virtual {v8, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    iput-object v13, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->cropHandleB:Landroid/view/View;

    .line 6049
    const v14, 0x7f030033

    invoke-virtual {v8, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v14

    iput-object v14, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->cropHandleTL:Landroid/view/View;

    .line 6050
    const v15, 0x7f030035

    invoke-virtual {v8, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v15

    iput-object v15, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->cropHandleTR:Landroid/view/View;

    .line 6051
    const v7, 0x7f03002e

    invoke-virtual {v8, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    iput-object v7, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->cropHandleBL:Landroid/view/View;

    .line 6052
    const v6, 0x7f030030

    invoke-virtual {v8, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    iput-object v6, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->cropHandleBR:Landroid/view/View;

    .line 6053
    const v5, 0x7f030038

    invoke-virtual {v8, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iput-object v5, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editHintView:Landroid/widget/TextView;

    .line 6054
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 6055
    const/4 v3, 0x2

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->dp(I)I
    invoke-static {v1, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5600(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)I

    move-result v2

    const/16 v3, -0x2676

    invoke-virtual {v8, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 6056
    const/4 v2, 0x0

    invoke-virtual {v8, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 6057
    if-eqz v9, :cond_f5

    invoke-virtual {v9, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 6058
    :cond_f5
    if-eqz v5, :cond_fa

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6059
    :cond_fa
    const-string v2, "left"

    invoke-virtual {v0, v10, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->setupWindowEdgeHandle2(Landroid/view/View;Ljava/lang/String;)V

    .line 6060
    const-string v2, "right"

    invoke-virtual {v0, v11, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->setupWindowEdgeHandle2(Landroid/view/View;Ljava/lang/String;)V

    .line 6061
    const-string v2, "top"

    invoke-virtual {v0, v12, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->setupWindowEdgeHandle2(Landroid/view/View;Ljava/lang/String;)V

    .line 6062
    const-string v2, "bottom"

    invoke-virtual {v0, v13, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->setupWindowEdgeHandle2(Landroid/view/View;Ljava/lang/String;)V

    .line 6063
    const-string v2, "tl"

    invoke-virtual {v0, v14, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->setupWindowCornerHandle2(Landroid/view/View;Ljava/lang/String;)V

    .line 6064
    const-string v2, "tr"

    invoke-virtual {v0, v15, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->setupWindowCornerHandle2(Landroid/view/View;Ljava/lang/String;)V

    .line 6065
    const-string v2, "bl"

    invoke-virtual {v0, v7, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->setupWindowCornerHandle2(Landroid/view/View;Ljava/lang/String;)V

    .line 6066
    const-string v2, "br"

    invoke-virtual {v0, v6, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->setupWindowCornerHandle2(Landroid/view/View;Ljava/lang/String;)V

    .line 6068
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 6069
    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static/range {p1 .. p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 6070
    const-string v3, "cameraassist"

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 6072
    iget v4, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    const v5, 0x3ecccccd    # 0.4f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 6073
    int-to-float v5, v4

    const/high16 v6, 0x41100000    # 9.0f

    mul-float/2addr v5, v6

    const/high16 v6, 0x41800000    # 16.0f

    div-float/2addr v5, v6

    float-to-int v5, v5

    .line 6074
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v7, p3

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "overlay_w"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v10, p4

    const/4 v11, 0x2

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 6075
    invoke-interface {v3, v8, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 6074
    invoke-interface {v3, v6, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 6076
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "overlay_h"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 6077
    invoke-interface {v3, v8, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 6076
    invoke-interface {v3, v6, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 6078
    iget v6, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v6, v6

    const v8, 0x3e19999a    # 0.15f

    mul-float/2addr v6, v8

    float-to-int v6, v6

    .line 6079
    iget v9, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v9, v9

    mul-float/2addr v9, v8

    float-to-int v8, v9

    .line 6080
    if-ge v4, v6, :cond_1b6

    move v4, v6

    .line 6081
    :cond_1b6
    iget v6, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    if-le v4, v6, :cond_1bc

    iget v4, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    :cond_1bc
    move/from16 v17, v4

    .line 6082
    if-ge v5, v8, :cond_1c1

    move v5, v8

    .line 6083
    :cond_1c1
    iget v4, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v5, v4, :cond_1ca

    iget v4, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    move/from16 v18, v4

    goto :goto_1cc

    :cond_1ca
    move/from16 v18, v5

    .line 6084
    :goto_1cc
    new-instance v4, Landroid/view/WindowManager$LayoutParams;

    const/16 v19, 0x7f6

    const/16 v20, 0x228

    const/16 v21, -0x3

    move-object/from16 v16, v4

    invoke-direct/range {v16 .. v21}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v4, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 6091
    const v5, 0x800033

    iput v5, v4, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 6096
    const-string v5, "pa_"

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1eb

    const-string v5, "P"

    goto :goto_1ed

    :cond_1eb
    const-string v5, "S"

    :goto_1ed
    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->readSlotGeo(Ljava/lang/String;Landroid/util/DisplayMetrics;)[I
    invoke-static {v1, v5, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$11500(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;Landroid/util/DisplayMetrics;)[I

    move-result-object v1

    .line 6097
    aget v2, v1, v11

    iput v2, v4, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 6098
    const/4 v2, 0x3

    aget v1, v1, v2

    iput v1, v4, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 6100
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "cam_scale"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 6101
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    .line 6100
    invoke-interface {v3, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iput v1, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->camScale:F

    .line 6102
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "pan_x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 6103
    const/4 v4, 0x0

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    .line 6102
    invoke-interface {v3, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iput v1, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panX:F

    .line 6104
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "pan_y"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 6105
    const/4 v4, 0x0

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    .line 6104
    invoke-interface {v3, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iput v1, v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panY:F

    .line 6106
    invoke-virtual/range {p0 .. p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->clampCamScale()V

    .line 6107
    return-void
.end method


# virtual methods
.method addSurfaceTarget(Ljava/util/ArrayList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/Surface;",
            ">;)V"
        }
    .end annotation

    .line 6160
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->textureView:Landroid/view/TextureView;

    if-eqz v0, :cond_4f

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_4f

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->textureView:Landroid/view/TextureView;

    .line 6161
    invoke-virtual {v0}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    if-nez v0, :cond_13

    goto :goto_4f

    .line 6164
    :cond_13
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->textureView:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    .line 6165
    const/16 v1, 0x500

    const/16 v2, 0x2d0

    invoke-virtual {v0, v1, v2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 6174
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editSurface:Landroid/view/Surface;

    if-eqz v1, :cond_2e

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editSurfaceTex:Landroid/graphics/SurfaceTexture;

    if-ne v2, v0, :cond_2e

    invoke-virtual {v1}, Landroid/view/Surface;->isValid()Z

    move-result v1

    if-nez v1, :cond_49

    .line 6175
    :cond_2e
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editSurface:Landroid/view/Surface;

    if-eqz v1, :cond_40

    .line 6176
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingSurfaceRelease:Ljava/util/ArrayList;
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/util/ArrayList;

    move-result-object v1

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editSurface:Landroid/view/Surface;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 6177
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editSurface:Landroid/view/Surface;

    .line 6179
    :cond_40
    new-instance v1, Landroid/view/Surface;

    invoke-direct {v1, v0}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editSurface:Landroid/view/Surface;

    .line 6180
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editSurfaceTex:Landroid/graphics/SurfaceTexture;

    .line 6182
    :cond_49
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editSurface:Landroid/view/Surface;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 6183
    return-void

    .line 6162
    :cond_4f
    :goto_4f
    return-void
.end method

.method addToWindow()V
    .registers 4

    .line 6116
    :try_start_0
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->rootView:Landroid/view/View;

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6117
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->rootView:Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->makeDraggable2(Landroid/view/View;)V

    .line 6118
    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->applyRenderTransform()V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_15} :catch_16

    .line 6121
    goto :goto_31

    .line 6119
    :catch_16
    move-exception v0

    .line 6120
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BSD \u7f16\u8f91\u7a97 addView failed side="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->side:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CameraAssist"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6122
    :goto_31
    return-void
.end method

.method applyRenderTransform()V
    .registers 11

    .line 6328
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->textureView:Landroid/view/TextureView;

    if-nez v0, :cond_5

    return-void

    .line 6329
    :cond_5
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 6330
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 6331
    const/4 v2, 0x1

    if-gtz v0, :cond_11

    move v0, v2

    .line 6332
    :cond_11
    if-gtz v1, :cond_14

    move v1, v2

    .line 6333
    :cond_14
    new-instance v3, Landroid/util/DisplayMetrics;

    invoke-direct {v3}, Landroid/util/DisplayMetrics;-><init>()V

    .line 6334
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object v4

    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 6335
    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v3, v3

    const v4, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v4

    .line 6336
    const/high16 v4, 0x41100000    # 9.0f

    mul-float/2addr v4, v3

    const/high16 v5, 0x41800000    # 16.0f

    div-float/2addr v4, v5

    .line 6337
    nop

    .line 6338
    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->clampCamScale()V

    .line 6339
    iget v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->camScale:F

    .line 6340
    mul-float/2addr v3, v5

    .line 6341
    mul-float/2addr v4, v5

    .line 6342
    const/high16 v5, 0x44a00000    # 1280.0f

    div-float v5, v3, v5

    .line 6345
    iget-object v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v7, "cameraassist"

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    .line 6346
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->bsdPrefix:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "cam_scale"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_68

    iget-boolean v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editMode:Z

    if-nez v6, :cond_68

    goto :goto_69

    :cond_68
    move v2, v8

    .line 6347
    :goto_69
    const/high16 v6, 0x40000000    # 2.0f

    if-eqz v2, :cond_80

    .line 6348
    int-to-float v2, v0

    div-float v7, v2, v3

    int-to-float v8, v1

    div-float v9, v8, v4

    invoke-static {v7, v9}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 6349
    mul-float/2addr v5, v7

    .line 6350
    mul-float v9, v3, v7

    sub-float/2addr v2, v9

    div-float/2addr v2, v6

    .line 6351
    mul-float/2addr v7, v4

    sub-float/2addr v8, v7

    div-float/2addr v8, v6

    .line 6352
    goto :goto_8d

    .line 6353
    :cond_80
    int-to-float v2, v0

    sub-float/2addr v2, v3

    div-float/2addr v2, v6

    iget v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panX:F

    add-float/2addr v2, v7

    .line 6354
    int-to-float v7, v1

    sub-float/2addr v7, v4

    div-float/2addr v7, v6

    iget v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panY:F

    add-float v8, v7, v6

    .line 6356
    :goto_8d
    new-instance v6, Landroid/graphics/Matrix;

    invoke-direct {v6}, Landroid/graphics/Matrix;-><init>()V

    .line 6357
    invoke-virtual {v6}, Landroid/graphics/Matrix;->reset()V

    .line 6358
    invoke-virtual {v6, v5, v5}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 6359
    invoke-virtual {v6, v2, v8}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 6360
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->textureView:Landroid/view/TextureView;

    invoke-virtual {v2, v6}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    .line 6361
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "BSD\u7f16\u8f91\u7a97RT side="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->side:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " vw="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " vh="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Wv="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    float-to-int v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Hv="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    float-to-int v1, v4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " pan=("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panX:F

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panY:F

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") scale="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 6363
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.4f"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6361
    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 6364
    return-void
.end method

.method clampCamScale()V
    .registers 3

    .line 6110
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->camScale:F

    const v1, 0x3e4ccccd    # 0.2f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_b

    iput v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->camScale:F

    .line 6111
    :cond_b
    iget v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->camScale:F

    const/high16 v1, 0x40800000    # 4.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_15

    iput v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->camScale:F

    .line 6112
    :cond_15
    return-void
.end method

.method clampLpToScreen()V
    .registers 5

    .line 6242
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 6243
    :cond_9
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 6244
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 6245
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    sub-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 6246
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    sub-int/2addr v0, v3

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 6247
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    if-gez v3, :cond_3c

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iput v2, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 6248
    :cond_3c
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    if-gez v3, :cond_46

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iput v2, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 6249
    :cond_46
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    if-le v2, v1, :cond_50

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 6250
    :cond_50
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    if-le v1, v0, :cond_5a

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 6251
    :cond_5a
    return-void
.end method

.method currentTexture()Landroid/graphics/SurfaceTexture;
    .registers 2

    .line 6154
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->textureView:Landroid/view/TextureView;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_12

    .line 6155
    :cond_b
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->textureView:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    return-object v0

    .line 6154
    :cond_12
    :goto_12
    const/4 v0, 0x0

    return-object v0
.end method

.method isTargetReady()Z
    .registers 2

    .line 6143
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->textureView:Landroid/view/TextureView;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method makeDraggable2(Landroid/view/View;)V
    .registers 3

    .line 6416
    if-nez p1, :cond_3

    return-void

    .line 6417
    :cond_3
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;

    invoke-direct {v0, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$4;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 6544
    return-void
.end method

.method outputTarget(Ljava/lang/String;)Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;
    .registers 3

    .line 6148
    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->currentTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    .line 6149
    if-nez v0, :cond_8

    const/4 p1, 0x0

    goto :goto_c

    :cond_8
    invoke-static {p1, v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->ofTexture(Ljava/lang/String;Landroid/graphics/SurfaceTexture;)Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    move-result-object p1

    :goto_c
    return-object p1
.end method

.method releaseSurface()V
    .registers 3

    .line 6186
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editSurface:Landroid/view/Surface;

    if-eqz v0, :cond_14

    .line 6189
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->pendingSurfaceRelease:Ljava/util/ArrayList;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editSurface:Landroid/view/Surface;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 6190
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editSurface:Landroid/view/Surface;

    .line 6191
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editSurfaceTex:Landroid/graphics/SurfaceTexture;

    .line 6193
    :cond_14
    return-void
.end method

.method reloadFromPrefs()V
    .registers 9

    .line 6291
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v1, "cameraassist"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 6292
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 6293
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 6294
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v2, v2

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    .line 6295
    int-to-float v3, v2

    const/high16 v4, 0x41100000    # 9.0f

    mul-float/2addr v3, v4

    const/high16 v4, 0x41800000    # 16.0f

    div-float/2addr v3, v4

    float-to-int v3, v3

    .line 6296
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->bsdPrefix:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "overlay_w"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->turnPrefix:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 6297
    invoke-interface {v0, v5, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 6296
    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 6298
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->bsdPrefix:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "overlay_h"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->turnPrefix:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 6299
    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 6298
    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 6300
    iget v4, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    const v5, 0x3e19999a    # 0.15f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 6301
    iget v6, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v6, v6

    mul-float/2addr v6, v5

    float-to-int v5, v6

    .line 6302
    if-ge v2, v4, :cond_9b

    move v2, v4

    .line 6303
    :cond_9b
    iget v4, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    if-le v2, v4, :cond_a1

    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 6304
    :cond_a1
    if-ge v3, v5, :cond_a4

    move v3, v5

    .line 6305
    :cond_a4
    iget v4, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v3, v4, :cond_aa

    iget v3, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 6306
    :cond_aa
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iput v2, v4, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 6307
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 6309
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v3, "pa_"

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->geoPrefix:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c1

    const-string v3, "P"

    goto :goto_c3

    :cond_c1
    const-string v3, "S"

    :goto_c3
    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->readSlotGeo(Ljava/lang/String;Landroid/util/DisplayMetrics;)[I
    invoke-static {v2, v3, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$11500(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;Landroid/util/DisplayMetrics;)[I

    move-result-object v1

    .line 6310
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    const/4 v3, 0x2

    aget v3, v1, v3

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 6311
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    const/4 v3, 0x3

    aget v1, v1, v3

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 6312
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->bsdPrefix:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "cam_scale"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->turnPrefix:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 6313
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    .line 6312
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iput v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->camScale:F

    .line 6314
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->bsdPrefix:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "pan_x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->turnPrefix:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 6315
    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    .line 6314
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iput v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panX:F

    .line 6316
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->bsdPrefix:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "pan_y"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->turnPrefix:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 6317
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    .line 6316
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panY:F

    .line 6318
    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->clampCamScale()V

    .line 6320
    :try_start_171
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->rootView:Landroid/view/View;

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_17e
    .catch Ljava/lang/Exception; {:try_start_171 .. :try_end_17e} :catch_17f

    .line 6322
    goto :goto_180

    .line 6321
    :catch_17f
    move-exception v0

    .line 6323
    :goto_180
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editMode:Z

    invoke-virtual {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->setEditMode2(Z)V

    .line 6324
    return-void
.end method

.method removeFromWindow()V
    .registers 4

    .line 6130
    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->releaseSurface()V

    .line 6131
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v1, ""

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionTargetSig:Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9702(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)Ljava/lang/String;

    .line 6132
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const/4 v1, 0x0

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sessionRebuildPending:Z
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$9202(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    .line 6134
    :try_start_10
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->rootView:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_1b} :catch_1c

    .line 6136
    goto :goto_1d

    .line 6135
    :catch_1c
    move-exception v0

    .line 6137
    :goto_1d
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/hardware/camera2/CameraDevice;

    move-result-object v0

    if-eqz v0, :cond_2c

    .line 6138
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-wide/16 v1, 0x50

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->requestSessionRebuild(J)V
    invoke-static {v0, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$6200(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)V

    .line 6140
    :cond_2c
    return-void
.end method

.method saveConfigInternal()V
    .registers 7

    .line 6263
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/16 v3, -0x7530

    if-le v0, v3, :cond_13

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    if-gt v0, v3, :cond_11

    goto :goto_13

    :cond_11
    move v0, v1

    goto :goto_14

    :cond_13
    :goto_13
    move v0, v2

    .line 6264
    :goto_14
    const-string v3, ","

    if-eqz v0, :cond_45

    .line 6265
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u7f16\u8f91\u7a97\u9690\u85cf\u5750\u6807\uff0c\u8df3\u8fc7\u4f4d\u7f6e\u843d\u76d8 pos=("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v5, v5, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v5, v5, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    goto :goto_48

    .line 6267
    :cond_45
    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->clampLpToScreen()V

    .line 6269
    :goto_48
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v5, "cameraassist"

    invoke-virtual {v4, v5, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 6271
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->geoPrefix:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "overlay_w"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v5, v5, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 6272
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->geoPrefix:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "overlay_h"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v5, v5, Landroid/view/WindowManager$LayoutParams;->height:I

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 6273
    if-nez v0, :cond_116

    .line 6274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->geoPrefix:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "overlay_pos_x"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v4, v4, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-interface {v1, v0, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 6275
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->geoPrefix:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "overlay_pos_y"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v4, v4, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-interface {v1, v0, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 6276
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->geoPrefix:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "overlay_pos_recorded"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 6277
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->geoPrefix:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "last_pos_x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 6278
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->geoPrefix:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "last_pos_y"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 6280
    :cond_116
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->bsdPrefix:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "cam_scale"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->camScale:F

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 6281
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->bsdPrefix:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "pan_x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panX:F

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 6282
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->bsdPrefix:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "pan_y"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panY:F

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 6283
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6284
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6d6e\u7a97\u7f16\u8f91\u5df2\u4fdd\u5b58["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->titleText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] w="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " h="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " camScale="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->camScale:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " pan=("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panX:F

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panY:F

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") pos=("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") geo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->geoPrefix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " frame="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->bsdPrefix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 6287
    return-void
.end method

.method setEditMode2(Z)V
    .registers 6

    .line 6367
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editMode:Z

    .line 6368
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->borderView:Landroid/view/View;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_11

    if-eqz p1, :cond_d

    move v3, v1

    goto :goto_e

    :cond_d
    move v3, v2

    :goto_e
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 6369
    :cond_11
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->cropHandleL:Landroid/view/View;

    if-eqz v0, :cond_1d

    if-eqz p1, :cond_19

    move v3, v1

    goto :goto_1a

    :cond_19
    move v3, v2

    :goto_1a
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 6370
    :cond_1d
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->cropHandleR:Landroid/view/View;

    if-eqz v0, :cond_29

    if-eqz p1, :cond_25

    move v3, v1

    goto :goto_26

    :cond_25
    move v3, v2

    :goto_26
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 6371
    :cond_29
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->cropHandleT:Landroid/view/View;

    if-eqz v0, :cond_35

    if-eqz p1, :cond_31

    move v3, v1

    goto :goto_32

    :cond_31
    move v3, v2

    :goto_32
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 6372
    :cond_35
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->cropHandleB:Landroid/view/View;

    if-eqz v0, :cond_41

    if-eqz p1, :cond_3d

    move v3, v1

    goto :goto_3e

    :cond_3d
    move v3, v2

    :goto_3e
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 6373
    :cond_41
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->cropHandleTL:Landroid/view/View;

    if-eqz v0, :cond_4d

    if-eqz p1, :cond_49

    move v3, v1

    goto :goto_4a

    :cond_49
    move v3, v2

    :goto_4a
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 6374
    :cond_4d
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->cropHandleTR:Landroid/view/View;

    if-eqz v0, :cond_59

    if-eqz p1, :cond_55

    move v3, v1

    goto :goto_56

    :cond_55
    move v3, v2

    :goto_56
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 6375
    :cond_59
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->cropHandleBL:Landroid/view/View;

    if-eqz v0, :cond_65

    if-eqz p1, :cond_61

    move v3, v1

    goto :goto_62

    :cond_61
    move v3, v2

    :goto_62
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 6376
    :cond_65
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->cropHandleBR:Landroid/view/View;

    if-eqz v0, :cond_70

    if-eqz p1, :cond_6c

    goto :goto_6d

    :cond_6c
    move v1, v2

    :goto_6d
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 6377
    :cond_70
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editHintView:Landroid/widget/TextView;

    if-eqz v0, :cond_7e

    .line 6378
    if-eqz p1, :cond_79

    const-string v1, "\u7f16\u8f91\u4e2d \u00b7 \u5355\u6307\u5e73\u79fb\u753b\u9762\uff0c\u53cc\u6307\u7f29\u653e\uff0c\u62d6\u8fb9\u6539\u5f62\u72b6"

    goto :goto_7b

    :cond_79
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->titleText:Ljava/lang/String;

    :goto_7b
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6380
    :cond_7e
    if-eqz p1, :cond_83

    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->applyRenderTransform()V

    .line 6381
    :cond_83
    return-void
.end method

.method setupWindowCornerHandle2(Landroid/view/View;Ljava/lang/String;)V
    .registers 4

    .line 6624
    if-nez p1, :cond_3

    return-void

    .line 6625
    :cond_3
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;

    invoke-direct {v0, p0, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$6;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 6716
    return-void
.end method

.method setupWindowEdgeHandle2(Landroid/view/View;Ljava/lang/String;)V
    .registers 4

    .line 6548
    if-nez p1, :cond_3

    return-void

    .line 6549
    :cond_3
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;

    invoke-direct {v0, p0, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow$5;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 6620
    return-void
.end method

.method toggleEditMode2()V
    .registers 8

    .line 6385
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->editMode:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_25

    .line 6386
    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->saveConfigInternal()V

    .line 6387
    invoke-virtual {p0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->setEditMode2(Z)V

    .line 6388
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BSD \u9884\u8b66\u7f16\u8f91\u6a21\u5f0f\u9000\u51fa\uff0c\u914d\u7f6e\u5df2\u4fdd\u5b58 side="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->side:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    goto/16 :goto_153

    .line 6390
    :cond_25
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v2, "cameraassist"

    invoke-virtual {v0, v2, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 6391
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->bsdPrefix:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "cam_scale"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->turnPrefix:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 6392
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v3

    .line 6391
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iput v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->camScale:F

    .line 6393
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->bsdPrefix:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "pan_x"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->turnPrefix:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 6394
    const/4 v4, 0x0

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v3

    .line 6393
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iput v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panX:F

    .line 6395
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->bsdPrefix:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "pan_y"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->turnPrefix:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 6396
    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v3

    .line 6395
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iput v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panY:F

    .line 6398
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->bsdPrefix:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_12e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->turnPrefix:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 6399
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12e

    .line 6400
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 6401
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->wm:Landroid/view/WindowManager;
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$7800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 6402
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    const v1, 0x3ecccccd    # 0.4f

    mul-float/2addr v0, v1

    .line 6403
    const/high16 v1, 0x41100000    # 9.0f

    mul-float/2addr v1, v0

    const/high16 v2, 0x41800000    # 16.0f

    div-float/2addr v1, v2

    .line 6404
    const/high16 v2, 0x40000000    # 2.0f

    iput v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->camScale:F

    .line 6405
    const-string v3, "LEFT"

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->side:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_126

    goto :goto_127

    :cond_126
    neg-float v0, v0

    :goto_127
    div-float/2addr v0, v2

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panX:F

    .line 6406
    neg-float v0, v1

    div-float/2addr v0, v2

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->panY:F

    .line 6408
    :cond_12e
    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->clampCamScale()V

    .line 6409
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->setEditMode2(Z)V

    .line 6410
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BSD \u9884\u8b66\u7f16\u8f91\u6a21\u5f0f\u8fdb\u5165\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$BsdEditWindow;->side:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09\uff0c\u53cc\u51fb\u4fdd\u5b58\u9000\u51fa"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 6412
    :goto_153
    return-void
.end method
