.class public final Lcom/xiaopeng/qa/camera/AdbClient;
.super Ljava/lang/Object;
.source "AdbClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaopeng/qa/camera/AdbClient$Packet;
    }
.end annotation


# static fields
.field private static final AUTH_PUBKEY:I = 0x3

.field private static final AUTH_SIGNATURE:I = 0x2

.field private static final AUTH_TOKEN:I = 0x1

.field private static final A_VERSION:I = 0x1000001

.field private static final CMD_AUTH:I = 0x48545541

.field private static final CMD_CLSE:I = 0x45534c43

.field private static final CMD_CNXN:I = 0x4e584e43

.field private static final CMD_OKAY:I = 0x59414b4f

.field private static final CMD_OPEN:I = 0x4e45504f

.field private static final CMD_WRTE:I = 0x45545257

.field private static final DI_SHA1:[B

.field private static final MAX_PAYLOAD:I = 0x40000

.field private static final PAIR_REPUB_GAP:J = 0x7530L

.field private static final PAIR_TIMEOUT:J = 0x2bf20L

.field private static final TAG:Ljava/lang/String; = "AdbClient"


# instance fields
.field private final connLock:Ljava/lang/Object;

.field private final host:Ljava/lang/String;

.field private volatile in:Ljava/io/InputStream;

.field private nextLocalId:I

.field private volatile out:Ljava/io/OutputStream;

.field private volatile pairing:Z

.field private final port:I

.field private final privateKeyDer:[B

.field private volatile sock:Ljava/net/Socket;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 55
    const/16 v0, 0xf

    new-array v0, v0, [B

    fill-array-data v0, :array_a

    sput-object v0, Lcom/xiaopeng/qa/camera/AdbClient;->DI_SHA1:[B

    return-void

    :array_a
    .array-data 1
        0x30t
        0x21t
        0x30t
        0x9t
        0x6t
        0x5t
        0x2bt
        0xet
        0x3t
        0x2t
        0x1at
        0x5t
        0x0t
        0x4t
        0x14t
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/String;I[B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    const v0, 0x4e000001    # 5.3687098E8f

    iput v0, p0, Lcom/xiaopeng/qa/camera/AdbClient;->nextLocalId:I

    .line 70
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/AdbClient;->connLock:Ljava/lang/Object;

    .line 75
    iput-object p1, p0, Lcom/xiaopeng/qa/camera/AdbClient;->host:Ljava/lang/String;

    .line 76
    iput p2, p0, Lcom/xiaopeng/qa/camera/AdbClient;->port:I

    .line 77
    new-instance p1, Ljava/lang/String;

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p3, p2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 78
    nop

    .line 79
    const-string p2, "-----BEGIN [^-]+-----"

    const-string p3, ""

    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 80
    const-string p2, "-----END [^-]+-----"

    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 81
    const-string p2, "\\s"

    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 82
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/xiaopeng/qa/camera/AdbClient;->privateKeyDer:[B

    .line 83
    return-void
.end method

.method private closeQuietly()V
    .registers 2

    .line 349
    :try_start_0
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/AdbClient;->out:Ljava/io/OutputStream;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/AdbClient;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_9} :catch_a

    goto :goto_b

    :catch_a
    move-exception v0

    .line 350
    :cond_b
    :goto_b
    :try_start_b
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/AdbClient;->in:Ljava/io/InputStream;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/AdbClient;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_14} :catch_15

    goto :goto_16

    :catch_15
    move-exception v0

    .line 351
    :cond_16
    :goto_16
    :try_start_16
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/AdbClient;->sock:Ljava/net/Socket;

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/AdbClient;->sock:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_1f} :catch_20

    goto :goto_21

    :catch_20
    move-exception v0

    .line 352
    :cond_21
    :goto_21
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xiaopeng/qa/camera/AdbClient;->sock:Ljava/net/Socket;

    .line 353
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/AdbClient;->in:Ljava/io/InputStream;

    .line 354
    iput-object v0, p0, Lcom/xiaopeng/qa/camera/AdbClient;->out:Ljava/io/OutputStream;

    .line 355
    return-void
.end method

.method private connectAndAuth()V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 130
    const-string v0, "ADB \u516c\u94a5\u751f\u6210\u5931\u8d25: "

    const-string v1, "ADB \u7b7e\u540d\u5931\u8d25: "

    const-string v2, "AdbClient"

    new-instance v3, Ljava/net/Socket;

    invoke-direct {v3}, Ljava/net/Socket;-><init>()V

    .line 132
    :try_start_b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 133
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Socket \u8fde\u63a5\u5f00\u59cb host="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/xiaopeng/qa/camera/AdbClient;->host:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " port="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, p0, Lcom/xiaopeng/qa/camera/AdbClient;->port:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " (connect timeout=5000ms)"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    new-instance v6, Ljava/net/InetSocketAddress;

    iget-object v7, p0, Lcom/xiaopeng/qa/camera/AdbClient;->host:Ljava/lang/String;

    iget v8, p0, Lcom/xiaopeng/qa/camera/AdbClient;->port:I

    invoke-direct {v6, v7, v8}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v7, 0x1388

    invoke-virtual {v3, v6, v7}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 135
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Socket \u8fde\u63a5\u5b8c\u6210 \u8017\u65f6="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v4

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "ms"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    const v4, 0xea60

    invoke-virtual {v3, v4}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 139
    invoke-virtual {v3}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    .line 140
    invoke-virtual {v3}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    .line 143
    const-string v6, "host::features=shell_v2,cmd,stat_v2\u0000"

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v6, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    .line 144
    const/high16 v7, 0x40000

    const v8, 0x1000001

    const v9, 0x4e584e43    # 9.072519E8f

    invoke-static {v4, v9, v8, v7, v6}, Lcom/xiaopeng/qa/camera/AdbClient;->sendPacket(Ljava/io/OutputStream;III[B)V

    .line 145
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u5df2\u53d1 CNXN version=0x"

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v8}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " maxdata="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    nop

    .line 149
    nop

    .line 150
    const/4 v6, 0x0

    move v7, v6

    move v8, v7

    :goto_b2
    const/16 v10, 0x8

    if-ge v7, v10, :cond_1c6

    .line 151
    invoke-static {v5}, Lcom/xiaopeng/qa/camera/AdbClient;->recvPacket(Ljava/io/InputStream;)Lcom/xiaopeng/qa/camera/AdbClient$Packet;

    move-result-object v10

    .line 152
    iget v11, v10, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->command:I

    const/4 v12, 0x1

    if-ne v11, v9, :cond_e1

    .line 153
    nop

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6536\u5230 CNXN \u8ba4\u8bc1\u901a\u8fc7 \u6a2a\u5e45\u524d40\u5b57\u8282="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v10, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->payload:[B

    const/16 v6, 0x28

    invoke-static {v1, v6}, Lcom/xiaopeng/qa/camera/AdbClient;->hexPrefix([BI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    move v6, v12

    goto/16 :goto_1c6

    .line 157
    :cond_e1
    iget v11, v10, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->command:I

    const v13, 0x48545541

    if-ne v11, v13, :cond_1c2

    iget v11, v10, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->arg0:I

    if-eq v11, v12, :cond_ee

    goto/16 :goto_1c2

    .line 158
    :cond_ee
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\u6536\u5230 AUTH TOKEN \u7b2c"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    add-int/lit8 v14, v7, 0x1

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, "\u6b21"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v2, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10c
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_10c} :catch_226

    .line 159
    const-string v11, " \u5806\u6808="

    if-nez v8, :cond_164

    .line 162
    :try_start_110
    iget-object v8, v10, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->payload:[B

    invoke-direct {p0, v8}, Lcom/xiaopeng/qa/camera/AdbClient;->signToken([B)[B

    move-result-object v8
    :try_end_116
    .catch Ljava/lang/Exception; {:try_start_110 .. :try_end_116} :catch_124
    .catch Ljava/io/IOException; {:try_start_110 .. :try_end_116} :catch_226

    .line 166
    nop

    .line 167
    const/4 v10, 0x2

    :try_start_118
    invoke-static {v4, v13, v10, v6, v8}, Lcom/xiaopeng/qa/camera/AdbClient;->sendPacket(Ljava/io/OutputStream;III[B)V

    .line 168
    nop

    .line 169
    const-string v8, "\u5df2\u53d1 AUTH TYPE=2 \u7b7e\u540d"

    invoke-static {v2, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    move v8, v12

    goto/16 :goto_1c2

    .line 163
    :catch_124
    move-exception v0

    .line 164
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    new-instance v2, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 173
    :cond_164
    const-string v1, "\u7b7e\u540d\u88ab\u62d2\uff0c\u8f6c\u5165 TYPE=3 \u516c\u94a5\u914d\u5bf9\u6d41\u7a0b"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_169
    .catch Ljava/io/IOException; {:try_start_118 .. :try_end_169} :catch_226

    .line 176
    :try_start_169
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/AdbClient;->pubkeyPayload()[B

    move-result-object v0
    :try_end_16d
    .catch Ljava/lang/Exception; {:try_start_169 .. :try_end_16d} :catch_182
    .catch Ljava/io/IOException; {:try_start_169 .. :try_end_16d} :catch_226

    .line 180
    nop

    .line 181
    const/4 v1, 0x3

    :try_start_16f
    invoke-static {v4, v13, v1, v6, v0}, Lcom/xiaopeng/qa/camera/AdbClient;->sendPacket(Ljava/io/OutputStream;III[B)V

    .line 182
    const-string v0, "\u5df2\u53d1 AUTH TYPE=3 PUBKEY\uff08ADB blob \u52a8\u6001\u63a8\u5bfc\uff09"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    invoke-direct {p0, v3, v5, v4}, Lcom/xiaopeng/qa/camera/AdbClient;->startPairing(Ljava/net/Socket;Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 185
    new-instance v0, Ljava/io/IOException;

    const-string v1, "ADB \u914d\u5bf9\u7b49\u5f85\u4e2d\uff08\u8bf7\u5728\u8f66\u673a\u5f39\u7a97\u70b9\u51fb\u5141\u8bb8\uff0c\u6700\u957f 180s\uff09"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 177
    :catch_182
    move-exception v1

    .line 178
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    new-instance v2, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 150
    :cond_1c2
    :goto_1c2
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_b2

    .line 187
    :cond_1c6
    :goto_1c6
    if-eqz v6, :cond_219

    .line 193
    const/16 v0, 0x3a98

    invoke-virtual {v3, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 194
    iput-object v3, p0, Lcom/xiaopeng/qa/camera/AdbClient;->sock:Ljava/net/Socket;

    .line 195
    iput-object v5, p0, Lcom/xiaopeng/qa/camera/AdbClient;->in:Ljava/io/InputStream;

    .line 196
    iput-object v4, p0, Lcom/xiaopeng/qa/camera/AdbClient;->out:Ljava/io/OutputStream;

    .line 197
    const-string v0, "id"

    invoke-direct {p0, v0}, Lcom/xiaopeng/qa/camera/AdbClient;->execOnConnection(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 198
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u8ba4\u8bc1\u63a2\u6d3b id \u8f93\u51fa="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez v0, :cond_1e9

    const-string v4, "null"

    goto :goto_1ed

    :cond_1e9
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    :goto_1ed
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    if-eqz v0, :cond_209

    const-string v1, "uid=2000"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_209

    .line 204
    const-string v0, "\u8ba4\u8bc1\u6210\u529f\uff08uid=2000 \u63a2\u6d3b\u901a\u8fc7\uff09\uff0c\u4fdd\u6301\u8fde\u63a5\u4f9b\u590d\u7528\uff08\u540e\u7eed\u8f6e\u8be2\u4e0d\u518d\u8d70 AUTH\uff09"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    nop

    .line 212
    return-void

    .line 200
    :cond_209
    const-string v0, "\u8ba4\u8bc1\u540e\u63a2\u6d3b\u672a\u786e\u8ba4 uid=2000"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/AdbClient;->closeQuietly()V

    .line 202
    new-instance v0, Ljava/io/IOException;

    const-string v1, "ADB \u8ba4\u8bc1\u672a\u901a\u8fc7\uff08exec id \u63a2\u6d3b\u5931\u8d25\uff09"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 188
    :cond_219
    const-string v0, "\u8ba4\u8bc1\u5931\u8d25\uff08\u8f66\u673a adbd \u672a\u4fe1\u4efb\u5185\u7f6e\u5bc6\u94a5\uff09"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    new-instance v0, Ljava/io/IOException;

    const-string v1, "ADB \u8ba4\u8bc1\u5931\u8d25\uff08\u8f66\u673a adbd \u672a\u4fe1\u4efb\u5185\u7f6e\u5bc6\u94a5\uff09"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_226
    .catch Ljava/io/IOException; {:try_start_16f .. :try_end_226} :catch_226

    .line 205
    :catch_226
    move-exception v0

    .line 206
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_23a

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u914d\u5bf9\u7b49\u5f85\u4e2d"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_23a

    .line 207
    throw v0

    .line 209
    :cond_23a
    :try_start_23a
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_23d
    .catch Ljava/io/IOException; {:try_start_23a .. :try_end_23d} :catch_23e

    goto :goto_23f

    :catch_23e
    move-exception v1

    .line 210
    :goto_23f
    throw v0
.end method

.method private ensureConnection()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    iget-boolean v0, p0, Lcom/xiaopeng/qa/camera/AdbClient;->pairing:Z

    if-nez v0, :cond_20

    .line 116
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/AdbClient;->sock:Ljava/net/Socket;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/AdbClient;->sock:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/xiaopeng/qa/camera/AdbClient;->sock:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_19

    .line 117
    return-void

    .line 119
    :cond_19
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/AdbClient;->closeQuietly()V

    .line 120
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/AdbClient;->connectAndAuth()V

    .line 121
    return-void

    .line 114
    :cond_20
    new-instance v0, Ljava/io/IOException;

    const-string v1, "ADB \u914d\u5bf9\u7b49\u5f85\u4e2d\uff08\u8bf7\u5728\u8f66\u673a\u5f39\u7a97\u70b9\u51fb\u5141\u8bb8\uff0c\u6700\u957f 180s\uff09"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private execInternal(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lcom/xiaopeng/qa/camera/AdbClient;->connLock:Ljava/lang/Object;

    monitor-enter v0

    .line 98
    :try_start_3
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/AdbClient;->ensureConnection()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_11

    .line 100
    :try_start_6
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/AdbClient;->execOnConnection(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_a} :catch_c
    .catchall {:try_start_6 .. :try_end_a} :catchall_11

    :try_start_a
    monitor-exit v0

    return-object p1

    .line 101
    :catch_c
    move-exception p1

    .line 103
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/AdbClient;->closeQuietly()V

    .line 104
    throw p1

    .line 106
    :catchall_11
    move-exception p1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_11

    throw p1
.end method

.method private execOnConnection(Ljava/lang/String;)Ljava/lang/String;
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 286
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 289
    iget v3, v0, Lcom/xiaopeng/qa/camera/AdbClient;->nextLocalId:I

    add-int/lit8 v4, v3, 0x1

    iput v4, v0, Lcom/xiaopeng/qa/camera/AdbClient;->nextLocalId:I

    .line 290
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "shell:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\u0000"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    .line 291
    iget-object v5, v0, Lcom/xiaopeng/qa/camera/AdbClient;->out:Ljava/io/OutputStream;

    const v6, 0x4e45504f    # 8.2759366E8f

    const/4 v7, 0x0

    invoke-static {v5, v6, v3, v7, v4}, Lcom/xiaopeng/qa/camera/AdbClient;->sendPacket(Ljava/io/OutputStream;III[B)V

    .line 292
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5df2\u53d1 OPEN localId=0x"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u547d\u4ee4\u524d80\u5b57\u8282="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 293
    const/16 v5, 0x50

    invoke-static {v1, v5}, Lcom/xiaopeng/qa/camera/AdbClient;->textPrefix(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 292
    const-string v4, "AdbClient"

    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    nop

    .line 300
    nop

    .line 301
    nop

    .line 302
    nop

    .line 303
    const-wide/16 v5, 0x0

    move v9, v7

    move v10, v9

    move v11, v10

    const/4 v8, 0x1

    .line 304
    :goto_6d
    const/4 v12, 0x0

    if-eqz v8, :cond_12f

    .line 305
    if-eqz v10, :cond_88

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    cmp-long v14, v14, v5

    if-gez v14, :cond_7b

    goto :goto_88

    .line 306
    :cond_7b
    const-string v0, "\u6d41\u9636\u6bb5\u8d85\u65f6\uff1a\u5df2\u5efa\u7acb 15 \u79d2\u672a\u6536\u5230 CLSE\uff0c\u8f93\u51fa\u4e0d\u5b8c\u6574"

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    new-instance v0, Ljava/io/IOException;

    const-string v1, "ADB \u547d\u4ee4\u6267\u884c\u8d85\u65f6\uff1a\u6d41\u5df2\u5efa\u7acb 15 \u79d2\u5185\u672a\u6536\u5230 CLSE\uff0c\u8f93\u51fa\u4e0d\u5b8c\u6574"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 309
    :cond_88
    :goto_88
    iget-object v14, v0, Lcom/xiaopeng/qa/camera/AdbClient;->in:Ljava/io/InputStream;

    invoke-static {v14}, Lcom/xiaopeng/qa/camera/AdbClient;->recvPacket(Ljava/io/InputStream;)Lcom/xiaopeng/qa/camera/AdbClient$Packet;

    move-result-object v14

    .line 310
    iget v15, v14, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->command:I

    const-wide/16 v16, 0x3a98

    const v1, 0x59414b4f

    if-ne v15, v1, :cond_c2

    iget v15, v14, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->arg1:I

    if-ne v15, v3, :cond_c2

    .line 311
    iget v11, v14, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->arg0:I

    .line 312
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u6536\u5230 OKAY remoteId=0x"

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v11}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    if-nez v10, :cond_12d

    .line 314
    nop

    .line 315
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    add-long v5, v5, v16

    const/4 v10, 0x1

    goto :goto_12d

    .line 317
    :cond_c2
    iget v15, v14, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->command:I

    const v13, 0x45545257

    if-ne v15, v13, :cond_119

    iget v13, v14, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->arg1:I

    if-ne v13, v3, :cond_119

    .line 318
    iget-object v13, v14, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->payload:[B

    iget-object v15, v14, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->payload:[B

    array-length v15, v15

    invoke-virtual {v2, v13, v7, v15}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 319
    iget-object v13, v0, Lcom/xiaopeng/qa/camera/AdbClient;->out:Ljava/io/OutputStream;

    iget v15, v14, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->arg0:I

    invoke-static {v13, v1, v3, v15, v12}, Lcom/xiaopeng/qa/camera/AdbClient;->sendPacket(Ljava/io/OutputStream;III[B)V

    .line 320
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u6536\u5230 WRTE \u5b57\u8282\u6570="

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v12, v14, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->payload:[B

    array-length v12, v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v12, " \u5185\u5bb9\u524d120\u5b57\u8282="

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v12, Ljava/lang/String;

    iget-object v13, v14, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->payload:[B

    sget-object v14, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v12, v13, v14}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 321
    const/16 v13, 0x78

    invoke-static {v12, v13}, Lcom/xiaopeng/qa/camera/AdbClient;->textPrefix(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 320
    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    if-nez v10, :cond_12d

    .line 323
    nop

    .line 324
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    add-long v5, v5, v16

    const/4 v10, 0x1

    goto :goto_12d

    .line 326
    :cond_119
    iget v1, v14, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->command:I

    const v12, 0x45534c43

    if-ne v1, v12, :cond_12d

    iget v1, v14, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->arg1:I

    if-ne v1, v3, :cond_12d

    .line 327
    nop

    .line 328
    nop

    .line 329
    const-string v1, "\u6536\u5230 CLSE"

    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move v8, v7

    const/4 v9, 0x1

    .line 331
    :cond_12d
    :goto_12d
    goto/16 :goto_6d

    .line 332
    :cond_12f
    if-eqz v9, :cond_174

    .line 339
    :try_start_131
    iget-object v0, v0, Lcom/xiaopeng/qa/camera/AdbClient;->out:Ljava/io/OutputStream;

    const v1, 0x45534c43

    invoke-static {v0, v1, v3, v11, v12}, Lcom/xiaopeng/qa/camera/AdbClient;->sendPacket(Ljava/io/OutputStream;III[B)V

    .line 340
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u53d1 CLSE localId=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " remoteId=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 341
    invoke-static {v11}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff08\u8fde\u63a5\u4fdd\u6301\u590d\u7528\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 340
    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_167
    .catch Ljava/io/IOException; {:try_start_131 .. :try_end_167} :catch_168

    .line 343
    goto :goto_169

    .line 342
    :catch_168
    move-exception v0

    .line 344
    :goto_169
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 333
    :cond_174
    const-string v0, "\u6d41\u5df2\u7ed3\u675f\u4f46\u672a\u6536\u5230 CLSE"

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 334
    new-instance v0, Ljava/io/IOException;

    const-string v1, "ADB \u547d\u4ee4\u672a\u5b8c\u6574\u8fd4\u56de\uff1a\u6d41\u5df2\u7ed3\u675f\u4f46\u672a\u6536\u5230 CLSE\uff0c\u8f93\u51fa\u4e0d\u5b8c\u6574"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static hexPrefix([BI)Ljava/lang/String;
    .registers 6

    .line 497
    if-nez p0, :cond_5

    const-string p0, "null"

    return-object p0

    .line 498
    :cond_5
    array-length v0, p0

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 499
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 500
    const/4 v1, 0x0

    :goto_10
    if-ge v1, p1, :cond_2f

    .line 501
    if-lez v1, :cond_19

    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 502
    :cond_19
    aget-byte v2, p0, v1

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%02X"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 500
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    .line 504
    :cond_2f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static leFixed(Ljava/math/BigInteger;I)[B
    .registers 5

    .line 433
    invoke-virtual {p0}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object p0

    .line 434
    new-array v0, p1, [B

    .line 435
    const/4 v1, 0x0

    :goto_7
    array-length v2, p0

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v1, v2, :cond_19

    .line 436
    array-length v2, p0

    add-int/lit8 v2, v2, -0x1

    sub-int/2addr v2, v1

    aget-byte v2, p0, v2

    aput-byte v2, v0, v1

    .line 435
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 438
    :cond_19
    return-object v0
.end method

.method private pubkeyPayload()[B
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 403
    const-string v0, "RSA"

    invoke-static {v0}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v0

    .line 404
    new-instance v1, Ljava/security/spec/PKCS8EncodedKeySpec;

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/AdbClient;->privateKeyDer:[B

    invoke-direct {v1, v2}, Ljava/security/spec/PKCS8EncodedKeySpec;-><init>([B)V

    invoke-virtual {v0, v1}, Ljava/security/KeyFactory;->generatePrivate(Ljava/security/spec/KeySpec;)Ljava/security/PrivateKey;

    move-result-object v0

    .line 405
    check-cast v0, Ljava/security/interfaces/RSAPrivateCrtKey;

    .line 406
    invoke-interface {v0}, Ljava/security/interfaces/RSAPrivateCrtKey;->getModulus()Ljava/math/BigInteger;

    move-result-object v1

    .line 407
    invoke-interface {v0}, Ljava/security/interfaces/RSAPrivateCrtKey;->getPublicExponent()Ljava/math/BigInteger;

    move-result-object v0

    .line 408
    invoke-virtual {v1}, Ljava/math/BigInteger;->bitLength()I

    move-result v2

    add-int/lit8 v2, v2, 0x1f

    const/16 v3, 0x20

    div-int/2addr v2, v3

    .line 410
    mul-int/lit8 v4, v2, 0x4

    invoke-static {v1, v4}, Lcom/xiaopeng/qa/camera/AdbClient;->leFixed(Ljava/math/BigInteger;I)[B

    move-result-object v5

    .line 411
    sget-object v6, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    mul-int/lit8 v7, v2, 0x20

    invoke-virtual {v6, v7}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v6

    .line 412
    invoke-virtual {v6, v6}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    invoke-static {v1, v4}, Lcom/xiaopeng/qa/camera/AdbClient;->leFixed(Ljava/math/BigInteger;I)[B

    move-result-object v1

    .line 414
    nop

    .line 415
    const-wide/16 v6, 0x0

    const/4 v4, 0x3

    :goto_42
    const/16 v8, 0x8

    if-ltz v4, :cond_51

    shl-long/2addr v6, v8

    aget-byte v8, v5, v4

    int-to-long v8, v8

    const-wide/16 v10, 0xff

    and-long/2addr v8, v10

    or-long/2addr v6, v8

    add-int/lit8 v4, v4, -0x1

    goto :goto_42

    .line 416
    :cond_51
    invoke-static {v6, v7}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v4

    sget-object v6, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v6, v3}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/math/BigInteger;->modInverse(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v3

    .line 417
    invoke-virtual {v3}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v3

    neg-long v3, v3

    const-wide v6, 0xffffffffL

    and-long/2addr v3, v6

    .line 419
    array-length v6, v5

    add-int/2addr v6, v8

    array-length v7, v1

    add-int/2addr v6, v7

    add-int/lit8 v6, v6, 0x4

    invoke-static {v6}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v6

    sget-object v7, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 420
    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 421
    invoke-virtual {v6, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 422
    long-to-int v2, v3

    invoke-virtual {v6, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 423
    invoke-virtual {v6, v5}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 424
    invoke-virtual {v6, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 425
    invoke-virtual {v0}, Ljava/math/BigInteger;->intValue()I

    move-result v0

    invoke-virtual {v6, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 427
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v0

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v0

    .line 428
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " cameraassist@xpeng\u0000"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    return-object v0
.end method

.method private static readFully(Ljava/io/InputStream;[B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 483
    const/4 v0, 0x0

    .line 484
    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_16

    .line 485
    array-length v1, p1

    sub-int/2addr v1, v0

    invoke-virtual {p0, p1, v0, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    .line 486
    if-ltz v1, :cond_e

    .line 487
    add-int/2addr v0, v1

    .line 488
    goto :goto_1

    .line 486
    :cond_e
    new-instance p0, Ljava/io/IOException;

    const-string p1, "ADB \u8fde\u63a5\u88ab\u5173\u95ed"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 489
    :cond_16
    return-void
.end method

.method private static recvPacket(Ljava/io/InputStream;)Lcom/xiaopeng/qa/camera/AdbClient$Packet;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 449
    const/16 v0, 0x18

    new-array v0, v0, [B

    .line 450
    invoke-static {p0, v0}, Lcom/xiaopeng/qa/camera/AdbClient;->readFully(Ljava/io/InputStream;[B)V

    .line 451
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 452
    new-instance v1, Lcom/xiaopeng/qa/camera/AdbClient$Packet;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/xiaopeng/qa/camera/AdbClient$Packet;-><init>(Lcom/xiaopeng/qa/camera/AdbClient$1;)V

    .line 453
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    iput v2, v1, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->command:I

    .line 454
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    iput v2, v1, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->arg0:I

    .line 455
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    iput v2, v1, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->arg1:I

    .line 456
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    .line 457
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 458
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 459
    new-array v0, v2, [B

    iput-object v0, v1, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->payload:[B

    .line 460
    if-lez v2, :cond_3e

    iget-object v0, v1, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->payload:[B

    invoke-static {p0, v0}, Lcom/xiaopeng/qa/camera/AdbClient;->readFully(Ljava/io/InputStream;[B)V

    .line 461
    :cond_3e
    return-object v1
.end method

.method private static sendPacket(Ljava/io/OutputStream;III[B)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 467
    if-nez p4, :cond_5

    const/4 p4, 0x0

    new-array p4, p4, [B

    .line 468
    :cond_5
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    .line 469
    invoke-virtual {v0, p4}, Ljava/util/zip/CRC32;->update([B)V

    .line 470
    array-length v1, p4

    add-int/lit8 v1, v1, 0x18

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 471
    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 472
    invoke-virtual {v1, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 473
    invoke-virtual {v1, p3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 474
    array-length p2, p4

    invoke-virtual {v1, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 475
    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide p2

    long-to-int p2, p2

    invoke-virtual {v1, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 476
    not-int p1, p1

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 477
    array-length p1, p4

    if-lez p1, :cond_39

    invoke-virtual {v1, p4}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 478
    :cond_39
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 479
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 480
    return-void
.end method

.method private signToken([B)[B
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 364
    const-string v0, "RSA"

    invoke-static {v0}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v0

    .line 365
    new-instance v1, Ljava/security/spec/PKCS8EncodedKeySpec;

    iget-object v2, p0, Lcom/xiaopeng/qa/camera/AdbClient;->privateKeyDer:[B

    invoke-direct {v1, v2}, Ljava/security/spec/PKCS8EncodedKeySpec;-><init>([B)V

    invoke-virtual {v0, v1}, Ljava/security/KeyFactory;->generatePrivate(Ljava/security/spec/KeySpec;)Ljava/security/PrivateKey;

    move-result-object v0

    .line 366
    check-cast v0, Ljava/security/interfaces/RSAPrivateCrtKey;

    .line 367
    invoke-interface {v0}, Ljava/security/interfaces/RSAPrivateCrtKey;->getModulus()Ljava/math/BigInteger;

    move-result-object v1

    .line 368
    invoke-interface {v0}, Ljava/security/interfaces/RSAPrivateCrtKey;->getPrivateExponent()Ljava/math/BigInteger;

    move-result-object v0

    .line 369
    invoke-virtual {v1}, Ljava/math/BigInteger;->bitLength()I

    move-result v2

    add-int/lit8 v2, v2, 0x7

    const/16 v3, 0x8

    div-int/2addr v2, v3

    .line 371
    sget-object v4, Lcom/xiaopeng/qa/camera/AdbClient;->DI_SHA1:[B

    array-length v5, v4

    array-length v6, p1

    add-int/2addr v5, v6

    new-array v6, v5, [B

    .line 372
    array-length v7, v4

    const/4 v8, 0x0

    invoke-static {v4, v8, v6, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 373
    array-length v4, v4

    array-length v7, p1

    invoke-static {p1, v8, v6, v4, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 375
    add-int/lit8 p1, v2, -0x3

    sub-int/2addr p1, v5

    .line 376
    if-lt p1, v3, :cond_72

    .line 378
    new-array v3, v2, [B

    .line 379
    aput-byte v8, v3, v8

    .line 380
    const/4 v4, 0x1

    aput-byte v4, v3, v4

    .line 381
    const/4 v7, 0x2

    :goto_42
    add-int/lit8 v9, p1, 0x2

    if-ge v7, v9, :cond_4c

    const/4 v9, -0x1

    aput-byte v9, v3, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_42

    .line 382
    :cond_4c
    aput-byte v8, v3, v9

    .line 383
    add-int/lit8 p1, p1, 0x3

    invoke-static {v6, v8, v3, p1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 385
    new-instance p1, Ljava/math/BigInteger;

    invoke-direct {p1, v4, v3}, Ljava/math/BigInteger;-><init>(I[B)V

    invoke-virtual {p1, v0, v1}, Ljava/math/BigInteger;->modPow(Ljava/math/BigInteger;Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    .line 386
    invoke-virtual {p1}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object p1

    .line 387
    new-array v0, v2, [B

    .line 388
    array-length v1, p1

    if-le v1, v2, :cond_6b

    .line 389
    array-length v1, p1

    sub-int/2addr v1, v2

    invoke-static {p1, v1, v0, v8, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_71

    .line 391
    :cond_6b
    array-length v1, p1

    sub-int/2addr v2, v1

    array-length v1, p1

    invoke-static {p1, v8, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 393
    :goto_71
    return-object v0

    .line 376
    :cond_72
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "RSA \u5bc6\u94a5\u8fc7\u5c0f\uff0c\u65e0\u6cd5\u6784\u9020 PKCS#1 v1.5 \u586b\u5145"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private startPairing(Ljava/net/Socket;Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 6

    .line 223
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/xiaopeng/qa/camera/AdbClient;->pairing:Z

    .line 224
    const-string v0, "AdbClient"

    const-string v1, "\u2605 \u8bf7\u5728\u8f66\u673a\u5c4f\u5e55\u4e0a\u70b9\u300c\u5141\u8bb8\u300d\u6388\u6743\uff08\u6700\u957f 180s\uff0c\u6bcf 30s \u81ea\u52a8\u91cd\u53d1\u516c\u94a5\uff09"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/xiaopeng/qa/camera/AdbClient$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/xiaopeng/qa/camera/AdbClient$$ExternalSyntheticLambda0;-><init>(Lcom/xiaopeng/qa/camera/AdbClient;Ljava/net/Socket;Ljava/io/InputStream;Ljava/io/OutputStream;)V

    const-string p1, "adb-pair"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 281
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 282
    return-void
.end method

.method private static textPrefix(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .line 509
    if-nez p0, :cond_5

    const-string p0, "null"

    return-object p0

    .line 510
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_c

    goto :goto_24

    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "..."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_24
    return-object p0
.end method


# virtual methods
.method public close()V
    .registers 1

    .line 359
    invoke-direct {p0}, Lcom/xiaopeng/qa/camera/AdbClient;->closeQuietly()V

    .line 360
    return-void
.end method

.method public exec(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    :try_start_0
    invoke-direct {p0, p1}, Lcom/xiaopeng/qa/camera/AdbClient;->execInternal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p1

    .line 89
    :catch_5
    move-exception p1

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ADB \u94fe\u8def\u5f02\u5e38 \u5806\u6808="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AdbClient"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    throw p1
.end method

.method synthetic lambda$startPairing$0$com-xiaopeng-qa-camera-AdbClient(Ljava/net/Socket;Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 22

    .line 226
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    const-string v4, "\u914d\u5bf9\u672a\u5b8c\u6210\uff08\u8d85\u65f6\u6216\u62d2\u7edd\uff09\uff0c\u5173\u95ed\u8fde\u63a5\uff0c\u7b49\u5f85\u4e0b\u6b21\u91cd\u8bd5"

    const-string v5, "AdbClient"

    .line 228
    const/16 v0, 0x7d0

    const/4 v6, 0x0

    :try_start_d
    invoke-virtual {v2, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 229
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/32 v9, 0x2bf20

    add-long/2addr v7, v9

    .line 230
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 231
    :goto_1c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11
    :try_end_20
    .catchall {:try_start_d .. :try_end_20} :catchall_e2

    cmp-long v0, v11, v7

    if-gez v0, :cond_7e

    .line 234
    const/4 v11, 0x3

    const v12, 0x48545541

    :try_start_28
    invoke-static/range {p2 .. p2}, Lcom/xiaopeng/qa/camera/AdbClient;->recvPacket(Ljava/io/InputStream;)Lcom/xiaopeng/qa/camera/AdbClient$Packet;

    move-result-object v0
    :try_end_2c
    .catch Ljava/net/SocketTimeoutException; {:try_start_28 .. :try_end_2c} :catch_5f
    .catchall {:try_start_28 .. :try_end_2c} :catchall_e2

    .line 243
    nop

    .line 244
    :try_start_2d
    iget v13, v0, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->command:I

    const v14, 0x4e584e43    # 9.072519E8f

    const/4 v15, 0x1

    if-ne v13, v14, :cond_49

    .line 245
    const-string v0, "\u6536\u5230 CNXN\uff0c\u914d\u5bf9\u6210\u529f"

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    const/16 v0, 0x3a98

    invoke-virtual {v2, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 247
    iput-object v2, v1, Lcom/xiaopeng/qa/camera/AdbClient;->sock:Ljava/net/Socket;

    .line 248
    move-object/from16 v13, p2

    iput-object v13, v1, Lcom/xiaopeng/qa/camera/AdbClient;->in:Ljava/io/InputStream;

    .line 249
    iput-object v3, v1, Lcom/xiaopeng/qa/camera/AdbClient;->out:Ljava/io/OutputStream;

    .line 250
    nop

    .line 251
    goto :goto_7f

    .line 253
    :cond_49
    move-object/from16 v13, p2

    iget v14, v0, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->command:I

    if-ne v14, v12, :cond_5e

    iget v0, v0, Lcom/xiaopeng/qa/camera/AdbClient$Packet;->arg0:I

    if-ne v0, v15, :cond_5e

    .line 254
    invoke-direct/range {p0 .. p0}, Lcom/xiaopeng/qa/camera/AdbClient;->pubkeyPayload()[B

    move-result-object v0

    invoke-static {v3, v12, v11, v6, v0}, Lcom/xiaopeng/qa/camera/AdbClient;->sendPacket(Ljava/io/OutputStream;III[B)V

    .line 255
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 257
    :cond_5e
    goto :goto_1c

    .line 235
    :catch_5f
    move-exception v0

    move-object/from16 v13, p2

    .line 237
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sub-long/2addr v14, v9

    const-wide/16 v16, 0x7530

    cmp-long v0, v14, v16

    if-lez v0, :cond_7d

    .line 238
    invoke-direct/range {p0 .. p0}, Lcom/xiaopeng/qa/camera/AdbClient;->pubkeyPayload()[B

    move-result-object v0

    invoke-static {v3, v12, v11, v6, v0}, Lcom/xiaopeng/qa/camera/AdbClient;->sendPacket(Ljava/io/OutputStream;III[B)V

    .line 239
    const-string v0, "\u914d\u5bf9\u7b49\u5f85\u4e2d\uff1a30s \u65e0\u54cd\u5e94\uff0c\u91cd\u53d1 TYPE=3 PUBKEY"

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9
    :try_end_7d
    .catchall {:try_start_2d .. :try_end_7d} :catchall_e2

    .line 242
    :cond_7d
    goto :goto_1c

    .line 231
    :cond_7e
    move v15, v6

    .line 261
    :goto_7f
    iput-boolean v6, v1, Lcom/xiaopeng/qa/camera/AdbClient;->pairing:Z

    .line 262
    if-eqz v15, :cond_db

    .line 264
    :try_start_83
    const-string v0, "id"

    invoke-direct {v1, v0}, Lcom/xiaopeng/qa/camera/AdbClient;->execOnConnection(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 265
    if-eqz v0, :cond_99

    const-string v2, "uid=2000"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_99

    .line 266
    const-string v0, "\u2605 \u914d\u5bf9\u6210\u529f\uff08uid=2000 \u63a2\u6d3b\u901a\u8fc7\uff09\uff0c\u4e4b\u540e\u65e0\u9700\u518d\u6388\u6743"

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_da

    .line 268
    :cond_99
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u914d\u5bf9\u540e\u63a2\u6d3b\u672a\u786e\u8ba4 uid=2000: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez v0, :cond_a9

    const-string v0, "null"

    goto :goto_ad

    :cond_a9
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_ad
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    invoke-direct/range {p0 .. p0}, Lcom/xiaopeng/qa/camera/AdbClient;->closeQuietly()V
    :try_end_bb
    .catchall {:try_start_83 .. :try_end_bb} :catchall_bc

    goto :goto_da

    .line 271
    :catchall_bc
    move-exception v0

    .line 272
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u914d\u5bf9\u540e\u63a2\u6d3b\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    invoke-direct/range {p0 .. p0}, Lcom/xiaopeng/qa/camera/AdbClient;->closeQuietly()V

    .line 274
    :goto_da
    goto :goto_100

    .line 276
    :cond_db
    :goto_db
    invoke-static {v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    invoke-direct/range {p0 .. p0}, Lcom/xiaopeng/qa/camera/AdbClient;->closeQuietly()V

    .line 279
    goto :goto_100

    .line 258
    :catchall_e2
    move-exception v0

    .line 259
    :try_start_e3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u914d\u5bf9\u7ebf\u7a0b\u5f02\u5e38: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_fd
    .catchall {:try_start_e3 .. :try_end_fd} :catchall_101

    .line 261
    iput-boolean v6, v1, Lcom/xiaopeng/qa/camera/AdbClient;->pairing:Z

    .line 262
    goto :goto_db

    .line 280
    :goto_100
    return-void

    .line 261
    :catchall_101
    move-exception v0

    iput-boolean v6, v1, Lcom/xiaopeng/qa/camera/AdbClient;->pairing:Z

    .line 262
    nop

    .line 276
    invoke-static {v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    invoke-direct/range {p0 .. p0}, Lcom/xiaopeng/qa/camera/AdbClient;->closeQuietly()V

    .line 279
    throw v0
.end method
