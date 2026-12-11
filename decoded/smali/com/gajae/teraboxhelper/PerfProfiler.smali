.class public final Lcom/gajae/teraboxhelper/PerfProfiler;
.super Ljava/lang/Object;
.source "PerfProfiler.java"


# static fields
.field private static final AD_WATCH_SCAN_INTERVAL_MS:I = 0xc8

.field private static final EARLIEST_CLOSE_GUARD_END_MS:J = 0xcb20L

.field private static final EARLIEST_CLOSE_GUARD_START_MS:J = 0x9c40L

.field private static final INITIAL_AD_OBSERVATION_MS:J = 0xbb8L

.field private static final LOCK:Ljava/lang/Object;

.field private static final NS_PER_MS:J = 0xf4240L

.field private static final PENDING_VUNGLE_MIN_AGE_MS:J = 0xc350L

.field private static final PENDING_VUNGLE_SCAN_INTERVAL_MS:I = 0x28a

.field private static final SLOW_SCAN_NS:J = 0xbebc200L

.field private static final SLOW_SCAN_REPORT_INTERVAL_NS:J = 0x6fc23ac00L

.field private static final STEADY_PLAYBACK_SCAN_INTERVAL_MS:I = 0x190

.field private static final TAG:Ljava/lang/String; = "TBHelper"

.field private static cancelledWaitCount:J = 0x0L

.field private static gestureCount:J = 0x0L

.field private static gestureFailed:J = 0x0L

.field private static gestureNs:J = 0x0L

.field private static volatile lastAdWatchScanAtMs:J = 0x0L

.field private static lastSlowScanLoggedNs:J = 0x0L

.field private static maxGestureNs:J = 0x0L

.field private static maxScanNs:J = 0x0L

.field private static phase:Ljava/lang/String; = "idle"

.field private static phaseStartNs:J = 0x0L

.field private static requestedWaitMs:J = 0x0L

.field private static rewardPanelLoggedFlags:I = 0x0

.field private static round:I = -0x1

.field private static scanCount:J = 0x0L

.field private static scanNodes:J = 0x0L

.field private static scanNs:J = 0x0L

.field private static scanPaceCount:J = 0x0L

.field private static scanPaceNs:J = 0x0L

.field private static sleepCount:J = 0x0L

.field private static sleepNs:J = 0x0L

.field private static volatile steadyBackoffLogged:Z = false

.field private static volatile vungleBackoffLogged:Z = false

.field private static waitCount:J = 0x0L

.field private static waitNs:J = 0x0L

.field private static volatile workerThreadId:J = -0x1L


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/gajae/teraboxhelper/PerfProfiler;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static adaptiveScanIntervalMs(ZJ)I
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const/16 v1, 0xc8

    if-ltz v0, :cond_3

    const-wide/16 v2, 0xbb8

    cmp-long v0, p1, v2

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p0, :cond_1

    const-wide/32 v2, 0xc350

    cmp-long p0, p1, v2

    if-ltz p0, :cond_1

    const/16 p0, 0x28a

    return p0

    :cond_1
    const-wide/32 v2, 0x9c40

    cmp-long p0, p1, v2

    if-ltz p0, :cond_2

    const-wide/32 v2, 0xcb20

    cmp-long p0, p1, v2

    if-gez p0, :cond_2

    return v1

    :cond_2
    const/16 p0, 0x190

    return p0

    :cond_3
    :goto_0
    return v1
.end method

.method public static begin()J
    .locals 2

    .line 67
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    return-wide v0
.end method

.method private static clearMetrics()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 367
    sput-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->maxScanNs:J

    sput-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->scanNodes:J

    sput-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->scanNs:J

    sput-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->scanCount:J

    .line 368
    sput-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->sleepNs:J

    sput-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->sleepCount:J

    .line 369
    sput-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->cancelledWaitCount:J

    sput-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->requestedWaitMs:J

    sput-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->waitNs:J

    sput-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->waitCount:J

    .line 370
    sput-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->maxGestureNs:J

    sput-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->gestureFailed:J

    sput-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->gestureNs:J

    sput-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->gestureCount:J

    .line 371
    sput-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->scanPaceNs:J

    sput-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->scanPaceCount:J

    const/4 v0, 0x0

    .line 372
    sput v0, Lcom/gajae/teraboxhelper/PerfProfiler;->rewardPanelLoggedFlags:I

    return-void
