.class final Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;
.super Ljava/lang/Object;
.source "GlCameraRelay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaopeng/qa/camera/GlCameraRelay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "DrawTask"
.end annotation


# instance fields
.field private final o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

.field final synthetic this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;


# direct methods
.method constructor <init>(Lcom/xiaopeng/qa/camera/GlCameraRelay;Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;)V
    .registers 3

    .line 663
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 664
    iput-object p2, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    .line 665
    return-void
.end method


# virtual methods
.method public run()V
    .registers 16

    .line 669
    const-string v0, "CameraRelay"

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # getter for: Lcom/xiaopeng/qa/camera/GlCameraRelay;->alive:Z
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$900(Lcom/xiaopeng/qa/camera/GlCameraRelay;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2ce

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-boolean v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->dead:Z

    if-eqz v1, :cond_13

    goto/16 :goto_2ce

    .line 674
    :cond_13
    :try_start_13
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    if-eqz v1, :cond_2a0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-ne v1, v3, :cond_23

    goto/16 :goto_2a0

    .line 677
    :cond_23
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    const/4 v3, 0x1

    if-eqz v1, :cond_48

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ownedSurface:Landroid/view/Surface;

    invoke-virtual {v1}, Landroid/view/Surface;->isValid()Z

    move-result v1

    if-nez v1, :cond_48

    .line 678
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput-boolean v3, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->dead:Z

    .line 679
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v3, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v3, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    # invokes: Lcom/xiaopeng/qa/camera/GlCameraRelay;->notifyStall(Ljava/lang/String;)V
    invoke-static {v1, v3}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$1000(Lcom/xiaopeng/qa/camera/GlCameraRelay;Ljava/lang/String;)V
    :try_end_43
    .catchall {:try_start_13 .. :try_end_43} :catchall_2a5

    .line 759
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput-boolean v2, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busy:Z

    .line 680
    return-void

    .line 682
    :cond_48
    :try_start_48
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->surface:Landroid/view/Surface;

    if-eqz v1, :cond_70

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->surface:Landroid/view/Surface;

    invoke-virtual {v1}, Landroid/view/Surface;->isValid()Z

    move-result v1

    if-nez v1, :cond_70

    .line 683
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput-boolean v3, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->dead:Z

    .line 684
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v3, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v3, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    # invokes: Lcom/xiaopeng/qa/camera/GlCameraRelay;->notifyStall(Ljava/lang/String;)V
    invoke-static {v1, v3}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$1000(Lcom/xiaopeng/qa/camera/GlCameraRelay;Ljava/lang/String;)V
    :try_end_6b
    .catchall {:try_start_48 .. :try_end_6b} :catchall_2a5

    .line 759
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput-boolean v2, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busy:Z

    .line 685
    return-void

    .line 687
    :cond_70
    :try_start_70
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    move-result-object v1

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v4, v4, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ctx:Landroid/opengl/EGLContext;

    const/4 v5, 0x5

    if-eq v1, v4, :cond_cc

    .line 688
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # getter for: Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$100(Lcom/xiaopeng/qa/camera/GlCameraRelay;)Landroid/opengl/EGLDisplay;

    move-result-object v1

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v4, v4, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    iget-object v6, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v6, v6, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    iget-object v7, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v7, v7, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->ctx:Landroid/opengl/EGLContext;

    invoke-static {v1, v4, v6, v7}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v1

    if-nez v1, :cond_cc

    .line 689
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget v4, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->failStreak:I

    add-int/2addr v4, v3

    iput v4, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->failStreak:I

    if-lt v4, v5, :cond_c7

    .line 690
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput-boolean v3, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->dead:Z

    .line 691
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8f93\u51fa makeCurrent \u8fde\u7eed\u5931\u8d25\uff0c\u9694\u79bb\u8be5\u8def key="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v3, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v3, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 692
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    iget-object v3, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v3, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v3, v3, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    # invokes: Lcom/xiaopeng/qa/camera/GlCameraRelay;->notifyStall(Ljava/lang/String;)V
    invoke-static {v1, v3}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$1000(Lcom/xiaopeng/qa/camera/GlCameraRelay;Ljava/lang/String;)V
    :try_end_c7
    .catchall {:try_start_70 .. :try_end_c7} :catchall_2a5

    .line 759
    :cond_c7
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput-boolean v2, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busy:Z

    .line 694
    return-void

    .line 697
    :cond_cc
    :try_start_cc
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput v2, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->failStreak:I

    .line 698
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->width:I

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget v4, v4, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->height:I

    invoke-static {v2, v2, v1, v4}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 699
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-static {v4, v4, v4, v1}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    .line 700
    const/16 v1, 0x4000

    invoke-static {v1}, Landroid/opengl/GLES20;->glClear(I)V

    .line 701
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glUseProgram(I)V

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v4, v4, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v4, v4, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-static {v1, v4}, Lcom/p7/addons/DewarpGles;->applyUniforms(ILjava/lang/String;)V

    .line 702
    const v1, 0x84c0

    invoke-static {v1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 703
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # getter for: Lcom/xiaopeng/qa/camera/GlCameraRelay;->inputTexId:I
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$1100(Lcom/xiaopeng/qa/camera/GlCameraRelay;)I

    move-result v1

    const v4, 0x8d65

    invoke-static {v4, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 704
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->uTexture:I

    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 705
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->uTexMatrix:I

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v4, v4, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->texMatrix:[F

    invoke-static {v1, v3, v2, v4, v2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 706
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->quadBuf:Ljava/nio/FloatBuffer;

    invoke-virtual {v1, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 707
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget v6, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->aPosition:I

    const/4 v7, 0x2

    const/16 v8, 0x1406

    const/4 v9, 0x0

    const/16 v10, 0x10

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v11, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->quadBuf:Ljava/nio/FloatBuffer;

    invoke-static/range {v6 .. v11}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 708
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->aPosition:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 709
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->quadBuf:Ljava/nio/FloatBuffer;

    const/4 v4, 0x2

    invoke-virtual {v1, v4}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 710
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget v6, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->aTexCoord:I

    const/4 v7, 0x2

    const/16 v8, 0x1406

    const/4 v9, 0x0

    const/16 v10, 0x10

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v11, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->quadBuf:Ljava/nio/FloatBuffer;

    invoke-static/range {v6 .. v11}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 711
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->aTexCoord:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 712
    const/4 v1, 0x4

    invoke-static {v5, v2, v1}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 713
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->surface:Landroid/view/Surface;

    const-wide/16 v5, 0x0

    if-eqz v1, :cond_180

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-wide v7, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->framePtsNs:J

    cmp-long v1, v7, v5

    if-lez v1, :cond_180

    .line 715
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # getter for: Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$100(Lcom/xiaopeng/qa/camera/GlCameraRelay;)Landroid/opengl/EGLDisplay;

    move-result-object v1

    iget-object v7, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v7, v7, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    iget-object v8, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-wide v8, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->framePtsNs:J

    invoke-static {v1, v7, v8, v9}, Landroid/opengl/EGLExt;->eglPresentationTimeANDROID(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;J)Z

    .line 717
    :cond_180
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    .line 718
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # getter for: Lcom/xiaopeng/qa/camera/GlCameraRelay;->eglDisplay:Landroid/opengl/EGLDisplay;
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$100(Lcom/xiaopeng/qa/camera/GlCameraRelay;)Landroid/opengl/EGLDisplay;

    move-result-object v1

    iget-object v9, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v9, v9, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->eglSurface:Landroid/opengl/EGLSurface;

    invoke-static {v1, v9}, Landroid/opengl/EGL14;->eglSwapBuffers(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 719
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v9

    sub-long/2addr v9, v7

    const-wide/32 v7, 0xf4240

    div-long/2addr v9, v7

    .line 720
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iput-wide v7, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->lastSwapMs:J

    .line 721
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput v2, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->silentStreak:I

    .line 724
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput-wide v9, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->swapCostMs:J

    .line 725
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-wide v7, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->swapMaxMs:J

    cmp-long v1, v9, v7

    if-lez v1, :cond_1b6

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput-wide v9, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->swapMaxMs:J

    .line 726
    :cond_1b6
    const-wide/16 v7, 0x2bc

    cmp-long v1, v9, v7

    if-ltz v1, :cond_1c3

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget v7, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->swapOver700:I

    add-int/2addr v7, v3

    iput v7, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->swapOver700:I

    .line 727
    :cond_1c3
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # getter for: Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastSwapSnapshot:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$1200(Lcom/xiaopeng/qa/camera/GlCameraRelay;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v1

    iget-object v7, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v7, v7, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v7, v7, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    iget-object v8, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-wide v11, v8, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->lastSwapMs:J

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 730
    const-wide/16 v7, 0x3c

    cmp-long v1, v9, v7

    const-wide/16 v7, 0xc8

    const-wide/16 v11, 0x10

    if-lez v1, :cond_24d

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    invoke-virtual {v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->viewOutputCount()I

    move-result v1

    if-le v1, v3, :cond_24d

    .line 733
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-wide v13, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->minIntervalMs:J

    cmp-long v5, v13, v5

    if-gtz v5, :cond_1f5

    .line 734
    :goto_1f4
    goto :goto_1ff

    :cond_1f5
    iget-object v5, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-wide v5, v5, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->minIntervalMs:J

    add-long/2addr v5, v11

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    goto :goto_1f4

    :goto_1ff
    iput-wide v11, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->minIntervalMs:J

    .line 735
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 736
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # getter for: Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastSlowLogMs:J
    invoke-static {v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$1300(Lcom/xiaopeng/qa/camera/GlCameraRelay;)J

    move-result-wide v11

    sub-long v11, v5, v11

    const-wide/16 v13, 0x1388

    cmp-long v1, v11, v13

    if-lez v1, :cond_267

    .line 737
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    # setter for: Lcom/xiaopeng/qa/camera/GlCameraRelay;->lastSlowLogMs:J
    invoke-static {v1, v5, v6}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->access$1302(Lcom/xiaopeng/qa/camera/GlCameraRelay;J)J

    .line 738
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8f93\u51fa swap \u8017\u65f6 "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "ms\uff0c\u8282\u6d41\u95f4\u9694\u8c03\u81f3 "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-wide v5, v5, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->minIntervalMs:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "ms key="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v5, v5, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v5, v5, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_267

    .line 741
    :cond_24d
    const-wide/16 v13, 0xc

    cmp-long v1, v9, v13

    if-gez v1, :cond_267

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-wide v13, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->minIntervalMs:J

    cmp-long v1, v13, v5

    if-lez v1, :cond_267

    .line 743
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-wide v13, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->minIntervalMs:J

    sub-long/2addr v13, v11

    invoke-static {v5, v6, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    iput-wide v5, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->minIntervalMs:J

    goto :goto_268

    .line 741
    :cond_267
    :goto_267
    nop

    .line 747
    :goto_268
    cmp-long v1, v9, v7

    if-lez v1, :cond_29b

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->this$0:Lcom/xiaopeng/qa/camera/GlCameraRelay;

    invoke-virtual {v1}, Lcom/xiaopeng/qa/camera/GlCameraRelay;->viewOutputCount()I

    move-result v1

    if-le v1, v3, :cond_29b

    .line 748
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget v5, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->slowStreak:I

    add-int/2addr v5, v3

    iput v5, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->slowStreak:I

    .line 749
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget v1, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->slowStreak:I

    if-lt v1, v4, :cond_2c2

    .line 750
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput v2, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->slowStreak:I

    .line 751
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-wide v3, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->minIntervalMs:J

    const-wide/16 v5, 0x2

    mul-long/2addr v3, v5

    const-wide/16 v5, 0x21

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    const-wide/16 v5, 0x78

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    iput-wide v3, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->minIntervalMs:J

    goto :goto_2c2

    .line 754
    :cond_29b
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput v2, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->slowStreak:I
    :try_end_29f
    .catchall {:try_start_cc .. :try_end_29f} :catchall_2a5

    goto :goto_2c2

    .line 759
    :cond_2a0
    :goto_2a0
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput-boolean v2, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busy:Z

    .line 674
    return-void

    .line 756
    :catchall_2a5
    move-exception v1

    .line 757
    :try_start_2a6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "draw \u5931\u8d25 key="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iget-object v4, v4, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->target:Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;

    iget-object v4, v4, Lcom/xiaopeng/qa/camera/GlCameraRelay$Target;->key:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2c2
    .catchall {:try_start_2a6 .. :try_end_2c2} :catchall_2c8

    .line 759
    :cond_2c2
    :goto_2c2
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput-boolean v2, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busy:Z

    .line 760
    nop

    .line 761
    return-void

    .line 759
    :catchall_2c8
    move-exception v0

    iget-object v1, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput-boolean v2, v1, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busy:Z

    .line 760
    throw v0

    .line 670
    :cond_2ce
    :goto_2ce
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/GlCameraRelay$DrawTask;->o:Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;

    iput-boolean v2, v0, Lcom/xiaopeng/qa/camera/GlCameraRelay$Output;->busy:Z

    .line 671
    return-void
.end method
