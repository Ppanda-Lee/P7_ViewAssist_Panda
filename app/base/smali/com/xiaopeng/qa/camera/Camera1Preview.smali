.class public Lcom/xiaopeng/qa/camera/Camera1Preview;
.super Ljava/lang/Object;
.source "Camera1Preview.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "Camera1Preview"


# instance fields
.field private camera:Landroid/hardware/Camera;

.field private final height:I

.field private final target:Landroid/graphics/SurfaceTexture;

.field private final width:I


# direct methods
.method public constructor <init>(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->target:Landroid/graphics/SurfaceTexture;

    .line 26
    iput p2, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->width:I

    .line 27
    iput p3, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->height:I

    .line 28
    return-void
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 65
    :try_start_0
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->camera:Landroid/hardware/Camera;

    if-eqz v0, :cond_c

    .line 66
    invoke-virtual {v0}, Landroid/hardware/Camera;->stopPreview()V

    .line 67
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->camera:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->release()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    .line 70
    :cond_c
    goto :goto_e

    .line 69
    :catch_d
    move-exception v0

    .line 71
    :goto_e
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->camera:Landroid/hardware/Camera;

    .line 72
    return-void
.end method

.method public open()Z
    .registers 6

    .line 33
    const-string v0, "Camera1Preview"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {}, Landroid/hardware/Camera;->open()Landroid/hardware/Camera;

    move-result-object v2

    iput-object v2, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->camera:Landroid/hardware/Camera;

    .line 34
    if-nez v2, :cond_11

    .line 35
    const-string v2, "Camera.open() \u8fd4\u56de null"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    return v1

    .line 38
    :cond_11
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->target:Landroid/graphics/SurfaceTexture;

    if-eqz v2, :cond_23

    .line 39
    iget v3, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->width:I

    iget v4, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->height:I

    invoke-virtual {v2, v3, v4}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 40
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->camera:Landroid/hardware/Camera;

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->target:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v2, v3}, Landroid/hardware/Camera;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V

    .line 42
    :cond_23
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->camera:Landroid/hardware/Camera;

    invoke-virtual {v2}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v2
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_29} :catch_69

    .line 43
    if-eqz v2, :cond_39

    .line 46
    :try_start_2b
    iget v3, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->width:I

    iget v4, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->height:I

    invoke-virtual {v2, v3, v4}, Landroid/hardware/Camera$Parameters;->setPreviewSize(II)V

    .line 47
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->camera:Landroid/hardware/Camera;

    invoke-virtual {v3, v2}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_37} :catch_38

    .line 49
    goto :goto_39

    .line 48
    :catch_38
    move-exception v2

    .line 51
    :cond_39
    :goto_39
    :try_start_39
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->camera:Landroid/hardware/Camera;

    invoke-virtual {v2, v1}, Landroid/hardware/Camera;->setDisplayOrientation(I)V

    .line 52
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->camera:Landroid/hardware/Camera;

    invoke-virtual {v2}, Landroid/hardware/Camera;->startPreview()V

    .line 53
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Camera1 \u9884\u89c8\u5df2\u542f\u52a8 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->width:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/xiaopeng/qa/camera/Camera1Preview;->height:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_67} :catch_69

    .line 54
    const/4 v0, 0x1

    return v0

    .line 55
    :catch_69
    move-exception v2

    .line 56
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Camera1 \u6253\u5f00\u5931\u8d25: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    invoke-virtual {p0}, Lcom/xiaopeng/qa/camera/Camera1Preview;->close()V

    .line 58
    return v1
.end method
