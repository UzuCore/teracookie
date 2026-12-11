.class public final Lcom/gajae/teraboxhelper/AdCloseController;
.super Ljava/lang/Object;
.source "AdCloseController.java"


# static fields
.field static final COUNTDOWN_EARLY_FLOOR_MS:J = 0x1388L

.field static final EARLY_GESTURE_AFTER_FIRST_MS:J = 0x9c4L

.field private static final HOST:Ljava/lang/String; = "com.dubox.drive"

.field private static final MBRIDGE_PLAYING_CLOSE:Ljava/lang/String; = "com.dubox.drive:id/mbridge_rl_playing_close"

.field static final SECONDARY_STABILITY_MS:J = 0x190L

.field private static final VUNGLE_CLOSE:Ljava/lang/String; = "close-or-skip-button"

.field static final VUNGLE_COUNTDOWN_QUIET_MS:J = 0x7530L

.field static final VUNGLE_EXHAUSTED_FLOOR_MS:J = 0x1fbd0L

.field static final VUNGLE_LATE_RETRY_MS:J = 0x1ccf0L

.field static final VUNGLE_ONE_BACK_CEILING_MS:J = 0x249f0L

.field static final VUNGLE_ONE_BACK_FLOOR_MS:J = 0x1fbd0L

.field static final VUNGLE_ONE_BACK_LATE_GRACE_MS:J = 0x1b58L

.field static final VUNGLE_POST_LATE_RETRY_GRACE_MS:J = 0x2ee0L

.field private static final VUNGLE_SECONDARY_CLOSE:Ljava/lang/String; = "android-product-view-close-button"

.field static final VUNGLE_WATCH_LIMIT_MS:J = 0x27100L

.field private static earlyGestureAttempted:Z = false

.field private static earlyGestureDispatchAccepted:Z = false

.field private static everSawVungleCountdownThisAd:Z = false

.field private static exhaustedRecoveryLogged:Z = false

.field private static exhaustedRecoverySelected:Z = false

.field private static firstPrimaryAcceptedAtAgeMs:J = 0x0L

.field private static genericSecondarySuppressionLogged:Z = false

.field private static gestureGeneration:I = 0x0

.field private static lastAcceptedLateRetryAgeMs:J = 0x0L

.field private static lateCloseAttempted:Z = false

.field private static lateGestureCompletionRequired:Z = false

.field private static lateGestureExecutionCompleted:Z = false

.field private static oneBackAttempted:Z = false

.field private static oneBackDisabledForSession:Z = false

.field private static oneBackPendingCredit:Z = false

.field private static postSecondaryPrimaryAttempted:Z = false

.field private static postSecondaryPrimaryDisabledForSession:Z = false

.field private static postSecondaryPrimaryPendingCredit:Z = false

.field private static primaryXDispatchAccepted:Z = false

.field private static rewardCountdownEverSeen:Z = false

.field private static rewardCountdownLastSeenAgeMs:J = -0x1L

.field private static rewardEarlyCloseAttempted:Z = false

.field private static secondaryDispatchAccepted:Z = false

.field private static secondaryDispatchAgeMs:J = 0x0L

.field private static secondaryFirstObservedAtAgeMs:J = 0x0L

.field private static secondaryFirstX:I = 0x0

.field private static secondaryFirstY:I = 0x0

.field private static secondaryXAttempted:Z = false

.field private static secondaryXEverSeen:Z = false

.field private static shortRecoveryDisabledForSession:Z = false

.field private static shortRecoveryEnabledForTests:Z = false

.field private static shortRecoveryPendingCredit:Z = false

.field private static unchangedPrimaryFirstSeenAgeMs:J = 0x0L

.field private static unchangedPrimaryX:I = 0x0

.field private static unchangedPrimaryY:I = 0x0

.field private static vungleCloseAttemptCount:I = 0x0

.field private static vungleCountdownGoneFirstAgeMs:J = -0x1L

.field private static vungleCountdownGoneX:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(ZZZI)V
    .locals 0

    .line 25
    invoke-static {p0, p1, p2, p3}, Lcom/gajae/teraboxhelper/AdCloseController;->onVungleTouchResult(ZZZI)V

    return-void
.end method

.method static synthetic access$100()I
    .locals 1

    .line 25
    sget v0, Lcom/gajae/teraboxhelper/AdCloseController;->gestureGeneration:I

    return v0
.end method

.method static synthetic access$202(Z)Z
    .locals 0

    .line 25
    sput-boolean p0, Lcom/gajae/teraboxhelper/AdCloseController;->postSecondaryPrimaryDisabledForSession:Z

    return p0
.end method

