.class public interface abstract Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;
.super Ljava/lang/Object;
.source "SignalMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaopeng/qa/camera/SignalMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation


# virtual methods
.method public onAdbConnected()V
    .registers 1

    .line 36
    return-void
.end method

.method public abstract onLog(Ljava/lang/String;)V
.end method

.method public abstract onSignalChanged(Ljava/lang/String;Z)V
.end method
