.class Lcom/xiaopeng/qa/camera/CameraOverlayService$10;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->onSignalTick(Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

.field final synthetic val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1260
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iput-object p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 1263
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sideWarning:Lcom/xiaopeng/qa/camera/SideWarning;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$2300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Lcom/xiaopeng/qa/camera/SideWarning;

    move-result-object v0

    if-eqz v0, :cond_19

    .line 1264
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sideWarning:Lcom/xiaopeng/qa/camera/SideWarning;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$2300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Lcom/xiaopeng/qa/camera/SideWarning;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdShowAlways:Z
    invoke-static {v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$2400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/xiaopeng/qa/camera/SideWarning;->update(Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;Z)V

    .line 1267
    :cond_19
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-boolean v1, v1, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdLeft:Z

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->rawBsdLeft:Z
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$2502(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    .line 1268
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-boolean v1, v1, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdRight:Z

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->rawBsdRight:Z
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$2602(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    .line 1269
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->syncTurnBsdGlow()V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$2700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 1270
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1271
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget v2, v2, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->gearLevel:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_44

    .line 1272
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget v3, v3, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->gearLevel:I

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastGearForRExit:I
    invoke-static {v2, v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$2802(Lcom/xiaopeng/qa/camera/CameraOverlayService;I)I

    .line 1275
    :cond_44
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget v2, v2, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->gearLevel:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_55

    .line 1276
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->rExitSuppressMs:J
    invoke-static {v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$3000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)J

    move-result-wide v3

    add-long/2addr v0, v3

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->rExitSuppressUntilMs:J
    invoke-static {v2, v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$2902(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)J

    .line 1279
    :cond_55
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-boolean v0, v0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->factoryCameraForeground:Z

    .line 1280
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->factoryCameraActive:Z
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$3100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v1

    const-wide/16 v2, 0x1388

    const-wide/16 v4, 0x15e

    if-eq v0, v1, :cond_96

    .line 1281
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->factoryCameraActive:Z
    invoke-static {v1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$3102(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    .line 1282
    if-eqz v0, :cond_83

    .line 1283
    const-string v0, "360\u5f71\u50cf\u5728\u5c4f\uff0c\u6536\u8d77\u6253\u706f\u6d6e\u7a97\u5e76\u505c\u6295\u5c4f\uff08\u907f\u514d\u5f71\u50cf\u51b2\u7a81\uff09"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 1284
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    add-long/2addr v6, v2

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sysImgCastBlockUntilMs:J
    invoke-static {v0, v6, v7}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$3202(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)J

    .line 1285
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideAllSlots()V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$3300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 1286
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    goto :goto_96

    .line 1288
    :cond_83
    const-string v0, "360\u5f71\u50cf\u9000\u51fa\uff0c350ms \u540e\u6309\u5f53\u524d\u4fe1\u53f7\u6062\u590d\u6253\u706f\u5f71\u50cf"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 1289
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/xiaopeng/qa/camera/CameraOverlayService$10$1;

    invoke-direct {v1, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$10$1;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService$10;)V

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1312
    :cond_96
    :goto_96
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-boolean v0, v0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->narrowAssistActive:Z

    .line 1313
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowActive:Z
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$2100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v1

    const/4 v6, 0x0

    if-eq v0, v1, :cond_ed

    .line 1314
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowActive:Z
    invoke-static {v1, v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$2102(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    .line 1315
    if-eqz v0, :cond_da

    .line 1316
    const-string v0, "\u7cfb\u7edf\u5f71\u50cf\u6fc0\u6d3b\uff08\u7a84\u8def\u8f85\u52a9\uff09\uff0c\u4e24\u7a97\u6574\u4f53\u8ba9\u4f4d\u5e76\u91ca\u653e\u76f8\u673a"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 1318
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    add-long/2addr v4, v2

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->sysImgCastBlockUntilMs:J
    invoke-static {v0, v4, v5}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$3202(Lcom/xiaopeng/qa/camera/CameraOverlayService;J)J

    .line 1319
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->hideAllSlots()V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$3300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 1320
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->cameraDevice:Landroid/hardware/camera2/CameraDevice;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/hardware/camera2/CameraDevice;

    move-result-object v0

    if-eqz v0, :cond_cb

    .line 1321
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeCameraOnly()V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$3600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 1323
    :cond_cb
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 1326
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 1327
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->resetAvmSendMemo()V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$3800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 1328
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->avmModeActive:Z
    invoke-static {v0, v6}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$3902(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    goto :goto_ed

    .line 1330
    :cond_da
    const-string v0, "\u7cfb\u7edf\u5f71\u50cf\u9000\u51fa\uff0c350ms \u540e\u6309\u5f53\u524d\u7535\u5e73\u6062\u590d\u6d6e\u7a97"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 1331
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->mainHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/xiaopeng/qa/camera/CameraOverlayService$10$2;

    invoke-direct {v1, p0}, Lcom/xiaopeng/qa/camera/CameraOverlayService$10$2;-><init>(Lcom/xiaopeng/qa/camera/CameraOverlayService$10;)V

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1359
    :cond_ed
    :goto_ed
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoOverlay:Z
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$4000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_fe

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-boolean v0, v0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdLeft:Z

    if-eqz v0, :cond_fe

    move v0, v1

    goto :goto_ff

    :cond_fe
    move v0, v6

    .line 1360
    :goto_ff
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->bsdAutoOverlay:Z
    invoke-static {v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$4000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v2

    if-eqz v2, :cond_10f

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-boolean v2, v2, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdRight:Z

    if-eqz v2, :cond_10f

    move v2, v1

    goto :goto_110

    :cond_10f
    move v2, v6

    .line 1362
    :goto_110
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 1363
    iget-object v5, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectLeftUntilMs:J
    invoke-static {v5}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1000(Lcom/xiaopeng/qa/camera/CameraOverlayService;)J

    move-result-wide v7

    cmp-long v5, v3, v7

    if-gez v5, :cond_120

    move v5, v1

    goto :goto_121

    :cond_120
    move v5, v6

    .line 1364
    :goto_121
    iget-object v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectRightUntilMs:J
    invoke-static {v7}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)J

    move-result-wide v7

    cmp-long v3, v3, v7

    if-gez v3, :cond_12d

    move v3, v1

    goto :goto_12e

    :cond_12d
    move v3, v6

    .line 1365
    :goto_12e
    if-nez v5, :cond_132

    if-eqz v3, :cond_18e

    .line 1366
    :cond_132
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectBsd:Z
    invoke-static {v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$4100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v4

    if-eqz v4, :cond_140

    .line 1367
    if-eqz v5, :cond_13d

    move v0, v1

    .line 1368
    :cond_13d
    if-eqz v3, :cond_140

    move v2, v1

    .line 1370
    :cond_140
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectDow:Z
    invoke-static {v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$4200(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v4

    if-eqz v4, :cond_18e

    .line 1372
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u6d4b\u8bd5\u6ce8\u5165\u751f\u6548: "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ""

    if-eqz v5, :cond_15a

    const-string v8, "\u5de6"

    goto :goto_15b

    :cond_15a
    move-object v8, v7

    :goto_15b
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v3, :cond_163

    const-string v7, "\u53f3"

    :cond_163
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " dow="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 1373
    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectDow:Z
    invoke-static {v7}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$4200(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " bsd="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v7, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectBsd:Z
    invoke-static {v7}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$4100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1372
    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 1380
    :cond_18e
    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->dowAutoOverlay:Z
    invoke-static {v4}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$4300(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v4

    if-eqz v4, :cond_19f

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget v4, v4, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->gearLevel:I

    const/4 v7, 0x4

    if-ne v4, v7, :cond_19f

    move v4, v1

    goto :goto_1a0

    :cond_19f
    move v4, v6

    .line 1381
    :goto_1a0
    if-eqz v4, :cond_234

    .line 1382
    if-nez v0, :cond_1bd

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-boolean v0, v0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->dowLeft:Z

    if-nez v0, :cond_1bd

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-boolean v0, v0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdLeft:Z

    if-nez v0, :cond_1bd

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectDow:Z
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$4200(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v0

    if-eqz v0, :cond_1bb

    if-eqz v5, :cond_1bb

    goto :goto_1bd

    :cond_1bb
    move v0, v6

    goto :goto_1be

    :cond_1bd
    :goto_1bd
    move v0, v1

    .line 1383
    :goto_1be
    if-nez v2, :cond_1d6

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-boolean v2, v2, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->dowRight:Z

    if-nez v2, :cond_1d6

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-boolean v2, v2, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdRight:Z

    if-nez v2, :cond_1d6

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->testInjectDow:Z
    invoke-static {v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$4200(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v2

    if-eqz v2, :cond_1d7

    if-eqz v3, :cond_1d7

    :cond_1d6
    move v6, v1

    .line 1384
    :cond_1d7
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-boolean v1, v1, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->dowLeft:Z

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-boolean v2, v2, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->dowRight:Z

    .line 1385
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastDowLogLeft:Z
    invoke-static {v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$4400(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v3

    if-ne v1, v3, :cond_1ef

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastDowLogRight:Z
    invoke-static {v3}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$4500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v3

    if-eq v2, v3, :cond_233

    .line 1386
    :cond_1ef
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastDowLogLeft:Z
    invoke-static {v3, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$4402(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    .line 1387
    iget-object v3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastDowLogRight:Z
    invoke-static {v3, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$4502(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    .line 1388
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DOW \u5f39\u7a97(P\u6321) \u7535\u5e73 DOW L="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " R="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " BSD L="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-boolean v2, v2, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdLeft:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-boolean v2, v2, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdRight:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 1392
    :cond_233
    move v2, v6

    :cond_234
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->postWarnEvent(ZZ)V
    invoke-static {v1, v0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1200(Lcom/xiaopeng/qa/camera/CameraOverlayService;ZZ)V

    .line 1394
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->focusPkg:Ljava/lang/String;

    if-eqz v0, :cond_295

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-object v0, v0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->focusPkg:Ljava/lang/String;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 1395
    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastFocusLogPkg:Ljava/lang/String;
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$4600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25b

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-boolean v0, v0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->focusHit:Z

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastFocusLogHit:Z
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$4700(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v1

    if-eq v0, v1, :cond_295

    .line 1396
    :cond_25b
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->focusPkg:Ljava/lang/String;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastFocusLogPkg:Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$4602(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)Ljava/lang/String;

    .line 1397
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-boolean v1, v1, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->focusHit:Z

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->lastFocusLogHit:Z
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$4702(Lcom/xiaopeng/qa/camera/CameraOverlayService;Z)Z

    .line 1398
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7126\u70b9\u89e3\u6790: pkg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->focusPkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " hit="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$10;->val$s:Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    iget-boolean v1, v1, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->focusHit:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 1400
    :cond_295
    return-void
.end method
