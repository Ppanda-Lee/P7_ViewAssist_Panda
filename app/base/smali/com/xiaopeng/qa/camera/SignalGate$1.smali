.class Lcom/xiaopeng/qa/camera/SignalGate$1;
.super Ljava/lang/Object;
.source "SignalGate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/SignalGate;->start(Lcom/xiaopeng/qa/camera/AdbClient;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/SignalGate;

.field final synthetic val$adb:Lcom/xiaopeng/qa/camera/AdbClient;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/SignalGate;Lcom/xiaopeng/qa/camera/AdbClient;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 217
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/SignalGate$1;->this$0:Lcom/xiaopeng/qa/camera/SignalGate;

    iput-object p2, p0, Lcom/xiaopeng/qa/camera/SignalGate$1;->val$adb:Lcom/xiaopeng/qa/camera/AdbClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 220
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SignalGate$1;->this$0:Lcom/xiaopeng/qa/camera/SignalGate;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SignalGate$1;->val$adb:Lcom/xiaopeng/qa/camera/AdbClient;

    # invokes: Lcom/xiaopeng/qa/camera/SignalGate;->loop(Lcom/xiaopeng/qa/camera/AdbClient;)V
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/SignalGate;->access$000(Lcom/xiaopeng/qa/camera/SignalGate;Lcom/xiaopeng/qa/camera/AdbClient;)V

    .line 221
    return-void
.end method