.end method

.method private static elapsedNs(J)J
    .locals 3

    .line 71
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr v0, p0

    const-wide/16 p0, 0x0

    cmp-long v2, v0, p0

    if-gez v2, :cond_0

    move-wide v0, p0

    :cond_0
    return-wide v0
.end method

.method public static endGesture(JZ)V
    .locals 5

    .line 225
    invoke-static {}, Lcom/gajae/teraboxhelper/PerfProfiler;->ownerThread()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 228
    :cond_0
    invoke-static {p0, p1}, Lcom/gajae/teraboxhelper/PerfProfiler;->elapsedNs(J)J

    move-result-wide p0

    .line 229
    sget-object v0, Lcom/gajae/teraboxhelper/PerfProfiler;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 230
    :try_start_0
    sget-wide v1, Lcom/gajae/teraboxhelper/PerfProfiler;->phaseStartNs:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1

    .line 231
    sget-wide v1, Lcom/gajae/teraboxhelper/PerfProfiler;->gestureCount:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Lcom/gajae/teraboxhelper/PerfProfiler;->gestureCount:J

    .line 232
    sget-wide v1, Lcom/gajae/teraboxhelper/PerfProfiler;->gestureNs:J

    add-long/2addr v1, p0

    sput-wide v1, Lcom/gajae/teraboxhelper/PerfProfiler;->gestureNs:J

    .line 233
    sget-wide v1, Lcom/gajae/teraboxhelper/PerfProfiler;->maxGestureNs:J

    invoke-static {v1, v2, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    sput-wide p0, Lcom/gajae/teraboxhelper/PerfProfiler;->maxGestureNs:J

    if-nez p2, :cond_1

    .line 234
    sget-wide p0, Lcom/gajae/teraboxhelper/PerfProfiler;->gestureFailed:J

    add-long/2addr p0, v3

    sput-wide p0, Lcom/gajae/teraboxhelper/PerfProfiler;->gestureFailed:J

    .line 236
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static endNodeScan(JLjava/util/List;)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    const-string v0, "event perf_reward_panel_seen {\"round\":"

    const-string v1, "event perf_slow_scan {\"phase\":\""

    .line 148
    invoke-static {}, Lcom/gajae/teraboxhelper/PerfProfiler;->ownerThread()Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 151
    :cond_0
    invoke-static/range {p0 .. p1}, Lcom/gajae/teraboxhelper/PerfProfiler;->elapsedNs(J)J

    move-result-wide v2

    .line 154
    sget-object v4, Lcom/gajae/teraboxhelper/PerfProfiler;->LOCK:Ljava/lang/Object;

    monitor-enter v4

    .line 155
    :try_start_0
    sget-wide v5, Lcom/gajae/teraboxhelper/PerfProfiler;->phaseStartNs:J

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-nez v5, :cond_1

    .line 156
    monitor-exit v4

    return-void

    .line 158
    :cond_1
    sget-wide v5, Lcom/gajae/teraboxhelper/PerfProfiler;->scanCount:J

    const-wide/16 v9, 0x1

    add-long/2addr v5, v9

    sput-wide v5, Lcom/gajae/teraboxhelper/PerfProfiler;->scanCount:J

    .line 159
    sget-wide v5, Lcom/gajae/teraboxhelper/PerfProfiler;->scanNs:J

    add-long/2addr v5, v2

    sput-wide v5, Lcom/gajae/teraboxhelper/PerfProfiler;->scanNs:J

    .line 160
    sget-wide v5, Lcom/gajae/teraboxhelper/PerfProfiler;->scanNodes:J

    if-nez p2, :cond_2

    move-wide v9, v7

    goto :goto_0

    :cond_2
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v9

    int-to-long v9, v9

    :goto_0
    add-long/2addr v5, v9

    sput-wide v5, Lcom/gajae/teraboxhelper/PerfProfiler;->scanNodes:J

    .line 161
    sget-wide v5, Lcom/gajae/teraboxhelper/PerfProfiler;->maxScanNs:J

    invoke-static {v5, v6, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    sput-wide v5, Lcom/gajae/teraboxhelper/PerfProfiler;->maxScanNs:J

    .line 162
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    const-wide/32 v9, 0xbebc200

    cmp-long v9, v2, v9

    const-wide/32 v10, 0xf4240

    const/4 v12, 0x0

    if-ltz v9, :cond_4

    .line 163
    sget-wide v13, Lcom/gajae/teraboxhelper/PerfProfiler;->lastSlowScanLoggedNs:J

    sub-long v13, v5, v13

    const-wide v15, 0x6fc23ac00L

    cmp-long v9, v13, v15

    if-ltz v9, :cond_4

    .line 165
    sput-wide v5, Lcom/gajae/teraboxhelper/PerfProfiler;->lastSlowScanLoggedNs:J

    .line 166
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/gajae/teraboxhelper/PerfProfiler;->phase:Ljava/lang/String;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\",\"elapsedMs\":"

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    div-long/2addr v2, v10

    invoke-virtual {v9, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ",\"nodes\":"

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p2, :cond_3

    const/4 v1, 0x0

    goto :goto_1

    .line 168
    :cond_3
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v1

    :goto_1
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_4
    move-object v1, v12

    .line 173
    :goto_2
    const-string v2, "reward_settlement"

    sget-object v3, Lcom/gajae/teraboxhelper/PerfProfiler;->phase:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    if-eqz p2, :cond_5

    .line 174
    invoke-static/range {p2 .. p2}, Lcom/gajae/teraboxhelper/ScreenClassifier;->rewardPanelFlags(Ljava/util/List;)I

    move-result v2

    and-int/lit8 v3, v2, 0x3

    if-eqz v3, :cond_5

    .line 175
    sget v3, Lcom/gajae/teraboxhelper/PerfProfiler;->rewardPanelLoggedFlags:I

    not-int v9, v3

    and-int/2addr v9, v2

    if-eqz v9, :cond_5

    or-int/2addr v3, v2

    .line 176
    sput v3, Lcom/gajae/teraboxhelper/PerfProfiler;->rewardPanelLoggedFlags:I

    .line 177
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v0, Lcom/gajae/teraboxhelper/PerfProfiler;->round:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ",\"ageMs\":"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v12, Lcom/gajae/teraboxhelper/PerfProfiler;->phaseStartNs:J

    sub-long/2addr v5, v12

    .line 178
    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    div-long/2addr v5, v10

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ",\"flags\":"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 182
    :cond_5
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_6

    .line 184
    const-string v0, "TBHelper"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    if-eqz v12, :cond_7

    .line 187
    const-string v0, "TBHelper"

    invoke-static {v0, v12}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    return-void

    :catchall_0
    move-exception v0

    .line 182
    :try_start_1
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public static endSleep(J)V
    .locals 5

    .line 193
    invoke-static {}, Lcom/gajae/teraboxhelper/PerfProfiler;->ownerThread()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 196
    :cond_0
    invoke-static {p0, p1}, Lcom/gajae/teraboxhelper/PerfProfiler;->elapsedNs(J)J

    move-result-wide p0

    .line 197
    sget-object v0, Lcom/gajae/teraboxhelper/PerfProfiler;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 198
    :try_start_0
    sget-wide v1, Lcom/gajae/teraboxhelper/PerfProfiler;->phaseStartNs:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1

    .line 199
    sget-wide v1, Lcom/gajae/teraboxhelper/PerfProfiler;->sleepCount:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Lcom/gajae/teraboxhelper/PerfProfiler;->sleepCount:J

    .line 200
    sget-wide v1, Lcom/gajae/teraboxhelper/PerfProfiler;->sleepNs:J

    add-long/2addr v1, p0

    sput-wide v1, Lcom/gajae/teraboxhelper/PerfProfiler;->sleepNs:J

    .line 202
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static endWait(JJZ)V
    .locals 7

    .line 207
    invoke-static {}, Lcom/gajae/teraboxhelper/PerfProfiler;->ownerThread()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 210
    :cond_0
    invoke-static {p0, p1}, Lcom/gajae/teraboxhelper/PerfProfiler;->elapsedNs(J)J

    move-result-wide p0

    .line 211
    sget-object v0, Lcom/gajae/teraboxhelper/PerfProfiler;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 212
    :try_start_0
    sget-wide v1, Lcom/gajae/teraboxhelper/PerfProfiler;->phaseStartNs:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1

    .line 213
    sget-wide v1, Lcom/gajae/teraboxhelper/PerfProfiler;->waitCount:J

    const-wide/16 v5, 0x1

    add-long/2addr v1, v5

    sput-wide v1, Lcom/gajae/teraboxhelper/PerfProfiler;->waitCount:J

    .line 214
    sget-wide v1, Lcom/gajae/teraboxhelper/PerfProfiler;->waitNs:J

    add-long/2addr v1, p0

    sput-wide v1, Lcom/gajae/teraboxhelper/PerfProfiler;->waitNs:J

    .line 215
    sget-wide p0, Lcom/gajae/teraboxhelper/PerfProfiler;->requestedWaitMs:J

    invoke-static {v3, v4, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    add-long/2addr p0, p2

    sput-wide p0, Lcom/gajae/teraboxhelper/PerfProfiler;->requestedWaitMs:J

    if-nez p4, :cond_1

    .line 217
    sget-wide p0, Lcom/gajae/teraboxhelper/PerfProfiler;->cancelledWaitCount:J

    add-long/2addr p0, v5

    sput-wide p0, Lcom/gajae/teraboxhelper/PerfProfiler;->cancelledWaitCount:J

    .line 220
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static onEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 12

    .line 244
    invoke-static {p0}, Lcom/gajae/teraboxhelper/PerfProfiler;->phaseForEvent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 248
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 249
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    const/4 v4, -0x1

    if-nez p1, :cond_1

    move p1, v4

    goto :goto_0

    .line 250
    :cond_1
    const-string v5, "round"

    invoke-virtual {p1, v5, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    .line 252
    :goto_0
    sget-object v5, Lcom/gajae/teraboxhelper/PerfProfiler;->LOCK:Ljava/lang/Object;

    monitor-enter v5

    .line 255
    :try_start_0
    const-string v6, "prepare_ad"

    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-wide/16 v7, 0x0

    if-nez v6, :cond_2

    if-ltz p1, :cond_4

    sget-wide v9, Lcom/gajae/teraboxhelper/PerfProfiler;->workerThreadId:J

    cmp-long v6, v9, v2

    if-eqz v6, :cond_4

    .line 257
    :cond_2
    sget-wide v9, Lcom/gajae/teraboxhelper/PerfProfiler;->workerThreadId:J

    cmp-long v6, v9, v2

    if-eqz v6, :cond_3

    .line 258
    sput-wide v7, Lcom/gajae/teraboxhelper/PerfProfiler;->phaseStartNs:J

    .line 260
    :cond_3
    sput-wide v2, Lcom/gajae/teraboxhelper/PerfProfiler;->workerThreadId:J

    .line 266
    :cond_4
    sget-wide v9, Lcom/gajae/teraboxhelper/PerfProfiler;->phaseStartNs:J

    cmp-long v6, v9, v7

    if-eqz v6, :cond_5

    sget-wide v9, Lcom/gajae/teraboxhelper/PerfProfiler;->workerThreadId:J

    .line 267
    invoke-static {p0, v9, v10, v2, v3}, Lcom/gajae/teraboxhelper/PerfProfiler;->shouldReportPhase(Ljava/lang/String;JJ)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 268
    invoke-static {v0, v1}, Lcom/gajae/teraboxhelper/PerfProfiler;->summarize(J)Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_5
    const/4 v6, 0x0

    .line 270
    :goto_1
    const-string v9, "idle"

    invoke-virtual {v9, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const-wide/16 v10, -0x1

    if-eqz v9, :cond_6

    .line 271
    sput-wide v7, Lcom/gajae/teraboxhelper/PerfProfiler;->phaseStartNs:J

    .line 272
    sput-wide v10, Lcom/gajae/teraboxhelper/PerfProfiler;->workerThreadId:J

    .line 273
    const-string v0, "idle"

    sput-object v0, Lcom/gajae/teraboxhelper/PerfProfiler;->phase:Ljava/lang/String;

    .line 274
    sput v4, Lcom/gajae/teraboxhelper/PerfProfiler;->round:I

    goto :goto_2

    .line 276
    :cond_6
    sput-object p0, Lcom/gajae/teraboxhelper/PerfProfiler;->phase:Ljava/lang/String;

    .line 277
    sput-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->phaseStartNs:J

    .line 278
    const-string v0, "ad_watch"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 279
    sput-wide v7, Lcom/gajae/teraboxhelper/PerfProfiler;->lastAdWatchScanAtMs:J

    const/4 v0, 0x0

    .line 280
    sput-boolean v0, Lcom/gajae/teraboxhelper/PerfProfiler;->vungleBackoffLogged:Z

    .line 281
    sput-boolean v0, Lcom/gajae/teraboxhelper/PerfProfiler;->steadyBackoffLogged:Z

    .line 283
    :cond_7
    sget-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->workerThreadId:J

    cmp-long v0, v0, v10

    if-nez v0, :cond_8

    .line 284
    sput-wide v2, Lcom/gajae/teraboxhelper/PerfProfiler;->workerThreadId:J

    .line 287
    :cond_8
    :goto_2
    const-string v0, "idle"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    if-ltz p1, :cond_9

    .line 288
    sput p1, Lcom/gajae/teraboxhelper/PerfProfiler;->round:I

    .line 290
    :cond_9
    invoke-static {}, Lcom/gajae/teraboxhelper/PerfProfiler;->clearMetrics()V

    .line 291
    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v6, :cond_a

    .line 293
    const-string p0, "TBHelper"

    invoke-static {p0, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    return-void

    :catchall_0
    move-exception p0

    .line 291
    :try_start_1
    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static otherMs(JJJ)J
    .locals 8

    const-wide/16 v6, 0x0

    move-wide v0, p0

    move-wide v2, p2

    move-wide v4, p4

    .line 328
    invoke-static/range {v0 .. v7}, Lcom/gajae/teraboxhelper/PerfProfiler;->otherMs(JJJJ)J

    move-result-wide p0

    return-wide p0
.end method

.method static otherMs(JJJJ)J
    .locals 10

    const-wide/16 v8, 0x0

    move-wide v0, p0

    move-wide v2, p2

    move-wide v4, p4

    move-wide/from16 v6, p6

    .line 332
    invoke-static/range {v0 .. v9}, Lcom/gajae/teraboxhelper/PerfProfiler;->otherMs(JJJJJ)J

    move-result-wide v0

    return-wide v0
.end method

.method static otherMs(JJJJJ)J
    .locals 2

    const-wide/16 v0, 0x0

    .line 337
    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    sub-long/2addr p0, p2

    .line 338
    invoke-static {v0, v1, p4, p5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    sub-long/2addr p0, p2

    invoke-static {v0, v1, p6, p7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    sub-long/2addr p0, p2

    .line 339
    invoke-static {v0, v1, p8, p9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    sub-long/2addr p0, p2

    .line 337
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method private static ownerThread()Z
    .locals 4

    .line 76
    sget-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->workerThreadId:J

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static paceAdWatchScan()V
    .locals 8

    .line 113
    invoke-static {}, Lcom/gajae/teraboxhelper/PerfProfiler;->ownerThread()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "ad_watch"

    sget-object v1, Lcom/gajae/teraboxhelper/PerfProfiler;->phase:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 114
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 116
    invoke-static {}, Lcom/gajae/teraboxhelper/AdCloseController;->hasPendingVungleCloseAttempt()Z

    move-result v2

    .line 117
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->currentAdElapsedMs()J

    move-result-wide v3

    .line 115
    invoke-static {v2, v3, v4}, Lcom/gajae/teraboxhelper/PerfProfiler;->adaptiveScanIntervalMs(ZJ)I

    move-result v2

    const/16 v3, 0x190

    const/4 v4, 0x1

    if-ne v2, v3, :cond_1

    .line 118
    sget-boolean v3, Lcom/gajae/teraboxhelper/PerfProfiler;->steadyBackoffLogged:Z

    if-nez v3, :cond_1

    .line 120
    sput-boolean v4, Lcom/gajae/teraboxhelper/PerfProfiler;->steadyBackoffLogged:Z

    .line 121
    const-string v3, "TBHelper"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "event perf_ad_watch_steady_pacing {\"intervalMs\":"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ",\"ageMs\":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 123
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->currentAdElapsedMs()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, "}"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 121
    invoke-static {v3, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const/16 v3, 0x28a

    if-ne v2, v3, :cond_2

    .line 125
    sget-boolean v3, Lcom/gajae/teraboxhelper/PerfProfiler;->vungleBackoffLogged:Z

    if-nez v3, :cond_2

    .line 126
    sput-boolean v4, Lcom/gajae/teraboxhelper/PerfProfiler;->vungleBackoffLogged:Z

    .line 127
    const-string v3, "TBHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "event perf_vungle_scan_backoff {\"intervalMs\":"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ",\"afterFirstClose\":true,\"ageMs\":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->currentAdElapsedMs()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "}"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 127
    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    :cond_2
    sget-wide v3, Lcom/gajae/teraboxhelper/PerfProfiler;->lastAdWatchScanAtMs:J

    invoke-static {v0, v1, v3, v4, v2}, Lcom/gajae/teraboxhelper/PerfProfiler;->scanPaceDelayMs(JJI)I

    move-result v0

    if-lez v0, :cond_4

    .line 133
    invoke-static {}, Lcom/gajae/teraboxhelper/PerfProfiler;->begin()J

    move-result-wide v1

    int-to-long v3, v0

    .line 134
    invoke-static {v3, v4}, Landroid/os/SystemClock;->sleep(J)V

    .line 135
    invoke-static {v1, v2}, Lcom/gajae/teraboxhelper/PerfProfiler;->elapsedNs(J)J

    move-result-wide v0

    .line 136
    sget-object v2, Lcom/gajae/teraboxhelper/PerfProfiler;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 137
    :try_start_0
    sget-wide v3, Lcom/gajae/teraboxhelper/PerfProfiler;->phaseStartNs:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_3

    const-string v3, "ad_watch"

    sget-object v4, Lcom/gajae/teraboxhelper/PerfProfiler;->phase:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 138
    sget-wide v3, Lcom/gajae/teraboxhelper/PerfProfiler;->scanPaceCount:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    sput-wide v3, Lcom/gajae/teraboxhelper/PerfProfiler;->scanPaceCount:J

    .line 139
    sget-wide v3, Lcom/gajae/teraboxhelper/PerfProfiler;->scanPaceNs:J

    add-long/2addr v3, v0

    sput-wide v3, Lcom/gajae/teraboxhelper/PerfProfiler;->scanPaceNs:J

    .line 141
    :cond_3
    monitor-exit v2

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 143
    :cond_4
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->lastAdWatchScanAtMs:J

    :cond_5
    :goto_1
    return-void
.end method

.method static phaseForEvent(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 304
    const-string v0, "target_verified"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "open_benefits"

    return-object p0

    .line 305
    :cond_0
    const-string v0, "web_benefit_entry_tapped"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "entry_navigation"

    return-object p0

    .line 306
    :cond_1
    const-string v0, "benefit_entry_not_visible"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "benefit_retry"

    return-object p0

    .line 307
    :cond_2
    const-string v0, "gold_centre_recovery_start"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "gold_centre_recovery"

    return-object p0

    .line 308
    :cond_3
    const-string v0, "gold_centre_video_entry_tapped"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "await_benefit_panel"

    return-object p0

    .line 309
    :cond_4
    const-string v0, "benefit_dialog_unavailable"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p0, "benefit_error"

    return-object p0

    .line 310
    :cond_5
    const-string v0, "progress_before"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string p0, "prepare_ad"

    return-object p0

    .line 311
    :cond_6
    const-string v0, "watch_requested"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string p0, "ad_loading"

    return-object p0

    .line 312
    :cond_7
    const-string v0, "ad_started"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string p0, "ad_watch"

    return-object p0

    .line 313
    :cond_8
    const-string v0, "ad_returned_naturally"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, "reward_settlement"

    return-object p0

    .line 314
    :cond_9
    const-string v0, "target_promo_dismissed"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const-string p0, "post_promo"

    return-object p0

    .line 315
    :cond_a
    const-string v0, "reward_judged"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "reward_verdict"

    return-object p0

    .line 316
    :cond_b
    const-string v0, "round_complete"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string v0, "round_failed"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_1

    .line 317
    :cond_c
    const-string v0, "no_approved_ad_close"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string p0, "ad_stall_recovery"

    return-object p0

    .line 321
    :cond_d
    const-string v0, "run_complete"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "run_stopped"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "run_cancelled"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "run_failed"

    .line 322
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "run_daily_reward_done"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    goto :goto_0

    :cond_e
    const/4 p0, 0x0

    return-object p0

    :cond_f
    :goto_0
    const-string p0, "idle"

    return-object p0

    .line 316
    :cond_10
    :goto_1
    const-string p0, "next_round"

    return-object p0
.end method

.method static scanPaceDelayMs(JJ)I
    .locals 1

    const/16 v0, 0xc8

    .line 81
    invoke-static {p0, p1, p2, p3, v0}, Lcom/gajae/teraboxhelper/PerfProfiler;->scanPaceDelayMs(JJI)I

    move-result p0

    return p0
.end method

.method static scanPaceDelayMs(JJI)I
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    const/4 v1, 0x0

    if-lez v0, :cond_2

    cmp-long v0, p0, p2

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    sub-long/2addr p0, p2

    const/16 p2, 0x3e8

    .line 103
    invoke-static {p2, p4}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/16 p3, 0xc8

    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-long p2, p2

    cmp-long p4, p0, p2

    if-ltz p4, :cond_1

    goto :goto_0

    :cond_1
    sub-long/2addr p2, p0

    long-to-int v1, p2

    :cond_2
    :goto_0
    return v1
.end method

.method static shouldReportPhase(Ljava/lang/String;JJ)Z
    .locals 1

    .line 299
    const-string v0, "idle"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    cmp-long p0, p1, p3

    if-nez p0, :cond_0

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

.method private static summarize(J)Ljava/lang/String;
    .locals 12

    .line 344
    sget-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->phaseStartNs:J

    sub-long/2addr p0, v0

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    const-wide/32 v0, 0xf4240

    div-long v2, p0, v0

    .line 345
    sget-wide p0, Lcom/gajae/teraboxhelper/PerfProfiler;->sleepNs:J

    div-long v4, p0, v0

    .line 346
    sget-wide p0, Lcom/gajae/teraboxhelper/PerfProfiler;->scanNs:J

    div-long v6, p0, v0

    .line 347
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "event perf_phase {\"phase\":\""

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p1, Lcom/gajae/teraboxhelper/PerfProfiler;->phase:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"round\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p1, Lcom/gajae/teraboxhelper/PerfProfiler;->round:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ",\"wallMs\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"sleepMs\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"scansMs\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"otherMs\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v8, Lcom/gajae/teraboxhelper/PerfProfiler;->gestureNs:J

    div-long/2addr v8, v0

    sget-wide v10, Lcom/gajae/teraboxhelper/PerfProfiler;->scanPaceNs:J

    div-long/2addr v10, v0

    .line 350
    invoke-static/range {v2 .. v11}, Lcom/gajae/teraboxhelper/PerfProfiler;->otherMs(JJJJJ)J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"scanCount\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v2, Lcom/gajae/teraboxhelper/PerfProfiler;->scanCount:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"scanNodes\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v2, Lcom/gajae/teraboxhelper/PerfProfiler;->scanNodes:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"maxScanMs\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v2, Lcom/gajae/teraboxhelper/PerfProfiler;->maxScanNs:J

    div-long/2addr v2, v0

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"sleepCount\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v2, Lcom/gajae/teraboxhelper/PerfProfiler;->sleepCount:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"waitCount\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v2, Lcom/gajae/teraboxhelper/PerfProfiler;->waitCount:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"waitMs\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v2, Lcom/gajae/teraboxhelper/PerfProfiler;->waitNs:J

    div-long/2addr v2, v0

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"waitRequestedMs\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v2, Lcom/gajae/teraboxhelper/PerfProfiler;->requestedWaitMs:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"waitCancelled\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v2, Lcom/gajae/teraboxhelper/PerfProfiler;->cancelledWaitCount:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"gestureCount\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v2, Lcom/gajae/teraboxhelper/PerfProfiler;->gestureCount:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"gestureMs\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v2, Lcom/gajae/teraboxhelper/PerfProfiler;->gestureNs:J

    div-long/2addr v2, v0

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"gestureFailed\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v2, Lcom/gajae/teraboxhelper/PerfProfiler;->gestureFailed:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"maxGestureMs\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v2, Lcom/gajae/teraboxhelper/PerfProfiler;->maxGestureNs:J

    div-long/2addr v2, v0

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"scanPaceMs\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v2, Lcom/gajae/teraboxhelper/PerfProfiler;->scanPaceNs:J

    div-long/2addr v2, v0

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"scanPaceCount\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v0, Lcom/gajae/teraboxhelper/PerfProfiler;->scanPaceCount:J

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
