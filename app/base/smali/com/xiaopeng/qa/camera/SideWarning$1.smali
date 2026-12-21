.class Lcom/xiaopeng/qa/camera/SideWarning$1;
.super Ljava/lang/Object;
.source "SideWarning.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xiaopeng/qa/camera/SideWarning;->makeDraggable(Landroid/view/View;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private downRawX:I

.field private downRawY:I

.field private dragging:Z

.field private initX:I

.field private initY:I

.field final synthetic this$0:Lcom/xiaopeng/qa/camera/SideWarning;

.field final synthetic val$left:Z


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/SideWarning;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 153
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->this$0:Lcom/xiaopeng/qa/camera/SideWarning;

    iput-boolean p2, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->val$left:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 155
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->dragging:Z

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 8

    .line 159
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    .line 160
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_98

    .line 195
    return v3

    .line 169
    :pswitch_10
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    float-to-int v1, v1

    iget v3, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->downRawX:I

    sub-int/2addr v1, v3

    .line 170
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    iget v3, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->downRawY:I

    sub-int/2addr p2, v3

    .line 171
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v3

    const/4 v4, 0x4

    if-gt v3, v4, :cond_2d

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-le v3, v4, :cond_2f

    .line 172
    :cond_2d
    iput-boolean v2, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->dragging:Z

    .line 174
    :cond_2f
    iget-boolean v3, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->dragging:Z

    if-eqz v3, :cond_48

    .line 175
    iget v3, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->initX:I

    add-int/2addr v3, v1

    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 176
    iget v1, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->initY:I

    add-int/2addr v1, p2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 178
    :try_start_3d
    iget-object p2, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->this$0:Lcom/xiaopeng/qa/camera/SideWarning;

    # getter for: Lcom/xiaopeng/qa/camera/SideWarning;->wm:Landroid/view/WindowManager;
    invoke-static {p2}, Lcom/xiaopeng/qa/camera/SideWarning;->access$000(Lcom/xiaopeng/qa/camera/SideWarning;)Landroid/view/WindowManager;

    move-result-object p2

    invoke-interface {p2, p1, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_46} :catch_47

    .line 180
    goto :goto_48

    .line 179
    :catch_47
    move-exception p1

    .line 182
    :cond_48
    :goto_48
    return v2

    .line 185
    :pswitch_49
    iget-boolean p1, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->dragging:Z

    if-eqz p1, :cond_7c

    .line 186
    iget-object p1, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->this$0:Lcom/xiaopeng/qa/camera/SideWarning;

    # getter for: Lcom/xiaopeng/qa/camera/SideWarning;->ctx:Landroid/content/Context;
    invoke-static {p1}, Lcom/xiaopeng/qa/camera/SideWarning;->access$100(Lcom/xiaopeng/qa/camera/SideWarning;)Landroid/content/Context;

    move-result-object p1

    const-string p2, "cameraassist"

    invoke-virtual {p1, p2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 187
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 188
    iget-boolean p2, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->val$left:Z

    if-eqz p2, :cond_64

    const-string p2, "bsd_left_x"

    goto :goto_66

    :cond_64
    const-string p2, "bsd_right_x"

    :goto_66
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 189
    iget-boolean p2, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->val$left:Z

    if-eqz p2, :cond_72

    const-string p2, "bsd_left_y"

    goto :goto_74

    :cond_72
    const-string p2, "bsd_right_y"

    :goto_74
    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 190
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 192
    :cond_7c
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->dragging:Z

    .line 193
    return v2

    .line 162
    :pswitch_7f
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->downRawX:I

    .line 163
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->downRawY:I

    .line 164
    iget p1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->initX:I

    .line 165
    iget p1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->initY:I

    .line 166
    iput-boolean v3, p0, Lcom/xiaopeng/qa/camera/SideWarning$1;->dragging:Z

    .line 167
    return v2

    :pswitch_data_98
    .packed-switch 0x0
        :pswitch_7f
        :pswitch_49
        :pswitch_10
        :pswitch_49
    .end packed-switch
.end method
