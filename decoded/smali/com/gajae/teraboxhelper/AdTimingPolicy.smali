.class final Lcom/gajae/teraboxhelper/AdTimingPolicy;
.super Ljava/lang/Object;
.source "AdTimingPolicy.java"


# static fields
.field static final BASE_ROUND_BUDGET_MS:J = 0x1d4c0L

.field static final COUNTDOWN_EXTRA_MS:J = 0x2bf20L

.field static final COUNTDOWN_SAMPLE_INTERVAL_MS:J = 0x3e8L

.field static final FAILED_LOAD_MS:J = 0x1388L

.field static final MIN_AD_AGE_FOR_TIMEOUT_MS:J = 0x124f8L

.field static final MIN_CLOSE_MS:J = 0xafc8L

.field static final MIN_TRUE_RETURN_MS:J = 0x1770L

.field static final VUNGLE_ROUND_EXTRA_MS:J = 0x15f90L

.field static final WATCH_POLL_SLICE_MS:J = 0xfa0L


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static closeAllowed(JJ)Z
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    const/4 v3, 0x1

    if-gtz v2, :cond_0

    return v3

    :cond_0
    sub-long/2addr p2, p0

    cmp-long p0, p2, v0

    if-ltz p0, :cond_2

    const-wide/32 p0, 0xafc8

    cmp-long p0, p2, p0

    if-ltz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :cond_2
    :goto_0
    return v3
.end method

.method static failedLoad(J)Z
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    const-wide/16 v0, 0x1388

    cmp-long p0, p0, v0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static roundDeadlineMs(ZZ)J
    .locals 1

    const/4 v0, 0x0

    .line 84
    invoke-static {p0, p1, v0}, Lcom/gajae/teraboxhelper/AdTimingPolicy;->roundDeadlineMs(ZZZ)J

    move-result-wide p0

    return-wide p0
.end method

.method static roundDeadlineMs(ZZZ)J
    .locals 2

    if-nez p0, :cond_2

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    const-wide/32 p0, 0x15f90

    goto :goto_1

    :cond_1
    const-wide/16 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const-wide/32 p0, 0x2bf20

    :goto_1
    const-wide/32 v0, 0x1d4c0

    add-long/2addr v0, p0

    return-wide v0
.end method

.method static shouldSampleCountdown(JJ)Z
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-lez v0, :cond_1

    cmp-long v0, p0, p2

    if-ltz v0, :cond_1

    sub-long/2addr p0, p2

    const-wide/16 p2, 0x3e8

    cmp-long p0, p0, p2

    if-ltz p0, :cond_0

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

.method static tooYoungForTimeout(JJ)Z
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    const/4 v3, 0x0

    if-gtz v2, :cond_0

    return v3

    :cond_0
    sub-long/2addr p2, p0

    cmp-long p0, p2, v0

    if-ltz p0, :cond_1

    const-wide/32 p0, 0x124f8

    cmp-long p0, p2, p0

    if-gez p0, :cond_1

    const/4 v3, 0x1

    :cond_1
    return v3
.end method

.method static tooYoungToReturn(JJ)Z
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    const/4 v3, 0x0

    if-gtz v2, :cond_0

    return v3

    :cond_0
    sub-long/2addr p2, p0

    cmp-long p0, p2, v0

    if-ltz p0, :cond_1

    const-wide/16 p0, 0x1770

    cmp-long p0, p2, p0

    if-gez p0, :cond_1

    const/4 v3, 0x1

    :cond_1
    return v3
.end method

.method static watchPollSliceMs()J
    .locals 2

    const-wide/16 v0, 0xfa0

    return-wide v0
.end method
