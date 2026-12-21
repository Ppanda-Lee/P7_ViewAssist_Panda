.class Lcom/xiaopeng/qa/camera/CameraOverlayService$9;
.super Ljava/lang/Object;
.source "CameraOverlayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/CameraOverlayService;->onSignalChanged(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

.field final synthetic val$anyOn:Z

.field final synthetic val$direction:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/CameraOverlayService;ZLjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1076
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iput-boolean p2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->val$anyOn:Z

    iput-object p3, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->val$direction:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1079
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->val$anyOn:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_11e

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->val$direction:Ljava/lang/String;

    if-eqz v0, :cond_11e

    .line 1081
    const-string v3, "BOTH"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_47

    .line 1082
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->hazardDualEnabled:Z
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1500(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 1083
    const-string v0, "\u53cc\u95ea\u68c0\u6d4b\uff1a\u53cc\u95ea\u8054\u52a8\u5df2\u5173\u95ed\uff0c\u4e0d\u53ec\u5524\u6d6e\u7a97\uff08\u82e5\u5728\u663e\u793a\u5219\u6536\u8d77\uff09"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 1084
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeSuppressedDir:Ljava/lang/String;
    invoke-static {v0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1602(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)Ljava/lang/String;

    .line 1085
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->postTurnEvent(Ljava/lang/String;Z)V
    invoke-static {v0, v2, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1700(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;Z)V

    .line 1086
    return-void

    .line 1088
    :cond_2a
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeSuppressedDir:Ljava/lang/String;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3c

    .line 1089
    const-string v0, "\u53cc\u95ea\u89e6\u53d1\uff0c\u89e3\u9664\u5173\u95ed\u6291\u5236"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 1090
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeSuppressedDir:Ljava/lang/String;
    invoke-static {v0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1602(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)Ljava/lang/String;

    .line 1092
    :cond_3c
    const-string v0, "\u53cc\u95ea\u68c0\u6d4b\uff1a\u53cc\u95ea\u8054\u52a8\u5df2\u5f00\u542f\uff0c\u4f18\u5148\u7a97\u51fa\u5de6\u4fa7\u3001\u6b21\u7ea7\u7a97\u51fa\u53f3\u4fa7"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 1093
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->postTurnEventBilateral()V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1800(Lcom/xiaopeng/qa/camera/CameraOverlayService;)V

    .line 1094
    return-void

    .line 1096
    :cond_47
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeSuppressedDir:Ljava/lang/String;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7c

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeSuppressedDir:Ljava/lang/String;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->val$direction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7c

    .line 1097
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5173\u95ed\u6291\u5236\u4e2d\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->val$direction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09\uff0c\u540c\u65b9\u5411\u4eae\u8d77\u4e0d\u91cd\u5f00\u6d6e\u7a97"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 1098
    return-void

    .line 1100
    :cond_7c
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeSuppressedDir:Ljava/lang/String;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a7

    .line 1101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u68c0\u6d4b\u5230\u6362\u65b9\u5411\u6253\u706f\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->val$direction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09\uff0c\u89e3\u9664\u5173\u95ed\u6291\u5236\u5e76\u91cd\u65b0\u53ec\u5524\u6d6e\u7a97"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 1102
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeSuppressedDir:Ljava/lang/String;
    invoke-static {v0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1602(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)Ljava/lang/String;

    .line 1106
    :cond_a7
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Lcom/xiaopeng/qa/camera/SignalGate;

    move-result-object v0

    if-eqz v0, :cond_c5

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Lcom/xiaopeng/qa/camera/SignalGate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SignalGate;->snapshot()Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->factoryCameraForeground:Z

    if-eqz v0, :cond_c5

    .line 1107
    const-string v0, "360\u5f71\u50cf\u5728\u5c4f\uff0c\u6253\u706f\u4e0d\u5f39\u6d6e\u7a97\u4e0d\u6295\u5c4f\uff08\u907f\u514d\u5f71\u50cf\u51b2\u7a81\uff09"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 1108
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 1109
    return-void

    .line 1114
    :cond_c5
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->narrowActive:Z
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$2100(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Z

    move-result v0

    if-nez v0, :cond_116

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Lcom/xiaopeng/qa/camera/SignalGate;

    move-result-object v0

    if-eqz v0, :cond_e4

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->signalGate:Lcom/xiaopeng/qa/camera/SignalGate;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1900(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Lcom/xiaopeng/qa/camera/SignalGate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaopeng/qa/camera/SignalGate;->snapshot()Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;

    move-result-object v0

    iget-boolean v0, v0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->narrowAssistActive:Z

    if-eqz v0, :cond_e4

    goto :goto_116

    .line 1119
    :cond_e4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LEFT"

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->val$direction:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f6

    const-string v1, "\u5de6\u8f6c\u5411\u706f"

    goto :goto_f8

    :cond_f6
    const-string v1, "\u53f3\u8f6c\u5411\u706f"

    :goto_f8
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4eae\u8d77\uff0c\u6295\u9012\u6253\u706f\u4e8b\u4ef6"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 1121
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->val$direction:Ljava/lang/String;

    .line 1122
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->val$direction:Ljava/lang/String;

    const/4 v2, 0x1

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->postTurnEvent(Ljava/lang/String;Z)V
    invoke-static {v0, v1, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1700(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;Z)V

    goto :goto_13c

    .line 1115
    :cond_116
    :goto_116
    const-string v0, "\u7a84\u8def\u5f71\u50cf\u5728\u5c4f\uff0c\u6253\u706f\u4e0d\u5f39\u6d6e\u7a97\u4e0d\u6295\u5c4f\uff08\u7a84\u8def\u4f18\u5148\uff09"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 1116
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 1117
    return-void

    .line 1124
    :cond_11e
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # getter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeSuppressedDir:Ljava/lang/String;
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1600(Lcom/xiaopeng/qa/camera/CameraOverlayService;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_130

    .line 1125
    const-string v0, "\u68c0\u6d4b\u52301\u79d2\u7184\u706d\u4fe1\u53f7\uff0c\u89e3\u9664\u5173\u95ed\u6291\u5236"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 1126
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # setter for: Lcom/xiaopeng/qa/camera/CameraOverlayService;->closeSuppressedDir:Ljava/lang/String;
    invoke-static {v0, v2}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1602(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;)Ljava/lang/String;

    .line 1128
    :cond_130
    const-string v0, "\u8f6c\u5411\u706f\u7184\u706d\uff0c\u6295\u9012\u6253\u706f\u4e8b\u4ef6\uff08\u4e24\u4fa7\u5168\u706d\uff09"

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->serviceLog(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$100(Ljava/lang/String;)V

    .line 1129
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    .line 1130
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/CameraOverlayService$9;->this$0:Lcom/xiaopeng/qa/camera/CameraOverlayService;

    # invokes: Lcom/xiaopeng/qa/camera/CameraOverlayService;->postTurnEvent(Ljava/lang/String;Z)V
    invoke-static {v0, v2, v1}, Lcom/xiaopeng/qa/camera/CameraOverlayService;->access$1700(Lcom/xiaopeng/qa/camera/CameraOverlayService;Ljava/lang/String;Z)V

    .line 1132
    :goto_13c
    return-void
.end method
