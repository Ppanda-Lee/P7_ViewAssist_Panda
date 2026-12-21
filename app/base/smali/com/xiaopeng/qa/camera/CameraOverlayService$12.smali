.class Lcom/xiaopeng/qa/camera/CameraOverlayService$12;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->setupSlotPInteraction(Landroid/view/View;)V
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

    .line 2175
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$12;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2176
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$12;->lastTap:J

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 11

    .line 2181
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 p2, 0x0

    if-nez p1, :cond_4b

    .line 2183
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$12;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPShown:Z
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$4900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result p1

    const-wide/16 v0, 0x0

    if-nez p1, :cond_14

    .line 2184
    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$12;->lastTap:J

    .line 2185
    return p2

    .line 2187
    :cond_14
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 2188
    iget-wide v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$12;->lastTap:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x190

    cmp-long p1, v4, v6

    if-gez p1, :cond_49

    .line 2189
    iput-wide v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$12;->lastTap:J

    .line 2190
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$12;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_37

    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$12;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->direction:Ljava/lang/String;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;

    move-result-object p1

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->normSide(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5200(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_3d

    :cond_37
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$12;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->slotPSide:Ljava/lang/String;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;

    move-result-object p1

    .line 2191
    :goto_3d
    const/4 v0, 0x1

    if-nez p1, :cond_41

    return v0

    .line 2192
    :cond_41
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$12;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    const-string v2, "P"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->openSlotEditor(Ljava/lang/String;Ljava/lang/String;Z)V
    invoke-static {v1, v2, p1, p2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$5300(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2193
    return v0

    .line 2195
    :cond_49
    iput-wide v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$12;->lastTap:J

    .line 2198
    :cond_4b
    return p2
.end method
