.class public final Lcom/gajae/teraboxhelper/MBridgeSkipClose;
.super Ljava/lang/Object;
.source "MBridgeSkipClose.java"


# static fields
.field static final FALLBACK_MS:J = 0xaf0L

.field private static final HOST:Ljava/lang/String; = "com.dubox.drive"

.field private static final ID:Ljava/lang/String; = "m-playable-skip"

.field static final MAX_SKIP_ATTEMPTS:I = 0x2

.field static final RETRY_AFTER_MS:J = 0x5dcL

.field static final REWARD_COUNTDOWN_GRACE_MS:J = 0x1b58L

.field static final SAFE_WATCH_MS:J = 0x15f90L

.field static final STABLE_MS:J = 0x1c2L

.field private static disabledForSession:Z = false

.field private static firstAge:J = -0x1L

.field private static firstX:I = -0x1

.field private static firstY:I = -0x1

.field private static lastActionAge:J = -0x1L

.field private static nativeAttempted:Z = false

.field private static pendingCredit:Z = false

.field private static skipAttempts:I = 0x0

.field private static verifiedRewardNotBeforeAge:J = -0x1L


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static eligible(La/A;JII)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    const-wide/32 v1, 0x15f90

    cmp-long p1, p1, v1

    if-ltz p1, :cond_1

    if-lez p3, :cond_1

    if-lez p4, :cond_1

    .line 111
    const-string p1, "com.dubox.drive"

    iget-object p2, p0, La/A;->a:Ljava/lang/String;

    .line 112
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, La/A;->c:Ljava/lang/String;

    invoke-static {p1}, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->idMatches(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-boolean p1, p0, La/A;->h:Z

    if-eqz p1, :cond_1

    iget-boolean p1, p0, La/A;->g:Z

    if-nez p1, :cond_0

    goto :goto_0

    .line 113
    :cond_0
    iget p1, p0, La/A;->k:I

    iget p2, p0, La/A;->i:I

    sub-int/2addr p1, p2

    .line 114
    iget p2, p0, La/A;->l:I

    iget v1, p0, La/A;->j:I

    sub-int/2addr p2, v1

    .line 115
    invoke-virtual {p0}, La/A;->a()I

    move-result v1

    .line 116
    invoke-virtual {p0}, La/A;->b()I

    move-result p0

    const/16 v2, 0x10

    if-lt p1, v2, :cond_1

    const/16 v3, 0xa0

    if-gt p1, v3, :cond_1

    if-lt p2, v2, :cond_1

    if-gt p2, v3, :cond_1

    mul-int/lit8 p1, p3, 0x8

    .line 117
    div-int/lit8 p1, p1, 0xa

    if-lt v1, p1, :cond_1

    if-gt v1, p3, :cond_1

    if-ltz p0, :cond_1

    div-int/lit8 p4, p4, 0x5

    if-gt p0, p4, :cond_1

    const/4 v0, 0x1

    :cond_1
    :goto_0
    return v0
.end method

.method private static findLive(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;II)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 10

    .line 139
    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 141
    :cond_0
    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    .line 142
    invoke-virtual {v1, p0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    const/4 p0, 0x0

    move v2, p0

    move-object v3, v0

    .line 146
    :goto_0
    :try_start_0
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6

    add-int/lit8 v4, v2, 0x1

    const/16 v5, 0xa0

    if-ge v2, v5, :cond_6

    .line 147
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 148
    invoke-static {v2, p1, p2, p3}, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->liveMatches(Landroid/view/accessibility/AccessibilityNodeInfo;La/A;II)Z

    move-result v6

    .line 149
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v7

    const/16 v8, 0x30

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    move v8, p0

    :goto_1
    if-ge v8, v7, :cond_2

    .line 150
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->size()I

    move-result v9

    if-ge v9, v5, :cond_2

    .line 151
    invoke-virtual {v2, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v9

    if-eqz v9, :cond_1

    .line 152
    invoke-virtual {v1, v9}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_2
    if-eqz v6, :cond_5

    if-eqz v3, :cond_4

    .line 156
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 157
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 170
    :catch_0
    :goto_2
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3

    .line 171
    :try_start_1
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :cond_3
    return-object v0

    :cond_4
    move-object v3, v2

    goto :goto_3

    .line 162
    :cond_5
    :try_start_2
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_3
    move v2, v4

    goto :goto_0

    .line 170
    :catch_1
    :cond_6
    :goto_4
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_7

    .line 171
    :try_start_3
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_4

    :cond_7
    return-object v3

    :catchall_0
    move-exception p0

    goto :goto_5

    :catch_2
    if-eqz v3, :cond_9

    .line 167
    :try_start_4
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_6

    .line 170
    :catch_3
    :goto_5
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_8

    .line 171
    :try_start_5
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_5

    .line 174
    :cond_8
    throw p0

    .line 170
    :catch_4
    :cond_9
    :goto_6
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_a

    .line 171
    :try_start_6
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_4

    goto :goto_6

    :cond_a
    return-object v0
.end method

.method private static idMatches(Ljava/lang/String;)Z
    .locals 1

    .line 81
    const-string v0, "m-playable-skip"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "com.dubox.drive:id/m-playable-skip"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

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

.method private static liveMatches(Landroid/view/accessibility/AccessibilityNodeInfo;La/A;II)Z
    .locals 4

    .line 122
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 123
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->idMatches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 124
    :cond_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 125
    const-string v2, "com.dubox.drive"

    invoke-virtual {v2, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 126
    :cond_1
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 127
    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 128
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result p0

    const/16 v2, 0x10

    if-lt p0, v2, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result p0

    const/16 v3, 0xa0

    if-gt p0, v3, :cond_2

    .line 129
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p0

    if-lt p0, v2, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p0

    if-gt p0, v3, :cond_2

    .line 130
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result p0

    mul-int/lit8 v2, p2, 0x8

    div-int/lit8 v2, v2, 0xa

    if-lt p0, v2, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result p0

    if-gt p0, p2, :cond_2

    .line 131
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result p0

    if-ltz p0, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result p0

    div-int/lit8 p3, p3, 0x5

    if-gt p0, p3, :cond_2

    .line 132
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result p0

    invoke-virtual {p1}, La/A;->a()I

    move-result p2

    sub-int/2addr p0, p2

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    const/16 p2, 0x18

    if-gt p0, p2, :cond_2

    .line 133
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result p0

    invoke-virtual {p1}, La/A;->b()I

    move-result p1

    sub-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    if-gt p0, p2, :cond_2

    const/4 v1, 0x1

    :cond_2
    :goto_0
    return v1
.end method

.method static declared-synchronized noteVerifiedRewardCountdown(IJ)V
    .locals 5

    const-class v0, Lcom/gajae/teraboxhelper/MBridgeSkipClose;

    monitor-enter v0

    if-ltz p0, :cond_2

    const/16 v1, 0x258

    if-gt p0, v1, :cond_2

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-gez v3, :cond_0

    goto :goto_0

    :cond_0
    if-nez p0, :cond_1

    .line 94
    :try_start_0
    sget-wide v3, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->verifiedRewardNotBeforeAge:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v1, v3, v1

    if-ltz v1, :cond_1

    monitor-exit v0

    return-void

    :cond_1
    int-to-long v1, p0

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    add-long/2addr p1, v1

    const-wide/16 v1, 0x1b58

    add-long/2addr p1, v1

    .line 96
    :try_start_1
    sget-wide v1, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->verifiedRewardNotBeforeAge:J

    invoke-static {v1, v2, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    sput-wide p0, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->verifiedRewardNotBeforeAge:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 97
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 93
    :cond_2
    :goto_0
    monitor-exit v0

    return-void
.end method

.method static declared-synchronized onRewardVerdict(Z)V
    .locals 4

    const-string v0, "event mbridge_skip_credit_checked {\"credited\":"

    const-class v1, Lcom/gajae/teraboxhelper/MBridgeSkipClose;

    monitor-enter v1

    .line 70
    :try_start_0
    sget-boolean v2, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->pendingCredit:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    monitor-exit v1

    return-void

    :cond_0
    const/4 v2, 0x0

    .line 71
    :try_start_1
    sput-boolean v2, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->pendingCredit:Z

    if-nez p0, :cond_1

    const/4 v2, 0x1

    .line 72
    sput-boolean v2, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->disabledForSession:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 74
    :cond_1
    :try_start_2
    const-string v2, "TBHelper"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ",\"futureActionsDisabled\":"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean p0, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->disabledForSession:Z

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 78
    :catch_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v1

    throw p0
.end method

.method static declared-synchronized resetForNewAd()V
    .locals 5

    const-class v0, Lcom/gajae/teraboxhelper/MBridgeSkipClose;

    monitor-enter v0

    .line 57
    :try_start_0
    sget-boolean v1, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->pendingCredit:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 58
    sput-boolean v2, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->pendingCredit:Z

    const/4 v1, 0x1

    .line 59
    sput-boolean v1, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->disabledForSession:Z

    :cond_0
    const-wide/16 v3, -0x1

    .line 61
    sput-wide v3, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->firstAge:J

    .line 62
    sput-wide v3, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->verifiedRewardNotBeforeAge:J

    const/4 v1, -0x1

    .line 63
    sput v1, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->firstY:I

    sput v1, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->firstX:I

    .line 64
    sput-wide v3, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->lastActionAge:J

    .line 65
    sput-boolean v2, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->nativeAttempted:Z

    .line 66
    sput v2, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->skipAttempts:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static retryAllowed(IJJ)Z
    .locals 4

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-lt p0, v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x1

    if-nez p0, :cond_1

    return v0

    :cond_1
    const-wide/16 v2, 0x0

    cmp-long p0, p1, v2

    if-ltz p0, :cond_3

    cmp-long p0, p3, p1

    if-gez p0, :cond_2

    goto :goto_0

    :cond_2
    sub-long/2addr p3, p1

    const-wide/16 p0, 0x5dc

    cmp-long p0, p3, p0

    if-ltz p0, :cond_3

    move v1, v0

    :cond_3
    :goto_0
    return v1
.end method

.method static declared-synchronized safeAfterCountdown(JIZ)Z
    .locals 7

    const-class v0, Lcom/gajae/teraboxhelper/MBridgeSkipClose;

    monitor-enter v0

    const-wide/32 v1, 0x15f90

    cmp-long v1, p0, v1

    const/4 v2, 0x0

    if-ltz v1, :cond_4

    if-lez p2, :cond_0

    goto :goto_0

    .line 103
    :cond_0
    :try_start_0
    sget-wide v3, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->verifiedRewardNotBeforeAge:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    const/4 v5, 0x1

    if-ltz v1, :cond_2

    cmp-long p0, p0, v3

    if-ltz p0, :cond_1

    move v2, v5

    .line 104
    :cond_1
    monitor-exit v0

    return v2

    :cond_2
    if-nez p3, :cond_3

    if-gez p2, :cond_3

    move v2, v5

    .line 107
    :cond_3
    monitor-exit v0

    return v2

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 102
    :cond_4
    :goto_0
    monitor-exit v0

    return v2
.end method

.method private static stable(La/A;J)Z
    .locals 5

    .line 198
    invoke-virtual {p0}, La/A;->a()I

    move-result v0

    .line 199
    invoke-virtual {p0}, La/A;->b()I

    move-result p0

    .line 200
    sget-wide v1, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->firstAge:J

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    const/4 v4, 0x0

    if-ltz v3, :cond_2

    cmp-long v1, p1, v1

    if-ltz v1, :cond_2

    sget v1, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->firstX:I

    sub-int v1, v0, v1

    .line 201
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/4 v2, 0x6

    if-gt v1, v2, :cond_2

    sget v1, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->firstY:I

    sub-int v1, p0, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-le v1, v2, :cond_0

    goto :goto_0

    .line 207
    :cond_0
    sget-wide v0, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->firstAge:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x1c2

    cmp-long p0, p1, v0

    if-ltz p0, :cond_1

    const/4 v4, 0x1

    :cond_1
    return v4

    .line 202
    :cond_2
    :goto_0
    sput-wide p1, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->firstAge:J

    .line 203
    sput v0, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->firstX:I

    .line 204
    sput p0, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->firstY:I

    return v4
.end method

.method public static declared-synchronized tryMatureSkip(Ljava/util/List;Lcom/gajae/teraboxhelper/RewardAccessibilityService;J)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;",
            "Lcom/gajae/teraboxhelper/RewardAccessibilityService;",
            "J)Z"
        }
    .end annotation

    const-class v0, Lcom/gajae/teraboxhelper/MBridgeSkipClose;

    monitor-enter v0

    const/4 v1, 0x0

    if-eqz p0, :cond_e

    if-eqz p1, :cond_e

    .line 213
    :try_start_0
    sget-boolean v2, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->disabledForSession:Z

    if-nez v2, :cond_e

    const-string v2, "com.dubox.drive"

    iget-object v3, p1, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->o:Ljava/lang/String;

    .line 214
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 216
    invoke-static {p0}, Lcom/gajae/teraboxhelper/AdCountdownProbe;->fromSnapshot(Ljava/util/List;)I

    move-result v2

    .line 217
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->rewardCountdownActive()Z

    move-result v3

    .line 215
    invoke-static {p2, p3, v2, v3}, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->safeAfterCountdown(JIZ)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v2, :cond_0

    goto/16 :goto_6

    .line 221
    :cond_0
    :try_start_1
    invoke-virtual {p1}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    .line 222
    iget v3, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 223
    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 228
    :try_start_2
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v4, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La/A;

    .line 229
    invoke-static {v5, p2, p3, v3, v2}, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->eligible(La/A;JII)Z

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez v6, :cond_1

    goto :goto_0

    :cond_1
    if-eqz v4, :cond_2

    .line 230
    monitor-exit v0

    return v1

    :cond_2
    move-object v4, v5

    goto :goto_0

    :cond_3
    if-nez v4, :cond_5

    .line 234
    :try_start_3
    sget-boolean p0, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->nativeAttempted:Z

    if-nez p0, :cond_4

    const-wide/16 p0, -0x1

    sput-wide p0, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->firstAge:J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 235
    :cond_4
    monitor-exit v0

    return v1

    .line 237
    :cond_5
    :try_start_4
    invoke-static {v4, p2, p3}, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->stable(La/A;J)Z

    move-result p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-nez p0, :cond_6

    monitor-exit v0

    return v1

    .line 238
    :cond_6
    :try_start_5
    sget p0, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->skipAttempts:I

    sget-wide v5, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->lastActionAge:J

    invoke-static {p0, v5, v6, p2, p3}, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->retryAllowed(IJJ)Z

    move-result p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-nez p0, :cond_7

    monitor-exit v0

    return v1

    .line 240
    :cond_7
    :try_start_6
    invoke-static {p1, v4, v3, v2}, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->findLive(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;II)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    if-nez p0, :cond_8

    .line 241
    monitor-exit v0

    return v1

    .line 242
    :cond_8
    :try_start_7
    sget-boolean v2, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->nativeAttempted:Z

    const/4 v3, 0x1

    if-nez v2, :cond_a

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    if-nez v2, :cond_9

    goto :goto_1

    :cond_9
    move v2, v1

    goto :goto_2

    :cond_a
    :goto_1
    move v2, v3

    :goto_2
    if-eqz v2, :cond_b

    .line 245
    :try_start_8
    invoke-virtual {p1, v4}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->J(La/A;)Z

    move-result p1

    goto :goto_3

    :cond_b
    const/16 p1, 0x10

    .line 246
    invoke-virtual {p0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result p1
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :goto_3
    move v1, p1

    .line 250
    :catch_0
    :try_start_9
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_9} :catch_2
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_4

    :catchall_0
    move-exception p1

    :try_start_a
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_a
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 251
    :catch_1
    :try_start_b
    throw p1

    .line 252
    :catch_2
    :goto_4
    sput-boolean v3, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->nativeAttempted:Z

    .line 253
    sget p0, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->skipAttempts:I

    add-int/2addr p0, v3

    sput p0, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->skipAttempts:I

    .line 254
    sput-wide p2, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->lastActionAge:J

    if-eqz v1, :cond_c

    .line 255
    sput-boolean v3, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->pendingCredit:Z
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 257
    :cond_c
    :try_start_c
    const-string p0, "TBHelper"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "event mbridge_mature_skip_action {\"watchedMs\":"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, ",\"method\":\""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_d

    .line 259
    const-string p2, "gesture"

    goto :goto_5

    :cond_d
    const-string p2, "native_click"

    :goto_5
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\",\"attempt\":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p2, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->skipAttempts:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ",\"dispatchAccepted\":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, ",\"sdkDismissalConfirmed\":false,\"creditVerified\":false}"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 257
    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_c} :catch_3
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    .line 264
    :catch_3
    monitor-exit v0

    return v1

    .line 225
    :catch_4
    monitor-exit v0

    return v1

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0

    .line 217
    :cond_e
    :goto_6
    monitor-exit v0

    return v1
.end method
