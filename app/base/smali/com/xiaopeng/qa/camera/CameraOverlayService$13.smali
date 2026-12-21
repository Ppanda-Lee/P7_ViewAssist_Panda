.class Lcom/xiaopeng/qa/camera/CameraOverlayService$13;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->setupSlotSInteraction(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private lastTap:J

.field final synthetic this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V
    .registers 4

    .line 2206
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$13;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2207
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$13;->lastTap:J

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 11

    .line 2212
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 p2, 0x0

    if-nez p1, :cond_40

    .line 2214
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$13;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSShown:Z
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result p1

    const-wide/16 v0, 0x0

    if-nez p1, :cond_14

    .line 2215
    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$13;->lastTap:J

    .line 2216
    return p2

    .line 2218
    :cond_14
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 2219
    iget-wide v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$13;->lastTap:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x190

    cmp-long p1, v4, v6

    if-gez p1, :cond_3e

    .line 2220
    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$13;->lastTap:J

    .line 2221
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$13;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSSide:Ljava/lang/String;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2f

    const-string p1, "RIGHT"

    goto :goto_35

    :cond_2f
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$13;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotSSide:Ljava/lang/String;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;

    move-result-object p1

    .line 2222
    :goto_35
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$13;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v1, "S"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->openSlotEditor(Ljava/lang/String;Ljava/lang/String;Z)V
    invoke-static {v0, v1, p1, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5300(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2223
    const/4 p1, 0x1

    return p1

    .line 2225
    :cond_3e
    iput-wide v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$13;->lastTap:J

    .line 2228
    :cond_40
    return p2
.end method
