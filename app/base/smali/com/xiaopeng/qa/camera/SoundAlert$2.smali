.class Lcom/xiaopeng/qa/camera/SoundAlert$2;
.super Ljava/lang/Object;
.source "SoundAlert.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/SoundAlert;->play(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xiaopeng/qa/camera/SoundAlert;

.field final synthetic val$carSide:Ljava/lang/String;

.field final synthetic val$myGen:I


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/SoundAlert;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 83
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/SoundAlert$2;->this$0:Lcom/xiaopeng/qa/camera/SoundAlert;

    iput p2, p0, Lcom/xiaopeng/qa/camera/SoundAlert$2;->val$myGen:I

    iput-object p3, p0, Lcom/xiaopeng/qa/camera/SoundAlert$2;->val$carSide:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 86
    iget v0, p0, Lcom/xiaopeng/qa/camera/SoundAlert$2;->val$myGen:I

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SoundAlert$2;->this$0:Lcom/xiaopeng/qa/camera/SoundAlert;

    # getter for: Lcom/xiaopeng/qa/camera/SoundAlert;->generation:I
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/SoundAlert;->access$100(Lcom/xiaopeng/qa/camera/SoundAlert;)I

    move-result v1

    if-eq v0, v1, :cond_b

    return-void

    .line 87
    :cond_b
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SoundAlert$2;->this$0:Lcom/xiaopeng/qa/camera/SoundAlert;

    # getter for: Lcom/xiaopeng/qa/camera/SoundAlert;->loaded:Z
    invoke-static {v0}, Lcom/xiaopeng/qa/camera/SoundAlert;->access$000(Lcom/xiaopeng/qa/camera/SoundAlert;)Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SoundAlert$2;->this$0:Lcom/xiaopeng/qa/camera/SoundAlert;

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SoundAlert$2;->val$carSide:Ljava/lang/String;

    # invokes: Lcom/xiaopeng/qa/camera/SoundAlert;->doPlay(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/xiaopeng/qa/camera/SoundAlert;->access$200(Lcom/xiaopeng/qa/camera/SoundAlert;Ljava/lang/String;)V

    goto :goto_22

    .line 88
    :cond_1b
    const-string v0, "CameraAssist"

    const-string v1, "\u63d0\u9192\u97f3\u4ecd\u672a\u52a0\u8f7d\u5b8c\u6210\uff0c\u8df3\u8fc7\u672c\u6b21"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    :goto_22
    return-void
.end method
