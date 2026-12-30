import java.nio.file.*;
import java.io.IOException;

/** Transform only the pinned branch-5.5 build copy. Every anchor is checked. */
public final class PatchOverlay {
    private static final String BASE="Lcom/xiaopeng/qa/camera/";
    private static final String S=BASE+"CameraOverlayService;";
    private static final String G="Lcom/p7/addons/OverlayGuard;->";
    private static final String EVENT_QUERY="lastEvent:[[:space:]]*Property[[:space:]]*=[[:space:]]*";
    private final Path dir;
    private Path file;
    private String text;

    PatchOverlay(Path dir) { this.dir = dir.resolve("com/xiaopeng/qa/camera"); }
    void load(String name) throws IOException {
        file=dir.resolve(name+".smali");
        text=Files.readString(file).replace("\r\n","\n");
    }
    void save() throws IOException { Files.writeString(file,text); }
    void once(String match,String replacement) {
        int at=text.indexOf(match);
        if(at<0 || at!=text.lastIndexOf(match)) throw new IllegalStateException(file+": "+match);
        text=text.substring(0,at)+replacement+text.substring(at+match.length());
    }
    void before(String match,String lines) { once(match, lines+"\n    "+match); }
    void after(String match,String lines) { once(match, match+"\n    "+lines); }
    void enter(String signature,String lines) {
        int m=text.indexOf(signature+"\n    .registers ");
        if(m<0) throw new IllegalStateException(signature);
        int at=text.indexOf('\n',m+signature.length()+1);
        once(text.substring(m,at),text.substring(m,at)+"\n\n    "+lines);
    }
    static String call(String args,String method) { return "invoke-static {"+args+"}, "+G+method; }

    // SignalGate.matchedValue reads group 1 for value, group 2 for int32Values.
    // Keep those groups and bound all whitespace and status checks to one record.
    void gateDecoder(String property) {
        String original="lastEvent:\\s*Property="+property+".*?(?:value=(\\S+)|int32Values:\\s*\\[\\s*([^\\],\\s]+))";
        String field="lastEvent:[ \\t]*Property[ \\t]*=[ \\t]*"+property+
                "\\b(?![^\\r\\n]*\\b(?:UNAVAILABLE|ERROR)\\b)[^\\r\\n]*?"+
                "(?:\\bvalue[ \\t]*=[ \\t]*([^\\s,}\\]]+)|\\bint32Values:[ \\t]*\\[[ \\t]*([^\\],\\s]+))";
        once(original.replace("\\","\\\\"),field.replace("\\","\\\\"));
    }

    void replaceBody(String signature, String body) {
        int start = text.indexOf(signature+"\n");
        int end = text.indexOf("\n.end method", start);
        if (start < 0 || end < 0 || start != text.lastIndexOf(signature+"\n"))
            throw new IllegalStateException(signature);
        once(text.substring(start,end),signature+"\n    "+body);
    }

    private static final String POSITION="Lcom/p7/addons/FreePosition;->";

    // Position recording, legacy edit and drag used hard-coded primary keys.
    void primaryPositionKeys(String side,String pos,String last) {
        for(String suffix:new String[]{"overlay_pos_x","overlay_pos_y","overlay_pos_recorded","last_pos_x","last_pos_y"}) {
            String key=suffix.startsWith("last")?last:pos;
            once("const-string "+key+", \"pa_"+suffix+"\"",
                    "const-string "+key+", \""+suffix+"\"\n    invoke-static {"+side+", "+key+"}, "+
                    POSITION+"primaryKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;\n    move-result-object "+key);
        }
    }

    void freePositions() throws IOException {
        // v2 is still the shared size prefix. Before the position lookup,
        // choose the explicit editor side or the current physical camera.
        after(".line 1927\n    :cond_68",String.join("\n    ",
                "iget-boolean v6, p0, "+S+"->slotEditActive:Z",
                "if-eqz v6, :p7_free_live",
                "iget-object v6, p0, "+S+"->slotEditSide:Ljava/lang/String;",
                "goto :p7_free_read",":p7_free_live",
                "const-string v6, \"P\"",
                "invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z",
                "move-result v6","if-eqz v6, :p7_free_secondary",
                "iget-object v6, p0, "+S+"->slotPSide:Ljava/lang/String;",
                "goto :p7_free_read",":p7_free_secondary",
                "iget-object v6, p0, "+S+"->slotSSide:Ljava/lang/String;",":p7_free_read",
                "invoke-static {v0, v2, v6}, "+POSITION+
                    "readPrefix(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
                "move-result-object v2"));
        primaryPositionKeys("v2","v3","v3");
        primaryPositionKeys("v4","v9","v5");
        for(String line:new String[]{".line 4093",".line 6894\n    :cond_83"})
            after(line,
                    "invoke-static {v0}, "+POSITION+"reset(Landroid/content/SharedPreferences$Editor;)V");
        save();
        load("CameraOverlayService$19");
        primaryPositionKeys("v1","v10","v10");
        save();

        // The drag handler already writes the directional copy in lines
        // 6528 onward. Remove only its earlier duplicate shared write.
        load("CameraOverlayService$BsdEditWindow$4");
        int start=text.indexOf(".line 6524"),end=text.indexOf(".line 6528",start);
        once(text.substring(start,end),"const-string v3, \"overlay_pos_x\"\n    "+
                "const-string v4, \"overlay_pos_y\"\n    const-string v5, \"overlay_pos_recorded\"\n\n    ");
        save();
        load("CameraOverlayService$BsdEditWindow");
        // The frame prefix already carries both slot and camera. Change only
        // x/y, recorded and last x/y. Width/height keep their existing keys.
        start=text.indexOf(".line 6274");end=text.indexOf(".line 6280",start);
        String coords=text.substring(start,end);
        if(coords.split("->geoPrefix:",-1).length!=6) throw new IllegalStateException("editor position fields");
        once(coords,coords.replace("->geoPrefix:","->bsdPrefix:"));
    }

