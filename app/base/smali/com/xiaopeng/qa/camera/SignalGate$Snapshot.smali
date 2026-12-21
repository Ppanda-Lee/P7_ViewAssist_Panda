.class public final Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;
.super Ljava/lang/Object;
.source "SignalGate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaopeng/qa/camera/SignalGate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final avmDisplayMode:I

.field public final bsdLeft:Z

.field public final bsdRight:Z

.field public final bsdUnknown:Z

.field public final dowLeft:Z

.field public final dowRight:Z

.field public final factoryCameraForeground:Z

.field public final focusHit:Z

.field public final focusPkg:Ljava/lang/String;

.field public final gearLevel:I

.field public final narrowAssistActive:Z


# direct methods
.method public constructor <init>(ZZZZZZIILjava/lang/String;ZZ)V
    .registers 12

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdLeft:Z

    .line 98
    iput-boolean p2, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdRight:Z

    .line 99
    iput-boolean p3, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdUnknown:Z

    .line 100
    iput-boolean p4, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->dowLeft:Z

    .line 101
    iput-boolean p5, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->dowRight:Z

    .line 102
    iput-boolean p6, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->factoryCameraForeground:Z

    .line 103
    iput p7, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->gearLevel:I

    .line 104
    iput p8, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->avmDisplayMode:I

    .line 105
    iput-object p9, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->focusPkg:Ljava/lang/String;

    .line 106
    iput-boolean p10, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->focusHit:Z

    .line 107
    iput-boolean p11, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->narrowAssistActive:Z

    .line 108
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Snapshot{bsdL="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdLeft:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bsdR="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdRight:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bsdUnknown="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->bsdUnknown:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", dowL="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->dowLeft:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", dowR="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->dowRight:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", factoryFocus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->factoryCameraForeground:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", gear="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->gearLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", avm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->avmDisplayMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", focusPkg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->focusPkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", focusHit="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->focusHit:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", narrow="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/xiaopeng/qa/camera/SignalGate$Snapshot;->narrowAssistActive:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
