.class Lcom/xiaopeng/qa/camera/GlCameraRelay$2;
.super Ljava/lang/Object;
.source "GlCameraRelay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/GlCameraRelay;->setOutputs(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

.field final synthetic val$copy:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/GlCameraRelay;Ljava/util/ArrayList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 436
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$2;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    iput-object p2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$2;->val$copy:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 440
    :try_start_0
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$2;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$2;->val$copy:Ljava/util/ArrayList;

    # invokes: Lcom/xiaopeng/qa/camera/GlCameraRelay;->applyOutputs(Ljava/util/ArrayList;)V
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$400(Lcom/xiaopeng/qa/camera/GlCameraRelay;Ljava/util/ArrayList;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    .line 443
    goto :goto_10

    .line 441
    :catchall_8
    move-exception v0

    .line 442
    const-string v1, "CameraRelay"

    const-string v2, "applyOutputs failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 444
    :goto_10
    return-void
.end method
