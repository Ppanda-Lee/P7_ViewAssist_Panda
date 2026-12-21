.class Lcom/xiaopeng/qa/camera/SoundAlert$1;
.super Ljava/lang/Object;
.source "SoundAlert.java"

# interfaces
.implements Landroid/media/SoundPool$OnLoadCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/SoundAlert;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/SoundAlert;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/SoundAlert;)V
    .registers 2

    .line 43
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/SoundAlert$1;->this$0:Lcom/xiaopeng/qa/camera/SoundAlert;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadComplete(Landroid/media/SoundPool;II)V
    .registers 5

    .line 46
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/SoundAlert$1;->this$0:Lcom/xiaopeng/qa/camera/SoundAlert;

    if-nez p3, :cond_6

    const/4 p2, 0x1

    goto :goto_7

    :cond_6
    const/4 p2, 0x0

    :goto_7
    # setter for: Lcom/xiaopeng/qa/camera/SoundAlert;->loaded:Z
    invoke-static {p1, p2}, Lcom/xiaopeng/qa/camera/SoundAlert;->access$002(Lcom/xiaopeng/qa/camera/SoundAlert;Z)Z

    .line 47
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u63d0\u9192\u97f3\u52a0\u8f7d"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/xiaopeng/qa/camera/SoundAlert$1;->this$0:Lcom/xiaopeng/qa/camera/SoundAlert;

    # getter for: Lcom/xiaopeng/qa/camera/SoundAlert;->loaded:Z
    invoke-static {p2}, Lcom/xiaopeng/qa/camera/SoundAlert;->access$000(Lcom/xiaopeng/qa/camera/SoundAlert;)Z

    move-result p2

    if-eqz p2, :cond_20

    const-string p2, "\u6210\u529f"

    goto :goto_33

    :cond_20
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5931\u8d25 status="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_33
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CameraAssist"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    return-void
.end method
