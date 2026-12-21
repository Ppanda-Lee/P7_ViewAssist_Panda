.class public Lcom/xiaopeng/qa/camera/CameraTestActivity;
.super Landroid/app/Activity;
.source "CameraTestActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;,
        Lcom/xiaopeng/qa/camera/CameraTestActivity$SurfaceTextureListener;,
        Lcom/xiaopeng/qa/camera/CameraTestActivity$DeviceStateCallback;,
        Lcom/xiaopeng/qa/camera/CameraTestActivity$CamInfo;
    }
.end annotation


# static fields
.field private static final AVM_360:I = 0x15

.field private static final AVM_3D:I = 0x4

.field private static final AVM_FRONT:I = 0x10

.field private static final REQ_CAMERA:I = 0xc8

.field private static final TAG:Ljava/lang/String; = "CameraAssist"


# instance fields
.field private bgHandler:Landroid/os/Handler;

.field private bgThread:Landroid/os/HandlerThread;

.field private btnAvm360:Landroid/widget/Button;

.field private btnAvm3d:Landroid/widget/Button;

.field private btnAvmCustom:Landroid/widget/Button;

.field private btnAvmFront:Landroid/widget/Button;

.field private btnBack:Landroid/widget/Button;

.field private btnDumpAvm:Landroid/widget/Button;

.field private final camInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/xiaopeng/qa/camera/CameraTestActivity$CamInfo;",
            ">;"
        }
    .end annotation
.end field

