.class public Lcom/xiaopeng/qa/camera/SideWarning;
.super Ljava/lang/Object;
.source "SideWarning.java"


# static fields
.field private static final KEY_LEFT_X:Ljava/lang/String; = "bsd_left_x"

.field private static final KEY_LEFT_Y:Ljava/lang/String; = "bsd_left_y"

.field private static final KEY_RIGHT_X:Ljava/lang/String; = "bsd_right_x"

.field private static final KEY_RIGHT_Y:Ljava/lang/String; = "bsd_right_y"

.field private static final PREFS_NAME:Ljava/lang/String; = "cameraassist"

.field public static final WARN_BAR_HEIGHT_DP:I = 0x18

.field public static final WARN_BAR_WIDTH_DP:I = 0xdc


# instance fields
.field private attached:Z

.field private final ctx:Landroid/content/Context;

.field private leftBar:Landroid/view/View;

.field private rightBar:Landroid/view/View;

.field private final wm:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/WindowManager;)V
    .registers 4

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/SideWarning;->attached:Z

    .line 45
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/SideWarning;->ctx:Landroid/content/Context;

    .line 46
    iput-object p2, p0, Lcom/xiaopeng/qa/camera/SideWarning;->wm:Landroid/view/WindowManager;

    .line 47
    return-void
.end method

.method static synthetic access$000(Lcom/xiaopeng/qa/camera/SideWarning;)Landroid/view/WindowManager;
    .registers 1

    .line 25
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/SideWarning;->wm:Landroid/view/WindowManager;

    return-object p0
.end method

.method static synthetic access$100(Lcom/xiaopeng/qa/camera/SideWarning;)Landroid/content/Context;
    .registers 1

    .line 25
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/SideWarning;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method private applyDefaultPosition(Landroid/view/View;Z)V
    .registers 4

    .line 214
    if-eqz p1, :cond_30

    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/SideWarning;->attached:Z

    if-nez v0, :cond_7

    goto :goto_30

    .line 216
    :cond_7
    :try_start_7
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    .line 217
    if-eqz p2, :cond_13

    const p2, 0x800033

    goto :goto_16

    :cond_13
    const p2, 0x800035

    :goto_16
    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 218
    const/16 p2, 0x8

    invoke-direct {p0, p2}, Lcom/xiaopeng/qa/camera/SideWarning;->dp(I)I

    move-result p2

    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 219
    const/16 p2, 0x5a

    invoke-direct {p0, p2}, Lcom/xiaopeng/qa/camera/SideWarning;->dp(I)I

    move-result p2

    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 220
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/SideWarning;->wm:Landroid/view/WindowManager;

    invoke-interface {p2, p1, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_2d} :catch_2e

    .line 222
    goto :goto_2f

    .line 221
    :catch_2e
    move-exception p1

    .line 223
    :goto_2f
    return-void

    .line 214
    :cond_30
    :goto_30
    return-void
.end method

