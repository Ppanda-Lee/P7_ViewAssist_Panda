.class Lcom/xiaopeng/qa/camera/GlCameraRelay$4;
.super Ljava/lang/Object;
.source "GlCameraRelay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/GlCameraRelay;->release()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/GlCameraRelay;)V
    .registers 2

    .line 480
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$4;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 484
    :try_start_0
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$4;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # invokes: Lcom/xiaopeng/qa/camera/GlCameraRelay;->releaseGl()V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$700(Lcom/xiaopeng/qa/camera/GlCameraRelay;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 487
    goto :goto_e

    .line 485
    :catchall_6
    move-exception v0

    .line 486
    const-string v1, "CameraRelay"

    const-string v2, "releaseGl failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 488
    :goto_e
    return-void
.end method
