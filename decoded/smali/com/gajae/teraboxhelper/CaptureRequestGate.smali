.class final Lcom/gajae/teraboxhelper/CaptureRequestGate;
.super Ljava/lang/Object;
.source "CaptureRequestGate.java"


# instance fields
.field private generation:J

.field private pending:Z


# direct methods
.method constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method declared-synchronized cancel()V
    .locals 4

    monitor-enter p0

    const/4 v0, 0x0

    .line 28
    :try_start_0
    iput-boolean v0, p0, Lcom/gajae/teraboxhelper/CaptureRequestGate;->pending:Z

    .line 29
    iget-wide v0, p0, Lcom/gajae/teraboxhelper/CaptureRequestGate;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/gajae/teraboxhelper/CaptureRequestGate;->generation:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized complete(J)Z
    .locals 4

    monitor-enter p0

    .line 21
    :try_start_0
    iget-boolean v0, p0, Lcom/gajae/teraboxhelper/CaptureRequestGate;->pending:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-wide v2, p0, Lcom/gajae/teraboxhelper/CaptureRequestGate;->generation:J

    cmp-long p1, p1, v2

    if-eqz p1, :cond_0

    goto :goto_0

    .line 22
    :cond_0
    iput-boolean v1, p0, Lcom/gajae/teraboxhelper/CaptureRequestGate;->pending:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 21
    :cond_1
    :goto_0
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized reserve()J
    .locals 4

    monitor-enter p0

    .line 14
    :try_start_0
    iget-boolean v0, p0, Lcom/gajae/teraboxhelper/CaptureRequestGate;->pending:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    const/4 v0, 0x1

    .line 15
    :try_start_1
    iput-boolean v0, p0, Lcom/gajae/teraboxhelper/CaptureRequestGate;->pending:Z

    .line 16
    iget-wide v0, p0, Lcom/gajae/teraboxhelper/CaptureRequestGate;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/gajae/teraboxhelper/CaptureRequestGate;->generation:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
