.class public final Lcom/xiaopeng/qa/camera/SignalMonitor;
.super Ljava/lang/Object;
.source "SignalMonitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;
    }
.end annotation


# static fields
.field private static final CMD:Ljava/lang/String; = "dumpsys car_service | grep -E \'lastEvent: Property=BCM_(L|R)TURNLAMP_ST|VCU_CURRENT_GEARLEV\'"

.field private static final GEAR_REVERSE:I = 0x3

.field private static final MIN_POLL_INTERVAL_MS:J = 0xc8L

.field private static final OFF_DEBOUNCE_MS:J = 0x3e8L

.field private static final PATTERN:Ljava/util/regex/Pattern;

.field private static final TAG:Ljava/lang/String; = "SignalMonitor"


# instance fields
.field private final adb:Lcom/xiaopeng/qa/camera/AdbClient;

.field private connectedNotified:Z

.field private final listener:Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;

.field private final lock:Ljava/lang/Object;

.field private offSinceMs:J

.field private final periodMs:J

.field private final running:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private thread:Ljava/lang/Thread;


# direct methods
.method public static synthetic $r8$lambda$iIVZgnbh_mJO6Pr-uWgignK66Vg(Lcom/xiaopeng/qa/camera/SignalMonitor;)V
    .registers 1

    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/SignalMonitor;->loop()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 44
    nop

    .line 45
    const-string v0, "Property=(\\w+).*?int32Values:\\s*\\[([^\\]]*)\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/xiaopeng/qa/camera/SignalMonitor;->PATTERN:Ljava/util/regex/Pattern;

    .line 44
    return-void
.end method

.method public constructor <init>(Lcom/xiaopeng/qa/camera/AdbClient;Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;J)V
    .registers 9

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 64
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->offSinceMs:J

    .line 66
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->lock:Ljava/lang/Object;

    .line 68
    iput-boolean v1, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->connectedNotified:Z

    .line 71
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->adb:Lcom/xiaopeng/qa/camera/AdbClient;

    .line 72
    iput-object p2, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->listener:Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;

    .line 73
    iput-wide p3, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->periodMs:J

    .line 74
    return-void
.end method

