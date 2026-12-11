.class public abstract synthetic La/p;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static synthetic a(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_4

    const/4 v0, 0x2

    if-eq p0, v0, :cond_3

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/4 v0, 0x5

    if-ne p0, v0, :cond_0

    const-string p0, "CANCELLED"

    return-object p0

    :cond_0
    const/4 p0, 0x0

    throw p0

    :cond_1
    const-string p0, "TIMED_OUT"

    return-object p0

    :cond_2
    const-string p0, "RELAUNCHED_AFTER_BACK"

    return-object p0

    :cond_3
    const-string p0, "NOT_STARTED"

    return-object p0

    :cond_4
    const-string p0, "RETURNED"

    return-object p0
.end method

.method public static synthetic b(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_3

    const/4 v0, 0x2

    if-eq p0, v0, :cond_2

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-eq p0, v0, :cond_cancelled

    const/4 v0, 0x5

    if-ne p0, v0, :cond_0

    const-string p0, "TIMED_OUT"

    return-object p0

    :cond_cancelled

    const-string p0, "CANCELLED"

    return-object p0

    :cond_0
    const/4 p0, 0x0

    throw p0

    :cond_1
    const-string p0, "NOT_REWARDED"

    return-object p0

    :cond_2
    const-string p0, "DRY_RUN"

    return-object p0

    :cond_3
    const-string p0, "SUCCESS"

    return-object p0
.end method

.method public static synthetic c(I)Ljava/lang/String;
    .locals 0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    throw p0

    :pswitch_0
    const-string p0, "FAILED"

    return-object p0

    :pswitch_1
    const-string p0, "CANCELLED"

    return-object p0

    :pswitch_2
    const-string p0, "STOPPED"

    return-object p0

    :pswitch_3
    const-string p0, "COMPLETED"

    return-object p0

    :pswitch_4
    const-string p0, "DRY_RUN_COMPLETE"

    return-object p0

    :pswitch_5
    const-string p0, "ROUND_COMPLETE"

    return-object p0

    :pswitch_6
    const-string p0, "RETURNING_TO_TERABOX"

    return-object p0

    :pswitch_7
    const-string p0, "WATCHING_AD"

    return-object p0

    :pswitch_8
    const-string p0, "STARTING_AD"

    return-object p0

    :pswitch_9
    const-string p0, "READING_PROGRESS"

    return-object p0

    :pswitch_a
    const-string p0, "OPENING_BENEFITS"

    return-object p0

    :pswitch_b
    const-string p0, "VERIFYING_APP"

    return-object p0

    :pswitch_c
    const-string p0, "WAITING_FOR_ACCESSIBILITY"

    return-object p0

    :pswitch_d
    const-string p0, "REQUESTED"

    return-object p0

    :pswitch_e
    const-string p0, "IDLE"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static synthetic d(I)Ljava/lang/String;
    .locals 0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    throw p0

    :pswitch_0
    const-string p0, "EXPIRY_OBSERVED"

    return-object p0

    :pswitch_1
    const-string p0, "EXPIRY_LATCHED"

    return-object p0

    :pswitch_2
    const-string p0, "EXPIRY_REACHED"

    return-object p0

    :pswitch_3
    const-string p0, "SAME_BOOT_CLOCK_ROLLBACK"

    return-object p0

    :pswitch_4
    const-string p0, "WALL_CLOCK_ROLLBACK"

    return-object p0

    :pswitch_5
    const-string p0, "STORE_COMMIT_FAILED"

    return-object p0

    :pswitch_6
    const-string p0, "CLOCK_UNAVAILABLE"

    return-object p0

    :pswitch_7
    const-string p0, "STORE_UNAVAILABLE"

    return-object p0

    :pswitch_8
    const-string p0, "STATE_VALUE"

    return-object p0

    :pswitch_9
    const-string p0, "STATE_SCHEMA"

    return-object p0

    :pswitch_a
    const-string p0, "STATE_PARTIAL"

    return-object p0

    :pswitch_b
    const-string p0, "INVALID_ELAPSED_CLOCK"

    return-object p0

    :pswitch_c
    const-string p0, "CLOCK_BEFORE_RELEASE"

    return-object p0

    :pswitch_d
    const-string p0, "WINDOW_OVERFLOW"

    return-object p0

    :pswitch_e
    const-string p0, "INVALID_WINDOW"

    return-object p0

    :pswitch_f
    const-string p0, "INVALID_EXPIRY_EPOCH"

    return-object p0

    :pswitch_10
    const-string p0, "INVALID_RELEASE_EPOCH"

    return-object p0

    :pswitch_11
    const-string p0, "NULL_SNAPSHOT"

    return-object p0

    :pswitch_12
    const-string p0, "NONE"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static synthetic e(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_4

    const/4 v0, 0x2

    if-eq p0, v0, :cond_3

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/4 v0, 0x5

    if-ne p0, v0, :cond_0

    const-string p0, "UNAVAILABLE"

    return-object p0

    :cond_0
    const/4 p0, 0x0

    throw p0

    :cond_1
    const-string p0, "CORRUPT"

    return-object p0

    :cond_2
    const-string p0, "CLOCK_ROLLBACK"

    return-object p0

    :cond_3
    const-string p0, "EXPIRED"

    return-object p0

    :cond_4
    const-string p0, "VALID"

    return-object p0
.end method

.method public static synthetic f(I)I
    .locals 0

    if-eqz p0, :cond_0

    add-int/lit8 p0, p0, -0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    throw p0
.end method
