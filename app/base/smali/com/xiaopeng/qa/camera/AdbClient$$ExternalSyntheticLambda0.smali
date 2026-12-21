.class public final synthetic Lcom/xiaopeng/qa/camera/AdbClient$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/xiaopeng/qa/camera/AdbClient;

.field public final synthetic f$1:Ljava/net/Socket;

.field public final synthetic f$2:Ljava/io/InputStream;

.field public final synthetic f$3:Ljava/io/OutputStream;


# direct methods
.method public synthetic constructor <init>(Lcom/xiaopeng/qa/camera/AdbClient;Ljava/net/Socket;Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/AdbClient$$ExternalSyntheticLambda0;->f$0:Lcom/xiaopeng/qa/camera/AdbClient;

    iput-object p2, p0, Lcom/xiaopeng/qa/camera/AdbClient$$ExternalSyntheticLambda0;->f$1:Ljava/net/Socket;

    iput-object p3, p0, Lcom/xiaopeng/qa/camera/AdbClient$$ExternalSyntheticLambda0;->f$2:Ljava/io/InputStream;

    iput-object p4, p0, Lcom/xiaopeng/qa/camera/AdbClient$$ExternalSyntheticLambda0;->f$3:Ljava/io/OutputStream;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/AdbClient$$ExternalSyntheticLambda0;->f$0:Lcom/xiaopeng/qa/camera/AdbClient;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/AdbClient$$ExternalSyntheticLambda0;->f$1:Ljava/net/Socket;

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/AdbClient$$ExternalSyntheticLambda0;->f$2:Ljava/io/InputStream;

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/AdbClient$$ExternalSyntheticLambda0;->f$3:Ljava/io/OutputStream;

    invoke-virtual {v0, v1, v2, v3}, Lcom/xiaopeng/qa/camera/AdbClient;->lambda$startPairing$0$com-xiaopeng-qa-camera-AdbClient(Ljava/net/Socket;Ljava/io/InputStream;Ljava/io/OutputStream;)V

    return-void
.end method
