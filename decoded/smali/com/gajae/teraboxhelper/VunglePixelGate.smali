.class public final Lcom/gajae/teraboxhelper/VunglePixelGate;
.super Ljava/lang/Object;
.source "VunglePixelGate.java"


# static fields
.field private static final HOST:Ljava/lang/String; = "com.dubox.drive"

.field private static final KEEP_BRIGHT_MS:J = 0x708L

.field private static final MAX_CAPTURES_PER_AD:I = 0x1a

.field private static final RETRY_DARK_MS:J = 0x1388L

.field private static final SCREENSHOT_TIMEOUT_MS:J = 0x28aL

.field private static final TAG:Ljava/lang/String; = "TBHelper"

.field private static capturesThisAd:I = 0x0

.field private static generation:I = 0x0

.field private static lastCaptureAgeMs:J = -0x1L

.field private static lastSampleDark:Z

.field private static unavailableForAd:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static allowPrimaryXTouch(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;J)Z
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    const-string v4, "event vungle_x_pixel_gate {\"watchedMs\":"

    const/4 v5, 0x1

    if-eqz v0, :cond_d

    if-eqz v1, :cond_d

    const-wide/32 v6, 0xafc8

    cmp-long v6, v2, v6

    if-ltz v6, :cond_d

    .line 169
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1e

    if-lt v6, v7, :cond_d

    const-string v6, "com.dubox.drive"

    iget-object v7, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->o:Ljava/lang/String;

    .line 170
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    .line 177
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->isVungleCloseRecent()Z

    move-result v6

    if-eqz v6, :cond_d

    iget-object v6, v1, La/A;->c:Ljava/lang/String;

    .line 178
    invoke-static {v6}, Lcom/gajae/teraboxhelper/VunglePixelGate;->isExactPrimaryResourceId(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_d

    .line 179
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v7

    if-ne v6, v7, :cond_0

    goto/16 :goto_9

    .line 183
    :cond_0
    const-class v6, Lcom/gajae/teraboxhelper/VunglePixelGate;

    monitor-enter v6

    .line 184
    :try_start_0
    sget-boolean v7, Lcom/gajae/teraboxhelper/VunglePixelGate;->unavailableForAd:Z

    if-nez v7, :cond_c

    sget v7, Lcom/gajae/teraboxhelper/VunglePixelGate;->capturesThisAd:I

    const/16 v8, 0x1a

    if-lt v7, v8, :cond_1

    goto/16 :goto_8

    .line 187
    :cond_1
    sget-wide v8, Lcom/gajae/teraboxhelper/VunglePixelGate;->lastCaptureAgeMs:J

    const-wide/16 v10, 0x0

    cmp-long v10, v8, v10

    const/4 v11, 0x0

    if-ltz v10, :cond_3

    cmp-long v10, v2, v8

    if-ltz v10, :cond_3

    sub-long v8, v2, v8

    .line 189
    sget-boolean v10, Lcom/gajae/teraboxhelper/VunglePixelGate;->lastSampleDark:Z

    if-eqz v10, :cond_2

    const-wide/16 v12, 0x1388

    goto :goto_0

    :cond_2
    const-wide/16 v12, 0x708

    :goto_0
    cmp-long v8, v8, v12

    if-gez v8, :cond_3

    xor-int/lit8 v0, v10, 0x1

    .line 190
    monitor-exit v6

    return v0

    :cond_3
    add-int/2addr v7, v5

    .line 192
    sput v7, Lcom/gajae/teraboxhelper/VunglePixelGate;->capturesThisAd:I

    .line 193
    sput-wide v2, Lcom/gajae/teraboxhelper/VunglePixelGate;->lastCaptureAgeMs:J

    .line 194
    sget v7, Lcom/gajae/teraboxhelper/VunglePixelGate;->generation:I

    .line 195
    monitor-exit v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 198
    :try_start_1
    invoke-virtual/range {p1 .. p1}, La/A;->a()I

    move-result v6

    invoke-virtual/range {p1 .. p1}, La/A;->b()I

    move-result v1

    invoke-static {v0, v6, v1}, Lcom/gajae/teraboxhelper/VunglePixelGate;->screenshotPixelStats(Lcom/gajae/teraboxhelper/RewardAccessibilityService;II)[I

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    goto :goto_1

    :catch_2
    move-exception v0

    .line 202
    :goto_1
    instance-of v0, v0, Ljava/lang/InterruptedException;

    if-eqz v0, :cond_4

    .line 203
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_4
    const/4 v0, 0x0

    :goto_2
    const/4 v1, 0x4

    if-eqz v0, :cond_5

    .line 206
    aget v12, v0, v1

    aget v13, v0, v5

    const/4 v6, 0x2

    aget v6, v0, v6

    int-to-double v8, v6

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    div-double/2addr v8, v14

    const/4 v6, 0x3

    aget v6, v0, v6

    int-to-double v1, v6

    div-double v16, v1, v14

    move-wide v14, v8

    invoke-static/range {v12 .. v17}, Lcom/gajae/teraboxhelper/VunglePixelGate;->isClearlyUnrendered(IIDD)Z

    move-result v1

    if-eqz v1, :cond_5

    move v1, v5

    goto :goto_3

    :cond_5
    move v1, v11

    .line 208
    :goto_3
    const-class v2, Lcom/gajae/teraboxhelper/VunglePixelGate;

    monitor-enter v2

    .line 209
    :try_start_2
    sget v3, Lcom/gajae/teraboxhelper/VunglePixelGate;->generation:I

    if-eq v7, v3, :cond_6

    monitor-exit v2

    return v11

    :cond_6
    if-nez v0, :cond_7

    .line 210
    sput-boolean v5, Lcom/gajae/teraboxhelper/VunglePixelGate;->unavailableForAd:Z

    .line 211
    :cond_7
    sput-boolean v1, Lcom/gajae/teraboxhelper/VunglePixelGate;->lastSampleDark:Z

    .line 212
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 214
    :try_start_3
    const-string v2, "TBHelper"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-wide/from16 v6, p2

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ",\"pixelsSampled\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v0, :cond_8

    move v4, v11

    goto :goto_4

    :cond_8
    const/4 v4, 0x4

    .line 215
    aget v4, v0, v4

    :goto_4
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",\"brightPixels\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, -0x1

    if-nez v0, :cond_9

    move v6, v4

    goto :goto_5

    .line 216
    :cond_9
    aget v6, v0, v11

    :goto_5
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ",\"centerBrightPixels\":"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v0, :cond_a

    move v6, v4

    goto :goto_6

    :cond_a
    const/4 v6, 0x5

    .line 217
    aget v6, v0, v6

    :goto_6
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ",\"borderBrightPixels\":"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v0, :cond_b

    goto :goto_7

    :cond_b
    const/4 v4, 0x6

    .line 218
    aget v4, v0, v4

    :goto_7
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ",\"darkCandidate\":"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ",\"touchDeferred\":"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ",\"rawScreenshotStored\":false}"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 214
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_3

    .line 223
    :catch_3
    invoke-static {v1}, Lcom/gajae/teraboxhelper/VunglePixelGate;->shouldDeferAfterSample(Z)Z

    move-result v0

    xor-int/2addr v0, v5

    return v0

    :catchall_0
    move-exception v0

    .line 212
    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0

    .line 185
    :cond_c
    :goto_8
    :try_start_5
    monitor-exit v6

    return v5

    :catchall_1
    move-exception v0

    .line 195
    monitor-exit v6
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v0

    :cond_d
    :goto_9
    return v5
.end method

.method private static analyze(Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;II)[I
    .locals 20

    move/from16 v0, p1

    move/from16 v1, p2

    const/4 v2, 0x0

    .line 74
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 76
    :try_start_1
    invoke-virtual/range {p0 .. p0}, Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object v4

    .line 75
    invoke-static {v3, v4}, Landroid/graphics/Bitmap;->wrapHardwareBuffer(Landroid/hardware/HardwareBuffer;Landroid/graphics/ColorSpace;)Landroid/graphics/Bitmap;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    if-nez v4, :cond_2

    if-eqz v4, :cond_0

    .line 115
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    if-eqz v3, :cond_1

    .line 116
    invoke-virtual {v3}, Landroid/hardware/HardwareBuffer;->close()V

    :cond_1
    return-object v2

    .line 80
    :cond_2
    :try_start_2
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v5, :cond_c

    const/16 v7, 0x1c

    if-lt v0, v7, :cond_c

    if-lt v1, v7, :cond_c

    add-int/lit8 v7, v0, 0x1c

    .line 82
    :try_start_3
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    if-gt v7, v8, :cond_c

    add-int/lit8 v8, v1, 0x1c

    .line 83
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    if-le v8, v9, :cond_3

    goto/16 :goto_3

    :cond_3
    add-int/lit8 v2, v1, -0x1c

    const-wide/16 v9, 0x0

    move v13, v6

    move v14, v13

    move v15, v14

    move/from16 v16, v15

    move-wide v11, v9

    :goto_0
    if-ge v2, v8, :cond_8

    add-int/lit8 v17, v0, -0x1c

    move/from16 p0, v8

    move/from16 v8, v17

    :goto_1
    if-ge v8, v7, :cond_7

    move/from16 v17, v7

    .line 93
    invoke-virtual {v5, v8, v2}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object/from16 v18, v3

    ushr-int/lit8 v3, v7, 0x10

    and-int/lit16 v3, v3, 0xff

    move-object/from16 v19, v4

    ushr-int/lit8 v4, v7, 0x8

    and-int/lit16 v4, v4, 0xff

    and-int/lit16 v7, v7, 0xff

    .line 95
    :try_start_4
    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 94
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/16 v4, 0x96

    if-le v3, v4, :cond_6

    add-int/lit8 v6, v6, 0x1

    sub-int v4, v8, v0

    .line 98
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v7

    const/16 v0, 0xa

    if-ge v7, v0, :cond_4

    sub-int v7, v2, v1

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    if-ge v7, v0, :cond_4

    add-int/lit8 v15, v15, 0x1

    .line 99
    :cond_4
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v4, 0x14

    if-ge v0, v4, :cond_5

    sub-int v0, v2, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-lt v0, v4, :cond_6

    :cond_5
    add-int/lit8 v16, v16, 0x1

    .line 101
    :cond_6
    invoke-static {v14, v3}, Ljava/lang/Math;->max(II)I

    move-result v14

    int-to-long v3, v3

    add-long/2addr v9, v3

    mul-long/2addr v3, v3

    add-long/2addr v11, v3

    add-int/lit8 v13, v13, 0x1

    add-int/lit8 v8, v8, 0x1

    move/from16 v0, p1

    move/from16 v7, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    goto :goto_1

    :cond_7
    move-object/from16 v18, v3

    move-object/from16 v19, v4

    move/from16 v17, v7

    add-int/lit8 v2, v2, 0x1

    move/from16 v8, p0

    move/from16 v0, p1

    goto :goto_0

    :cond_8
    move-object/from16 v18, v3

    move-object/from16 v19, v4

    long-to-double v0, v9

    int-to-double v2, v13

    div-double/2addr v0, v2

    long-to-double v7, v11

    div-double/2addr v7, v2

    mul-double v2, v0, v0

    sub-double/2addr v7, v2

    const-wide/16 v2, 0x0

    .line 108
    invoke-static {v2, v3, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    mul-double/2addr v0, v7

    .line 110
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v11, v0

    .line 111
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    mul-double/2addr v0, v7

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v12, v0

    move v9, v6

    move v10, v14

    move v14, v15

    move/from16 v15, v16

    filled-new-array/range {v9 .. v15}, [I

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v5, :cond_9

    .line 114
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    :cond_9
    if-eqz v19, :cond_a

    .line 115
    invoke-virtual/range {v19 .. v19}, Landroid/graphics/Bitmap;->recycle()V

    :cond_a
    if-eqz v18, :cond_b

    .line 116
    invoke-virtual/range {v18 .. v18}, Landroid/hardware/HardwareBuffer;->close()V

    :cond_b
    return-object v0

    :catchall_0
    move-exception v0

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object/from16 v18, v3

    move-object/from16 v19, v4

    :goto_2
    move-object v2, v5

    goto :goto_4

    :cond_c
    :goto_3
    move-object/from16 v18, v3

    move-object/from16 v19, v4

    if-eqz v5, :cond_d

    .line 114
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    :cond_d
    if-eqz v19, :cond_e

    .line 115
    invoke-virtual/range {v19 .. v19}, Landroid/graphics/Bitmap;->recycle()V

    :cond_e
    if-eqz v18, :cond_f

    .line 116
    invoke-virtual/range {v18 .. v18}, Landroid/hardware/HardwareBuffer;->close()V

    :cond_f
    return-object v2

    :catchall_2
    move-exception v0

    move-object/from16 v18, v3

    move-object/from16 v19, v4

    goto :goto_4

    :catchall_3
    move-exception v0

    move-object/from16 v18, v3

    move-object/from16 v19, v2

    goto :goto_4

    :catchall_4
    move-exception v0

    move-object/from16 v18, v2

    move-object/from16 v19, v18

    :goto_4
    if-eqz v2, :cond_10

    .line 114
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    :cond_10
    if-eqz v19, :cond_11

    .line 115
    invoke-virtual/range {v19 .. v19}, Landroid/graphics/Bitmap;->recycle()V

    :cond_11
    if-eqz v18, :cond_12

    .line 116
    invoke-virtual/range {v18 .. v18}, Landroid/hardware/HardwareBuffer;->close()V

    .line 117
    :cond_12
    throw v0
.end method

.method static darkRetryDelayMs()I
    .locals 1

    const/16 v0, 0x1388

    return v0
.end method

.method static isClearlyUnrendered(IIDD)Z
    .locals 1

    const/16 v0, 0x1f4

    if-lt p0, v0, :cond_0

    const/16 p0, 0x55

    if-ge p1, p0, :cond_0

    const-wide p0, 0x4041800000000000L    # 35.0

    cmpg-double p0, p2, p0

    if-gez p0, :cond_0

    const-wide/high16 p0, 0x402e000000000000L    # 15.0

    cmpg-double p0, p4, p0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static isExactPrimaryResourceId(Ljava/lang/String;)Z
    .locals 1

    .line 227
    const-string v0, "close-or-skip-button"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    const-string v0, ":id/close-or-skip-button"

    .line 228
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static declared-synchronized resetForNewAd()V
    .locals 3

    const-class v0, Lcom/gajae/teraboxhelper/VunglePixelGate;

    monitor-enter v0

    .line 47
    :try_start_0
    sget v1, Lcom/gajae/teraboxhelper/VunglePixelGate;->generation:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/gajae/teraboxhelper/VunglePixelGate;->generation:I

    const-wide/16 v1, -0x1

    .line 48
    sput-wide v1, Lcom/gajae/teraboxhelper/VunglePixelGate;->lastCaptureAgeMs:J

    const/4 v1, 0x0

    .line 49
    sput-boolean v1, Lcom/gajae/teraboxhelper/VunglePixelGate;->lastSampleDark:Z

    .line 50
    sput-boolean v1, Lcom/gajae/teraboxhelper/VunglePixelGate;->unavailableForAd:Z

    .line 51
    sput v1, Lcom/gajae/teraboxhelper/VunglePixelGate;->capturesThisAd:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static screenshotPixelStats(Lcom/gajae/teraboxhelper/RewardAccessibilityService;II)[I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 122
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 123
    new-instance v2, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v2}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    .line 125
    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 126
    new-instance v5, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v5, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 127
    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v6

    new-instance v7, Lcom/gajae/teraboxhelper/VunglePixelGate$1;

    invoke-direct {v7, v3, v2, v0, v5}, Lcom/gajae/teraboxhelper/VunglePixelGate$1;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/util/concurrent/atomic/AtomicReference;Ljava/util/concurrent/CountDownLatch;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    invoke-virtual {p0, v4, v6, v7}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->takeScreenshot(ILjava/util/concurrent/Executor;Landroid/accessibilityservice/AccessibilityService$TakeScreenshotCallback;)V

    const-wide/16 v6, 0x28a

    .line 145
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v6, v7, p0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_1

    .line 146
    invoke-virtual {v3, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 149
    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;

    if-eqz p0, :cond_0

    .line 151
    :try_start_0
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object p0

    invoke-virtual {p0}, Landroid/hardware/HardwareBuffer;->close()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-object v0

    .line 156
    :cond_1
    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-eqz p0, :cond_2

    return-object v0

    .line 157
    :cond_2
    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;

    if-nez p0, :cond_3

    return-object v0

    .line 159
    :cond_3
    invoke-static {p0, p1, p2}, Lcom/gajae/teraboxhelper/VunglePixelGate;->analyze(Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;II)[I

    move-result-object p0

    return-object p0
.end method

.method static shouldDeferAfterSample(Z)Z
    .locals 0

    return p0
.end method
