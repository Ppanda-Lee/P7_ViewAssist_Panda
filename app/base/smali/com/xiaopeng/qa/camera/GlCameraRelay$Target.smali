.class public final Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;
.super Ljava/lang/Object;
.source "GlCameraRelay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaopeng/qa/camera/GlCameraRelay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Target"
.end annotation


# instance fields
.field public final key:Ljava/lang/String;

.field public volatile paused:Z

.field public final surface:Landroid/view/Surface;

.field public final texture:Landroid/graphics/SurfaceTexture;


# direct methods
.method private constructor <init>(Ljava/lang/String;Landroid/graphics/SurfaceTexture;Landroid/view/Surface;)V
    .registers 5

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->paused:Z

    .line 90
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    .line 91
    iput-object p2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->texture:Landroid/graphics/SurfaceTexture;

    .line 92
    iput-object p3, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->surface:Landroid/view/Surface;

    .line 93
    return-void
.end method

.method public static ofSurface(Ljava/lang/String;Landroid/view/Surface;)Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;
    .registers 4

    .line 100
    const/4 v0, 0x0

    if-nez p1, :cond_4

    goto :goto_a

    :cond_4
    new-instance v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    invoke-direct {v1, p0, v0, p1}, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;-><init>(Ljava/lang/String;Landroid/graphics/SurfaceTexture;Landroid/view/Surface;)V

    move-object v0, v1

    :goto_a
    return-object v0
.end method

.method public static ofTexture(Ljava/lang/String;Landroid/graphics/SurfaceTexture;)Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;
    .registers 4

    .line 96
    const/4 v0, 0x0

    if-nez p1, :cond_4

    goto :goto_a

    :cond_4
    new-instance v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    invoke-direct {v1, p0, p1, v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;-><init>(Ljava/lang/String;Landroid/graphics/SurfaceTexture;Landroid/view/Surface;)V

    move-object v0, v1

    :goto_a
    return-object v0
.end method


# virtual methods
.method identity()Ljava/lang/String;
    .registers 4

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->texture:Landroid/graphics/SurfaceTexture;

    if-eqz v1, :cond_2f

    .line 105
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "T"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->texture:Landroid/graphics/SurfaceTexture;

    invoke-static {v2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_48

    .line 106
    :cond_2f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "S"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->surface:Landroid/view/Surface;

    invoke-static {v2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_48
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 104
    return-object v0
.end method
