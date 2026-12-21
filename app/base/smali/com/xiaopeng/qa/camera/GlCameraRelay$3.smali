.class Lcom/xiaopeng/qa/camera/GlCameraRelay$3;
.super Ljava/lang/Object;
.source "GlCameraRelay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/GlCameraRelay;->detachOutput(Ljava/lang/String;Landroid/graphics/SurfaceTexture;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$st:Landroid/graphics/SurfaceTexture;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/GlCameraRelay;Ljava/lang/String;Landroid/graphics/SurfaceTexture;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 453
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$3;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    iput-object p2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$3;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$3;->val$st:Landroid/graphics/SurfaceTexture;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 456
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$3;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # getter for: Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$500(Lcom/xiaopeng/qa/camera/GlCameraRelay;)Ljava/util/LinkedHashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$3;->val$key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    .line 457
    if-eqz v0, :cond_2c

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$3;->val$st:Landroid/graphics/SurfaceTexture;

    if-eqz v1, :cond_1c

    iget-object v1, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->texture:Landroid/graphics/SurfaceTexture;

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$3;->val$st:Landroid/graphics/SurfaceTexture;

    if-ne v1, v2, :cond_2c

    .line 458
    :cond_1c
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$3;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # getter for: Lcom/xiaopeng/qa/camera/GlCameraRelay;->outputs:Ljava/util/LinkedHashMap;
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$500(Lcom/xiaopeng/qa/camera/GlCameraRelay;)Ljava/util/LinkedHashMap;

    move-result-object v1

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$3;->val$key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 461
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$3;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # invokes: Lcom/xiaopeng/qa/camera/GlCameraRelay;->destroyOutput(Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V
    invoke-static {v1, v0}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$600(Lcom/xiaopeng/qa/camera/GlCameraRelay;Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V

    .line 463
    :cond_2c
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$3;->val$st:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_35

    .line 465
    :try_start_30
    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_34

    .line 467
    goto :goto_35

    .line 466
    :catchall_34
    move-exception v0

    .line 469
    :cond_35
    :goto_35
    return-void
.end method