.method private buildLp(Z)Landroid/view/WindowManager$LayoutParams;
    .registers 9

    .line 124
    const/16 v0, 0x18

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/SideWarning;->dp(I)I

    move-result v3

    .line 125
    const/16 v0, 0xdc

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/SideWarning;->dp(I)I

    move-result v2

    .line 126
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x7f6

    const/16 v5, 0x228

    const/4 v6, -0x3

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 133
    const v1, 0x800033

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 135
    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz p1, :cond_26

    invoke-direct {p0, v1}, Lcom/xiaopeng/qa/camera/SideWarning;->dp(I)I

    move-result v3

    goto :goto_27

    :cond_26
    move v3, v2

    :goto_27
    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 136
    const/16 v3, 0x5a

    invoke-direct {p0, v3}, Lcom/xiaopeng/qa/camera/SideWarning;->dp(I)I

    move-result v3

    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 137
    if-nez p1, :cond_3e

    .line 138
    const v3, 0x800035

    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 139
    invoke-direct {p0, v1}, Lcom/xiaopeng/qa/camera/SideWarning;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 142
    :cond_3e
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SideWarning;->ctx:Landroid/content/Context;

    const-string v3, "cameraassist"

    invoke-virtual {v1, v3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 143
    if-eqz p1, :cond_4b

    const-string v2, "bsd_left_x"

    goto :goto_4d

    :cond_4b
    const-string v2, "bsd_right_x"

    .line 144
    :goto_4d
    if-eqz p1, :cond_52

    const-string p1, "bsd_left_y"

    goto :goto_54

    :cond_52
    const-string p1, "bsd_right_y"

    .line 145
    :goto_54
    invoke-interface {v1, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_62

    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 146
    :cond_62
    invoke-interface {v1, p1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_70

    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 147
    :cond_70
    return-object v0
.end method

.method private dp(I)I
    .registers 3

    .line 226
    int-to-float p1, p1

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SideWarning;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private makeDraggable(Landroid/view/View;Z)V
    .registers 4

    .line 153
    new-instance v0, Lcom/xiaopeng/qa/camera/SideWarning$1;

    invoke-direct {v0, p0, p2}, Lcom/xiaopeng/qa/camera/SideWarning$1;-><init>(Lcom/xiaopeng/qa/camera/SideWarning;Z)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 198
    return-void
.end method

.method private setBar(Landroid/view/View;ZZ)V
    .registers 6

    .line 112
    if-nez p1, :cond_3

    return-void

    .line 113
    :cond_3
    if-eqz p2, :cond_7

    const/4 v0, 0x0

    goto :goto_9

    :cond_7
    const/16 v0, 0x8

    :goto_9
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 114
    if-nez p2, :cond_f

    return-void

    .line 115
    :cond_f
    const p2, 0x7f03004f

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 116
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 117
    if-eqz p3, :cond_23

    const v1, -0x331ac6cb

    goto :goto_26

    :cond_23
    const v1, -0x334f413b    # -9.2665384E7f

    :goto_26
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 118
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 119
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 120
    if-eqz p3, :cond_36

    const-string p1, "\u76f2\u533a\u6709\u8f66"

    goto :goto_38

    :cond_36
    const-string p1, "BSD \u4fe1\u53f7\u672a\u786e\u8ba4"

    :goto_38
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    return-void
.end method


# virtual methods
.method public attach()V
    .registers 7

    .line 51
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/SideWarning;->attached:Z

    if-nez v0, :cond_50

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SideWarning;->wm:Landroid/view/WindowManager;

    if-nez v0, :cond_9

    goto :goto_50

    .line 53
    :cond_9
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_b
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/SideWarning;->ctx:Landroid/content/Context;

    const-string v3, "layout_inflater"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/LayoutInflater;

    .line 54
    const v3, 0x7f040002

    invoke-virtual {v2, v3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    iput-object v4, p0, Lcom/xiaopeng/qa/camera/SideWarning;->leftBar:Landroid/view/View;

    .line 55
    invoke-virtual {v2, v3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/xiaopeng/qa/camera/SideWarning;->rightBar:Landroid/view/View;

    .line 56
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/SideWarning;->wm:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/SideWarning;->leftBar:Landroid/view/View;

    const/4 v4, 0x1

    invoke-direct {p0, v4}, Lcom/xiaopeng/qa/camera/SideWarning;->buildLp(Z)Landroid/view/WindowManager$LayoutParams;

    move-result-object v5

    invoke-interface {v2, v3, v5}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 57
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/SideWarning;->wm:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/SideWarning;->rightBar:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/SideWarning;->buildLp(Z)Landroid/view/WindowManager$LayoutParams;

    move-result-object v5

    invoke-interface {v2, v3, v5}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 60
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/SideWarning;->leftBar:Landroid/view/View;

    invoke-direct {p0, v2, v4}, Lcom/xiaopeng/qa/camera/SideWarning;->makeDraggable(Landroid/view/View;Z)V

    .line 61
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/SideWarning;->rightBar:Landroid/view/View;

    invoke-direct {p0, v2, v0}, Lcom/xiaopeng/qa/camera/SideWarning;->makeDraggable(Landroid/view/View;Z)V

    .line 62
    iput-boolean v4, p0, Lcom/xiaopeng/qa/camera/SideWarning;->attached:Z
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_47} :catch_48

    .line 68
    goto :goto_4f

    .line 63
    :catch_48
    move-exception v2

    .line 65
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/SideWarning;->leftBar:Landroid/view/View;

    .line 66
    iput-object v1, p0, Lcom/xiaopeng/qa/camera/SideWarning;->rightBar:Landroid/view/View;

    .line 67
    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/SideWarning;->attached:Z

    .line 69
    :goto_4f
    return-void

    .line 51
    :cond_50
    :goto_50
    return-void
.end method

.method public detach()V
    .registers 3

    .line 73
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/SideWarning;->attached:Z

    if-nez v0, :cond_5

    return-void

    .line 75
    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SideWarning;->leftBar:Landroid/view/View;

    if-eqz v0, :cond_e

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SideWarning;->wm:Landroid/view/WindowManager;

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 76
    :cond_e
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SideWarning;->rightBar:Landroid/view/View;

    if-eqz v0, :cond_17

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SideWarning;->wm:Landroid/view/WindowManager;

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_17} :catch_18

    .line 78
    :cond_17
    goto :goto_19

    .line 77
    :catch_18
    move-exception v0

    .line 79
    :goto_19
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/SideWarning;->leftBar:Landroid/view/View;

    .line 80
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/SideWarning;->rightBar:Landroid/view/View;

    .line 81
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/SideWarning;->attached:Z

    .line 82
    return-void
.end method

.method public resetPositions()V
    .registers 4

    .line 203
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SideWarning;->ctx:Landroid/content/Context;

    const-string v1, "cameraassist"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 204
    const-string v1, "bsd_left_x"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 205
    const-string v1, "bsd_left_y"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 206
    const-string v1, "bsd_right_x"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 207
    const-string v1, "bsd_right_y"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 208
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 209
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SideWarning;->leftBar:Landroid/view/View;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/xiaopeng/qa/camera/SideWarning;->applyDefaultPosition(Landroid/view/View;Z)V

    .line 210
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SideWarning;->rightBar:Landroid/view/View;

    invoke-direct {p0, v0, v2}, Lcom/xiaopeng/qa/camera/SideWarning;->applyDefaultPosition(Landroid/view/View;Z)V

    .line 211
    return-void
.end method

.method public update(Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;Z)V
    .registers 5

    .line 89
    if-nez p1, :cond_3

    return-void

    .line 90
    :cond_3
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/SideWarning;->attached:Z

    if-nez v0, :cond_8

    return-void

    .line 91
    :cond_8
    iget-boolean v0, p1, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdUnknown:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1e

    .line 92
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/SideWarning;->leftBar:Landroid/view/View;

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2, p2}, Lcom/xiaopeng/qa/camera/SideWarning;->setBar(Landroid/view/View;ZZ)V

    .line 93
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/SideWarning;->rightBar:Landroid/view/View;

    invoke-direct {p0, p1, p2, p2}, Lcom/xiaopeng/qa/camera/SideWarning;->setBar(Landroid/view/View;ZZ)V

    .line 95
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/SideWarning;->leftBar:Landroid/view/View;

    invoke-direct {p0, p1, v1, p2}, Lcom/xiaopeng/qa/camera/SideWarning;->setBar(Landroid/view/View;ZZ)V

    .line 96
    return-void

    .line 98
    :cond_1e
    iget-boolean v0, p1, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdLeft:Z

    .line 99
    iget-boolean p1, p1, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdRight:Z

    .line 100
    if-eqz p2, :cond_2f

    .line 102
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/SideWarning;->leftBar:Landroid/view/View;

    invoke-direct {p0, p2, v1, v0}, Lcom/xiaopeng/qa/camera/SideWarning;->setBar(Landroid/view/View;ZZ)V

    .line 103
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/SideWarning;->rightBar:Landroid/view/View;

    invoke-direct {p0, p2, v1, p1}, Lcom/xiaopeng/qa/camera/SideWarning;->setBar(Landroid/view/View;ZZ)V

    goto :goto_39

    .line 105
    :cond_2f
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/SideWarning;->leftBar:Landroid/view/View;

    invoke-direct {p0, p2, v0, v1}, Lcom/xiaopeng/qa/camera/SideWarning;->setBar(Landroid/view/View;ZZ)V

    .line 106
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/SideWarning;->rightBar:Landroid/view/View;

    invoke-direct {p0, p2, p1, v1}, Lcom/xiaopeng/qa/camera/SideWarning;->setBar(Landroid/view/View;ZZ)V

    .line 108
    :goto_39
    return-void
.end method