    void patch() throws IOException {
        load("CameraTestActivity");
        after("invoke-virtual {p0, p1}, "+BASE+"CameraTestActivity;->setContentView(I)V",
                "invoke-static {p0}, Lcom/p7/addons/SettingsActivity;->insetCameraPreview(Landroid/app/Activity;)V");
        save();
        load("TestSignalReceiver");
        replaceBody(".method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V",
                ".registers 3\n    return-void");
        save();
        load("CameraOverlayService");
        // The parent clips video and warning together. A second 24dp clip on
        // the glow leaves a mismatched crescent at the corners.
        once("invoke-virtual {v2, p2}, "+BASE+"CameraOverlayService$BsdSideGlowView;->setClipToOutline(Z)V", "");
        after("invoke-virtual {v2, v0, v3, v4}, Landroid/hardware/camera2/CameraManager;->openCamera(Ljava/lang/String;Landroid/hardware/camera2/CameraDevice$StateCallback;Landroid/os/Handler;)V",
                "invoke-static {v2, v0}, Lcom/p7/addons/ExposureProbe;->inspect(Landroid/hardware/camera2/CameraManager;Ljava/lang/String;)V");
        once("x=8dp, y=90dp","y=90dp");
        // Borrow the stock editor lifecycle, AVM checks and slot restoration.
        // Only replace the editor's two output surfaces while our UI owns it.
        String live="Lcom/p7/addons/LivePreview;->";
        // The stock settings entry passes null + both=true. Route only the four
        // explicit new requests to its existing single-slot editor. Preserve
        // the busy check above this anchor and the legacy two-window fallback.
        StringBuilder routes=new StringBuilder();
        for(String slot:new String[]{"P","S"}) for(String side:new String[]{"LEFT","RIGHT"}) {
            String request=slot+"_"+side;
            routes.append("const-string v0, \""+request+"\"\n    "+
                    "invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n    "+
                    "move-result v0\n    if-eqz v0, :skip_"+request+"\n    "+
                    "const-string v1, \""+slot+"\"\n    const-string p1, \""+side+"\"\n    "+
                    "const/4 v0, 0x0\n    invoke-direct {p0, v1, p1, v0}, "+S+
                    "->openSlotEditor(Ljava/lang/String;Ljava/lang/String;Z)V\n    return-void\n    "+
                    ":skip_"+request+"\n    ");
        }
        after(".line 6730\n    :cond_8",routes.toString().stripTrailing());
        // evaluateSlots runs on main, including factory-exit retries and
        // warning updates. Drop cancelled requests before checking preview
        // ownership. Keep independent WARN and passenger events intact.
        enter(".method private evaluateSlots(Ljava/lang/String;)V",
                call("","invalidTurns()I")+"\n    move-result v0\n    const/4 v2, 0x0\n    "+
                "and-int/lit8 v1, v0, 0x1\n    if-eqz v1, :p7_keep_left\n    "+
                "iput-boolean v2, p0, "+S+"->evtTurnLeft:Z\n    :p7_keep_left\n    "+
                "and-int/lit8 v1, v0, 0x2\n    if-eqz v1, :p7_keep_right\n    "+
                "iput-boolean v2, p0, "+S+"->evtTurnRight:Z\n    :p7_keep_right\n    "+
                "invoke-static {p0}, "+live+"events(Ljava/lang/Object;)V");
        // v0 still contains the primary slot string. v1 is free after its
        // display label has been copied into v8.
        after("move-object v8, v1\n\n    .line 6750\n    const/4 v9, 0x0",
                "invoke-static {p0}, "+live+"opening(Ljava/lang/Object;)Z\n    move-result v1\n    "+
                "if-eqz v1, :p7_stock_editor\n    goto/16 :cond_c2\n    :p7_stock_editor");
        enter(".method private hasAnyPreviewTarget()Z",
                "invoke-static {p0}, "+live+"active(Ljava/lang/Object;)Z\n    move-result v0\n    "+
                "if-eqz v0, :p7_stock_targets\n    return v0\n    :p7_stock_targets");
        after(".line 4998\n    :cond_99",
                "invoke-static {p0, v0}, "+live+"addOutputs(Ljava/lang/Object;Ljava/util/ArrayList;)V");
        String addWindow="Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V";
        after("invoke-interface {v0, v3, v5}, "+addWindow,call("v3","primaryAdded(Landroid/view/View;)V"));
        after("invoke-interface {v7, v8, v11}, "+addWindow,call("p0, v8","secondaryAdded(Ljava/lang/Object;Landroid/view/View;)V"));
        replaceBody(".method private updateSlotLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
                ".registers 5\n    invoke-direct {p0, p1}, "+S+"->slotLabelView(Ljava/lang/String;)Landroid/widget/TextView;"+
                "\n    move-result-object v0\n    invoke-static {v0, p2, p3}, Lcom/p7/addons/TurnArrow;->bind(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V"+
                "\n    return-void");
        // Both new and reused slots visit this method after assignment.
        enter(".method private syncSlotRedFrame(Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V",
                "iget-object v0, p0, "+S+"->slotPType:Ljava/lang/String;\n    "+
                "iget-object v1, p0, "+S+"->slotSType:Ljava/lang/String;\n    "+
                "invoke-static {p2, v0, v1}, Lcom/p7/addons/TurnArrow;->sync(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V");
        replaceBody(".method private readRawAdbKey()[B",
                ".registers 2\n    invoke-static {p0}, Lcom/p7/addons/InstallationKey;->forService(Landroid/content/Context;)[B"+
                "\n    move-result-object v0\n    return-object v0");
        enter(".method public onSignalChanged(Ljava/lang/String;Z)V",
                call("p1, p2","signal(Ljava/lang/String;Z)V"));
        before("invoke-virtual {v2, v0, v3, v4}, Landroid/hardware/camera2/CameraManager;->openCamera(Ljava/lang/String;Landroid/hardware/camera2/CameraDevice$StateCallback;Landroid/os/Handler;)V",
                call("p0","blocked(Ljava/lang/Object;)Z")+"\n    move-result v5\n    if-eqz v5, :p7_open_now\n    "+
                "const/4 v5, 0x0\n    iput-boolean v5, p0, "+S+"->cameraOpening:Z\n    return-void\n    "+
                ":p7_open_now\n    "+call("","opening()V"));
        // All four setCmdControlParameters overloads converge here.
        enter(".method private varargs tryInvokeSet(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Z",
                call("p0","blockModeWrite(Ljava/lang/Object;)Z")+"\n    move-result v0\n    if-eqz v0, :p7_write_now\n    "+
                "invoke-direct {p0}, "+S+"->resetAvmSendMemo()V\n    const/4 v0, 0x0\n    return v0\n    :p7_write_now");
        once(".line 4762\n    const-wide/16 v0, 0x3c",
                ".line 4762\n    "+call("","sessionDelay()J")+"\n    move-result-wide v0");
        before("new-instance v1, "+BASE+"SignalMonitor;",call("p0","begin(Ljava/lang/Object;)V"));
        enter(".method private stopLinkInternal()V",call("","end()V"));
        // normSide maps an absent direction to LEFT. Do not write that stock
        // transform to a surface that is still displaying an assigned side.
        after(".line 3735\n    :cond_12",
                "invoke-static/range {p2 .. p2}, Lcom/p7/addons/BranchFisheyeHook;->isSide(Ljava/lang/Object;)Z\n    "+
                "move-result v4\n    if-nez v4, :p7_valid_side\n    return-void\n    :p7_valid_side");
        // Notify the projection only after removal on the main thread.
        after(".line 2066\n    invoke-direct {p0}, "+S+"->removeOverlay()V",
                "const-string v0, \"P\"\n    invoke-static {v0}, Lcom/p7/addons/DewarpGles;->hidden(Ljava/lang/String;)V");
        after(".line 2068\n    :cond_2f\n    const/4 p1, 0x1\n\n    invoke-direct {p0, p1}, "+S+"->destroySecondaryWindow(Z)V",
                "const-string v0, \"S\"\n    invoke-static {v0}, Lcom/p7/addons/DewarpGles;->hidden(Ljava/lang/String;)V");
        enter(".method public onDestroy()V",call("","end()V")+
                "\n    invoke-static {p0}, Lcom/p7/addons/BranchFisheyeHook;->releaseService(Ljava/lang/Object;)V");
        String check=call("p0","blocked(Ljava/lang/Object;)Z")+"\n    move-result v0\n    if-eqz v0, :p7_continue\n    ";
        enter(".method private applyAssignment("+"Ljava/lang/String;".repeat(5)+")V",
                check+"const/4 p1, 0x0\n    const/4 p2, 0x0\n    const/4 p3, 0x0\n    const/4 p4, 0x0\n    :p7_continue\n    "+
                "invoke-static {p0, p1, p2, p3, p4}, Lcom/p7/addons/BranchFisheyeHook;->assignPair(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z\n    "+
                "move-result v0\n    if-eqz v0, :p7_ordered\n    "+
                "move-object v0, p1\n    move-object p1, p3\n    move-object p3, v0\n    "+
                "move-object v0, p2\n    move-object p2, p4\n    move-object p4, v0\n    :p7_ordered\n    "+
                call("p3, p4","skipSecondary(Ljava/lang/String;Ljava/lang/String;)Z")+
                "\n    move-result v0\n    if-eqz v0, :p7_keep_secondary\n    const/4 p3, 0x0\n    const/4 p4, 0x0\n    :p7_keep_secondary");
        // The side comparison has already succeeded. A TURN/WARN label change
        // on a persistent pair does not need setSlotVisible or a new transform.
        for(boolean first:new boolean[]{true,false}) {
            String reg=first?"v0":"v3", side=first?"p1":"p3", kind=first?"p2":"p4";
            String slot=first?"P":"S", done=":p7_compare_"+slot;
            String match="invoke-static {"+reg+", "+kind+"}, "+S+
                    "->sameStr(Ljava/lang/String;Ljava/lang/String;)Z\n\n    move-result "+reg+
                    "\n\n    if-nez "+reg+", "+(first?":cond_13":":cond_27");
            once(match,match+"\n    if-eqz p1, "+done+"\n    if-eqz p3, "+done+
                    "\n    "+call("","persistentViews()Z")+"\n    move-result v4\n    if-eqz v4, "+done+
                    "\n    const-string v4, \""+slot+"\"\n    invoke-direct {p0, v4, "+side+", "+kind+"}, "+S+
                    "->updateSlotLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V\n    goto "+
                    (first?":cond_13":":cond_27")+"\n    "+done);
        }
        // Position the host before revealing it, including a reused secondary.
        once("const/high16 v8, 0x3f800000    # 1.0f\n\n    invoke-virtual {v7, v8}, Landroid/view/View;->setAlpha(F)V",
                "const/4 v8, 0x0\n    invoke-virtual {v7, v8}, Landroid/view/View;->setAlpha(F)V");
        String show="invoke-direct {p0, p1, v0, v3}, "+S+"->setSlotVisible(Ljava/lang/String;Landroid/view/View;Z)V";
        once(".line 2103\n    :cond_4a\n    const/4 v3, 0x1\n\n    "+show, ".line 2103\n    :cond_4a");
        after(".line 2106\n    invoke-direct {p0, p1, v1}, "+S+"->applySlotTransform(Ljava/lang/String;Ljava/lang/String;)V",
                "const/4 v3, 0x1\n    "+show);
        enter(".method private scheduleOpenRetry()Z",check+"const/4 v0, 0x0\n    return v0\n    :p7_continue");
        before(".line 5676\n    :try_start_0",check+"return-void\n    :p7_continue");
        for(String method:new String[]{"openCamera()V","renderSlot(Ljava/lang/String;)V","sendAvmMode(I)V",
                "doRebuildSession()V","tryCamera1Fallback()V","recoverOverlayTexture(Ljava/lang/String;)V",
                "recoverStalledOutput(Ljava/lang/String;)V"})
            enter(".method private "+method,check+"return-void\n    :p7_continue");
        // Delayed 360/narrow exits already call evaluateSlots() immediately afterwards.
        // Discard the old forced mode write. syncAvmMode will run if a slot is actually needed.
        once("invoke-direct {p0, p1}, "+S+"->sendAvmModeForced(I)V",
             "invoke-direct {p0}, "+S+"->resetAvmSendMemo()V");
        before("const-string p1, \"TURN\"\n\n    return-object p1",
                call("p1","allowTurn(Ljava/lang/String;)Z")+"\n    move-result v0\n    if-eqz v0, :cond_9");
        // A persistent pair is requested via two synthetic WARN events. Retire both
        // synchronously, before the next turn can race the next warning poll.
        // Reuse the normal slot/camera teardown with a null suppressed direction.
        enter(".method private closeOverlayFromButton()V",
                call("","dismissPassenger()Z")+"\n    move-result v0\n    if-eqz v0, :p7_regular_close\n    "+
                "const/4 v0, 0x0\n    const/4 v2, 0x0\n    "+
                "iput-boolean v0, p0, "+S+"->evtWarnLeft:Z\n    "+
                "iput-boolean v0, p0, "+S+"->evtWarnRight:Z\n    "+
                "goto/16 :p7_close_direction\n    :p7_regular_close");
        before("iput-object v2, p0, "+S+"->closeSuppressedDir:Ljava/lang/String;",":p7_close_direction");
        // Skip the stock 'same side suppressed' log when exiting persistent mode.
        after("invoke-direct {p0}, "+S+"->updateCameraForSlots()V\n\n    .line 2932",
                "if-nez v2, :p7_log_direction\n    return-void\n    :p7_log_direction");
        // The original close path hides both slots but leaves their TURN
        // requests set. Its closeSuppressedDir only filters new callbacks.
        after("iput-object v2, p0, "+S+"->closeSuppressedDir:Ljava/lang/String;",
                "const/4 v1, 0x0\n    iput-boolean v1, p0, "+S+"->evtTurnLeft:Z\n    "+
                "iput-boolean v1, p0, "+S+"->evtTurnRight:Z");
        save();

        // Keep p0 (v9) and the service (v1) intact. v0/v2 are the original
        // left/right warning bits. Only v8 is needed to unpack the mask.
        load("CameraOverlayService$10");
        if (!text.contains(".method public run()V\n    .registers 10\n"))
            throw new IllegalStateException("Unexpected alarm callback register layout");
        String warnCall="invoke-static {v1, v0, v2}, "+S+"->access$1200("+S+"ZZ)V";
        before(warnCall,call("v1, v0, v2","mergePassenger(Landroid/content/Context;ZZ)I")+
                "\n    move-result v8\n    and-int/lit8 v0, v8, 0x1\n    shr-int/lit8 v2, v8, 0x1");
        save();

        // Preserve current lamp demand when the original code would discard a
        // turn edge during a factory view. applyAssignment still suppresses it.
        load("CameraOverlayService");
        freePositions();
        before("invoke-interface {v0, v1, v2}, "+addWindow,
                "invoke-static {v1}, Lcom/p7/addons/OverlayCorners;->applyWindow(Landroid/view/View;)V");
        after("iput-object v9, v0, "+BASE+"CameraOverlayService$BsdEditWindow;->closeView:Landroid/view/View;",
                call("v9","editorDone(Landroid/view/View;)V"));
        save();
        // Keep both stock pan axes in the free-layout editor.
        load("CameraOverlayService$9");
        enter(".method public run()V",
                "iget-object v0, p0, "+BASE+"CameraOverlayService$9;->val$direction:Ljava/lang/String;\n    "+
                call("v0","dequeue(Ljava/lang/String;)V"));
        for(int line:new int[]{1109,1117}) {
            before(".line "+line+"\n    return-void",
                    "iget-object v1, p0, "+BASE+"CameraOverlayService$9;->val$direction:Ljava/lang/String;\n    "+
                    "const/4 v2, 0x1\n    invoke-static {v0, v1, v2}, "+S+"->access$1700("+S+"Ljava/lang/String;Z)V\n    ");
        }
        save();

        for(String listener:new String[]{"15","23"}) {
            load("CameraOverlayService$"+listener);
            enter(".method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V",
                    call("",listener.equals("23")?"primaryFrame()V":"secondaryFrame()V"));
            save();
        }
        load("CameraOverlayService$26");
        once("if-eqz p1, :cond_22\n\n    .line 4696",
            "if-nez p1, :p7_build_preview\n    iget-object p1, p0, "+BASE+"CameraOverlayService$26;->this$0:"+S+
            "\n    invoke-static {p1}, "+live+"idleOpened(Ljava/lang/Object;)V\n    return-void\n    :p7_build_preview\n    .line 4696");
        enter(".method public onOpened(Landroid/hardware/camera2/CameraDevice;)V",
            "iget-object v0, p0, "+BASE+"CameraOverlayService$26;->this$0:"+S+"\n    "+
            call("v0","blocked(Ljava/lang/Object;)Z")+"\n    move-result v0\n    if-eqz v0, :p7_opened\n    "+
            "invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V\n    "+
            "iget-object p1, p0, "+BASE+"CameraOverlayService$26;->this$0:"+S+"\n    "+
            "const/4 v0, 0x0\n    invoke-static {p1, v0}, "+S+"->access$8802("+S+"Z)Z\n    return-void\n    :p7_opened\n    "+call("","opened()V"));
        save();

        // Reset only between commands under the client's connection lock.
        load("AdbClient");
        String exec=".method private execInternal(Ljava/lang/String;)Ljava/lang/String;\n    .registers ";
        once(exec+"3",exec+"4");
        before("invoke-direct {p0}, "+BASE+"AdbClient;->ensureConnection()V",
                call("p1","reconnect(Ljava/lang/String;)Z")+"\n    move-result v1\n    if-eqz v1, :p7_connected\n    "+
                "invoke-direct {p0}, "+BASE+"AdbClient;->closeQuietly()V\n    :p7_connected");
        save();
        load("SignalGate");
        before("invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V",
                call("v3, v4","vehicleDelay(J)J")+"\n    move-result-wide v3");
        // Extend the two existing reads. Keep window headings so isOnScreen
        // cannot be attributed to the wrong package when navigation owns focus.
        String gearTail="AVM_DISPLAY_MODE|VCU_CURRENT_GEARLEV)";
        String windows="Window #[0-9]+ Window\\\\{.*com\\\\.xiaopeng\\\\.xmart\\\\.camera";
        if (text.split(java.util.regex.Pattern.quote(gearTail),-1).length!=3 ||
                text.split(java.util.regex.Pattern.quote(windows),-1).length!=4)
            throw new IllegalStateException("Unexpected SignalGate query count");
        for(String property:new String[]{"SCU_BSD_LEFT_WARNING","SCU_BSD_RIGHT_WARNING",
                "SCU_DOW_LWARNING","SCU_DOW_RWARNING","AVM_DISPLAY_MODE"}) gateDecoder(property);
        text=text.replace("lastEvent: ?Property=",EVENT_QUERY)
                 .replace(gearTail,"AVM_DISPLAY_MODE|VCU_CURRENT_GEARLEV|IMU_SCULOCAT_CARSPEED|SRS_PSNGR_OCCUPANCY_ST)")
                 .replace(windows,"Window #[0-9]+ Window\\\\{|isOnScreen=");
        // Keep snapshot, synchronous refresh and overlay policy on the same
        // visibility decision. The stock parser only checks a window title.
        replaceBody(".method private parseNarrow(Ljava/lang/String;)V",String.join("\n    ",
                ".registers 3",call("p1","windows(Ljava/lang/String;)Z"),"move-result v0",
                "iput-boolean v0, p0, "+BASE+"SignalGate;->narrowAssistActive:Z",
                "iput-boolean v0, p0, "+BASE+"SignalGate;->lastNarrowAssistActive:Z","return-void"));
        before("sput-object v0, "+BASE+"SignalGate;->PATTERN_GEAR:Ljava/util/regex/Pattern;",
                call("","gearPattern()Ljava/util/regex/Pattern;")+"\n    move-result-object v0");
        // Observe the existing main query, including the common exception exit.
        after(".line 269\n    const/4 v3, 0x1",call("","vehicleStart()V"));
        before(".line 270\n    if-eqz v4, :cond_19",call("v4","vehicleReply(Ljava/lang/String;)V"));
        after(":goto_99\n    :try_start_99",call("","vehicleFinish()V"));
        // v14/v15 mark successful left/right decodes. v1/v2 alone may be cached.
        String bars = "Lcom/p7/addons/WarningBars;->";
        before("iput-boolean v1, v0, "+BASE+"SignalGate;->bsdLeft:Z",
                "invoke-static {v14, v15, v1, v2}, "+bars+"sample(ZZZZ)V");
        enter(".method public refreshNarrowNow()Z",
                call("","reuseNarrow()Z")+"\n    move-result v0\n    if-eqz v0, :p7_query\n    "+
                "iget-boolean v0, p0, "+BASE+"SignalGate;->narrowAssistActive:Z\n    return v0\n    :p7_query");

        after("iput v5, v0, "+BASE+"SignalGate;->gearLevel:I",call("v5","gear(I)V"));
        after("iput-boolean v9, v0, "+BASE+"SignalGate;->factoryCameraForeground:Z",
                call("v9, v13","factory(ZZ)V"));
        save();

        load("SideWarning");
        String bar = BASE+"SideWarning;->";
        String fit = bars+"fit(Landroid/content/Context;Landroid/view/WindowManager$LayoutParams;)V";
        String constrain = "iget-object v1, p0, "+bar+"ctx:Landroid/content/Context;\n    "+
                "invoke-static {v1, v0}, "+fit;
        before("return-object v0", constrain);
        // applyDefaultPosition has only one local. p2 is freed after setting y.
        before("iget-object p2, p0, "+bar+"wm:Landroid/view/WindowManager;",
                "iget-object p2, p0, "+bar+"ctx:Landroid/content/Context;\n    "+
                "invoke-static {p2, v0}, "+fit);
        String snapshot = BASE+"SignalGate$Snapshot;";
        after("iput-object v2, p0, "+bar+"rightBar:Landroid/view/View;",
                "invoke-static {v4, v2}, "+bars+"prepare(Landroid/view/View;Landroid/view/View;)V");
        replaceBody(".method public update("+snapshot+"Z)V", String.join("\n    ",
                ".registers 6",
                "iget-boolean v0, p0, "+bar+"attached:Z",
                "if-eqz v0, :done",
                "iget-object v0, p0, "+bar+"leftBar:Landroid/view/View;",
                "iget-object v1, p0, "+bar+"rightBar:Landroid/view/View;",
                "const/4 v2, 0x1",
                "if-eqz p1, :render",
                "iget-boolean v2, p1, "+snapshot+"->bsdUnknown:Z",
                ":render",
                "invoke-static {v0, v1, p2, v2}, "+bars+"update(Landroid/view/View;Landroid/view/View;ZZ)V",
                ":done",
                "return-void"));
        save();

        load("SideWarning$1");
        // The stock right bar stores distance from the right edge.
        before("iget v3, p0, "+BASE+"SideWarning$1;->initX:I",
                "iget-boolean v3, p0, "+BASE+"SideWarning$1;->val$left:Z\n    "+
                "invoke-static {v3, v1}, "+bars+"dragDelta(ZI)I\n    move-result v1");
        after("iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I",
                "invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;\n    "+
                "move-result-object v1\n    invoke-static {v1, v0}, "+fit);
        save();

        load("CameraOverlayService$BsdSideGlowView");
        once("invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V",
                "iget-boolean v0, p0, "+BASE+"CameraOverlayService$BsdSideGlowView;->leftSide:Z\n    "+
                "invoke-static {p0, v1, v6, v0}, Lcom/p7/addons/BranchFisheyeHook;->drawWarning(Landroid/view/View;Landroid/graphics/Canvas;Landroid/graphics/Paint;Z)V");
        save();

        load("SignalMonitor");
        before("sput-object v0, "+BASE+"SignalMonitor;->PATTERN:Ljava/util/regex/Pattern;",
                call("","signalPattern()Ljava/util/regex/Pattern;")+"\n    move-result-object v0");
        text=text.replace("lastEvent: Property=BCM_(L|R)TURNLAMP_ST|VCU_CURRENT_GEARLEV",
                EVENT_QUERY+"(BCM_(L|R)TURNLAMP_ST|VCU_CURRENT_GEARLEV)");
        String poll="invoke-virtual {v0, v9}, "+BASE+"AdbClient;->exec(Ljava/lang/String;)Ljava/lang/String;\n\n    move-result-object v0";
        once(poll,call("","pollStart()V")+"\n    "+poll+"\n    "+call("v0","pollDone(Ljava/lang/String;)V"));
        before("iget-wide v8, v1, "+BASE+"SignalMonitor;->periodMs:J",call("","pollFinish()V"));
        // Only the normal off path waits. R, factory takeover and new turn
        // events bypass it. These three clock reads all belong to offSinceMs.
        for (int line : new int[]{209, 220, 222}) {
            String at=".line "+line+"\n    invoke-static {}, ";
            once(at+"Ljava/lang/System;->currentTimeMillis()J",at+"Landroid/os/SystemClock;->elapsedRealtime()J");
        }
        once(".field private static final OFF_DEBOUNCE_MS:J = 0x3e8L","");
        once("const-wide/16 v9, 0x3e8\n\n    cmp-long v0, v7, v9\n\n    if-ltz v0, :cond_243",
                call("v7, v8","confirmOff(J)Z")+"\n    move-result v0\n    if-eqz v0, :cond_243");
        after("iget-wide v8, v1, "+BASE+"SignalMonitor;->periodMs:J",
                call("v8, v9","lampDelay(J)J")+"\n    move-result-wide v8");
        after("move/from16 v14, v16",call("v14","left(Z)V"));
        after("move/from16 v15, v16",call("v15","right(Z)V"));
        // pollDone decodes the current gear before any lamp callback.
        save();

        load("GlCameraRelay");
        // Positive w selects a rectilinear view. Negative w keeps the legacy
        // radial filter. Zero is the unchanged 1280 x 720 source.
        String decl="uniform vec4 uDewarp;";
        String old="vec2 c = uDewarp.xy + d * (1.0 + uDewarp.w * rr) * uDewarp.z;";
        if(text.split(java.util.regex.Pattern.quote(old),-1).length!=3) throw new IllegalStateException("shader anchors");
        String road="vec2 c; if (uDewarp.w > 0.0) { "+
                // Same inverse sample as MirrorCurve. No additional texture reads.
                "vec2 m=d; if(uDewarp.x<0.9 && abs(d.x)<=0.5 && abs(d.y)<259.0/826.0){ "+
                "highp float x=(0.5-d.x)*826.0; highp float y=259.0+d.y*826.0; "+
                "highp float b=(3.35*smoothstep(63.,273.,x)*smoothstep(-440.,-259.,-x)-3.6*smoothstep(-140.,-20.,-x))*smoothstep(180.,346.,y)*smoothstep(-518.,-402.,-y) "+
                "+0.7*smoothstep(402.,507.,x)*smoothstep(-598.,-512.,-x)*smoothstep(138.,222.,y)*smoothstep(-370.,-286.,-y); "+
                "if(x<172. && y>343.){ float z=(x-85.)/31.; "+
                "float n=smoothstep(-172.,-111.,-x)*smoothstep(343.,416.,y)*smoothstep(-518.,-490.,-y)* "+
                "(2.15*smoothstep(451.,490.,y)*smoothstep(-52.,-4.,-x) "+
                "-1.5*smoothstep(430.,456.,y)*smoothstep(-490.,-468.,-y)*smoothstep(-100.,-59.,-x)*smoothstep(9.,44.,x) "+
                "-0.82*exp(-z*z)*smoothstep(-450.,-424.,-y)); "+
                "highp vec3 t=clamp(vec3(172.-x,y-343.,518.-y)/vec3(80.,60.,40.),0.,1.); "+
                "t=t*t*t*(10.+t*(-15.+6.*t)); b+=n+t.x*t.y*t.z*(0.04*(x-150.)+0.028*(y-413.)+1.1-b); } "+
                "m.y+=b/826.; float h=m.y*(826./259.); if(m.x>0.) m.y*=1.+0.56*m.x*m.x*(1.-h*h); } "+
                "vec3 ray = uRoad * vec3(m, 1.0); float len = max(length(ray.xy), 0.0001); "+
                "vec2 src = ray.xy * ((195.0 / 720.0) * (1.57079633 - atan(ray.z, len)) / len); "+
                "vec2 bound = vec2(317.5,177.5) / 720.0; "+
                "vec2 base = uRoadRaw.xy + mat2(uRoadRaw.z,-uRoadRaw.w,uRoadRaw.w,uRoadRaw.z)*d; "+
                "c = uDewarp.xy + clamp(mix(base, src, uDewarp.w), -bound, bound); "+
                "} else { c = uDewarp.xy + d * (1.0 + uDewarp.w * (vec2(rr) - uRoadRaw.xy)) * uDewarp.z; }";
        text=text.replace(decl,decl+" uniform mat3 uRoad; uniform vec4 uRoadRaw;").replace(old,road);
        // Keep the Ce1.34 coordinate mapping untouched. The shader source
        // occurs both as a field and as a literal in the link routine.
        String output="gl_FragColor = texture2D(uTexture, (uTexMatrix * vec4(q, 0.0, 1.0)).xy);";
        if(text.indexOf(output)<0 || text.indexOf(output)==text.lastIndexOf(output))
            throw new IllegalStateException("night output anchors");
        String night=String.join(" ",
            "vec2 uv=(uTexMatrix * vec4(q,0.0,1.0)).xy;",
            "vec4 col=texture2D(uTexture,uv);",
            "if(uNight>0.5){",
            "vec3 luma=vec3(0.299,0.587,0.114); float y=dot(col.rgb,luma);",
            "float t=1.0-y; float outY=y+0.50*y*t*t/((0.155+y)*(1.0+10.0*y*y))-0.075*y*y*y;",
            // Disable detail within two pixels of a quadrant seam. The
            // original centre sample remains unchanged there.
            "vec2 local=fract(q*2.0); vec2 edge=min(local,1.0-local)*vec2(640.0,360.0);",
            "if(min(edge.x,edge.y)>2.0 && y>0.035 && y<0.94){",
            "vec2 dx=uTexMatrix[0].xy/1280.0; vec2 dy=uTexMatrix[1].xy/720.0;",
            "vec3 neighbours=texture2D(uTexture,uv+dx).rgb+texture2D(uTexture,uv-dx).rgb",
            "+texture2D(uTexture,uv+dy).rgb+texture2D(uTexture,uv-dy).rgb;",
            "float diff=y-dot(neighbours*0.25,luma); float a=abs(diff);",
            "float mid=smoothstep(0.035,0.17,y)*(1.0-smoothstep(0.68,0.94,y));",
            "float mask=smoothstep(0.014,0.055,a)*(1.0-smoothstep(0.105,0.28,a));",
            "outY+=mid*clamp(0.42*diff*mask,-0.026,0.026); }",
            "float sat=0.86+0.22*smoothstep(0.035,0.23,y);",
            "col.rgb=clamp(vec3(outY)+(col.rgb-y)*sat,0.0,1.0); }",
            "gl_FragColor=col;");
        text=text.replace(decl,decl+" uniform float uNight;").replace(output,night);
        String relay=BASE+"GlCameraRelay;";
        String sig="("+BASE+"GlCameraRelay$Output;)Z";
        String init=".method private initProgram"+sig;
        int start=text.indexOf(init);
        if(start<0) throw new IllegalStateException("relay init");
        String classic=text.substring(start,text.indexOf("\n.end method",start)+"\n.end method".length())
                .replace(init,".method private initClassicProgram"+sig);
        String functions=Files.readString(Path.of("app/tools/Adaptive.glsl")).replaceAll("\\s+"," ");
        String main="void main() {\\n    vec2 p = vec2(vBufferCoord";
        if(text.split(java.util.regex.Pattern.quote(main),-1).length!=3) throw new IllegalStateException("relay main");
        text=text.replace(decl,functions+" "+decl)
                .replace(main,main.replace("{","{ if(uStage>0.5){gl_FragColor=measure();return;}"))
                .replace("if(uNight>0.5){","if(uQuality>0.0){col.rgb=enhance(q,uv,col.rgb);} else if(uNight>0.5){");
        once(init,classic+"\n\n"+init+"\n    .registers 3\n"+
                "    invoke-direct {p0, p1}, "+relay+"->initAdaptiveProgram"+sig+"\n    move-result v0\n"+
                "    if-nez v0, :ready\n    invoke-static {}, Lcom/p7/addons/AdaptiveGles;->unavailable()V\n"+
                "    invoke-direct {p0, p1}, "+relay+"->initClassicProgram"+sig+"\n    move-result v0\n"+
                "    :ready\n    return v0\n.end method\n\n.method private initAdaptiveProgram"+sig);
        enter(".method private releaseOutputGl("+BASE+"GlCameraRelay$Output;)V",
                "invoke-static {}, Lcom/p7/addons/AdaptiveGles;->release()V");
        after("invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V",
                call("v0","input(Landroid/graphics/SurfaceTexture;)V"));
        save();

        load("GlCameraRelay$DrawTask");
        // Attribute pointer registers v7/v8 are dead until framePtsNs is loaded.
        String out=BASE+"GlCameraRelay$Output;";
        before("invoke-static {v5, v2, v1}, Landroid/opengl/GLES20;->glDrawArrays(III)V",
                "iget-object v8, p0, "+BASE+"GlCameraRelay$DrawTask;->o:"+out+
                "\n    iget v7, v8, "+out+"->width:I\n    iget v8, v8, "+out+"->height:I"+
                "\n    invoke-static {v7, v8}, Lcom/p7/addons/AdaptiveGles;->analyze(II)V");
        // v1 and v9 are both overwritten immediately after swap in this pinned build.
        after("invoke-static {v1, v9}, Landroid/opengl/EGL14;->eglSwapBuffers(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z",
            "move-result v9\n    iget-object v1, p0, "+BASE+"GlCameraRelay$DrawTask;->o:"+BASE+"GlCameraRelay$Output;\n    "+
            "iget-object v1, v1, "+BASE+"GlCameraRelay$Output;->target:"+BASE+"GlCameraRelay$Target;\n    "+
            "iget-object v1, v1, "+BASE+"GlCameraRelay$Target;->key:Ljava/lang/String;\n    "+
            call("v1, v9","output(Ljava/lang/String;Z)V"));
        save();
    }
    public static void main(String[] args) throws IOException {
        new PatchOverlay(Path.of(args[0])).patch();
    }
}