.method private static actOnExactLiveNode(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;IIZ)Z
    .locals 9

    .line 897
    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 899
    :cond_0
    new-instance v2, Ljava/util/ArrayDeque;

    invoke-direct {v2}, Ljava/util/ArrayDeque;-><init>()V

    .line 900
    invoke-virtual {v2, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    move v0, v1

    move v3, v0

    .line 904
    :goto_0
    :try_start_0
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7

    add-int/lit8 v4, v0, 0x1

    const/16 v5, 0x80

    if-ge v0, v5, :cond_7

    .line 905
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityNodeInfo;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v3, :cond_3

    .line 907
    :try_start_1
    invoke-static {v0, p1, p2, p3}, Lcom/gajae/teraboxhelper/AdCloseController;->matchesLiveNode(Landroid/view/accessibility/AccessibilityNodeInfo;La/A;II)Z

    move-result v6

    if-eqz v6, :cond_3

    if-eqz p4, :cond_2

    const/16 v3, 0x10

    .line 908
    invoke-virtual {v0, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move v3, v1

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v3, 0x1

    goto :goto_2

    :catchall_0
    move-exception p2

    goto :goto_4

    :cond_3
    :goto_2
    if-nez v3, :cond_5

    .line 912
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v6

    const/16 v7, 0x30

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    move v7, v1

    :goto_3
    if-ge v7, v6, :cond_5

    .line 913
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->size()I

    move-result v8

    if-ge v8, v5, :cond_5

    .line 914
    invoke-virtual {v0, v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v8

    if-eqz v8, :cond_4

    .line 915
    invoke-virtual {v2, v8}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 919
    :goto_4
    :try_start_2
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 920
    :catch_0
    :try_start_3
    throw p2
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_4
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 919
    :cond_5
    :try_start_4
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catch_1
    if-eqz v3, :cond_6

    goto :goto_5

    :cond_6
    move v0, v4

    goto :goto_0

    :cond_7
    :goto_5
    move v1, v3

    .line 926
    :catch_2
    :goto_6
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_9

    .line 927
    :try_start_5
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_6

    :catchall_1
    move-exception p0

    .line 926
    :catch_3
    :goto_7
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_8

    .line 927
    :try_start_6
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_3

    goto :goto_7

    .line 929
    :cond_8
    throw p0

    .line 926
    :catch_4
    :goto_8
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_9

    .line 927
    :try_start_7
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_4

    goto :goto_8

    :cond_9
    if-eqz v1, :cond_a

    if-eqz p4, :cond_a

    .line 931
    invoke-static {p0, p1}, Lcom/gajae/teraboxhelper/AdCloseController;->showTapMarker(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;)V

    :cond_a
    return v1
.end method

.method static declared-synchronized cancelSecondaryTouchForTest()V
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    const/4 v1, 0x0

    .line 402
    :try_start_0
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryDispatchAccepted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 403
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static clickExactLiveNode(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;II)Z
    .locals 1

    const/4 v0, 0x1

    .line 960
    invoke-static {p0, p1, p2, p3, v0}, Lcom/gajae/teraboxhelper/AdCloseController;->actOnExactLiveNode(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;IIZ)Z

    move-result p0

    return p0
.end method

.method private static closeSized(IIIIII)Z
    .locals 3

    const/4 v0, 0x0

    if-lez p2, :cond_1

    if-gtz p3, :cond_0

    goto :goto_0

    :cond_0
    mul-int v1, p2, p4

    .line 290
    div-int/lit16 v1, v1, 0x3e8

    const/16 v2, 0xa

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    mul-int/2addr p4, p3

    .line 291
    div-int/lit16 p4, p4, 0x3e8

    invoke-static {v2, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    mul-int/2addr p2, p5

    .line 292
    div-int/lit16 p2, p2, 0x3e8

    mul-int/2addr p3, p5

    .line 293
    div-int/lit16 p3, p3, 0x3e8

    if-lt p0, v1, :cond_1

    if-gt p0, p2, :cond_1

    if-lt p1, p4, :cond_1

    if-gt p1, p3, :cond_1

    const/4 v0, 0x1

    :cond_1
    :goto_0
    return v0
.end method

.method static declared-synchronized countdownExpiredSignal(JZZ)Z
    .locals 3

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p2, :cond_2

    if-nez p3, :cond_0

    goto :goto_0

    .line 744
    :cond_0
    :try_start_0
    sget-boolean p2, Lcom/gajae/teraboxhelper/AdCloseController;->everSawVungleCountdownThisAd:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p2, :cond_1

    monitor-exit v0

    return v2

    .line 745
    :cond_1
    :try_start_1
    invoke-static {p0, p1, v2, v1}, Lcom/gajae/teraboxhelper/AdCloseController;->stableCountdownGone(JZZ)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return p0

    :cond_2
    :goto_0
    if-eqz p2, :cond_3

    .line 740
    :try_start_2
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->everSawVungleCountdownThisAd:Z

    .line 741
    :cond_3
    invoke-static {p0, p1, p2, p3}, Lcom/gajae/teraboxhelper/AdCloseController;->stableCountdownGone(JZZ)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 742
    monitor-exit v0

    return v2

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized countdownGoneSignalArmed()Z
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    .line 710
    :try_start_0
    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCountdownGoneX:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static declared-synchronized countdownQuietLongEnough(J)Z
    .locals 7

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    .line 426
    :try_start_0
    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->rewardCountdownEverSeen:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 427
    monitor-exit v0

    return v2

    .line 429
    :cond_0
    :try_start_1
    sget-wide v3, Lcom/gajae/teraboxhelper/AdCloseController;->rewardCountdownLastSeenAgeMs:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    const/4 v5, 0x0

    if-gez v1, :cond_1

    .line 430
    monitor-exit v0

    return v5

    :cond_1
    sub-long/2addr p0, v3

    const-wide/16 v3, 0x7530

    cmp-long p0, p0, v3

    if-ltz p0, :cond_2

    goto :goto_0

    :cond_2
    move v2, v5

    .line 432
    :goto_0
    monitor-exit v0

    return v2

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static dispatchVerifiedLateGesture(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;IIZZ)Z
    .locals 10

    const/4 v0, 0x0

    .line 968
    invoke-static {p0, p1, p2, p3, v0}, Lcom/gajae/teraboxhelper/AdCloseController;->actOnExactLiveNode(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;IIZ)Z

    move-result p2

    if-nez p2, :cond_0

    return v0

    .line 970
    :cond_0
    :try_start_0
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 971
    invoke-virtual {p1}, La/A;->a()I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1}, La/A;->b()I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {v2, p2, p3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 972
    new-instance p2, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {p2}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    new-instance p3, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x96

    move-object v1, p3

    invoke-direct/range {v1 .. v6}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    .line 973
    invoke-virtual {p2, p3}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p2

    .line 974
    invoke-virtual {p2}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object p2

    .line 980
    iget-object p3, p1, La/A;->c:Ljava/lang/String;

    if-eqz p3, :cond_1

    iget-object p3, p1, La/A;->c:Ljava/lang/String;

    const-string v1, "android-product-view-close-button"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 981
    const-string p3, "secondary_x"

    goto :goto_0

    :cond_1
    const-string p3, "primary_x"

    :goto_0
    move-object v6, p3

    .line 982
    const-string p3, "secondary_x"

    invoke-virtual {p3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz p5, :cond_2

    .line 983
    const-string p3, "post_secondary_primary"

    :goto_1
    move-object v7, p3

    goto :goto_2

    :cond_2
    if-eqz p4, :cond_3

    .line 984
    const-string p3, "late"

    goto :goto_1

    :cond_3
    if-eqz v4, :cond_4

    const-string p3, "secondary"

    goto :goto_1

    :cond_4
    const-string p3, "early"

    goto :goto_1

    .line 986
    :goto_2
    const-class p3, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter p3
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 987
    :try_start_1
    sget v8, Lcom/gajae/teraboxhelper/AdCloseController;->gestureGeneration:I

    const/4 v9, 0x1

    if-eqz p4, :cond_5

    .line 989
    sput-boolean v9, Lcom/gajae/teraboxhelper/AdCloseController;->lateGestureCompletionRequired:Z

    .line 990
    sput-boolean v0, Lcom/gajae/teraboxhelper/AdCloseController;->lateGestureExecutionCompleted:Z

    .line 992
    :cond_5
    monitor-exit p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 993
    :try_start_2
    new-instance p3, Lcom/gajae/teraboxhelper/AdCloseController$1;

    move-object v1, p3

    move v2, p5

    move v3, p4

    move v5, v8

    invoke-direct/range {v1 .. v7}, Lcom/gajae/teraboxhelper/AdCloseController$1;-><init>(ZZZILjava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 1025
    invoke-virtual {p0, p2, p3, v1}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 1027
    invoke-static {p0, p1}, Lcom/gajae/teraboxhelper/AdCloseController;->showTapMarker(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;)V

    :cond_6
    if-nez p2, :cond_8

    if-eqz p5, :cond_8

    .line 1030
    const-class p0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter p0
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    .line 1031
    :try_start_3
    sget p1, Lcom/gajae/teraboxhelper/AdCloseController;->gestureGeneration:I

    if-ne v8, p1, :cond_7

    .line 1032
    sput-boolean v9, Lcom/gajae/teraboxhelper/AdCloseController;->postSecondaryPrimaryDisabledForSession:Z

    .line 1034
    :cond_7
    monitor-exit p0

    goto :goto_3

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1

    :cond_8
    :goto_3
    if-nez p2, :cond_a

    if-eqz p4, :cond_a

    .line 1037
    const-class p0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter p0
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    .line 1038
    :try_start_5
    sget p1, Lcom/gajae/teraboxhelper/AdCloseController;->gestureGeneration:I

    if-ne v8, p1, :cond_9

    .line 1039
    sput-boolean v0, Lcom/gajae/teraboxhelper/AdCloseController;->lateGestureCompletionRequired:Z

    .line 1041
    :cond_9
    monitor-exit p0

    goto :goto_4

    :catchall_1
    move-exception p1

    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw p1
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_0

    :cond_a
    :goto_4
    return p2

    :catchall_2
    move-exception p0

    .line 992
    :try_start_7
    monitor-exit p3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :try_start_8
    throw p0
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_0

    :catch_0
    if-eqz p4, :cond_b

    .line 1046
    const-class p0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter p0

    .line 1047
    :try_start_9
    sput-boolean v0, Lcom/gajae/teraboxhelper/AdCloseController;->lateGestureCompletionRequired:Z

    .line 1048
    monitor-exit p0

    goto :goto_5

    :catchall_3
    move-exception p1

    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    throw p1

    :cond_b
    :goto_5
    return v0
.end method

.method static declared-synchronized earlyGestureEligible(JI)Z
    .locals 6

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    .line 622
    :try_start_0
    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->primaryXDispatchAccepted:Z

    if-eqz v1, :cond_0

    sget-wide v1, Lcom/gajae/teraboxhelper/AdCloseController;->firstPrimaryAcceptedAtAgeMs:J

    const-wide/32 v3, 0xafc8

    cmp-long v5, v1, v3

    if-ltz v5, :cond_0

    sget-boolean v5, Lcom/gajae/teraboxhelper/AdCloseController;->earlyGestureAttempted:Z

    if-nez v5, :cond_0

    sget-boolean v5, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryXAttempted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v5, :cond_0

    if-gtz p2, :cond_0

    cmp-long p2, p0, v3

    if-ltz p2, :cond_0

    const-wide/16 v3, 0x9c4

    add-long/2addr v1, v3

    cmp-long p2, p0, v1

    if-ltz p2, :cond_0

    const-wide/32 v1, 0x1ccf0

    cmp-long p0, p0, v1

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static exactMBridgePlayingClose(La/A;JII)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    const-wide/32 v1, 0xafc8

    cmp-long p1, p1, v1

    if-ltz p1, :cond_2

    if-lez p3, :cond_2

    if-gtz p4, :cond_0

    goto :goto_0

    .line 774
    :cond_0
    iget-boolean p1, p0, La/A;->h:Z

    if-eqz p1, :cond_2

    iget-boolean p1, p0, La/A;->g:Z

    if-eqz p1, :cond_2

    iget-boolean p1, p0, La/A;->f:Z

    if-eqz p1, :cond_2

    const-string p1, "com.dubox.drive"

    iget-object p2, p0, La/A;->a:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "android.widget.ImageView"

    iget-object p2, p0, La/A;->b:Ljava/lang/String;

    .line 775
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "com.dubox.drive:id/mbridge_rl_playing_close"

    iget-object p2, p0, La/A;->c:Ljava/lang/String;

    .line 776
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 777
    :cond_1
    iget p1, p0, La/A;->k:I

    iget p2, p0, La/A;->i:I

    sub-int/2addr p1, p2

    .line 778
    iget p2, p0, La/A;->l:I

    iget v1, p0, La/A;->j:I

    sub-int/2addr p2, v1

    .line 779
    invoke-virtual {p0}, La/A;->a()I

    move-result v1

    .line 780
    invoke-virtual {p0}, La/A;->b()I

    move-result p0

    const/16 v2, 0x12

    if-lt p1, v2, :cond_2

    const/16 v3, 0x96

    if-gt p1, v3, :cond_2

    if-lt p2, v2, :cond_2

    if-gt p2, v3, :cond_2

    mul-int/lit8 p1, p3, 0x8

    .line 781
    div-int/lit8 p1, p1, 0xa

    if-lt v1, p1, :cond_2

    if-gt v1, p3, :cond_2

    if-ltz p0, :cond_2

    mul-int/lit8 p4, p4, 0x3

    div-int/lit8 p4, p4, 0xa

    if-gt p0, p4, :cond_2

    const/4 v0, 0x1

    :cond_2
    :goto_0
    return v0
.end method

.method static exactVungleClose(La/A;JII)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    const-wide/32 v1, 0xafc8

    cmp-long p1, p1, v1

    if-ltz p1, :cond_5

    if-lez p3, :cond_5

    if-gtz p4, :cond_0

    goto :goto_1

    .line 654
    :cond_0
    iget-boolean p1, p0, La/A;->h:Z

    if-eqz p1, :cond_5

    iget-boolean p1, p0, La/A;->g:Z

    if-eqz p1, :cond_5

    iget-boolean p1, p0, La/A;->f:Z

    if-eqz p1, :cond_5

    const-string p1, "com.dubox.drive"

    iget-object p2, p0, La/A;->a:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_1

    .line 655
    :cond_1
    iget-object p1, p0, La/A;->c:Ljava/lang/String;

    if-nez p1, :cond_2

    const-string p1, ""

    goto :goto_0

    :cond_2
    iget-object p1, p0, La/A;->c:Ljava/lang/String;

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 656
    :goto_0
    const-string p2, "close-or-skip-button"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    const-string p2, ":id/close-or-skip-button"

    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    return v0

    .line 659
    :cond_3
    iget p1, p0, La/A;->k:I

    iget p2, p0, La/A;->i:I

    sub-int/2addr p1, p2

    .line 660
    iget p2, p0, La/A;->l:I

    iget v1, p0, La/A;->j:I

    sub-int/2addr p2, v1

    const/16 v1, 0x12

    if-lt p1, v1, :cond_5

    const/16 v2, 0xb4

    if-gt p1, v2, :cond_5

    if-lt p2, v1, :cond_5

    if-le p2, v2, :cond_4

    goto :goto_1

    .line 662
    :cond_4
    invoke-virtual {p0}, La/A;->a()I

    move-result p1

    .line 663
    invoke-virtual {p0}, La/A;->b()I

    move-result p0

    mul-int/lit8 p2, p3, 0x7

    .line 664
    div-int/lit8 p2, p2, 0xa

    if-lt p1, p2, :cond_5

    if-gt p1, p3, :cond_5

    if-ltz p0, :cond_5

    div-int/lit8 p4, p4, 0x4

    if-gt p0, p4, :cond_5

    const/4 v0, 0x1

    :cond_5
    :goto_1
    return v0
.end method

.method static exactVungleCloseIgnoringAge(La/A;II)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    if-lez p1, :cond_5

    if-gtz p2, :cond_0

    goto :goto_1

    .line 1315
    :cond_0
    iget-boolean v1, p0, La/A;->h:Z

    if-eqz v1, :cond_5

    iget-boolean v1, p0, La/A;->g:Z

    if-eqz v1, :cond_5

    iget-boolean v1, p0, La/A;->f:Z

    if-eqz v1, :cond_5

    const-string v1, "com.dubox.drive"

    iget-object v2, p0, La/A;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 1316
    :cond_1
    iget-object v1, p0, La/A;->c:Ljava/lang/String;

    if-nez v1, :cond_2

    const-string v1, ""

    goto :goto_0

    :cond_2
    iget-object v1, p0, La/A;->c:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 1317
    :goto_0
    const-string v2, "close-or-skip-button"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, ":id/close-or-skip-button"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    return v0

    .line 1318
    :cond_3
    iget v1, p0, La/A;->k:I

    iget v2, p0, La/A;->i:I

    sub-int/2addr v1, v2

    .line 1319
    iget v2, p0, La/A;->l:I

    iget v3, p0, La/A;->j:I

    sub-int/2addr v2, v3

    const/16 v3, 0x12

    if-lt v1, v3, :cond_5

    const/16 v4, 0xb4

    if-gt v1, v4, :cond_5

    if-lt v2, v3, :cond_5

    if-le v2, v4, :cond_4

    goto :goto_1

    .line 1321
    :cond_4
    invoke-virtual {p0}, La/A;->a()I

    move-result v1

    .line 1322
    invoke-virtual {p0}, La/A;->b()I

    move-result p0

    mul-int/lit8 v2, p1, 0x7

    .line 1323
    div-int/lit8 v2, v2, 0xa

    if-lt v1, v2, :cond_5

    if-gt v1, p1, :cond_5

    if-ltz p0, :cond_5

    div-int/lit8 p2, p2, 0x4

    if-gt p0, p2, :cond_5

    const/4 v0, 0x1

    :cond_5
    :goto_1
    return v0
.end method

.method static declared-synchronized exhaustedVungleDeadlineAgeMs()J
    .locals 8

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    .line 450
    :try_start_0
    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->shortRecoveryEnabledForTests:Z

    const-wide/16 v2, -0x1

    if-eqz v1, :cond_3

    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->shortRecoveryDisabledForSession:Z

    if-nez v1, :cond_3

    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->rewardCountdownEverSeen:Z

    if-nez v1, :cond_3

    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryXEverSeen:Z

    if-nez v1, :cond_3

    .line 452
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->rewardCountdownActive()Z

    move-result v1

    if-nez v1, :cond_3

    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->primaryXDispatchAccepted:Z

    if-eqz v1, :cond_3

    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->earlyGestureDispatchAccepted:Z

    if-eqz v1, :cond_3

    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->lateGestureCompletionRequired:Z

    if-eqz v1, :cond_0

    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->lateGestureExecutionCompleted:Z

    if-eqz v1, :cond_3

    :cond_0
    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->lateCloseAttempted:Z

    if-eqz v1, :cond_3

    sget v1, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I

    const/4 v4, 0x2

    if-lt v1, v4, :cond_3

    sget-wide v4, Lcom/gajae/teraboxhelper/AdCloseController;->lastAcceptedLateRetryAgeMs:J

    const-wide/32 v6, 0x1ccf0

    cmp-long v1, v4, v6

    if-gez v1, :cond_1

    goto :goto_0

    :cond_1
    const-wide/16 v6, 0x2ee0

    add-long/2addr v4, v6

    const-wide/32 v6, 0x1fbd0

    .line 459
    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/32 v6, 0x27100

    cmp-long v1, v4, v6

    if-gez v1, :cond_2

    move-wide v2, v4

    .line 461
    :cond_2
    monitor-exit v0

    return-wide v2

    .line 457
    :cond_3
    :goto_0
    monitor-exit v0

    return-wide v2

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized extendVungleWatchDeadline(JJ)J
    .locals 7

    const-string v0, ",\"originalBudgetMs\":160000,\"creditVerified\":false}"

    const-string v1, "event vungle_exhausted_retry_deadline {\"ageMs\":"

    const-class v2, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v2

    .line 198
    :try_start_0
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->isVungleCloseRecent()Z

    move-result v3

    if-eqz v3, :cond_3

    const-wide/16 v3, 0x0

    cmp-long v5, p2, v3

    if-gtz v5, :cond_0

    goto :goto_0

    :cond_0
    const-wide/32 v5, 0x27100

    add-long/2addr v5, p2

    .line 199
    invoke-static {p0, p1, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    .line 200
    invoke-static {}, Lcom/gajae/teraboxhelper/AdCloseController;->exhaustedVungleDeadlineAgeMs()J

    move-result-wide v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v3, v5, v3

    if-gez v3, :cond_1

    .line 201
    monitor-exit v2

    return-wide p0

    :cond_1
    const/4 v3, 0x1

    .line 204
    :try_start_1
    sput-boolean v3, Lcom/gajae/teraboxhelper/AdCloseController;->exhaustedRecoverySelected:Z

    .line 205
    sget-boolean v4, Lcom/gajae/teraboxhelper/AdCloseController;->exhaustedRecoveryLogged:Z

    if-nez v4, :cond_2

    .line 206
    sput-boolean v3, Lcom/gajae/teraboxhelper/AdCloseController;->exhaustedRecoveryLogged:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 208
    :try_start_2
    const-string v3, "TBHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catch_0
    :cond_2
    add-long/2addr p2, v5

    .line 214
    :try_start_3
    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit v2

    return-wide p0

    .line 198
    :cond_3
    :goto_0
    monitor-exit v2

    return-wide p0

    :catchall_0
    move-exception p0

    monitor-exit v2

    throw p0
.end method

.method static declared-synchronized gestureGenerationForTest()I
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    .line 336
    :try_start_0
    sget v1, Lcom/gajae/teraboxhelper/AdCloseController;->gestureGeneration:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static guardVungleSecondaryFromGenericTap(La/A;)Z
    .locals 2

    if-eqz p0, :cond_0

    .line 166
    const-string v0, "com.dubox.drive"

    iget-object v1, p0, La/A;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "android-product-view-close-button"

    iget-object p0, p0, La/A;->c:Ljava/lang/String;

    .line 167
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static declared-synchronized hasPendingVungleCloseAttempt()Z
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    .line 192
    :try_start_0
    sget v1, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I

    if-lez v1, :cond_0

    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->isVungleCloseRecent()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static idIsVungleClose(La/A;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 157
    iget-object v1, p0, La/A;->c:Ljava/lang/String;

    if-eqz v1, :cond_2

    const-string v1, "com.dubox.drive"

    iget-object v2, p0, La/A;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 158
    :cond_0
    iget-object p0, p0, La/A;->c:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 159
    const-string v1, "close-or-skip-button"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ":id/close-or-skip-button"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    :goto_0
    return v0
.end method

.method static isVerifiedTopRightClose(La/A;II)Z
    .locals 9

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 261
    iget-boolean v1, p0, La/A;->h:Z

    if-eqz v1, :cond_4

    iget-boolean v1, p0, La/A;->g:Z

    if-eqz v1, :cond_4

    iget-boolean v1, p0, La/A;->f:Z

    if-eqz v1, :cond_4

    const-string v1, "com.dubox.drive"

    iget-object v2, p0, La/A;->a:Ljava/lang/String;

    .line 262
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, La/A;->c:Ljava/lang/String;

    if-eqz v1, :cond_4

    if-lez p1, :cond_4

    if-gtz p2, :cond_0

    goto :goto_1

    .line 266
    :cond_0
    iget-object v1, p0, La/A;->c:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 267
    const-string v2, "close"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, ":id/close"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, ":id/mbridge_rl_playing_close"

    .line 268
    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    return v0

    .line 270
    :cond_2
    :goto_0
    iget v1, p0, La/A;->k:I

    iget v2, p0, La/A;->i:I

    sub-int v3, v1, v2

    .line 271
    iget v1, p0, La/A;->l:I

    iget v2, p0, La/A;->j:I

    sub-int v4, v1, v2

    const/16 v7, 0xf

    const/16 v8, 0x96

    move v5, p1

    move v6, p2

    .line 272
    invoke-static/range {v3 .. v8}, Lcom/gajae/teraboxhelper/AdCloseController;->closeSized(IIIIII)Z

    move-result v1

    if-nez v1, :cond_3

    return v0

    .line 276
    :cond_3
    iget v1, p0, La/A;->i:I

    mul-int/lit8 p1, p1, 0x53

    div-int/lit8 p1, p1, 0x64

    if-lt v1, p1, :cond_4

    iget p1, p0, La/A;->j:I

    if-ltz p1, :cond_4

    iget p0, p0, La/A;->l:I

    mul-int/lit8 p2, p2, 0x11

    div-int/lit8 p2, p2, 0x64

    if-gt p0, p2, :cond_4

    const/4 v0, 0x1

    :cond_4
    :goto_1
    return v0
.end method

.method private static declared-synchronized logSecondarySuppressionOnce()Z
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    .line 171
    :try_start_0
    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->genericSecondarySuppressionLogged:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v1, 0x1

    .line 172
    :try_start_1
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->genericSecondarySuppressionLogged:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 173
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized markVungleRewardCountdownSeen()V
    .locals 5

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    const/4 v1, 0x1

    .line 406
    :try_start_0
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->rewardCountdownEverSeen:Z

    .line 407
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->currentAdElapsedMs()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-ltz v3, :cond_0

    .line 409
    sput-wide v1, Lcom/gajae/teraboxhelper/AdCloseController;->rewardCountdownLastSeenAgeMs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 411
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized markVungleRewardCountdownSeenAtAgeForTest(J)V
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    const/4 v1, 0x1

    .line 415
    :try_start_0
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->rewardCountdownEverSeen:Z

    .line 416
    sput-wide p0, Lcom/gajae/teraboxhelper/AdCloseController;->rewardCountdownLastSeenAgeMs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 417
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized markVungleSecondarySeenForTest()V
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    const/4 v1, 0x1

    .line 436
    :try_start_0
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryXEverSeen:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 437
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static matchesLiveNode(Landroid/view/accessibility/AccessibilityNodeInfo;La/A;II)Z
    .locals 10

    const/4 v0, 0x0

    if-eqz p0, :cond_10

    .line 851
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_10

    .line 852
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_5

    .line 853
    :cond_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_10

    .line 854
    const-string v2, "com.dubox.drive"

    invoke-virtual {v2, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_5

    .line 855
    :cond_1
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    return v0

    .line 857
    :cond_2
    const-string v2, "close-or-skip-button"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, ":id/close-or-skip-button"

    const/4 v5, 0x1

    if-nez v3, :cond_4

    .line 858
    invoke-virtual {v1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_0

    :cond_3
    move v3, v0

    goto :goto_1

    :cond_4
    :goto_0
    move v3, v5

    .line 859
    :goto_1
    const-string v6, "android-product-view-close-button"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 860
    const-string v8, "com.dubox.drive:id/mbridge_rl_playing_close"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v3, :cond_5

    if-nez v7, :cond_5

    if-nez v1, :cond_5

    return v0

    .line 862
    :cond_5
    iget-object v9, p1, La/A;->c:Ljava/lang/String;

    if-nez v9, :cond_6

    return v0

    .line 863
    :cond_6
    iget-object v9, p1, La/A;->c:Ljava/lang/String;

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    iget-object v2, p1, La/A;->c:Ljava/lang/String;

    .line 864
    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    goto :goto_2

    :cond_7
    move v2, v0

    goto :goto_3

    :cond_8
    :goto_2
    move v2, v5

    :goto_3
    if-ne v3, v2, :cond_10

    if-eqz v7, :cond_9

    .line 865
    iget-object v2, p1, La/A;->c:Ljava/lang/String;

    .line 866
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    :cond_9
    if-eqz v1, :cond_a

    iget-object v2, p1, La/A;->c:Ljava/lang/String;

    .line 867
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    goto/16 :goto_5

    :cond_a
    if-eqz v1, :cond_c

    .line 869
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :cond_b

    .line 870
    const-string v4, "android.widget.ImageView"

    invoke-virtual {v4, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_c

    :cond_b
    return v0

    .line 872
    :cond_c
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 873
    invoke-virtual {p0, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 874
    invoke-virtual {v2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_d

    return v0

    .line 875
    :cond_d
    invoke-virtual {v2}, Landroid/graphics/Rect;->centerX()I

    move-result p0

    .line 876
    invoke-virtual {v2}, Landroid/graphics/Rect;->centerY()I

    move-result v4

    .line 877
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v6

    .line 878
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    const/16 v7, 0x12

    if-eqz v1, :cond_e

    if-lt v6, v7, :cond_10

    const/16 v1, 0x96

    if-gt v6, v1, :cond_10

    if-lt v2, v7, :cond_10

    if-gt v2, v1, :cond_10

    mul-int/lit8 v1, p2, 0x8

    .line 882
    div-int/lit8 v1, v1, 0xa

    if-lt p0, v1, :cond_10

    if-gt p0, p2, :cond_10

    if-ltz v4, :cond_10

    mul-int/lit8 p3, p3, 0x3

    div-int/lit8 p3, p3, 0xa

    if-gt v4, p3, :cond_10

    goto :goto_4

    :cond_e
    if-eqz v3, :cond_f

    if-lt v6, v7, :cond_10

    const/16 v1, 0xb4

    if-gt v6, v1, :cond_10

    if-lt v2, v7, :cond_10

    if-gt v2, v1, :cond_10

    mul-int/lit8 v1, p2, 0x7

    .line 886
    div-int/lit8 v1, v1, 0xa

    if-lt p0, v1, :cond_10

    if-gt p0, p2, :cond_10

    if-ltz v4, :cond_10

    div-int/lit8 p3, p3, 0x4

    if-gt v4, p3, :cond_10

    goto :goto_4

    :cond_f
    if-lt v6, v7, :cond_10

    const/16 v1, 0x5a

    if-gt v6, v1, :cond_10

    if-lt v2, v7, :cond_10

    if-gt v2, v1, :cond_10

    mul-int/lit8 v1, p2, 0x55

    .line 889
    div-int/lit8 v1, v1, 0x64

    if-lt p0, v1, :cond_10

    if-gt p0, p2, :cond_10

    div-int/lit8 p2, p3, 0xa

    if-lt v4, p2, :cond_10

    div-int/lit8 p3, p3, 0x5

    if-gt v4, p3, :cond_10

    .line 890
    :goto_4
    invoke-virtual {p1}, La/A;->a()I

    move-result p2

    sub-int/2addr p0, p2

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    const/16 p2, 0x1c

    if-gt p0, p2, :cond_10

    .line 891
    invoke-virtual {p1}, La/A;->b()I

    move-result p0

    sub-int/2addr v4, p0

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result p0

    if-gt p0, p2, :cond_10

    move v0, v5

    :cond_10
    :goto_5
    return v0
.end method

.method static declared-synchronized noteAcceptedLateAttemptAtAgeForTest(J)V
    .locals 3

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    .line 308
    :try_start_0
    sget v1, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    sput v1, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I

    .line 309
    sput-boolean v2, Lcom/gajae/teraboxhelper/AdCloseController;->lateCloseAttempted:Z

    .line 310
    sput-wide p0, Lcom/gajae/teraboxhelper/AdCloseController;->lastAcceptedLateRetryAgeMs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 311
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized noteAcceptedPrimaryForTest()V
    .locals 3

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    .line 320
    :try_start_0
    sget v1, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    sput v1, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I

    .line 321
    sput-boolean v2, Lcom/gajae/teraboxhelper/AdCloseController;->primaryXDispatchAccepted:Z

    const-wide/32 v1, 0xafc8

    .line 322
    sput-wide v1, Lcom/gajae/teraboxhelper/AdCloseController;->firstPrimaryAcceptedAtAgeMs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 323
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized noteEarlyGestureForTest()V
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    const/4 v1, 0x1

    .line 326
    :try_start_0
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->earlyGestureAttempted:Z

    .line 327
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->earlyGestureDispatchAccepted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 328
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static noteGestureResultForTest(ZZZI)V
    .locals 0

    .line 358
    invoke-static {p0, p1, p2, p3}, Lcom/gajae/teraboxhelper/AdCloseController;->onVungleTouchResult(ZZZI)V

    return-void
.end method

.method static declared-synchronized noteOneBackAcceptedForTest()V
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    const/4 v1, 0x1

    .line 496
    :try_start_0
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackAttempted:Z

    .line 497
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackPendingCredit:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 498
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized notePostSecondaryPendingForTest()V
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    const/4 v1, 0x1

    .line 398
    :try_start_0
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->postSecondaryPrimaryPendingCredit:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 399
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized notePostSecondaryPrimaryAttemptForTest()V
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    const/4 v1, 0x1

    .line 389
    :try_start_0
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->postSecondaryPrimaryAttempted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 390
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized noteRejectedEarlyGestureForTest()V
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    const/4 v1, 0x1

    .line 362
    :try_start_0
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->earlyGestureAttempted:Z

    const/4 v1, 0x0

    .line 363
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->earlyGestureDispatchAccepted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 364
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized noteSecondaryAcceptedForTest()V
    .locals 3

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    const/4 v1, 0x1

    .line 367
    :try_start_0
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryXAttempted:Z

    .line 368
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryDispatchAccepted:Z

    const-wide/32 v1, 0x11170

    .line 369
    sput-wide v1, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryDispatchAgeMs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 370
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized noteVungleAttemptForTest()V
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    .line 298
    :try_start_0
    sget v1, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 299
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized noteVungleLateAttemptForTest()V
    .locals 3

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    .line 302
    :try_start_0
    sget v1, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    sput v1, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I

    .line 303
    sput-boolean v2, Lcom/gajae/teraboxhelper/AdCloseController;->lateCloseAttempted:Z

    const-wide/32 v1, 0x1ccf0

    .line 304
    sput-wide v1, Lcom/gajae/teraboxhelper/AdCloseController;->lastAcceptedLateRetryAgeMs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 305
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized onExpiredWatchRecovery()V
    .locals 7

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    .line 562
    :try_start_0
    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackPendingCredit:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 565
    sput-boolean v2, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackDisabledForSession:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 567
    :try_start_1
    const-string v1, "TBHelper"

    const-string v3, "event vungle_one_back_failed_to_return {\"futureBackDisabled\":true}"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 571
    :catch_0
    :cond_0
    :try_start_2
    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->exhaustedRecoverySelected:Z

    if-eqz v1, :cond_2

    invoke-static {}, Lcom/gajae/teraboxhelper/AdCloseController;->exhaustedVungleDeadlineAgeMs()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-gez v1, :cond_1

    goto :goto_0

    .line 572
    :cond_1
    sput-boolean v2, Lcom/gajae/teraboxhelper/AdCloseController;->shortRecoveryPendingCredit:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 574
    :try_start_3
    const-string v1, "TBHelper"

    const-string v2, "event vungle_exhausted_recovery_started {\"requiresGoldVerification\":true}"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 577
    :catch_1
    monitor-exit v0

    return-void

    .line 571
    :cond_2
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized onRewardVerdict(Z)V
    .locals 8

    const-string v0, "event vungle_exhausted_recovery_credit_checked {\"credited\":"

    const-string v1, "event vungle_post_secondary_credit_checked {\"credited\":"

    const-string v2, "event vungle_one_back_credit_checked {\"credited\":"

    const-class v3, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v3

    .line 581
    :try_start_0
    invoke-static {p0}, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->onRewardVerdict(Z)V

    .line 582
    sget-boolean v4, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackPendingCredit:Z

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_1

    .line 583
    sput-boolean v6, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackPendingCredit:Z

    if-nez p0, :cond_0

    .line 584
    sput-boolean v5, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackDisabledForSession:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 586
    :cond_0
    :try_start_1
    const-string v4, "TBHelper"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ",\"futureBackDisabled\":"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackDisabledForSession:Z

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "}"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 596
    :catch_0
    :cond_1
    :try_start_2
    sget-boolean v2, Lcom/gajae/teraboxhelper/AdCloseController;->postSecondaryPrimaryPendingCredit:Z

    if-eqz v2, :cond_3

    .line 597
    sput-boolean v6, Lcom/gajae/teraboxhelper/AdCloseController;->postSecondaryPrimaryPendingCredit:Z

    if-nez p0, :cond_2

    .line 598
    sput-boolean v5, Lcom/gajae/teraboxhelper/AdCloseController;->postSecondaryPrimaryDisabledForSession:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 600
    :cond_2
    :try_start_3
    const-string v2, "TBHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",\"followupDisabled\":"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->postSecondaryPrimaryDisabledForSession:Z

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 606
    :catch_1
    :cond_3
    :try_start_4
    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->shortRecoveryPendingCredit:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez v1, :cond_4

    monitor-exit v3

    return-void

    .line 607
    :cond_4
    :try_start_5
    sput-boolean v6, Lcom/gajae/teraboxhelper/AdCloseController;->shortRecoveryPendingCredit:Z

    if-nez p0, :cond_5

    .line 608
    sput-boolean v5, Lcom/gajae/teraboxhelper/AdCloseController;->shortRecoveryDisabledForSession:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 610
    :cond_5
    :try_start_6
    const-string v1, "TBHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ",\"fullTimeoutRestored\":"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean p0, Lcom/gajae/teraboxhelper/AdCloseController;->shortRecoveryDisabledForSession:Z

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 615
    :catch_2
    monitor-exit v3

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v3

    throw p0
.end method

.method private static declared-synchronized onVungleTouchResult(ZZZI)V
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    .line 344
    :try_start_0
    sget v1, Lcom/gajae/teraboxhelper/AdCloseController;->gestureGeneration:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eq p3, v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    if-eqz p2, :cond_1

    .line 346
    :try_start_1
    sput-boolean p0, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryDispatchAccepted:Z

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    .line 348
    sput-boolean p0, Lcom/gajae/teraboxhelper/AdCloseController;->lateGestureExecutionCompleted:Z

    goto :goto_0

    .line 350
    :cond_2
    sput-boolean p0, Lcom/gajae/teraboxhelper/AdCloseController;->earlyGestureDispatchAccepted:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 352
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized postSecondaryPrimaryEligible(JIZ)Z
    .locals 5

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    .line 378
    :try_start_0
    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryXAttempted:Z

    if-eqz v1, :cond_0

    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryDispatchAccepted:Z

    if-eqz v1, :cond_0

    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->postSecondaryPrimaryAttempted:Z

    if-nez v1, :cond_0

    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->postSecondaryPrimaryDisabledForSession:Z

    if-nez v1, :cond_0

    sget-wide v1, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryDispatchAgeMs:J

    const-wide/32 v3, 0xafc8

    cmp-long v3, v1, v3

    if-ltz v3, :cond_0

    const-wide/16 v3, 0xbb8

    add-long/2addr v1, v3

    cmp-long v1, p0, v1

    if-ltz v1, :cond_0

    const-wide/32 v1, 0x27100

    cmp-long p0, p0, v1

    if-gez p0, :cond_0

    if-gtz p2, :cond_0

    .line 384
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->rewardCountdownActive()Z

    move-result p0

    if-nez p0, :cond_0

    if-nez p3, :cond_0

    sget-boolean p0, Lcom/gajae/teraboxhelper/AdCloseController;->primaryXDispatchAccepted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 378
    :goto_0
    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized requireLateGestureCompletionForTest()V
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    const/4 v1, 0x1

    .line 331
    :try_start_0
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->lateGestureCompletionRequired:Z

    const/4 v1, 0x0

    .line 332
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->lateGestureExecutionCompleted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 333
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized resetCountdownGoneSignal()V
    .locals 4

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    const/4 v1, 0x0

    .line 682
    :try_start_0
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCountdownGoneX:Z

    const-wide/16 v2, -0x1

    .line 683
    sput-wide v2, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCountdownGoneFirstAgeMs:J

    .line 684
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->rewardEarlyCloseAttempted:Z

    .line 685
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->everSawVungleCountdownThisAd:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 686
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized resetOneBackPolicyForTest()V
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    const/4 v1, 0x0

    .line 490
    :try_start_0
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackPendingCredit:Z

    .line 491
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackDisabledForSession:Z

    .line 492
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackAttempted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 493
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized resetPostSecondaryPolicyForTest()V
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    const/4 v1, 0x0

    .line 393
    :try_start_0
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->postSecondaryPrimaryPendingCredit:Z

    .line 394
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->postSecondaryPrimaryDisabledForSession:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 395
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized resetShortRecoveryPolicyForTest()V
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    const/4 v1, 0x1

    .line 440
    :try_start_0
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->shortRecoveryEnabledForTests:Z

    const/4 v1, 0x0

    .line 441
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->shortRecoveryDisabledForSession:Z

    .line 442
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->shortRecoveryPendingCredit:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 443
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized resetVungleCloseAttempts()V
    .locals 4

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    .line 119
    :try_start_0
    sget v1, Lcom/gajae/teraboxhelper/AdCloseController;->gestureGeneration:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    sput v1, Lcom/gajae/teraboxhelper/AdCloseController;->gestureGeneration:I

    .line 120
    invoke-static {}, Lcom/gajae/teraboxhelper/VunglePixelGate;->resetForNewAd()V

    .line 121
    invoke-static {}, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->resetForNewAd()V

    .line 122
    invoke-static {}, Lcom/gajae/teraboxhelper/AdCloseController;->resetCountdownGoneSignal()V

    .line 123
    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackPendingCredit:Z

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 125
    sput-boolean v3, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackPendingCredit:Z

    .line 126
    sput-boolean v2, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackDisabledForSession:Z

    .line 128
    :cond_0
    sput-boolean v3, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackAttempted:Z

    .line 129
    sput v3, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I

    .line 130
    sput-boolean v3, Lcom/gajae/teraboxhelper/AdCloseController;->lateCloseAttempted:Z

    const-wide/16 v1, -0x1

    .line 131
    sput-wide v1, Lcom/gajae/teraboxhelper/AdCloseController;->lastAcceptedLateRetryAgeMs:J

    .line 132
    sput-boolean v3, Lcom/gajae/teraboxhelper/AdCloseController;->rewardCountdownEverSeen:Z

    .line 133
    sput-wide v1, Lcom/gajae/teraboxhelper/AdCloseController;->rewardCountdownLastSeenAgeMs:J

    .line 134
    sput-boolean v3, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryXEverSeen:Z

    .line 135
    sput-boolean v3, Lcom/gajae/teraboxhelper/AdCloseController;->exhaustedRecoverySelected:Z

    .line 136
    sput-boolean v3, Lcom/gajae/teraboxhelper/AdCloseController;->exhaustedRecoveryLogged:Z

    .line 137
    sput-boolean v3, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryXAttempted:Z

    .line 138
    sput-boolean v3, Lcom/gajae/teraboxhelper/AdCloseController;->primaryXDispatchAccepted:Z

    .line 139
    sput-wide v1, Lcom/gajae/teraboxhelper/AdCloseController;->firstPrimaryAcceptedAtAgeMs:J

    .line 140
    sput-boolean v3, Lcom/gajae/teraboxhelper/AdCloseController;->earlyGestureAttempted:Z

    .line 141
    sput-boolean v3, Lcom/gajae/teraboxhelper/AdCloseController;->earlyGestureDispatchAccepted:Z

    .line 142
    sput-boolean v3, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryDispatchAccepted:Z

    .line 143
    sput-wide v1, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryDispatchAgeMs:J

    .line 144
    sput-boolean v3, Lcom/gajae/teraboxhelper/AdCloseController;->postSecondaryPrimaryAttempted:Z

    .line 145
    sput-boolean v3, Lcom/gajae/teraboxhelper/AdCloseController;->lateGestureCompletionRequired:Z

    .line 146
    sput-boolean v3, Lcom/gajae/teraboxhelper/AdCloseController;->lateGestureExecutionCompleted:Z

    .line 147
    sput-boolean v3, Lcom/gajae/teraboxhelper/AdCloseController;->genericSecondarySuppressionLogged:Z

    .line 148
    sput-wide v1, Lcom/gajae/teraboxhelper/AdCloseController;->unchangedPrimaryFirstSeenAgeMs:J

    const/4 v3, -0x1

    .line 149
    sput v3, Lcom/gajae/teraboxhelper/AdCloseController;->unchangedPrimaryX:I

    .line 150
    sput v3, Lcom/gajae/teraboxhelper/AdCloseController;->unchangedPrimaryY:I

    .line 151
    sput-wide v1, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryFirstObservedAtAgeMs:J

    .line 152
    sput v3, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryFirstX:I

    .line 153
    sput v3, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryFirstY:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 154
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized rewardEarlyCloseEligible(JZZ)Z
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    .line 755
    :try_start_0
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->isVungleCloseRecent()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 756
    :cond_0
    :try_start_1
    invoke-static {p0, p1, p2, p3}, Lcom/gajae/teraboxhelper/AdCloseController;->countdownExpiredSignal(JZZ)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized secondaryActionEligible()Z
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    .line 315
    :try_start_0
    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->primaryXDispatchAccepted:Z

    if-eqz v1, :cond_0

    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryXAttempted:Z

    if-nez v1, :cond_0

    sget v1, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static shouldAvoidStallProbe(Ljava/util/List;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    if-eqz p0, :cond_7

    .line 236
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_0

    .line 237
    iget-boolean v4, v3, La/A;->h:Z

    if-nez v4, :cond_1

    goto :goto_0

    .line 238
    :cond_1
    iget v4, v3, La/A;->k:I

    if-le v4, v1, :cond_2

    iget v1, v3, La/A;->k:I

    .line 239
    :cond_2
    iget v4, v3, La/A;->l:I

    if-le v4, v2, :cond_0

    iget v2, v3, La/A;->l:I

    goto :goto_0

    .line 241
    :cond_3
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/A;

    if-eqz v0, :cond_4

    .line 242
    iget-boolean v3, v0, La/A;->h:Z

    if-eqz v3, :cond_4

    iget-boolean v3, v0, La/A;->g:Z

    if-nez v3, :cond_5

    goto :goto_1

    .line 243
    :cond_5
    invoke-static {v0}, Lcom/gajae/teraboxhelper/AdCloseController;->idIsVungleClose(La/A;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 244
    invoke-static {v0, v1, v2}, Lcom/gajae/teraboxhelper/AdCloseController;->isVerifiedTopRightClose(La/A;II)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_6
    const/4 p0, 0x1

    return p0

    .line 249
    :cond_7
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->isVungleAdRecent()Z

    move-result p0

    return p0
.end method

.method public static declared-synchronized shouldDeferVungleClose(La/A;J)Z
    .locals 4

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    .line 178
    :try_start_0
    invoke-static {p0}, Lcom/gajae/teraboxhelper/AdCloseController;->idIsVungleClose(La/A;)Z

    move-result p0

    const/4 v1, 0x0

    if-eqz p0, :cond_3

    const-wide/16 v2, 0x0

    cmp-long p0, p1, v2

    if-gez p0, :cond_0

    goto :goto_0

    .line 182
    :cond_0
    sget-boolean p0, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryDispatchAccepted:Z

    if-nez p0, :cond_1

    sget-boolean p0, Lcom/gajae/teraboxhelper/AdCloseController;->lateCloseAttempted:Z

    if-nez p0, :cond_1

    sget p0, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x2

    if-ge p0, v2, :cond_1

    if-lez p0, :cond_2

    const-wide/32 v2, 0x1ccf0

    cmp-long p0, p1, v2

    if-gez p0, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    monitor-exit v0

    return v1

    .line 178
    :cond_3
    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static showTapMarker(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;)V
    .locals 1

    .line 951
    :try_start_0
    invoke-virtual {p1}, La/A;->a()I

    move-result v0

    invoke-virtual {p1}, La/A;->b()I

    move-result p1

    invoke-static {p0, v0, p1}, Lcom/gajae/teraboxhelper/TouchMarker;->show(Landroid/content/Context;II)V

    .line 952
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->hideTouchMarkerAfterDelay()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static declared-synchronized stableCountdownGone(JZZ)Z
    .locals 5

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    const-wide/16 v1, 0x0

    cmp-long v1, p0, v1

    const/4 v2, 0x0

    if-ltz v1, :cond_4

    if-nez p2, :cond_4

    if-nez p3, :cond_0

    goto :goto_1

    .line 700
    :cond_0
    :try_start_0
    sget-boolean p2, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCountdownGoneX:Z

    const/4 p3, 0x1

    if-eqz p2, :cond_3

    sget-wide v3, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCountdownGoneFirstAgeMs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long p2, p0, v3

    if-gez p2, :cond_1

    goto :goto_0

    :cond_1
    sub-long/2addr p0, v3

    const-wide/16 v3, 0x190

    cmp-long p0, p0, v3

    if-ltz p0, :cond_2

    move v2, p3

    .line 705
    :cond_2
    monitor-exit v0

    return v2

    .line 701
    :cond_3
    :goto_0
    :try_start_1
    sput-boolean p3, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCountdownGoneX:Z

    .line 702
    sput-wide p0, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCountdownGoneFirstAgeMs:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 703
    monitor-exit v0

    return v2

    .line 696
    :cond_4
    :goto_1
    :try_start_2
    sput-boolean v2, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCountdownGoneX:Z

    const-wide/16 p0, -0x1

    .line 697
    sput-wide p0, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCountdownGoneFirstAgeMs:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 698
    monitor-exit v0

    return v2

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized stableSecondaryX(La/A;J)Z
    .locals 7

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    const/4 v1, 0x0

    if-eqz p0, :cond_4

    const-wide/16 v2, 0x0

    cmp-long v4, p1, v2

    if-gez v4, :cond_0

    goto :goto_1

    .line 835
    :cond_0
    :try_start_0
    invoke-virtual {p0}, La/A;->a()I

    move-result v4

    .line 836
    invoke-virtual {p0}, La/A;->b()I

    move-result p0

    .line 837
    sget-wide v5, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryFirstObservedAtAgeMs:J

    cmp-long v2, v5, v2

    if-ltz v2, :cond_3

    cmp-long v2, p1, v5

    if-ltz v2, :cond_3

    sget v2, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryFirstX:I

    sub-int v2, v4, v2

    .line 839
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/4 v3, 0x6

    if-gt v2, v3, :cond_3

    sget v2, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryFirstY:I

    sub-int v2, p0, v2

    .line 840
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-le v2, v3, :cond_1

    goto :goto_0

    .line 846
    :cond_1
    sget-wide v2, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryFirstObservedAtAgeMs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long/2addr p1, v2

    const-wide/16 v2, 0x190

    cmp-long p0, p1, v2

    if-ltz p0, :cond_2

    const/4 v1, 0x1

    :cond_2
    monitor-exit v0

    return v1

    .line 841
    :cond_3
    :goto_0
    :try_start_1
    sput-wide p1, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryFirstObservedAtAgeMs:J

    .line 842
    sput v4, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryFirstX:I

    .line 843
    sput p0, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryFirstY:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 844
    monitor-exit v0

    return v1

    :cond_4
    :goto_1
    const-wide/16 p0, -0x1

    .line 830
    :try_start_2
    sput-wide p0, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryFirstObservedAtAgeMs:J

    const/4 p0, -0x1

    .line 831
    sput p0, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryFirstX:I

    .line 832
    sput p0, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryFirstY:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 833
    monitor-exit v0

    return v1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized stableUndismissedPrimary(La/A;J)Z
    .locals 7

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    const/4 v1, 0x0

    if-eqz p0, :cond_4

    const-wide/16 v2, 0x0

    cmp-long v4, p1, v2

    if-gez v4, :cond_0

    goto :goto_1

    .line 636
    :cond_0
    :try_start_0
    invoke-virtual {p0}, La/A;->a()I

    move-result v4

    .line 637
    invoke-virtual {p0}, La/A;->b()I

    move-result p0

    .line 638
    sget-wide v5, Lcom/gajae/teraboxhelper/AdCloseController;->unchangedPrimaryFirstSeenAgeMs:J

    cmp-long v2, v5, v2

    if-ltz v2, :cond_3

    cmp-long v2, p1, v5

    if-ltz v2, :cond_3

    sget v2, Lcom/gajae/teraboxhelper/AdCloseController;->unchangedPrimaryX:I

    sub-int v2, v4, v2

    .line 640
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/4 v3, 0x6

    if-gt v2, v3, :cond_3

    sget v2, Lcom/gajae/teraboxhelper/AdCloseController;->unchangedPrimaryY:I

    sub-int v2, p0, v2

    .line 641
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-le v2, v3, :cond_1

    goto :goto_0

    .line 647
    :cond_1
    sget-wide v2, Lcom/gajae/teraboxhelper/AdCloseController;->unchangedPrimaryFirstSeenAgeMs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long/2addr p1, v2

    const-wide/16 v2, 0x190

    cmp-long p0, p1, v2

    if-ltz p0, :cond_2

    const/4 v1, 0x1

    :cond_2
    monitor-exit v0

    return v1

    .line 642
    :cond_3
    :goto_0
    :try_start_1
    sput-wide p1, Lcom/gajae/teraboxhelper/AdCloseController;->unchangedPrimaryFirstSeenAgeMs:J

    .line 643
    sput v4, Lcom/gajae/teraboxhelper/AdCloseController;->unchangedPrimaryX:I

    .line 644
    sput p0, Lcom/gajae/teraboxhelper/AdCloseController;->unchangedPrimaryY:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 645
    monitor-exit v0

    return v1

    :cond_4
    :goto_1
    const-wide/16 p0, -0x1

    .line 632
    :try_start_2
    sput-wide p0, Lcom/gajae/teraboxhelper/AdCloseController;->unchangedPrimaryFirstSeenAgeMs:J

    const/4 p0, -0x1

    .line 633
    sput p0, Lcom/gajae/teraboxhelper/AdCloseController;->unchangedPrimaryY:I

    sput p0, Lcom/gajae/teraboxhelper/AdCloseController;->unchangedPrimaryX:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 634
    monitor-exit v0

    return v1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static tapVerifiedClose(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;J)Z
    .locals 19

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-wide/from16 v9, p2

    const-string v0, "event vungle_reward_early_close {\"watchedMs\":"

    const-string v1, "event vungle_countdown_gone_close {\"watchedMs\":"

    const-string v2, "event mbridge_verified_close_attempt {\"watchedMs\":"

    const/4 v11, 0x0

    if-eqz v7, :cond_19

    if-nez v8, :cond_0

    goto/16 :goto_c

    .line 1334
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/gajae/teraboxhelper/Automation;->rememberService(Ljava/lang/Object;)V

    .line 1335
    invoke-static/range {p1 .. p1}, Lcom/gajae/teraboxhelper/AdCloseController;->guardVungleSecondaryFromGenericTap(La/A;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1336
    invoke-static {}, Lcom/gajae/teraboxhelper/AdCloseController;->logSecondarySuppressionOnce()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1337
    const-string v0, "TBHelper"

    const-string v1, "event vungle_generic_secondary_tap_suppressed {\"safeSpecializedPath\":true}"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return v11

    :cond_2
    const-wide/32 v12, 0x1ccf0

    const-wide/16 v14, 0x0

    const/4 v6, 0x1

    .line 1347
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    .line 1351
    iget v3, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v4, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v8, v3, v4}, Lcom/gajae/teraboxhelper/AdCloseController;->exactVungleCloseIgnoringAge(La/A;II)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_9

    if-eqz v3, :cond_6

    const-wide/32 v3, 0xafc8

    cmp-long v3, v9, v3

    if-gez v3, :cond_6

    .line 1356
    :try_start_1
    invoke-virtual/range {p0 .. p0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_3

    .line 1358
    :try_start_2
    invoke-static {v3}, Lcom/gajae/teraboxhelper/AdCountdownProbe;->vungleCountdownVisible(Ljava/util/List;)Z

    move-result v3

    if-eqz v3, :cond_3

    move v3, v6

    goto :goto_1

    :catch_1
    move/from16 v18, v6

    move v6, v11

    move/from16 v16, v6

    goto/16 :goto_7

    :cond_3
    move v3, v11

    .line 1359
    :goto_1
    invoke-static {v9, v10, v3, v6}, Lcom/gajae/teraboxhelper/AdCloseController;->rewardEarlyCloseEligible(JZZ)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 1360
    const-class v3, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v3
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1

    .line 1363
    :try_start_3
    sget-boolean v4, Lcom/gajae/teraboxhelper/AdCloseController;->rewardEarlyCloseAttempted:Z

    if-eqz v4, :cond_4

    monitor-exit v3

    return v11

    .line 1364
    :cond_4
    sput-boolean v6, Lcom/gajae/teraboxhelper/AdCloseController;->rewardEarlyCloseAttempted:Z

    .line 1365
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1366
    :try_start_4
    iget v3, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v4, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v7, v8, v3, v4}, Lcom/gajae/teraboxhelper/AdCloseController;->clickExactLiveNode(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;II)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 1369
    const-class v1, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v1
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1

    .line 1370
    :try_start_5
    sget v2, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I

    add-int/2addr v2, v6

    sput v2, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I

    .line 1371
    sput-boolean v6, Lcom/gajae/teraboxhelper/AdCloseController;->primaryXDispatchAccepted:Z

    .line 1372
    sget-wide v2, Lcom/gajae/teraboxhelper/AdCloseController;->firstPrimaryAcceptedAtAgeMs:J

    cmp-long v2, v2, v14

    if-gez v2, :cond_5

    .line 1373
    sput-wide v9, Lcom/gajae/teraboxhelper/AdCloseController;->firstPrimaryAcceptedAtAgeMs:J

    .line 1375
    :cond_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 1377
    :try_start_6
    const-string v1, "TBHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ",\"path\":\"tap_verified\",\"countdownVisible\":false,\"gateBypassed\":true,\"dispatchConfirmed\":false}"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_2

    :catch_2
    return v6

    :catchall_0
    move-exception v0

    .line 1375
    :try_start_7
    monitor-exit v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :try_start_8
    throw v0
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_1

    :catchall_1
    move-exception v0

    .line 1365
    :try_start_9
    monitor-exit v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    :try_start_a
    throw v0
    :try_end_a
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_a} :catch_1

    .line 1388
    :cond_6
    :try_start_b
    iget v0, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v3, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v8, v9, v10, v0, v3}, Lcom/gajae/teraboxhelper/AdCloseController;->exactVungleClose(La/A;JII)Z

    move-result v16
    :try_end_b
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_b} :catch_9

    if-nez v16, :cond_a

    .line 1389
    :try_start_c
    iget v0, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v3, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v8, v9, v10, v0, v3}, Lcom/gajae/teraboxhelper/AdCloseController;->exactMBridgePlayingClose(La/A;JII)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1391
    iget v0, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v7, v8, v0, v1}, Lcom/gajae/teraboxhelper/AdCloseController;->clickExactLiveNode(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;II)Z

    move-result v0

    if-nez v0, :cond_7

    .line 1396
    iget v1, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v3, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 1397
    invoke-static {v7, v8, v1, v3, v11}, Lcom/gajae/teraboxhelper/AdCloseController;->actOnExactLiveNode(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;IIZ)Z

    move-result v1

    if-eqz v1, :cond_7

    move v1, v6

    goto :goto_2

    :cond_7
    move v1, v11

    :goto_2
    if-nez v0, :cond_9

    if-eqz v1, :cond_8

    .line 1400
    invoke-virtual/range {p0 .. p1}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->J(La/A;)Z

    move-result v3

    if-eqz v3, :cond_8

    goto :goto_3

    :cond_8
    move v3, v11

    goto :goto_4

    :cond_9
    :goto_3
    move v3, v6

    .line 1401
    :goto_4
    const-string v4, "TBHelper"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ",\"nodeActionAccepted\":"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ",\"gestureFallback\":"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ",\"dispatchAccepted\":"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ",\"dismissalConfirmed\":false}"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_c} :catch_3

    return v3

    :catch_3
    move/from16 v18, v6

    move v6, v11

    goto/16 :goto_7

    :cond_a
    if-eqz v16, :cond_10

    .line 1415
    :try_start_d
    invoke-virtual/range {p0 .. p0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 1417
    invoke-static {v0}, Lcom/gajae/teraboxhelper/AdCountdownProbe;->vungleCountdownVisible(Ljava/util/List;)Z

    move-result v0
    :try_end_d
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_d} :catch_4

    goto :goto_5

    :catch_4
    :cond_b
    move v0, v6

    .line 1422
    :goto_5
    :try_start_e
    invoke-static {v9, v10, v0, v6}, Lcom/gajae/teraboxhelper/AdCloseController;->rewardEarlyCloseEligible(JZZ)Z

    move-result v0
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_e} :catch_8

    if-eqz v0, :cond_d

    .line 1423
    :try_start_f
    iget v0, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v2, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v7, v8, v0, v2}, Lcom/gajae/teraboxhelper/AdCloseController;->clickExactLiveNode(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;II)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1426
    const-class v2, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v2
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_f} :catch_3

    .line 1427
    :try_start_10
    sget v0, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I

    add-int/2addr v0, v6

    sput v0, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I

    .line 1428
    sput-boolean v6, Lcom/gajae/teraboxhelper/AdCloseController;->primaryXDispatchAccepted:Z

    .line 1429
    sget-wide v3, Lcom/gajae/teraboxhelper/AdCloseController;->firstPrimaryAcceptedAtAgeMs:J

    cmp-long v0, v3, v14

    if-gez v0, :cond_c

    .line 1430
    sput-wide v9, Lcom/gajae/teraboxhelper/AdCloseController;->firstPrimaryAcceptedAtAgeMs:J

    .line 1432
    :cond_c
    monitor-exit v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    .line 1434
    :try_start_11
    const-string v0, "TBHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ",\"countdownVisible\":false,\"gateBypassed\":true,\"dispatchConfirmed\":false}"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_11} :catch_5

    :catch_5
    return v6

    :catchall_2
    move-exception v0

    .line 1432
    :try_start_12
    monitor-exit v2
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_2

    :try_start_13
    throw v0
    :try_end_13
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_13} :catch_3

    .line 1443
    :cond_d
    :try_start_14
    invoke-static/range {p0 .. p3}, Lcom/gajae/teraboxhelper/VunglePixelGate;->allowPrimaryXTouch(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;J)Z

    move-result v0
    :try_end_14
    .catch Ljava/lang/RuntimeException; {:try_start_14 .. :try_end_14} :catch_8

    if-nez v0, :cond_e

    return v11

    :cond_e
    cmp-long v0, v9, v12

    if-ltz v0, :cond_f

    .line 1451
    :try_start_15
    iget v3, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v4, v5, Landroid/util/DisplayMetrics;->heightPixels:I
    :try_end_15
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_15} :catch_7

    const/4 v0, 0x1

    const/16 v17, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v11, v5

    move v5, v0

    move/from16 v18, v6

    move/from16 v6, v17

    :try_start_16
    invoke-static/range {v1 .. v6}, Lcom/gajae/teraboxhelper/AdCloseController;->dispatchVerifiedLateGesture(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;IIZZ)Z

    move-result v0
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_16} :catch_6

    move/from16 v6, v18

    goto :goto_6

    :catch_6
    move/from16 v6, v18

    goto :goto_7

    :catch_7
    move/from16 v18, v6

    goto :goto_7

    :cond_f
    move-object v11, v5

    move/from16 v18, v6

    const/4 v0, 0x0

    const/4 v6, 0x0

    :goto_6
    if-nez v0, :cond_11

    .line 1456
    :try_start_17
    iget v0, v11, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, v11, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v7, v8, v0, v1}, Lcom/gajae/teraboxhelper/AdCloseController;->clickExactLiveNode(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;II)Z

    move-result v0
    :try_end_17
    .catch Ljava/lang/RuntimeException; {:try_start_17 .. :try_end_17} :catch_a

    goto :goto_8

    :catch_8
    move/from16 v18, v6

    const/4 v6, 0x0

    goto :goto_7

    :cond_10
    move/from16 v18, v6

    const/4 v0, 0x0

    const/4 v6, 0x0

    goto :goto_8

    :catch_9
    move/from16 v18, v6

    const/4 v6, 0x0

    const/16 v16, 0x0

    :catch_a
    :goto_7
    const/4 v0, 0x0

    :cond_11
    :goto_8
    if-nez v16, :cond_12

    .line 1464
    invoke-virtual/range {p0 .. p1}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->J(La/A;)Z

    move-result v0

    return v0

    :cond_12
    if-nez v0, :cond_14

    .line 1465
    invoke-virtual/range {p0 .. p1}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->J(La/A;)Z

    move-result v1

    if-eqz v1, :cond_13

    goto :goto_9

    :cond_13
    const/4 v1, 0x0

    goto :goto_a

    :cond_14
    :goto_9
    move/from16 v1, v18

    .line 1466
    :goto_a
    const-class v2, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v2

    .line 1467
    :try_start_18
    sget v3, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I

    add-int/lit8 v3, v3, 0x1

    sput v3, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I

    cmp-long v3, v9, v12

    if-ltz v3, :cond_15

    .line 1468
    sput-boolean v18, Lcom/gajae/teraboxhelper/AdCloseController;->lateCloseAttempted:Z

    :cond_15
    if-eqz v1, :cond_17

    .line 1470
    sput-boolean v18, Lcom/gajae/teraboxhelper/AdCloseController;->primaryXDispatchAccepted:Z

    .line 1471
    sget-wide v4, Lcom/gajae/teraboxhelper/AdCloseController;->firstPrimaryAcceptedAtAgeMs:J

    cmp-long v4, v4, v14

    if-gez v4, :cond_16

    sput-wide v9, Lcom/gajae/teraboxhelper/AdCloseController;->firstPrimaryAcceptedAtAgeMs:J

    :cond_16
    if-ltz v3, :cond_17

    .line 1473
    sput-wide v9, Lcom/gajae/teraboxhelper/AdCloseController;->lastAcceptedLateRetryAgeMs:J

    .line 1476
    :cond_17
    monitor-exit v2
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_3

    .line 1478
    :try_start_19
    const-string v2, "TBHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "event vungle_node_click_attempt {\"watchedMs\":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ",\"resourceId\":\"close-or-skip-button\",\"dispatchAccepted\":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ",\"lateFingerGestureAttempted\":"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ",\"lateRetry\":"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-ltz v3, :cond_18

    move/from16 v11, v18

    goto :goto_b

    :cond_18
    const/4 v11, 0x0

    :goto_b
    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ",\"dismissalConfirmed\":false}"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_19
    .catch Ljava/lang/RuntimeException; {:try_start_19 .. :try_end_19} :catch_b

    :catch_b
    return v1

    :catchall_3
    move-exception v0

    .line 1476
    :try_start_1a
    monitor-exit v2
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_3

    throw v0

    :cond_19
    :goto_c
    move v1, v11

    return v1
.end method

.method public static tryCloseSecondaryPanel(Ljava/util/List;Lcom/gajae/teraboxhelper/RewardAccessibilityService;J)Z
    .locals 10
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

    const/4 v0, 0x0

    if-eqz p0, :cond_10

    if-eqz p1, :cond_10

    .line 1136
    const-string v1, "com.dubox.drive"

    iget-object v2, p1, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->o:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 1137
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->isVungleCloseRecent()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 1138
    :cond_0
    invoke-static {p0}, Lcom/gajae/teraboxhelper/AdCountdownProbe;->fromSnapshot(Ljava/util/List;)I

    move-result v1

    if-ltz v1, :cond_1

    .line 1139
    invoke-static {}, Lcom/gajae/teraboxhelper/AdCloseController;->markVungleRewardCountdownSeen()V

    .line 1146
    :cond_1
    const-class v1, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v1

    .line 1147
    :try_start_0
    sget-boolean v2, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryXAttempted:Z

    .line 1148
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-eqz v2, :cond_2

    .line 1150
    invoke-static {p0, p1, p2, p3}, Lcom/gajae/teraboxhelper/AdCloseController;->tryPostSecondaryPrimary(Ljava/util/List;Lcom/gajae/teraboxhelper/RewardAccessibilityService;J)Z

    move-result p0

    return p0

    .line 1152
    :cond_2
    invoke-static {}, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryActionEligible()Z

    move-result v1

    if-nez v1, :cond_3

    return v0

    .line 1158
    :cond_3
    :try_start_1
    invoke-virtual {p1}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 1159
    iget v4, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1160
    iget v5, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 1161
    invoke-static {p0, p2, p3, v4, v5}, Lcom/gajae/teraboxhelper/AdCloseController;->verifiedSecondaryCandidate(Ljava/util/List;JII)La/A;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_4

    .line 1163
    const-class v3, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v3
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    .line 1164
    :try_start_2
    sput-boolean v2, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryXEverSeen:Z

    .line 1165
    monitor-exit v3

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p0

    .line 1167
    :cond_4
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v6, 0x0

    move-object v7, v6

    :cond_5
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, La/A;

    .line 1168
    invoke-static {v8, p2, p3, v4, v5}, Lcom/gajae/teraboxhelper/AdCloseController;->exactVungleClose(La/A;JII)Z

    move-result v9
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1

    if-eqz v9, :cond_5

    if-eqz v7, :cond_6

    move-object v3, v6

    goto :goto_2

    :cond_6
    move-object v7, v8

    goto :goto_1

    :cond_7
    move-object v3, v7

    :goto_2
    if-nez v1, :cond_c

    .line 1180
    invoke-static {v6, p2, p3}, Lcom/gajae/teraboxhelper/AdCloseController;->stableSecondaryX(La/A;J)Z

    .line 1181
    invoke-static {v3, p2, p3}, Lcom/gajae/teraboxhelper/AdCloseController;->stableUndismissedPrimary(La/A;J)Z

    move-result v1

    .line 1182
    invoke-static {p0}, Lcom/gajae/teraboxhelper/AdCountdownProbe;->fromSnapshot(Ljava/util/List;)I

    move-result p0

    if-eqz v1, :cond_b

    .line 1186
    invoke-static {p2, p3, p0}, Lcom/gajae/teraboxhelper/AdCloseController;->earlyGestureEligible(JI)Z

    move-result p0

    if-nez p0, :cond_8

    goto :goto_3

    .line 1189
    :cond_8
    invoke-static {p1, v3, p2, p3}, Lcom/gajae/teraboxhelper/VunglePixelGate;->allowPrimaryXTouch(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;J)Z

    move-result p0

    if-nez p0, :cond_9

    return v0

    .line 1192
    :cond_9
    const-class p0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter p0

    .line 1193
    :try_start_4
    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->earlyGestureAttempted:Z

    if-eqz v1, :cond_a

    monitor-exit p0

    return v0

    .line 1194
    :cond_a
    sput-boolean v2, Lcom/gajae/teraboxhelper/AdCloseController;->earlyGestureAttempted:Z

    .line 1195
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p1

    .line 1196
    invoke-static/range {v2 .. v7}, Lcom/gajae/teraboxhelper/AdCloseController;->dispatchVerifiedLateGesture(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;IIZZ)Z

    move-result p0

    .line 1198
    const-string p1, "TBHelper"

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "event vungle_early_finger_gesture {\"watchedMs\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, ",\"dispatchAccepted\":"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, ",\"sameVerifiedX\":true,\"dismissalConfirmed\":false}"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p0

    :catchall_1
    move-exception p1

    .line 1195
    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p1

    :cond_b
    :goto_3
    return v0

    .line 1203
    :cond_c
    invoke-static {v6, p2, p3}, Lcom/gajae/teraboxhelper/AdCloseController;->stableUndismissedPrimary(La/A;J)Z

    .line 1204
    invoke-static {v1, p2, p3}, Lcom/gajae/teraboxhelper/AdCloseController;->stableSecondaryX(La/A;J)Z

    move-result p0

    if-nez p0, :cond_d

    return v0

    .line 1205
    :cond_d
    const-class p0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter p0

    .line 1206
    :try_start_6
    sget-boolean v3, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryXAttempted:Z

    if-eqz v3, :cond_e

    monitor-exit p0

    return v0

    .line 1207
    :cond_e
    sput-boolean v2, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryXAttempted:Z

    .line 1208
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p1

    move-object v3, v1

    .line 1209
    invoke-static/range {v2 .. v7}, Lcom/gajae/teraboxhelper/AdCloseController;->dispatchVerifiedLateGesture(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;IIZZ)Z

    move-result p0

    .line 1211
    const-class p1, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter p1

    if-eqz p0, :cond_f

    .line 1212
    :try_start_7
    sput-wide p2, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryDispatchAgeMs:J

    .line 1213
    :cond_f
    monitor-exit p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 1215
    :try_start_8
    const-string p1, "TBHelper"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "event vungle_secondary_close_dispatch {\"watchedMs\":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, ",\"resourceId\":\"android-product-view-close-button\",\"centerX\":"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1217
    invoke-virtual {v1}, La/A;->a()I

    move-result p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ",\"centerY\":"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, La/A;->b()I

    move-result p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ",\"dispatchAccepted\":"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, ",\"dismissalConfirmed\":false}"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1215
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_0

    :catch_0
    return p0

    :catchall_2
    move-exception p0

    .line 1213
    :try_start_9
    monitor-exit p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    throw p0

    :catchall_3
    move-exception p1

    .line 1208
    :try_start_a
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    throw p1

    :catch_1
    return v0

    :catchall_4
    move-exception p0

    .line 1148
    :try_start_b
    monitor-exit v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    throw p0

    :cond_10
    :goto_4
    return v0
.end method

.method public static tryOneBackAfterStalledVungleX(Ljava/util/List;Lcom/gajae/teraboxhelper/RewardAccessibilityService;J)Z
    .locals 8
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

    const/4 v0, 0x0

    if-eqz p0, :cond_b

    if-eqz p1, :cond_b

    .line 509
    const-string v1, "com.dubox.drive"

    iget-object v2, p1, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->o:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 510
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->isVungleCloseRecent()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 512
    invoke-static {p0}, Lcom/gajae/teraboxhelper/AdCountdownProbe;->fromSnapshot(Ljava/util/List;)I

    move-result v1

    .line 511
    invoke-static {p2, p3, v1}, Lcom/gajae/teraboxhelper/AdCloseController;->verifiedOneBackEligible(JI)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 516
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 517
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 518
    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_2

    .line 523
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La/A;

    if-eqz v5, :cond_1

    .line 524
    const-string v6, "com.dubox.drive"

    iget-object v7, v5, La/A;->a:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_0

    .line 525
    :cond_2
    const-string v6, "android-product-view-close-button"

    iget-object v7, v5, La/A;->c:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "android-product-view-install-button"

    iget-object v7, v5, La/A;->c:Ljava/lang/String;

    .line 526
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_1

    .line 527
    :cond_3
    invoke-static {v5, p2, p3, v2, v1}, Lcom/gajae/teraboxhelper/AdCloseController;->exactVungleClose(La/A;JII)Z

    move-result v6

    if-nez v6, :cond_4

    goto :goto_0

    :cond_4
    if-eqz v4, :cond_5

    return v0

    :cond_5
    move-object v4, v5

    goto :goto_0

    :cond_6
    :goto_1
    return v0

    :cond_7
    if-eqz v4, :cond_b

    .line 531
    invoke-static {v4, p2, p3}, Lcom/gajae/teraboxhelper/AdCloseController;->stableUndismissedPrimary(La/A;J)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 532
    invoke-static {p1, v4, v2, v1, v0}, Lcom/gajae/teraboxhelper/AdCloseController;->actOnExactLiveNode(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;IIZ)Z

    move-result v1

    if-nez v1, :cond_8

    goto :goto_3

    .line 533
    :cond_8
    const-class v1, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v1

    .line 535
    :try_start_1
    invoke-static {p0}, Lcom/gajae/teraboxhelper/AdCountdownProbe;->fromSnapshot(Ljava/util/List;)I

    move-result p0

    .line 534
    invoke-static {p2, p3, p0}, Lcom/gajae/teraboxhelper/AdCloseController;->verifiedOneBackEligible(JI)Z

    move-result p0

    if-nez p0, :cond_9

    .line 535
    monitor-exit v1

    return v0

    :cond_9
    const/4 p0, 0x1

    .line 536
    sput-boolean p0, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackAttempted:Z

    .line 537
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 540
    :try_start_2
    invoke-virtual {p1, p0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->t(I)Z

    move-result v0
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    .line 542
    :catch_0
    const-class p1, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter p1

    if-eqz v0, :cond_a

    .line 544
    :try_start_3
    sput-boolean p0, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackPendingCredit:Z

    goto :goto_2

    .line 546
    :cond_a
    sput-boolean p0, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackDisabledForSession:Z

    .line 548
    :goto_2
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 550
    :try_start_4
    const-string p0, "TBHelper"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "event vungle_one_back_after_late_x {\"watchedMs\":"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, ",\"dispatchAccepted\":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, ",\"liveExactXVerified\":true,\"sdkDismissalConfirmed\":false,\"creditVerified\":false}"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    return v0

    :catchall_0
    move-exception p0

    .line 548
    :try_start_5
    monitor-exit p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p0

    :catchall_1
    move-exception p0

    .line 537
    :try_start_6
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw p0

    :catch_2
    :cond_b
    :goto_3
    return v0
.end method

.method private static tryPostSecondaryPrimary(Ljava/util/List;Lcom/gajae/teraboxhelper/RewardAccessibilityService;J)Z
    .locals 11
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

    const/4 v0, 0x0

    .line 1068
    :try_start_0
    invoke-virtual {p1}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 1069
    iget v4, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1070
    iget v5, v1, Landroid/util/DisplayMetrics;->heightPixels:I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    .line 1074
    invoke-static {p0}, Lcom/gajae/teraboxhelper/AdCountdownProbe;->fromSnapshot(Ljava/util/List;)I

    move-result v1

    .line 1077
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v2, 0x0

    move v6, v0

    move-object v3, v2

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La/A;

    if-eqz v7, :cond_0

    .line 1078
    const-string v9, "com.dubox.drive"

    iget-object v10, v7, La/A;->a:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    iget-boolean v9, v7, La/A;->h:Z

    if-nez v9, :cond_1

    goto :goto_0

    .line 1079
    :cond_1
    const-string v9, "android-product-view-close-button"

    iget-object v10, v7, La/A;->c:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    move v6, v8

    .line 1080
    :cond_2
    invoke-static {v7, p2, p3, v4, v5}, Lcom/gajae/teraboxhelper/AdCloseController;->exactVungleClose(La/A;JII)Z

    move-result v8

    if-nez v8, :cond_3

    goto :goto_0

    :cond_3
    if-eqz v3, :cond_4

    .line 1082
    invoke-static {v2, p2, p3}, Lcom/gajae/teraboxhelper/AdCloseController;->stableUndismissedPrimary(La/A;J)Z

    return v0

    :cond_4
    move-object v3, v7

    goto :goto_0

    .line 1087
    :cond_5
    invoke-static {p2, p3, v1, v6}, Lcom/gajae/teraboxhelper/AdCloseController;->postSecondaryPrimaryEligible(JIZ)Z

    move-result p0

    if-eqz p0, :cond_b

    if-nez v3, :cond_6

    goto :goto_2

    .line 1092
    :cond_6
    invoke-static {v3, p2, p3}, Lcom/gajae/teraboxhelper/AdCloseController;->stableUndismissedPrimary(La/A;J)Z

    move-result p0

    if-nez p0, :cond_7

    return v0

    .line 1093
    :cond_7
    invoke-static {p1, v3, p2, p3}, Lcom/gajae/teraboxhelper/VunglePixelGate;->allowPrimaryXTouch(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;J)Z

    move-result p0

    if-nez p0, :cond_8

    return v0

    .line 1096
    :cond_8
    const-class p0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter p0

    .line 1097
    :try_start_1
    invoke-static {p2, p3, v1, v6}, Lcom/gajae/teraboxhelper/AdCloseController;->postSecondaryPrimaryEligible(JIZ)Z

    move-result v1

    if-nez v1, :cond_9

    .line 1098
    monitor-exit p0

    return v0

    .line 1100
    :cond_9
    sput-boolean v8, Lcom/gajae/teraboxhelper/AdCloseController;->postSecondaryPrimaryAttempted:Z

    .line 1101
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, p1

    .line 1106
    invoke-static/range {v2 .. v7}, Lcom/gajae/teraboxhelper/AdCloseController;->dispatchVerifiedLateGesture(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;IIZZ)Z

    move-result p0

    if-eqz p0, :cond_a

    .line 1109
    const-class p1, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter p1

    .line 1110
    :try_start_2
    sput-boolean v8, Lcom/gajae/teraboxhelper/AdCloseController;->postSecondaryPrimaryPendingCredit:Z

    .line 1111
    monitor-exit p1

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    .line 1114
    :cond_a
    :goto_1
    :try_start_3
    const-string p1, "TBHelper"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "event vungle_post_secondary_primary_retry {\"watchedMs\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, ",\"resourceId\":\"close-or-skip-button\",\"secondaryDisappeared\":true,\"dispatchAccepted\":"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, ",\"dismissalConfirmed\":false}"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    return p0

    :catchall_1
    move-exception p1

    .line 1101
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p1

    .line 1089
    :cond_b
    :goto_2
    invoke-static {v2, p2, p3}, Lcom/gajae/teraboxhelper/AdCloseController;->stableUndismissedPrimary(La/A;J)Z

    :catch_1
    return v0
.end method

.method public static tryVungleRewardEarlyClose(Lcom/gajae/teraboxhelper/RewardAccessibilityService;J)Z
    .locals 9

    const/4 v0, 0x0

    if-eqz p0, :cond_d

    const-wide/16 v1, 0x1388

    cmp-long v1, p1, v1

    if-ltz v1, :cond_d

    .line 1246
    const-string v1, "com.dubox.drive"

    iget-object v2, p0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->o:Ljava/lang/String;

    .line 1247
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 1248
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->isVungleCloseRecent()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 1251
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v1, :cond_d

    .line 1255
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_1

    .line 1259
    :cond_1
    :try_start_1
    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    .line 1260
    iget v3, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1261
    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    .line 1267
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    :cond_2
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La/A;

    if-eqz v6, :cond_2

    .line 1268
    const-string v7, "com.dubox.drive"

    iget-object v8, v6, La/A;->a:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    goto :goto_0

    :cond_3
    const-wide/32 v7, 0xafc8

    .line 1269
    invoke-static {v6, v7, v8, v3, v2}, Lcom/gajae/teraboxhelper/AdCloseController;->exactVungleClose(La/A;JII)Z

    move-result v7

    if-nez v7, :cond_4

    .line 1270
    invoke-static {v6, v3, v2}, Lcom/gajae/teraboxhelper/AdCloseController;->exactVungleCloseIgnoringAge(La/A;II)Z

    move-result v7

    if-nez v7, :cond_4

    goto :goto_0

    :cond_4
    if-eqz v5, :cond_5

    return v0

    :cond_5
    move-object v5, v6

    goto :goto_0

    :cond_6
    if-nez v5, :cond_7

    .line 1277
    invoke-static {v1}, Lcom/gajae/teraboxhelper/AdCountdownProbe;->vungleCountdownVisible(Ljava/util/List;)Z

    move-result p0

    .line 1276
    invoke-static {p1, p2, p0, v0}, Lcom/gajae/teraboxhelper/AdCloseController;->countdownExpiredSignal(JZZ)Z

    return v0

    .line 1280
    :cond_7
    invoke-static {v1}, Lcom/gajae/teraboxhelper/AdCountdownProbe;->vungleCountdownVisible(Ljava/util/List;)Z

    move-result v1

    const/4 v4, 0x1

    .line 1286
    invoke-static {p1, p2, v1, v4}, Lcom/gajae/teraboxhelper/AdCloseController;->rewardEarlyCloseEligible(JZZ)Z

    move-result v1

    if-nez v1, :cond_8

    return v0

    .line 1291
    :cond_8
    const-class v1, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v1

    .line 1292
    :try_start_2
    sget-boolean v6, Lcom/gajae/teraboxhelper/AdCloseController;->rewardEarlyCloseAttempted:Z

    if-eqz v6, :cond_9

    monitor-exit v1

    return v0

    .line 1293
    :cond_9
    sput-boolean v4, Lcom/gajae/teraboxhelper/AdCloseController;->rewardEarlyCloseAttempted:Z

    .line 1294
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1295
    invoke-static {p0, v5, p1, p2}, Lcom/gajae/teraboxhelper/VunglePixelGate;->allowPrimaryXTouch(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;J)Z

    move-result v1

    if-nez v1, :cond_a

    return v0

    .line 1296
    :cond_a
    invoke-static {p0, v5, v3, v2}, Lcom/gajae/teraboxhelper/AdCloseController;->clickExactLiveNode(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/A;II)Z

    move-result p0

    if-nez p0, :cond_b

    return v0

    .line 1298
    :cond_b
    const-class p0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter p0

    .line 1299
    :try_start_3
    sget v0, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I

    add-int/2addr v0, v4

    sput v0, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I

    .line 1300
    sput-boolean v4, Lcom/gajae/teraboxhelper/AdCloseController;->primaryXDispatchAccepted:Z

    .line 1301
    sget-wide v0, Lcom/gajae/teraboxhelper/AdCloseController;->firstPrimaryAcceptedAtAgeMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_c

    sput-wide p1, Lcom/gajae/teraboxhelper/AdCloseController;->firstPrimaryAcceptedAtAgeMs:J

    .line 1302
    :cond_c
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1304
    :try_start_4
    const-string p0, "TBHelper"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "event vungle_reward_early_close {\"watchedMs\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"countdownVisible\":false,\"gateBypassed\":true,\"dispatchConfirmed\":false}"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    return v4

    :catchall_0
    move-exception p1

    .line 1302
    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p1

    :catchall_1
    move-exception p0

    .line 1294
    :try_start_6
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw p0

    :catch_1
    :cond_d
    :goto_1
    return v0
.end method

.method static declared-synchronized verifiedOneBackEligible(JI)Z
    .locals 5

    const-class v0, Lcom/gajae/teraboxhelper/AdCloseController;

    monitor-enter v0

    .line 473
    :try_start_0
    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackAttempted:Z

    if-nez v1, :cond_0

    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->oneBackDisabledForSession:Z

    if-nez v1, :cond_0

    const-wide/32 v1, 0x1fbd0

    cmp-long v1, p0, v1

    if-ltz v1, :cond_0

    const-wide/32 v1, 0x249f0

    cmp-long v1, p0, v1

    if-gtz v1, :cond_0

    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->lateCloseAttempted:Z

    if-eqz v1, :cond_0

    sget-wide v1, Lcom/gajae/teraboxhelper/AdCloseController;->lastAcceptedLateRetryAgeMs:J

    const-wide/32 v3, 0x1ccf0

    cmp-long v3, v1, v3

    if-ltz v3, :cond_0

    const-wide/16 v3, 0x1b58

    add-long/2addr v1, v3

    cmp-long v1, p0, v1

    if-ltz v1, :cond_0

    sget v1, Lcom/gajae/teraboxhelper/AdCloseController;->vungleCloseAttemptCount:I

    const/4 v2, 0x2

    if-lt v1, v2, :cond_0

    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->primaryXDispatchAccepted:Z

    if-eqz v1, :cond_0

    sget-wide v1, Lcom/gajae/teraboxhelper/AdCloseController;->firstPrimaryAcceptedAtAgeMs:J

    const-wide/32 v3, 0xafc8

    cmp-long v1, v1, v3

    if-ltz v1, :cond_0

    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->earlyGestureDispatchAccepted:Z

    if-eqz v1, :cond_0

    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->lateGestureCompletionRequired:Z

    if-eqz v1, :cond_0

    sget-boolean v1, Lcom/gajae/teraboxhelper/AdCloseController;->lateGestureExecutionCompleted:Z

    if-eqz v1, :cond_0

    .line 482
    invoke-static {p0, p1}, Lcom/gajae/teraboxhelper/AdCloseController;->countdownQuietLongEnough(J)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 483
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->rewardCountdownActive()Z

    move-result p0

    if-nez p0, :cond_0

    if-gez p2, :cond_0

    sget-boolean p0, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryXEverSeen:Z

    if-nez p0, :cond_0

    sget-boolean p0, Lcom/gajae/teraboxhelper/AdCloseController;->secondaryXAttempted:Z

    if-nez p0, :cond_0

    sget-boolean p0, Lcom/gajae/teraboxhelper/AdCloseController;->postSecondaryPrimaryAttempted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 473
    :goto_0
    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static verifiedSecondaryCandidate(Ljava/util/List;JII)La/A;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;JII)",
            "La/A;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_c

    const-wide/32 v1, 0xafc8

    cmp-long v1, p1, v1

    if-ltz v1, :cond_c

    const-wide/32 v1, 0x27100

    cmp-long v1, p1, v1

    if-gtz v1, :cond_c

    const/16 v1, 0x190

    if-lt p3, v1, :cond_c

    const/16 v1, 0x258

    if-ge p4, v1, :cond_0

    goto/16 :goto_1

    .line 801
    :cond_0
    invoke-static {p0}, Lcom/gajae/teraboxhelper/AdCountdownProbe;->fromSnapshot(Ljava/util/List;)I

    move-result v1

    if-lez v1, :cond_1

    return-object v0

    .line 805
    :cond_1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    move-object v3, v0

    move v2, v1

    :cond_2
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/A;

    if-eqz v4, :cond_2

    .line 806
    iget-boolean v5, v4, La/A;->h:Z

    if-eqz v5, :cond_2

    iget-boolean v5, v4, La/A;->g:Z

    if-eqz v5, :cond_2

    const-string v5, "com.dubox.drive"

    iget-object v6, v4, La/A;->a:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    goto :goto_0

    .line 807
    :cond_3
    invoke-static {v4, p1, p2, p3, p4}, Lcom/gajae/teraboxhelper/AdCloseController;->exactVungleClose(La/A;JII)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_4

    move v1, v6

    .line 808
    :cond_4
    const-string v5, "android-product-view-install-button"

    iget-object v7, v4, La/A;->c:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v7, "android.widget.Button"

    if-eqz v5, :cond_5

    iget-object v5, v4, La/A;->b:Ljava/lang/String;

    .line 809
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    move v2, v6

    .line 812
    :cond_5
    const-string v5, "android-product-view-close-button"

    iget-object v6, v4, La/A;->c:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    iget-boolean v5, v4, La/A;->f:Z

    if-eqz v5, :cond_2

    iget-object v5, v4, La/A;->b:Ljava/lang/String;

    .line 813
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    goto :goto_0

    .line 814
    :cond_6
    iget v5, v4, La/A;->k:I

    iget v6, v4, La/A;->i:I

    sub-int/2addr v5, v6

    .line 815
    iget v6, v4, La/A;->l:I

    iget v7, v4, La/A;->j:I

    sub-int/2addr v6, v7

    .line 816
    invoke-virtual {v4}, La/A;->a()I

    move-result v7

    .line 817
    invoke-virtual {v4}, La/A;->b()I

    move-result v8

    const/16 v9, 0x12

    if-lt v5, v9, :cond_2

    const/16 v10, 0x5a

    if-gt v5, v10, :cond_2

    if-lt v6, v9, :cond_2

    if-le v6, v10, :cond_7

    goto :goto_0

    :cond_7
    mul-int/lit8 v5, p3, 0x55

    .line 819
    div-int/lit8 v5, v5, 0x64

    if-lt v7, v5, :cond_2

    if-gt v7, p3, :cond_2

    div-int/lit8 v5, p4, 0xa

    if-lt v8, v5, :cond_2

    div-int/lit8 v5, p4, 0x5

    if-le v8, v5, :cond_8

    goto/16 :goto_0

    :cond_8
    if-eqz v3, :cond_9

    return-object v0

    :cond_9
    move-object v3, v4

    goto/16 :goto_0

    :cond_a
    if-nez v1, :cond_b

    if-eqz v2, :cond_c

    :cond_b
    move-object v0, v3

    :cond_c
    :goto_1
    return-object v0
.end method
