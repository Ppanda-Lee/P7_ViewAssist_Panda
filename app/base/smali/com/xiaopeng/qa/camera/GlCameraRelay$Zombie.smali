.class final Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;
.super Ljava/lang/Object;
.source "GlCameraRelay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaopeng/qa/camera/GlCameraRelay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Zombie"
.end annotation


# instance fields
.field ineffectiveCounted:Z

.field final o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

.field final sinceMs:J

.field final surfaceReleased:Z


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;JZ)V
    .registers 6

    .line 268
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 266
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->ineffectiveCounted:Z

    .line 269
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    .line 270
    iput-wide p2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->sinceMs:J

    .line 271
    iput-boolean p4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Zombie;->surfaceReleased:Z

    .line 272
    return-void
.end method