.field private cameraIds:[Ljava/lang/String;

.field private cameraManager:Landroid/hardware/camera2/CameraManager;

.field private currentAvmMode:I

.field private etAvmCustom:Landroid/widget/EditText;

.field private final leftWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

.field private final rightWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 43
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 61
    const/4 v0, -0x1

    iput v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->currentAvmMode:I

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->camInfos:Ljava/util/List;

    .line 71
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;-><init>(Lcom/xiaopeng/qa/camera/CameraTestActivity$1;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->leftWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    .line 72
    new-instance v0, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    invoke-direct {v0, v1}, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;-><init>(Lcom/xiaopeng/qa/camera/CameraTestActivity$1;)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->rightWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    return-void
.end method

.method static synthetic access$100(Lcom/xiaopeng/qa/camera/CameraTestActivity;Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V
    .registers 2

    .line 43
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->createPreviewSessionFor(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V

    return-void
.end method

.method static synthetic access$200(Lcom/xiaopeng/qa/camera/CameraTestActivity;)Landroid/os/Handler;
    .registers 1

    .line 43
    iget-object p0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->bgHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/xiaopeng/qa/camera/CameraTestActivity;Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V
    .registers 2

    .line 43
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->closeCameraFor(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V

    return-void
.end method

.method private applyCameraId(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;Ljava/lang/String;)V
    .registers 10

    .line 285
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->etCamId:Landroid/widget/EditText;

    if-eqz v0, :cond_dc

    iget-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraId:Ljava/lang/String;

    if-nez v0, :cond_a

    goto/16 :goto_dc

    .line 286
    :cond_a
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->etCamId:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 287
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3a

    .line 288
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\uff1a\u8bf7\u8f93\u5165 cameraId"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 289
    return-void

    .line 292
    :cond_3a
    nop

    .line 293
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->cameraIds:[Ljava/lang/String;

    array-length v3, v1

    move v4, v2

    :goto_3f
    const/4 v5, 0x1

    if-ge v4, v3, :cond_50

    aget-object v6, v1, v4

    .line 294
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4d

    .line 295
    nop

    .line 296
    move v1, v5

    goto :goto_51

    .line 293
    :cond_4d
    add-int/lit8 v4, v4, 0x1

    goto :goto_3f

    :cond_50
    move v1, v2

    .line 299
    :goto_51
    if-nez v1, :cond_8e

    .line 300
    new-instance p1, Ljava/lang/StringBuilder;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\uff1acameraId \u65e0\u6548\uff0c\u53ef\u7528\u5217\u8868: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 301
    nop

    :goto_6c
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->cameraIds:[Ljava/lang/String;

    array-length p2, p2

    if-ge v2, p2, :cond_82

    .line 302
    if-lez v2, :cond_78

    const-string p2, ", "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 303
    :cond_78
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->cameraIds:[Ljava/lang/String;

    aget-object p2, p2, v2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 301
    add-int/lit8 v2, v2, 0x1

    goto :goto_6c

    .line 305
    :cond_82
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 306
    return-void

    .line 308
    :cond_8e
    iget-object v1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b1

    .line 309
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\uff1acameraId \u672a\u53d8\u5316\uff0c\u65e0\u9700\u91cd\u5f00"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 310
    return-void

    .line 312
    :cond_b1
    iput-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraId:Ljava/lang/String;

    .line 313
    iget-object v1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->tvInfo:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " cameraId="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\uff08\u5207\u6362\u91cd\u5f00\u9884\u89c8\uff09"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 314
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->closeCameraFor(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V

    .line 315
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->openCameraFor(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V

    .line 316
    return-void

    .line 285
    :cond_dc
    :goto_dc
    return-void
.end method

.method private static buildMethodSig(Ljava/lang/reflect/Method;)Ljava/lang/String;
    .registers 7

    .line 743
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 744
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v2, :cond_24

    aget-object v4, v1, v3

    .line 745
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_1a

    const-string v5, ", "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 746
    :cond_1a
    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 744
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 748
    :cond_24
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "("

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private callGetCmdControlParameters()Ljava/lang/Object;
    .registers 9

    .line 659
    const-string v0, "CameraAssist"

    :try_start_2
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->cameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_f
    if-ge v4, v2, :cond_55

    aget-object v5, v1, v4

    .line 660
    const-string v6, "getCmdControlParameters"

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_52

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    if-nez v6, :cond_52

    .line 661
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->cameraManager:Landroid/hardware/camera2/CameraManager;

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v5, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 662
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AVM: getCmdControlParameters \u8c03\u7528\u6210\u529f -> "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez v1, :cond_3e

    const-string v3, "null"

    goto :goto_46

    :cond_3e
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    :goto_46
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 663
    return-object v1

    .line 659
    :cond_52
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    .line 666
    :cond_55
    const-string v1, "AVM: CameraManager \u65e0 getCmdControlParameters() \u65b9\u6cd5\uff08\u624b\u673a\u65e0\u6b64\u63a5\u53e3\u5c5e\u9884\u671f\uff09"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_5a} :catch_5b

    .line 669
    goto :goto_72

    .line 667
    :catch_5b
    move-exception v1

    .line 668
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AVM: getCmdControlParameters \u8c03\u7528\u5f02\u5e38: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 670
    :goto_72
    const/4 v0, 0x0

    return-object v0
.end method

.method private callSetCmdControlParameters(Ljava/lang/Object;)Z
    .registers 13

    .line 675
    const-string v0, "CameraAssist"

    .line 677
    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "flatten"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_17} :catch_18

    .line 680
    goto :goto_30

    .line 678
    :catch_18
    move-exception v2

    .line 679
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AVM: flatten() \u8c03\u7528\u5931\u8d25: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    .line 682
    :goto_30
    :try_start_30
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 683
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->cameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    array-length v5, v4

    move v6, v1

    :goto_41
    if-ge v6, v5, :cond_57

    aget-object v7, v4, v6

    .line 684
    const-string v8, "setCmdControlParameters"

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_54

    .line 685
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 683
    :cond_54
    add-int/lit8 v6, v6, 0x1

    goto :goto_41

    .line 688
    :cond_57
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_63

    .line 689
    const-string p1, "AVM: CameraManager \u65e0 setCmdControlParameters \u65b9\u6cd5\uff08\u624b\u673a\u65e0\u6b64\u63a5\u53e3\u5c5e\u9884\u671f\uff09"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 690
    return v1

    .line 693
    :cond_63
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_67
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_91

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/reflect/Method;

    .line 694
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    if-ne v7, v6, :cond_90

    .line 695
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    aget-object v6, v6, v1

    invoke-virtual {v6, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_90

    .line 696
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v5, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->tryInvokeSet(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 698
    :cond_90
    goto :goto_67

    .line 699
    :cond_91
    const/4 v4, 0x2

    if-eqz v2, :cond_f2

    .line 701
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_98
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_c7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/reflect/Method;

    .line 702
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    .line 703
    array-length v9, v8

    if-ne v9, v4, :cond_c6

    aget-object v9, v8, v1

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v9, v10, :cond_c6

    aget-object v8, v8, v6

    const-class v9, Ljava/lang/String;

    if-ne v8, v9, :cond_c6

    .line 704
    new-array p1, v4, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, p1, v1

    aput-object v2, p1, v6

    invoke-direct {p0, v7, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->tryInvokeSet(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 706
    :cond_c6
    goto :goto_98

    .line 708
    :cond_c7
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_cb
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_f2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/reflect/Method;

    .line 709
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    array-length v8, v8

    if-ne v8, v6, :cond_f1

    .line 710
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    aget-object v8, v8, v1

    const-class v9, Ljava/lang/String;

    if-ne v8, v9, :cond_f1

    .line 711
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v7, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->tryInvokeSet(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 713
    :cond_f1
    goto :goto_cb

    .line 716
    :cond_f2
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_127

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/reflect/Method;

    .line 717
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    .line 718
    array-length v7, v5

    if-ne v7, v4, :cond_126

    aget-object v7, v5, v1

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_126

    aget-object v5, v5, v6

    invoke-virtual {v5, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_126

    .line 719
    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v1

    aput-object p1, v2, v6

    invoke-direct {p0, v3, v2}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->tryInvokeSet(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 721
    :cond_126
    goto :goto_f6

    .line 722
    :cond_127
    const-string p1, "AVM: \u6240\u6709 setCmdControlParameters \u91cd\u8f7d\u5747\u5c1d\u8bd5\u5931\u8d25\u6216\u53c2\u6570\u4e0d\u5339\u914d"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12c
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_12c} :catch_12d

    .line 725
    goto :goto_144

    .line 723
    :catch_12d
    move-exception p1

    .line 724
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AVM: setCmdControlParameters \u8c03\u7528\u5f02\u5e38: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 726
    :goto_144
    return v1
.end method

.method private closeCameraFor(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V
    .registers 4

    .line 466
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 467
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    .line 468
    iput-object v1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 470
    :cond_c
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz v0, :cond_17

    .line 471
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraDevice;->close()V

    .line 472
    iput-object v1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    .line 474
    :cond_17
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->previewSurface:Landroid/view/Surface;

    if-eqz v0, :cond_22

    .line 475
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->previewSurface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 476
    iput-object v1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->previewSurface:Landroid/view/Surface;

    .line 478
    :cond_22
    return-void
.end method

.method private configureTransformFor(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V
    .registers 11

    .line 437
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->previewSize:Landroid/util/Size;

    if-eqz v0, :cond_bf

    iget-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->textureView:Landroid/view/TextureView;

    if-nez v0, :cond_a

    goto/16 :goto_bf

    .line 438
    :cond_a
    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    .line 439
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 440
    new-instance v2, Landroid/graphics/RectF;

    iget-object v3, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->textureView:Landroid/view/TextureView;

    invoke-virtual {v3}, Landroid/view/TextureView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->textureView:Landroid/view/TextureView;

    invoke-virtual {v4}, Landroid/view/TextureView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const/4 v5, 0x0

    invoke-direct {v2, v5, v5, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 441
    new-instance v3, Landroid/graphics/RectF;

    iget-object v4, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->previewSize:Landroid/util/Size;

    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    move-result v4

    int-to-float v4, v4

    iget-object v6, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->previewSize:Landroid/util/Size;

    invoke-virtual {v6}, Landroid/util/Size;->getWidth()I

    move-result v6

    int-to-float v6, v6

    invoke-direct {v3, v5, v5, v4, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 442
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    .line 443
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    .line 444
    const/4 v6, 0x1

    const/4 v7, 0x2

    if-eq v0, v6, :cond_7e

    const/4 v6, 0x3

    if-ne v0, v6, :cond_52

    goto :goto_7e

    .line 453
    :cond_52
    sget-object v6, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v1, v2, v3, v6}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 454
    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v3

    iget-object v6, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->previewSize:Landroid/util/Size;

    invoke-virtual {v6}, Landroid/util/Size;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v3, v6

    .line 455
    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    iget-object v6, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->previewSize:Landroid/util/Size;

    invoke-virtual {v6}, Landroid/util/Size;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v2, v6

    .line 454
    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 456
    invoke-virtual {v1, v2, v2, v4, v5}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 457
    if-ne v0, v7, :cond_b9

    .line 458
    const/high16 v0, 0x43340000    # 180.0f

    invoke-virtual {v1, v0, v4, v5}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    goto :goto_b9

    .line 445
    :cond_7e
    :goto_7e
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    sub-float v6, v4, v6

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    sub-float v8, v5, v8

    invoke-virtual {v3, v6, v8}, Landroid/graphics/RectF;->offset(FF)V

    .line 446
    sget-object v6, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v1, v2, v3, v6}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 447
    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v3

    iget-object v6, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->previewSize:Landroid/util/Size;

    invoke-virtual {v6}, Landroid/util/Size;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v3, v6

    .line 448
    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    iget-object v6, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->previewSize:Landroid/util/Size;

    invoke-virtual {v6}, Landroid/util/Size;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v2, v6

    .line 447
    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 449
    invoke-virtual {v1, v2, v2, v4, v5}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 450
    sub-int/2addr v0, v7

    mul-int/lit8 v0, v0, 0x5a

    int-to-float v0, v0

    invoke-virtual {v1, v0, v4, v5}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    .line 451
    nop

    .line 461
    :cond_b9
    :goto_b9
    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->textureView:Landroid/view/TextureView;

    invoke-virtual {p1, v1}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    .line 462
    return-void

    .line 437
    :cond_bf
    :goto_bf
    return-void
.end method

.method private createPreviewSessionFor(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V
    .registers 6

    .line 393
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz v0, :cond_70

    iget-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->textureView:Landroid/view/TextureView;

    if-nez v0, :cond_9

    goto :goto_70

    .line 395
    :cond_9
    :try_start_9
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraId:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->pickPreviewSize(Ljava/lang/String;)Landroid/util/Size;

    move-result-object v0

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->previewSize:Landroid/util/Size;

    .line 396
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->textureView:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    .line 397
    if-nez v0, :cond_1a

    return-void

    .line 398
    :cond_1a
    iget-object v1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->previewSize:Landroid/util/Size;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v1

    iget-object v2, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->previewSize:Landroid/util/Size;

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 399
    iget-object v1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->previewSurface:Landroid/view/Surface;

    if-eqz v1, :cond_35

    .line 400
    iget-object v1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->previewSurface:Landroid/view/Surface;

    invoke-virtual {v1}, Landroid/view/Surface;->release()V

    .line 401
    const/4 v1, 0x0

    iput-object v1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->previewSurface:Landroid/view/Surface;

    .line 403
    :cond_35
    new-instance v1, Landroid/view/Surface;

    invoke-direct {v1, v0}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->previewSurface:Landroid/view/Surface;

    .line 405
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    .line 406
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v0

    .line 407
    iget-object v2, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->previewSurface:Landroid/view/Surface;

    invoke-virtual {v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    .line 408
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 410
    iget-object v1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraDevice:Landroid/hardware/camera2/CameraDevice;

    iget-object v2, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->previewSurface:Landroid/view/Surface;

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Lcom/xiaopeng/qa/camera/CameraTestActivity$1;

    invoke-direct {v3, p0, p1, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity$1;-><init>(Lcom/xiaopeng/qa/camera/CameraTestActivity;Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;Landroid/hardware/camera2/CaptureRequest$Builder;)V

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->bgHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2, v3, v0}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V

    .line 429
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->configureTransformFor(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V
    :try_end_66
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_9 .. :try_end_66} :catch_67

    .line 432
    goto :goto_6f

    .line 430
    :catch_67
    move-exception p1

    .line 431
    const-string v0, "CameraAssist"

    const-string v1, "createPreviewSessionFor failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 433
    :goto_6f
    return-void

    .line 393
    :cond_70
    :goto_70
    return-void
.end method

.method private dumpAvmParameters()V
    .registers 20

    .line 531
    move-object/from16 v1, p0

    const-string v2, ")"

    const-string v3, "("

    const-string v4, ", "

    const-string v5, ") ---"

    const-string v6, " "

    const-string v0, "AVM_DUMP: === dump AVM Parameters begin ==="

    const-string v7, "CameraAssist"

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 532
    invoke-direct/range {p0 .. p0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->callGetCmdControlParameters()Ljava/lang/Object;

    move-result-object v8

    .line 533
    const/4 v9, 0x1

    if-nez v8, :cond_29

    .line 534
    const-string v0, "AVM_DUMP: getCmdControlParameters \u8fd4\u56de null/\u8c03\u7528\u5931\u8d25\uff0c\u672c\u673a\u53ef\u80fd\u65e0 AVM \u63a5\u53e3\uff08\u624b\u673a\u65e0\u6b64\u63a5\u53e3\u5c5e\u9884\u671f\uff09"

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 535
    const-string v0, "AVM \u63a5\u53e3\u4e0d\u53ef\u7528\uff0cdump \u5931\u8d25\uff08\u624b\u673a\u65e0\u6b64\u63a5\u53e3\u5c5e\u9884\u671f\uff09"

    invoke-static {v1, v0, v9}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 536
    return-void

    .line 538
    :cond_29
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    .line 539
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "AVM_DUMP: Parameters class="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 543
    :try_start_47
    invoke-virtual {v10}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v12

    .line 544
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "AVM_DUMP: --- declared fields ("

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v13, v12

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 545
    array-length v13, v12

    const/4 v14, 0x0

    :goto_68
    if-ge v14, v13, :cond_ff

    aget-object v15, v12, v14

    .line 546
    invoke-virtual {v15}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v0

    invoke-static {v0}, Ljava/lang/reflect/Modifier;->toString(I)Ljava/lang/String;

    move-result-object v11
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_74} :catch_100

    .line 549
    :try_start_74
    invoke-virtual {v15, v9}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_77
    .catch Ljava/lang/Exception; {:try_start_74 .. :try_end_77} :catch_79

    .line 550
    nop

    .line 553
    goto :goto_7b

    .line 551
    :catch_79
    move-exception v0

    .line 552
    const/4 v9, 0x0

    .line 554
    :goto_7b
    :try_start_7b
    const-string v16, ""
    :try_end_7d
    .catch Ljava/lang/Exception; {:try_start_7b .. :try_end_7d} :catch_100

    .line 555
    if-eqz v9, :cond_b0

    .line 557
    :try_start_7f
    invoke-virtual {v15, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_83
    .catch Ljava/lang/Exception; {:try_start_7f .. :try_end_83} :catch_aa

    .line 558
    move-object/from16 v17, v8

    :try_start_85
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_8a
    .catch Ljava/lang/Exception; {:try_start_85 .. :try_end_8a} :catch_a8

    move-object/from16 v18, v12

    :try_start_8c
    const-string v12, " value="

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    if-nez v0, :cond_97

    const-string v0, "null"

    goto :goto_9b

    :cond_97
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_9b
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_8c .. :try_end_a3} :catch_a6

    .line 560
    move-object/from16 v0, v16

    goto :goto_b6

    .line 559
    :catch_a6
    move-exception v0

    goto :goto_b4

    :catch_a8
    move-exception v0

    goto :goto_ad

    :catch_aa
    move-exception v0

    move-object/from16 v17, v8

    :goto_ad
    move-object/from16 v18, v12

    goto :goto_b4

    .line 555
    :cond_b0
    move-object/from16 v17, v8

    move-object/from16 v18, v12

    .line 562
    :goto_b4
    move-object/from16 v0, v16

    :goto_b6
    :try_start_b6
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "AVM_DUMP: FIELD "

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v15}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v15}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, " accessible="

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f6
    .catch Ljava/lang/Exception; {:try_start_b6 .. :try_end_f6} :catch_100

    .line 545
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v8, v17

    move-object/from16 v12, v18

    const/4 v9, 0x1

    goto/16 :goto_68

    .line 567
    :cond_ff
    goto :goto_117

    .line 565
    :catch_100
    move-exception v0

    .line 566
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "AVM_DUMP: getDeclaredFields failed: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 571
    :goto_117
    :try_start_117
    invoke-virtual {v10}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    .line 572
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "AVM_DUMP: --- declared methods ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    array-length v9, v0

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 573
    array-length v8, v0

    const/4 v9, 0x0

    :goto_138
    if-ge v9, v8, :cond_1b3

    aget-object v11, v0, v9

    .line 574
    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v12

    invoke-static {v12}, Ljava/lang/reflect/Modifier;->toString(I)Ljava/lang/String;

    move-result-object v12

    .line 575
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    .line 576
    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v14

    array-length v15, v14

    move-object/from16 v16, v0

    const/4 v0, 0x0

    :goto_151
    if-ge v0, v15, :cond_16c

    aget-object v17, v14, v0

    .line 577
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->length()I

    move-result v18

    if-lez v18, :cond_15e

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 578
    :cond_15e
    move/from16 v18, v8

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 576
    add-int/lit8 v0, v0, 0x1

    move/from16 v8, v18

    goto :goto_151

    .line 580
    :cond_16c
    move/from16 v18, v8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "AVM_DUMP: METHOD "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 581
    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 580
    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1ac
    .catch Ljava/lang/Exception; {:try_start_117 .. :try_end_1ac} :catch_1b4

    .line 573
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, v16

    move/from16 v8, v18

    goto :goto_138

    .line 585
    :cond_1b3
    goto :goto_1cb

    .line 583
    :catch_1b4
    move-exception v0

    .line 584
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "AVM_DUMP: getDeclaredMethods failed: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 589
    :goto_1cb
    :try_start_1cb
    invoke-virtual {v10}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    .line 590
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "AVM_DUMP: --- public methods ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    array-length v9, v0

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 591
    array-length v8, v0

    const/4 v9, 0x0

    :goto_1ec
    if-ge v9, v8, :cond_24b

    aget-object v10, v0, v9

    .line 592
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 593
    invoke-virtual {v10}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v12

    array-length v13, v12

    const/4 v14, 0x0

    :goto_1fb
    if-ge v14, v13, :cond_212

    aget-object v15, v12, v14

    .line 594
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->length()I

    move-result v16

    if-lez v16, :cond_208

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 595
    :cond_208
    invoke-virtual {v15}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 593
    add-int/lit8 v14, v14, 0x1

    goto :goto_1fb

    .line 597
    :cond_212
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "AVM_DUMP: METHOD public "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v10}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    .line 598
    invoke-virtual {v10}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 597
    invoke-static {v7, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_248
    .catch Ljava/lang/Exception; {:try_start_1cb .. :try_end_248} :catch_24c

    .line 591
    add-int/lit8 v9, v9, 0x1

    goto :goto_1ec

    .line 602
    :cond_24b
    goto :goto_263

    .line 600
    :catch_24c
    move-exception v0

    .line 601
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AVM_DUMP: getMethods failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 606
    :goto_263
    :try_start_263
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 607
    iget-object v2, v1, Lcom/xiaopeng/qa/camera/CameraTestActivity;->cameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    const/4 v11, 0x0

    :goto_274
    if-ge v11, v3, :cond_292

    aget-object v4, v2, v11

    .line 608
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    .line 609
    const-string v8, "getCmdControlParameters"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_28c

    const-string v8, "setCmdControlParameters"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_28f

    .line 610
    :cond_28c
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 607
    :cond_28f
    add-int/lit8 v11, v11, 0x1

    goto :goto_274

    .line 613
    :cond_292
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AVM_DUMP: --- cameraManager get/setCmdControlParameters methods ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 614
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2b4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2db

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Method;

    .line 615
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AVM_DUMP: CMETHOD "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v2}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->buildMethodSig(Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2da
    .catch Ljava/lang/Exception; {:try_start_263 .. :try_end_2da} :catch_2dc

    .line 616
    goto :goto_2b4

    .line 619
    :cond_2db
    goto :goto_2f3

    .line 617
    :catch_2dc
    move-exception v0

    .line 618
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AVM_DUMP: enumerate cameraManager methods failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 621
    :goto_2f3
    const-string v0, "AVM_DUMP: === dump AVM Parameters end ==="

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 622
    const-string v0, "dump \u5b8c\u6210\uff0c\u89c1 logcat (tag=CameraAssist AVM_DUMP)"

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 623
    return-void
.end method

.method private static facingName(I)Ljava/lang/String;
    .registers 1

    .line 249
    packed-switch p0, :pswitch_data_10

    .line 257
    const-string p0, "\u672a\u77e5"

    return-object p0

    .line 255
    :pswitch_6
    const-string p0, "\u5916\u7f6e"

    return-object p0

    .line 253
    :pswitch_9
    const-string p0, "\u540e\u7f6e"

    return-object p0

    .line 251
    :pswitch_c
    const-string p0, "\u524d\u7f6e"

    return-object p0

    nop

    :pswitch_data_10
    .packed-switch 0x0
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private static findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .line 787
    nop

    :goto_1
    if-eqz p0, :cond_e

    .line 789
    :try_start_3
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_7
    .catch Ljava/lang/NoSuchFieldException; {:try_start_3 .. :try_end_7} :catch_8

    return-object p0

    .line 790
    :catch_8
    move-exception v0

    .line 787
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_1

    .line 793
    :cond_e
    const/4 p0, 0x0

    return-object p0
.end method

.method private initWindow(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 238
    if-eqz p3, :cond_30

    .line 239
    iput-object p3, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraId:Ljava/lang/String;

    .line 240
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->etCamId:Landroid/widget/EditText;

    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 241
    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->tvInfo:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " cameraId="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "\n"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4f

    .line 243
    :cond_30
    const/4 p3, 0x0

    iput-object p3, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraId:Ljava/lang/String;

    .line 244
    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->tvInfo:Landroid/widget/TextView;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " cameraId: \u65e0\u53ef\u7528\u6444\u50cf\u5934\n"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 246
    :goto_4f
    return-void
.end method

.method private openCameraFor(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V
    .registers 6

    .line 320
    iget-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraId:Ljava/lang/String;

    if-nez v0, :cond_5

    return-void

    .line 321
    :cond_5
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->closeCameraFor(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V

    .line 323
    :try_start_8
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->cameraManager:Landroid/hardware/camera2/CameraManager;

    iget-object v1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraId:Ljava/lang/String;

    iget-object v2, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->deviceCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->bgHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/camera2/CameraManager;->openCamera(Ljava/lang/String;Landroid/hardware/camera2/CameraDevice$StateCallback;Landroid/os/Handler;)V
    :try_end_13
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_8 .. :try_end_13} :catch_14
    .catch Ljava/lang/SecurityException; {:try_start_8 .. :try_end_13} :catch_14

    .line 327
    goto :goto_4c

    .line 324
    :catch_14
    move-exception v0

    .line 325
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "open camera failed id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CameraAssist"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 326
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6253\u5f00\u6444\u50cf\u5934\u5931\u8d25: ID "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->cameraId:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 328
    :goto_4c
    return-void
.end method

.method private pickPreviewSize(Ljava/lang/String;)Landroid/util/Size;
    .registers 10

    .line 362
    nop

    .line 364
    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->cameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v1, p1}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v1

    .line 365
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v1, v2}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1f

    .line 366
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v1, v2}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/params/StreamConfigurationMap;

    const-class v2, Landroid/graphics/SurfaceTexture;

    .line 367
    invoke-virtual {v1, v2}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(Ljava/lang/Class;)[Landroid/util/Size;

    move-result-object p1
    :try_end_1e
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_2 .. :try_end_1e} :catch_21

    goto :goto_20

    .line 365
    :cond_1f
    move-object p1, v0

    .line 371
    :goto_20
    goto :goto_3b

    .line 369
    :catch_21
    move-exception v1

    .line 370
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "read sizes failed id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "CameraAssist"

    invoke-static {v2, p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object p1, v0

    .line 372
    :goto_3b
    if-eqz p1, :cond_96

    array-length v1, p1

    if-nez v1, :cond_41

    goto :goto_96

    .line 375
    :cond_41
    nop

    .line 376
    nop

    .line 377
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    move-object v2, v0

    :goto_47
    if-ge v3, v1, :cond_91

    aget-object v4, p1, v3

    .line 378
    if-eqz v2, :cond_61

    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v5

    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    move-result v6

    mul-int/2addr v5, v6

    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v6

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v7

    mul-int/2addr v6, v7

    if-le v5, v6, :cond_62

    .line 379
    :cond_61
    move-object v2, v4

    .line 381
    :cond_62
    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v5

    mul-int/lit8 v5, v5, 0x9

    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    move-result v6

    mul-int/lit8 v6, v6, 0x10

    sub-int/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    move-result v6

    if-gt v5, v6, :cond_8e

    .line 382
    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v5

    const/16 v6, 0x780

    if-gt v5, v6, :cond_8e

    .line 383
    if-eqz v0, :cond_8d

    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v6

    if-le v5, v6, :cond_8e

    .line 384
    :cond_8d
    move-object v0, v4

    .line 377
    :cond_8e
    add-int/lit8 v3, v3, 0x1

    goto :goto_47

    .line 388
    :cond_91
    if-eqz v0, :cond_94

    goto :goto_95

    :cond_94
    move-object v0, v2

    :goto_95
    return-object v0

    .line 373
    :cond_96
    :goto_96
    new-instance p1, Landroid/util/Size;

    const/16 v0, 0x500

    const/16 v1, 0x2d0

    invoke-direct {p1, v0, v1}, Landroid/util/Size;-><init>(II)V

    return-object p1
.end method

.method private setAvmButtonActive(Landroid/widget/Button;Z)V
    .registers 3

    .line 804
    if-nez p1, :cond_3

    return-void

    .line 805
    :cond_3
    if-eqz p2, :cond_11

    .line 806
    const p2, 0x7f020001

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 807
    const/16 p2, -0x2676

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setTextColor(I)V

    goto :goto_1a

    .line 809
    :cond_11
    const/high16 p2, 0x7f020000

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 810
    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setTextColor(I)V

    .line 812
    :goto_1a
    return-void
.end method

.method private startTest()V
    .registers 16

    .line 174
    const-string v0, "?"

    const-string v1, "CameraAssist"

    const/4 v2, 0x0

    :try_start_5
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->cameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v3}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->cameraIds:[Ljava/lang/String;
    :try_end_d
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_5 .. :try_end_d} :catch_e

    .line 178
    goto :goto_18

    .line 175
    :catch_e
    move-exception v3

    .line 176
    const-string v4, "getCameraIdList failed"

    invoke-static {v1, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 177
    new-array v3, v2, [Ljava/lang/String;

    iput-object v3, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->cameraIds:[Ljava/lang/String;

    .line 180
    :goto_18
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->camInfos:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 181
    move v3, v2

    :goto_1e
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->cameraIds:[Ljava/lang/String;

    array-length v5, v4

    if-ge v3, v5, :cond_c9

    .line 182
    aget-object v4, v4, v3

    .line 184
    const/4 v5, -0x1

    :try_start_26
    iget-object v6, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->cameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v6, v4}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v6

    .line 185
    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v6, v7}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    .line 186
    if-nez v7, :cond_38

    move v7, v5

    goto :goto_3c

    :cond_38
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 187
    :goto_3c
    nop

    .line 188
    sget-object v8, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v6, v8}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_98

    .line 189
    sget-object v8, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v6, v8}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/hardware/camera2/params/StreamConfigurationMap;

    const-class v8, Landroid/graphics/SurfaceTexture;

    .line 190
    invoke-virtual {v6, v8}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(Ljava/lang/Class;)[Landroid/util/Size;

    move-result-object v6

    .line 191
    if-eqz v6, :cond_98

    array-length v8, v6

    if-lez v8, :cond_98

    .line 192
    aget-object v8, v6, v2

    .line 193
    array-length v9, v6

    move v10, v2

    :goto_5c
    if-ge v10, v9, :cond_78

    aget-object v11, v6, v10

    .line 194
    invoke-virtual {v11}, Landroid/util/Size;->getWidth()I

    move-result v12

    invoke-virtual {v11}, Landroid/util/Size;->getHeight()I

    move-result v13

    mul-int/2addr v12, v13

    invoke-virtual {v8}, Landroid/util/Size;->getWidth()I

    move-result v13

    invoke-virtual {v8}, Landroid/util/Size;->getHeight()I

    move-result v14

    mul-int/2addr v13, v14

    if-le v12, v13, :cond_75

    .line 195
    move-object v8, v11

    .line 193
    :cond_75
    add-int/lit8 v10, v10, 0x1

    goto :goto_5c

    .line 198
    :cond_78
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8}, Landroid/util/Size;->getWidth()I

    move-result v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, "x"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v8}, Landroid/util/Size;->getHeight()I

    move-result v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_99

    .line 201
    :cond_98
    move-object v6, v0

    :goto_99
    iget-object v8, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->camInfos:Ljava/util/List;

    new-instance v9, Lcom/xiaopeng/qa/camera/CameraTestActivity$CamInfo;

    invoke-direct {v9, v4, v7, v6}, Lcom/xiaopeng/qa/camera/CameraTestActivity$CamInfo;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_a3
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_26 .. :try_end_a3} :catch_a4

    .line 205
    goto :goto_c5

    .line 202
    :catch_a4
    move-exception v6

    .line 203
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "read characteristics failed id="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 204
    iget-object v6, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->camInfos:Ljava/util/List;

    new-instance v7, Lcom/xiaopeng/qa/camera/CameraTestActivity$CamInfo;

    invoke-direct {v7, v4, v5, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity$CamInfo;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 181
    :goto_c5
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1e

    .line 209
    :cond_c9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u53ef\u7528 cameraId: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 210
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->cameraIds:[Ljava/lang/String;

    array-length v1, v1

    if-nez v1, :cond_db

    .line 211
    const-string v1, "\u65e0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_12d

    .line 213
    :cond_db
    move v1, v2

    :goto_dc
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->camInfos:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_12d

    .line 214
    if-lez v1, :cond_eb

    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    :cond_eb
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->camInfos:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/xiaopeng/qa/camera/CameraTestActivity$CamInfo;

    iget-object v3, v3, Lcom/xiaopeng/qa/camera/CameraTestActivity$CamInfo;->id:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 216
    const-string v4, "("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->camInfos:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/xiaopeng/qa/camera/CameraTestActivity$CamInfo;

    iget v4, v4, Lcom/xiaopeng/qa/camera/CameraTestActivity$CamInfo;->facing:I

    invoke-static {v4}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->facingName(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 217
    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->camInfos:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/xiaopeng/qa/camera/CameraTestActivity$CamInfo;

    iget-object v4, v4, Lcom/xiaopeng/qa/camera/CameraTestActivity$CamInfo;->maxSize:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 213
    add-int/lit8 v1, v1, 0x1

    goto :goto_dc

    .line 220
    :cond_12d
    :goto_12d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 223
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->cameraIds:[Ljava/lang/String;

    array-length v3, v1

    if-lez v3, :cond_139

    aget-object v2, v1, v2

    goto :goto_13a

    :cond_139
    const/4 v2, 0x0

    .line 224
    :goto_13a
    array-length v3, v1

    const/4 v4, 0x1

    if-le v3, v4, :cond_141

    aget-object v1, v1, v4

    goto :goto_142

    :cond_141
    move-object v1, v2

    .line 226
    :goto_142
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->leftWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    const-string v5, "\u5de6\u7a97"

    invoke-direct {p0, v3, v5, v2, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->initWindow(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->rightWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    const-string v5, "\u53f3\u7a97"

    invoke-direct {p0, v3, v5, v1, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->initWindow(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    if-eqz v2, :cond_158

    .line 230
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->leftWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->openCameraFor(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V

    goto :goto_161

    .line 232
    :cond_158
    const-string v0, "\u672a\u53d1\u73b0\u53ef\u7528\u6444\u50cf\u5934"

    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 234
    :goto_161
    return-void
.end method

.method private switchAvmView(ILjava/lang/String;)V
    .registers 10

    .line 629
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AVM: \u8bf7\u6c42\u5207\u6362\u89c6\u89d2 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (display-mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "CameraAssist"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 630
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->callGetCmdControlParameters()Ljava/lang/Object;

    move-result-object v0

    .line 631
    const/4 v4, 0x1

    if-nez v0, :cond_55

    .line 632
    const-string p1, "AVM: getCmdControlParameters \u8fd4\u56de null/\u8c03\u7528\u5931\u8d25\uff0c\u672c\u673a\u53ef\u80fd\u65e0 AVM \u63a5\u53e3\uff08\u624b\u673a\u5c5e\u9884\u671f\uff09"

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 633
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "AVM \u63a5\u53e3\u4e0d\u53ef\u7528\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\uff08\u624b\u673a\u65e0\u6b64\u63a5\u53e3\u5c5e\u9884\u671f\uff09"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 634
    return-void

    .line 636
    :cond_55
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "AVM: \u53d6\u5f97\u53c2\u6570\u5bf9\u8c61 class="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 638
    invoke-direct {p0, v0, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->writeAvmDisplayMode(Ljava/lang/Object;I)Z

    move-result v5

    .line 639
    if-nez v5, :cond_99

    .line 640
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "AVM: \u4e09\u4f18\u5148\u7ea7\u5199\u5165\u5747\u5931\u8d25\uff0c\u65e0\u6cd5\u5199\u5165 display-mode="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 641
    const-string p1, "AVM \u53c2\u6570\u5199\u5165\u5931\u8d25\uff08\u89c1\u65e5\u5fd7\uff09"

    invoke-static {p0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 642
    return-void

    .line 645
    :cond_99
    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->callSetCmdControlParameters(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e1

    .line 646
    iput p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->currentAvmMode:I

    .line 647
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->updateAvmButtons()V

    .line 648
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "AVM: \u5207\u6362\u6210\u529f -> "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 649
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5df2\u5207\u6362 AVM \u89c6\u89d2\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_ef

    .line 651
    :cond_e1
    const-string p1, "AVM: setCmdControlParameters \u8c03\u7528\u5931\u8d25"

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 652
    const-string p1, "AVM \u4e0b\u53d1\u5931\u8d25\uff08\u89c1\u65e5\u5fd7\uff09"

    invoke-static {p0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 654
    :goto_ef
    return-void
.end method

.method private switchCustomAvmView()V
    .registers 4

    .line 513
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->etAvmCustom:Landroid/widget/EditText;

    if-nez v0, :cond_5

    return-void

    .line 514
    :cond_5
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 515
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 516
    const-string v0, "\u8bf7\u8f93\u5165 display-mode \u6574\u6570\u503c"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 517
    return-void

    .line 520
    :cond_22
    :try_start_22
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 521
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u81ea\u5b9a\u4e49\u89c6\u89d2\uff08display-mode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->switchAvmView(ILjava/lang/String;)V
    :try_end_42
    .catch Ljava/lang/NumberFormatException; {:try_start_22 .. :try_end_42} :catch_43

    .line 524
    goto :goto_4e

    .line 522
    :catch_43
    move-exception v0

    .line 523
    const-string v0, "\u8f93\u5165\u65e0\u6548\uff0c\u8bf7\u8f93\u5165\u6574\u6570 display-mode"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 525
    :goto_4e
    return-void
.end method

.method private varargs tryInvokeSet(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Z
    .registers 6

    .line 732
    const-string v0, "CameraAssist"

    :try_start_2
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->cameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {p1, v1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 733
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AVM: setCmdControlParameters \u547d\u4e2d\u91cd\u8f7d "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->buildMethodSig(Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_21} :catch_23

    .line 734
    const/4 p1, 0x1

    return p1

    .line 735
    :catch_23
    move-exception p2

    .line 736
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AVM: setCmdControlParameters \u91cd\u8f7d "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->buildMethodSig(Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u8c03\u7528\u5931\u8d25: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 738
    const/4 p1, 0x0

    return p1
.end method

.method private updateAvmButtons()V
    .registers 6

    .line 798
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->btnAvm3d:Landroid/widget/Button;

    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->currentAvmMode:I

    const/4 v2, 0x4

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v1, v2, :cond_b

    move v1, v3

    goto :goto_c

    :cond_b
    move v1, v4

    :goto_c
    invoke-direct {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->setAvmButtonActive(Landroid/widget/Button;Z)V

    .line 799
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->btnAvmFront:Landroid/widget/Button;

    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->currentAvmMode:I

    const/16 v2, 0x10

    if-ne v1, v2, :cond_19

    move v1, v3

    goto :goto_1a

    :cond_19
    move v1, v4

    :goto_1a
    invoke-direct {p0, v0, v1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->setAvmButtonActive(Landroid/widget/Button;Z)V

    .line 800
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->btnAvm360:Landroid/widget/Button;

    iget v1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->currentAvmMode:I

    const/16 v2, 0x15

    if-ne v1, v2, :cond_26

    goto :goto_27

    :cond_26
    move v3, v4

    :goto_27
    invoke-direct {p0, v0, v3}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->setAvmButtonActive(Landroid/widget/Button;Z)V

    .line 801
    return-void
.end method

.method private writeAvmDisplayMode(Ljava/lang/Object;I)Z
    .registers 12

    .line 753
    const-string v0, "display-mode"

    const-string v1, "CameraAssist"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 756
    const/4 v3, 0x0

    const/4 v4, 0x1

    :try_start_a
    const-string v5, "setAvmDisplayMode"

    new-array v6, v4, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v3

    invoke-virtual {v2, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 757
    new-array v6, v4, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v3

    invoke-virtual {v5, p1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 758
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "AVM: \u4f18\u5148\u7ea71 setAvmDisplayMode(int) \u8c03\u7528\u6210\u529f = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_37} :catch_38

    .line 759
    return v4

    .line 760
    :catch_38
    move-exception v5

    .line 761
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "AVM: \u4f18\u5148\u7ea71 setAvmDisplayMode(int) \u5931\u8d25: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 765
    const/4 v5, 0x2

    :try_start_50
    const-string v6, "set"

    new-array v7, v5, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    aput-object v8, v7, v3

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v4

    invoke-virtual {v2, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 766
    new-array v7, v5, [Ljava/lang/Object;

    aput-object v0, v7, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v4

    invoke-virtual {v6, p1, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 767
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "AVM: \u4f18\u5148\u7ea72 set(String,int) \u8c03\u7528\u6210\u529f display-mode="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_83
    .catch Ljava/lang/Exception; {:try_start_50 .. :try_end_83} :catch_84

    .line 768
    return v4

    .line 769
    :catch_84
    move-exception v6

    .line 770
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "AVM: \u4f18\u5148\u7ea72 set(String,int) \u5931\u8d25: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 774
    :try_start_9b
    const-string v6, "put"

    new-array v7, v5, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    aput-object v8, v7, v3

    const-class v8, Ljava/lang/String;

    aput-object v8, v7, v4

    invoke-virtual {v2, v6, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 775
    invoke-virtual {v2, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 776
    new-array v5, v5, [Ljava/lang/Object;

    aput-object v0, v5, v3

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v5, v4

    invoke-virtual {v2, p1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 777
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "AVM: \u4f18\u5148\u7ea73 \u79c1\u6709 put(String,String) \u8c03\u7528\u6210\u529f display-mode="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d1
    .catch Ljava/lang/Exception; {:try_start_9b .. :try_end_d1} :catch_d2

    .line 778
    return v4

    .line 779
    :catch_d2
    move-exception p1

    .line 780
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "AVM: \u4f18\u5148\u7ea73 \u79c1\u6709 put(String,String) \u5931\u8d25: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 782
    return v3
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 263
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 264
    const v0, 0x7f030004

    if-ne p1, v0, :cond_10

    .line 265
    const/4 p1, 0x4

    const-string v0, "3D \u73af\u89c6"

    invoke-direct {p0, p1, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->switchAvmView(ILjava/lang/String;)V

    goto :goto_5e

    .line 266
    :cond_10
    const v0, 0x7f030006

    if-ne p1, v0, :cond_1d

    .line 267
    const/16 p1, 0x10

    const-string v0, "2D \u524d\u89c6"

    invoke-direct {p0, p1, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->switchAvmView(ILjava/lang/String;)V

    goto :goto_5e

    .line 268
    :cond_1d
    const v0, 0x7f030003

    if-ne p1, v0, :cond_2a

    .line 269
    const/16 p1, 0x15

    const-string v0, "360 \u4e09\u5206\u5c4f"

    invoke-direct {p0, p1, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->switchAvmView(ILjava/lang/String;)V

    goto :goto_5e

    .line 270
    :cond_2a
    const v0, 0x7f030005

    if-ne p1, v0, :cond_33

    .line 271
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->switchCustomAvmView()V

    goto :goto_5e

    .line 272
    :cond_33
    const v0, 0x7f030012

    if-ne p1, v0, :cond_3c

    .line 273
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->dumpAvmParameters()V

    goto :goto_5e

    .line 274
    :cond_3c
    const v0, 0x7f030001

    if-ne p1, v0, :cond_49

    .line 275
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->leftWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    const-string v0, "\u5de6\u7a97"

    invoke-direct {p0, p1, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->applyCameraId(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;Ljava/lang/String;)V

    goto :goto_5e

    .line 276
    :cond_49
    const v0, 0x7f030002

    if-ne p1, v0, :cond_56

    .line 277
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->rightWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    const-string v0, "\u53f3\u7a97"

    invoke-direct {p0, p1, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->applyCameraId(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;Ljava/lang/String;)V

    goto :goto_5e

    .line 278
    :cond_56
    const v0, 0x7f030007

    if-ne p1, v0, :cond_5e

    .line 279
    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->finish()V

    .line 281
    :cond_5e
    :goto_5e
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 103
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 104
    const-string p1, "CameraAssist"

    const-string v0, "CameraTestActivity onCreate (v1.54 beta2 dual preview)"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    const/high16 p1, 0x7f040000

    invoke-virtual {p0, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->setContentView(I)V

    .line 106
    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 108
    const p1, 0x7f030007

    invoke-virtual {p0, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->btnBack:Landroid/widget/Button;

    .line 109
    const p1, 0x7f030004

    invoke-virtual {p0, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->btnAvm3d:Landroid/widget/Button;

    .line 110
    const p1, 0x7f030006

    invoke-virtual {p0, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->btnAvmFront:Landroid/widget/Button;

    .line 111
    const p1, 0x7f030003

    invoke-virtual {p0, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->btnAvm360:Landroid/widget/Button;

    .line 112
    const p1, 0x7f030012

    invoke-virtual {p0, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->btnDumpAvm:Landroid/widget/Button;

    .line 113
    const p1, 0x7f030029

    invoke-virtual {p0, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->etAvmCustom:Landroid/widget/EditText;

    .line 114
    const p1, 0x7f030005

    invoke-virtual {p0, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->btnAvmCustom:Landroid/widget/Button;

    .line 117
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->leftWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    const v0, 0x7f03003d

    invoke-virtual {p0, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/TextureView;

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->textureView:Landroid/view/TextureView;

    .line 118
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->leftWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    const v0, 0x7f030040

    invoke-virtual {p0, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->tvInfo:Landroid/widget/TextView;

    .line 119
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->leftWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    const v0, 0x7f03002a

    invoke-virtual {p0, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->etCamId:Landroid/widget/EditText;

    .line 120
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->leftWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    const v0, 0x7f030001

    invoke-virtual {p0, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->btnApply:Landroid/widget/Button;

    .line 122
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->rightWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    const v0, 0x7f03003e

    invoke-virtual {p0, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/TextureView;

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->textureView:Landroid/view/TextureView;

    .line 123
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->rightWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    const v0, 0x7f030041

    invoke-virtual {p0, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->tvInfo:Landroid/widget/TextView;

    .line 124
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->rightWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    const v0, 0x7f03002b

    invoke-virtual {p0, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->etCamId:Landroid/widget/EditText;

    .line 125
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->rightWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    const v0, 0x7f030002

    invoke-virtual {p0, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->btnApply:Landroid/widget/Button;

    .line 127
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->btnBack:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 128
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->btnAvm3d:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 129
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->btnAvmFront:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->btnAvm360:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->btnDumpAvm:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->btnAvmCustom:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 133
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->leftWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->btnApply:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 134
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->rightWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->btnApply:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 135
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->updateAvmButtons()V

    .line 137
    const-string p1, "camera"

    invoke-virtual {p0, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/camera2/CameraManager;

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->cameraManager:Landroid/hardware/camera2/CameraManager;

    .line 138
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "camera-test"

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->bgThread:Landroid/os/HandlerThread;

    .line 139
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 140
    new-instance p1, Landroid/os/Handler;

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->bgThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->bgHandler:Landroid/os/Handler;

    .line 143
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->leftWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    new-instance v0, Lcom/xiaopeng/qa/camera/CameraTestActivity$SurfaceTextureListener;

    invoke-direct {v0, p0, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity$SurfaceTextureListener;-><init>(Lcom/xiaopeng/qa/camera/CameraTestActivity;Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->surfaceListener:Lcom/xiaopeng/qa/camera/CameraTestActivity$SurfaceTextureListener;

    .line 144
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->rightWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    new-instance v0, Lcom/xiaopeng/qa/camera/CameraTestActivity$SurfaceTextureListener;

    invoke-direct {v0, p0, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity$SurfaceTextureListener;-><init>(Lcom/xiaopeng/qa/camera/CameraTestActivity;Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->surfaceListener:Lcom/xiaopeng/qa/camera/CameraTestActivity$SurfaceTextureListener;

    .line 145
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->leftWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->textureView:Landroid/view/TextureView;

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->leftWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->surfaceListener:Lcom/xiaopeng/qa/camera/CameraTestActivity$SurfaceTextureListener;

    invoke-virtual {p1, v0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 146
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->rightWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    iget-object p1, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->textureView:Landroid/view/TextureView;

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->rightWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->surfaceListener:Lcom/xiaopeng/qa/camera/CameraTestActivity$SurfaceTextureListener;

    invoke-virtual {p1, v0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 147
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->leftWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    new-instance v0, Lcom/xiaopeng/qa/camera/CameraTestActivity$DeviceStateCallback;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->leftWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    invoke-direct {v0, p0, v1}, Lcom/xiaopeng/qa/camera/CameraTestActivity$DeviceStateCallback;-><init>(Lcom/xiaopeng/qa/camera/CameraTestActivity;Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->deviceCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

    .line 148
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->rightWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    new-instance v0, Lcom/xiaopeng/qa/camera/CameraTestActivity$DeviceStateCallback;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->rightWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    invoke-direct {v0, p0, v1}, Lcom/xiaopeng/qa/camera/CameraTestActivity$DeviceStateCallback;-><init>(Lcom/xiaopeng/qa/camera/CameraTestActivity;Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V

    iput-object v0, p1, Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;->deviceCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

    .line 150
    const-string p1, "android.permission.CAMERA"

    invoke-virtual {p0, p1}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_16f

    .line 152
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0xc8

    invoke-virtual {p0, p1, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_172

    .line 154
    :cond_16f
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->startTest()V

    .line 156
    :goto_172
    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 816
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->leftWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->closeCameraFor(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V

    .line 817
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->rightWindow:Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->closeCameraFor(Lcom/xiaopeng/qa/camera/CameraTestActivity$PreviewWindow;)V

    .line 818
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity;->bgThread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_11

    .line 819
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 821
    :cond_11
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 822
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 5

    .line 160
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 161
    const/16 p2, 0xc8

    if-ne p1, p2, :cond_24

    .line 162
    array-length p1, p3

    const/4 p2, 0x1

    const/4 v0, 0x0

    if-lez p1, :cond_11

    aget p1, p3, v0

    if-nez p1, :cond_11

    move v0, p2

    .line 164
    :cond_11
    if-eqz v0, :cond_16

    const-string p1, "\u76f8\u673a\u6743\u9650\u5df2\u6388\u4e88"

    goto :goto_18

    :cond_16
    const-string p1, "\u76f8\u673a\u6743\u9650\u88ab\u62d2\u7edd"

    :goto_18
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 165
    if-eqz v0, :cond_24

    .line 166
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/CameraTestActivity;->startTest()V

    .line 169
    :cond_24
    return-void
.end method
