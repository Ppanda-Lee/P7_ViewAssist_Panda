.class Lcom/xiaopeng/qa/camera/GlCameraRelay$6;
.super Ljava/lang/Object;
.source "GlCameraRelay.java"

# interfaces
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/GlCameraRelay;->initGl()V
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

    .line 578
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$6;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .registers 2

    .line 581
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$6;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # invokes: Lcom/xiaopeng/qa/camera/GlCameraRelay;->drawFrame()V
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$800(Lcom/xiaopeng/qa/camera/GlCameraRelay;)V

    .line 582
    return-void
.end method
