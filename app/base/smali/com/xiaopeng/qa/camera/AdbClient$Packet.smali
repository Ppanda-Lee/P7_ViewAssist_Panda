.class final Lcom/xiaopeng/qa/camera/AdbClient$Packet;
.super Ljava/lang/Object;
.source "AdbClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaopeng/qa/camera/AdbClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Packet"
.end annotation


# instance fields
.field arg0:I

.field arg1:I

.field command:I

.field payload:[B


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 443
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/xiaopeng/qa/camera/AdbClient$1;)V
    .registers 2

    .line 443
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/AdbClient$Packet;-><init>()V

    return-void
.end method
