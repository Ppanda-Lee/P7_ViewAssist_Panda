.class Lcom/xiaopeng/qa/camera/CameraTestActivity$CamInfo;
.super Ljava/lang/Object;
.source "CameraTestActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaopeng/qa/camera/CameraTestActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CamInfo"
.end annotation


# instance fields
.field final facing:I

.field final id:Ljava/lang/String;

.field final maxSize:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$CamInfo;->id:Ljava/lang/String;

    .line 81
    iput p2, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$CamInfo;->facing:I

    .line 82
    iput-object p3, p0, Lcom/xiaopeng/qa/camera/CameraTestActivity$CamInfo;->maxSize:Ljava/lang/String;

    .line 83
    return-void
.end method