.method private loop()V
    .registers 19

    .line 120
    move-object/from16 v1, p0

    .line 121
    nop

    .line 122
    nop

    .line 123
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 125
    :goto_9
    :try_start_9
    iget-object v0, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0
    :try_end_f
    .catchall {:try_start_9 .. :try_end_f} :catchall_309

    if-eqz v0, :cond_2f5

    .line 127
    const/4 v8, 0x1

    :try_start_12
    iget-object v0, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->adb:Lcom/xiaopeng/qa/camera/AdbClient;

    const-string v9, "dumpsys car_service | grep -E \'lastEvent: Property=BCM_(L|R)TURNLAMP_ST|VCU_CURRENT_GEARLEV\'"

    invoke-virtual {v0, v9}, Lcom/xiaopeng/qa/camera/AdbClient;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 132
    nop

    .line 133
    nop

    .line 134
    nop

    .line 135
    nop

    .line 136
    if-eqz v0, :cond_8a

    .line 137
    const-string v9, "\\r?\\n"

    invoke-virtual {v0, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    array-length v10, v9

    move v14, v3

    move v15, v4

    move v12, v6

    const/4 v11, 0x0

    const/4 v13, 0x0

    :goto_2c
    if-ge v11, v10, :cond_8e

    aget-object v0, v9, v11

    .line 138
    sget-object v2, Lcom/xiaopeng/qa/camera/SignalMonitor;->PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 139
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v0
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_3a} :catch_29e
    .catchall {:try_start_12 .. :try_end_3a} :catchall_309

    if-eqz v0, :cond_86

    .line 140
    nop

    .line 142
    const/4 v0, 0x2

    :try_start_3e
    invoke-virtual {v2, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_4a} :catch_4b
    .catchall {:try_start_3e .. :try_end_4a} :catchall_309

    .line 144
    goto :goto_4d

    .line 143
    :catch_4b
    move-exception v0

    const/4 v0, 0x0

    .line 145
    :goto_4d
    if-eqz v0, :cond_52

    move/from16 v16, v8

    goto :goto_54

    :cond_52
    const/16 v16, 0x0

    .line 146
    :goto_54
    move/from16 v17, v0

    :try_start_56
    invoke-virtual {v2, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const-string v8, "LTURNLAMP"

    invoke-virtual {v0, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_65

    move/from16 v14, v16

    goto :goto_86

    .line 147
    :cond_65
    const/4 v8, 0x1

    invoke-virtual {v2, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const-string v8, "RTURNLAMP"

    invoke-virtual {v0, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_75

    move/from16 v15, v16

    goto :goto_86

    .line 148
    :cond_75
    const/4 v8, 0x1

    invoke-virtual {v2, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "GEARLEV"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_86

    .line 149
    nop

    .line 150
    move/from16 v12, v17

    const/4 v13, 0x1

    .line 137
    :cond_86
    :goto_86
    add-int/lit8 v11, v11, 0x1

    const/4 v8, 0x1

    goto :goto_2c

    .line 136
    :cond_8a
    move v14, v3

    move v15, v4

    move v12, v6

    const/4 v13, 0x0

    .line 155
    :cond_8e
    if-eqz v13, :cond_ee

    .line 156
    const/4 v0, 0x3

    if-ne v12, v0, :cond_95

    const/4 v2, 0x1

    goto :goto_96

    :cond_95
    const/4 v2, 0x0

    .line 157
    :goto_96
    if-eq v2, v5, :cond_ef

    .line 158
    const-string v8, "SignalMonitor"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u6863\u4f4d\u53d8\u5316 gear="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " reverse="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "\uff08R\u6863\u5b9e\u8f66\u5e94\u8f93\u51fa gear="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, "\uff0c\u82e5\u4e0d\u7b26\u8bf7\u6539 GEAR_REVERSE \u5e38\u91cf\uff09"

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    iget-object v0, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->listener:Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u6863\u4f4d\u53d8\u5316 gear="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    if-eqz v2, :cond_e0

    const-string v9, "\uff0cR \u6863\uff1a\u6291\u5236\u6253\u706f\u8054\u52a8"

    goto :goto_e2

    :cond_e0
    const-string v9, ""

    :goto_e2
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8}, Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;->onLog(Ljava/lang/String;)V
    :try_end_ed
    .catch Ljava/lang/Exception; {:try_start_56 .. :try_end_ed} :catch_29e
    .catchall {:try_start_56 .. :try_end_ed} :catchall_309

    goto :goto_ef

    .line 155
    :cond_ee
    move v2, v5

    .line 163
    :cond_ef
    :goto_ef
    nop

    .line 165
    :try_start_f0
    iget-boolean v0, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->connectedNotified:Z

    if-nez v0, :cond_11a

    .line 166
    const/4 v7, 0x1

    iput-boolean v7, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->connectedNotified:Z
    :try_end_f7
    .catch Ljava/lang/Exception; {:try_start_f0 .. :try_end_f7} :catch_29b
    .catchall {:try_start_f0 .. :try_end_f7} :catchall_309

    .line 168
    :try_start_f7
    iget-object v0, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->listener:Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;

    invoke-interface {v0}, Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;->onAdbConnected()V
    :try_end_fc
    .catch Ljava/lang/Exception; {:try_start_f7 .. :try_end_fc} :catch_fd
    .catchall {:try_start_f7 .. :try_end_fc} :catchall_309

    .line 171
    goto :goto_11a

    .line 169
    :catch_fd
    move-exception v0

    .line 170
    :try_start_fe
    const-string v7, "SignalMonitor"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onAdbConnected \u56de\u8c03\u5f02\u5e38: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    :cond_11a
    :goto_11a
    if-eqz v14, :cond_120

    if-nez v3, :cond_120

    const/4 v0, 0x1

    goto :goto_121

    :cond_120
    const/4 v0, 0x0

    .line 179
    :goto_121
    if-eqz v15, :cond_127

    if-nez v4, :cond_127

    const/4 v7, 0x1

    goto :goto_128

    :cond_127
    const/4 v7, 0x0

    .line 180
    :goto_128
    if-nez v14, :cond_12f

    if-eqz v15, :cond_12d

    goto :goto_12f

    :cond_12d
    const/4 v8, 0x0

    goto :goto_130

    :cond_12f
    :goto_12f
    const/4 v8, 0x1

    .line 181
    :goto_130
    if-nez v3, :cond_137

    if-eqz v4, :cond_135

    goto :goto_137

    :cond_135
    const/4 v9, 0x0

    goto :goto_138

    :cond_137
    :goto_137
    const/4 v9, 0x1

    .line 182
    :goto_138
    if-eqz v14, :cond_13e

    if-eqz v15, :cond_13e

    const/4 v10, 0x1

    goto :goto_13f

    :cond_13e
    const/4 v10, 0x0

    .line 183
    :goto_13f
    if-eqz v3, :cond_145

    if-eqz v4, :cond_145

    const/4 v11, 0x1

    goto :goto_146

    :cond_145
    const/4 v11, 0x0

    .line 184
    :goto_146
    move/from16 v16, v14

    const-wide/16 v13, -0x1

    if-eqz v2, :cond_183

    .line 185
    if-nez v5, :cond_17c

    if-eqz v9, :cond_17c

    .line 186
    const-string v0, "SignalMonitor"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "R \u6863\u4ecb\u5165\uff1a\u6536\u8d77\u6253\u706f\u6d6e\u7a97\uff08\u4e0d\u8986\u76d6\u5012\u8f66\u5f71\u50cf\uff09 L="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move/from16 v8, v16

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " R="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    iget-object v0, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->listener:Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;

    const/4 v7, 0x0

    const/4 v9, 0x0

    invoke-interface {v0, v7, v9}, Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;->onSignalChanged(Ljava/lang/String;Z)V

    goto :goto_17e

    .line 185
    :cond_17c
    move/from16 v8, v16

    .line 189
    :goto_17e
    iput-wide v13, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->offSinceMs:J

    move v13, v8

    goto/16 :goto_291

    .line 190
    :cond_183
    move/from16 v13, v16

    if-eqz v10, :cond_1b9

    .line 192
    if-nez v11, :cond_1b3

    .line 193
    const-string v0, "SignalMonitor"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u53cc\u95ea\u68c0\u6d4b\uff1a\u4e0a\u62a5 BOTH\uff0c\u662f\u5426\u53cc\u4fa7\u51fa\u56fe\u7531\u5f00\u5173\u51b3\u5b9a L="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " R="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    iget-object v0, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->listener:Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;

    const-string v7, "BOTH"

    const/4 v8, 0x1

    invoke-interface {v0, v7, v8}, Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;->onSignalChanged(Ljava/lang/String;Z)V

    .line 196
    :cond_1b3
    const-wide/16 v7, -0x1

    iput-wide v7, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->offSinceMs:J

    goto/16 :goto_291

    .line 197
    :cond_1b9
    if-eqz v11, :cond_1f0

    .line 201
    if-eqz v13, :cond_1ce

    .line 202
    const-string v0, "SignalMonitor"

    const-string v7, "\u53cc\u95ea\u9000\u51fa\u8f6c\u4e3a\u5de6\u706f\u6301\u7eed\u4eae\uff0c\u91cd\u6295 LEFT"

    invoke-static {v0, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    iget-object v0, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->listener:Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;

    const-string v7, "LEFT"

    const/4 v8, 0x1

    invoke-interface {v0, v7, v8}, Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;->onSignalChanged(Ljava/lang/String;Z)V

    goto/16 :goto_291

    .line 204
    :cond_1ce
    if-eqz v15, :cond_1e1

    .line 205
    const-string v0, "SignalMonitor"

    const-string v7, "\u53cc\u95ea\u9000\u51fa\u8f6c\u4e3a\u53f3\u706f\u6301\u7eed\u4eae\uff0c\u91cd\u6295 RIGHT"

    invoke-static {v0, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    iget-object v0, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->listener:Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;

    const-string v7, "RIGHT"

    const/4 v8, 0x1

    invoke-interface {v0, v7, v8}, Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;->onSignalChanged(Ljava/lang/String;Z)V

    goto/16 :goto_291

    .line 208
    :cond_1e1
    const-string v0, "SignalMonitor"

    const-string v7, "\u53cc\u95ea\u9000\u51fa\u4e14\u53cc\u706f\u5168\u706d\uff0c\u8fdb\u5165\u7184\u706d\u53bb\u6296"

    invoke-static {v0, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iput-wide v7, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->offSinceMs:J

    goto/16 :goto_291

    .line 211
    :cond_1f0
    if-nez v0, :cond_249

    if-eqz v7, :cond_1f5

    goto :goto_249

    .line 217
    :cond_1f5
    if-nez v8, :cond_244

    .line 219
    if-eqz v9, :cond_201

    .line 220
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iput-wide v7, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->offSinceMs:J

    goto/16 :goto_291

    .line 221
    :cond_201
    iget-wide v7, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->offSinceMs:J

    const-wide/16 v9, -0x1

    cmp-long v0, v7, v9

    if-eqz v0, :cond_291

    .line 222
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iget-wide v9, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->offSinceMs:J

    sub-long/2addr v7, v9

    .line 223
    const-wide/16 v9, 0x3e8

    cmp-long v0, v7, v9

    if-ltz v0, :cond_243

    .line 224
    const-string v0, "SignalMonitor"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u8f6c\u5411\u4fe1\u53f7 \u7184\u706d L="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " R="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    iget-object v0, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->listener:Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-interface {v0, v7, v8}, Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;->onSignalChanged(Ljava/lang/String;Z)V

    .line 226
    const-wide/16 v7, -0x1

    iput-wide v7, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->offSinceMs:J

    .line 228
    :cond_243
    goto :goto_291

    .line 231
    :cond_244
    const-wide/16 v7, -0x1

    iput-wide v7, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->offSinceMs:J

    goto :goto_291

    .line 213
    :cond_249
    :goto_249
    if-eqz v0, :cond_24e

    const-string v0, "LEFT"

    goto :goto_250

    :cond_24e
    const-string v0, "RIGHT"

    .line 214
    :goto_250
    const-string v7, "SignalMonitor"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u8f6c\u5411\u4fe1\u53f7 \u4eae\u8d77\u8fb9\u6cbf dir="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " L="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " R="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " gear="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    iget-object v7, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->listener:Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;

    const/4 v8, 0x1

    invoke-interface {v7, v0, v8}, Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;->onSignalChanged(Ljava/lang/String;Z)V

    .line 216
    const-wide/16 v7, -0x1

    iput-wide v7, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->offSinceMs:J
    :try_end_290
    .catch Ljava/lang/Exception; {:try_start_fe .. :try_end_290} :catch_29b
    .catchall {:try_start_fe .. :try_end_290} :catchall_309

    .line 217
    nop

    .line 233
    :cond_291
    :goto_291
    nop

    .line 234
    nop

    .line 235
    nop

    .line 236
    nop

    .line 243
    move v5, v2

    move v6, v12

    move v3, v13

    move v4, v15

    const/4 v7, 0x0

    goto :goto_2e6

    .line 237
    :catch_29b
    move-exception v0

    const/4 v7, 0x0

    goto :goto_29f

    :catch_29e
    move-exception v0

    .line 238
    :goto_29f
    const/4 v2, 0x1

    add-int/2addr v7, v2

    .line 239
    :try_start_2a1
    const-string v2, "AdbClient"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u8f6e\u8be2\u5931\u8d25: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    const/4 v2, 0x1

    if-eq v7, v2, :cond_2c0

    rem-int/lit8 v2, v7, 0xa

    if-nez v2, :cond_2e6

    .line 241
    :cond_2c0
    iget-object v2, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->listener:Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u8f6e\u8be2\u5931\u8d25(\u7b2c"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\u6b21): "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Lcom/xiaopeng/qa/camera/SignalMonitor$Listener;->onLog(Ljava/lang/String;)V
    :try_end_2e6
    .catchall {:try_start_2a1 .. :try_end_2e6} :catchall_309

    .line 246
    :cond_2e6
    :goto_2e6
    :try_start_2e6
    iget-wide v8, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->periodMs:J

    const-wide/16 v10, 0xc8

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2f1
    .catch Ljava/lang/InterruptedException; {:try_start_2e6 .. :try_end_2f1} :catch_2f3
    .catchall {:try_start_2e6 .. :try_end_2f1} :catchall_309

    .line 249
    goto/16 :goto_9

    .line 247
    :catch_2f3
    move-exception v0

    .line 248
    nop

    .line 254
    :cond_2f5
    iget-object v0, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 255
    iget-object v2, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 256
    :try_start_2fe
    iget-object v0, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->lock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 257
    monitor-exit v2

    .line 258
    nop

    .line 259
    return-void

    .line 257
    :catchall_306
    move-exception v0

    monitor-exit v2
    :try_end_308
    .catchall {:try_start_2fe .. :try_end_308} :catchall_306

    throw v0

    .line 254
    :catchall_309
    move-exception v0

    iget-object v2, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 255
    iget-object v2, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 256
    :try_start_313
    iget-object v1, v1, Lcom/xiaopeng/qa/camera/SignalMonitor;->lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 257
    monitor-exit v2
    :try_end_319
    .catchall {:try_start_313 .. :try_end_319} :catchall_31a

    .line 258
    throw v0

    .line 257
    :catchall_31a
    move-exception v0

    :try_start_31b
    monitor-exit v2
    :try_end_31c
    .catchall {:try_start_31b .. :try_end_31c} :catchall_31a

    throw v0
.end method


# virtual methods
.method public start()Z
    .registers 6

    .line 80
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 81
    :try_start_3
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_e

    monitor-exit v0

    return v2

    .line 82
    :cond_e
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->thread:Ljava/lang/Thread;

    if-eqz v1, :cond_22

    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 83
    const-string v1, "SignalMonitor"

    const-string v2, "\u65e7\u8f6e\u8be2\u7ebf\u7a0b\u672a\u9000\u51fa\uff08\u53ef\u80fd\u963b\u585e\u4e8e Socket read 15s\uff09\uff0c\u6682\u4e0d\u542f\u52a8\u65b0\u7ebf\u7a0b"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 86
    :cond_22
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->thread:Ljava/lang/Thread;

    .line 87
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 88
    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lcom/xiaopeng/qa/camera/SignalMonitor$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/xiaopeng/qa/camera/SignalMonitor$$ExternalSyntheticLambda0;-><init>(Lcom/xiaopeng/qa/camera/SignalMonitor;)V

    const-string v4, "signal-monitor"

    invoke-direct {v1, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->thread:Ljava/lang/Thread;

    .line 89
    invoke-virtual {v1, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 90
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->thread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 91
    monitor-exit v0

    return v2

    .line 92
    :catchall_42
    move-exception v1

    monitor-exit v0
    :try_end_44
    .catchall {:try_start_3 .. :try_end_44} :catchall_42

    throw v1
.end method

.method public stop()V
    .registers 5

    .line 99
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 100
    :try_start_3
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 101
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->thread:Ljava/lang/Thread;

    .line 102
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_33

    .line 103
    if-eqz v1, :cond_32

    .line 104
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 106
    const-wide/16 v2, 0x7d0

    :try_start_13
    invoke-virtual {v1, v2, v3}, Ljava/lang/Thread;->join(J)V
    :try_end_16
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_16} :catch_17

    .line 108
    goto :goto_18

    .line 107
    :catch_17
    move-exception v0

    .line 109
    :goto_18
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 113
    :try_start_1b
    iget-object v2, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->thread:Ljava/lang/Thread;

    if-ne v2, v1, :cond_28

    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    move-result v1

    if-nez v1, :cond_28

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->thread:Ljava/lang/Thread;

    .line 114
    :cond_28
    iget-object v1, p0, Lcom/xiaopeng/qa/camera/SignalMonitor;->lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 115
    monitor-exit v0

    goto :goto_32

    :catchall_2f
    move-exception v1

    monitor-exit v0
    :try_end_31
    .catchall {:try_start_1b .. :try_end_31} :catchall_2f

    throw v1

    .line 117
    :cond_32
    :goto_32
    return-void

    .line 102
    :catchall_33
    move-exception v1

    :try_start_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_33

    throw v1
.end method
