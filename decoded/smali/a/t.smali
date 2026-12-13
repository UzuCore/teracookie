.class public final La/t;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final j:[Ljava/lang/String;

.field public static final k:[Ljava/lang/String;

.field public static final l:Ljava/util/regex/Pattern;

.field public static final m:[Ljava/lang/String;

.field public static final n:[Ljava/lang/String;

.field public static final o:[F


# instance fields
.field public final a:La/r;

.field public final b:Z

.field public final c:I

.field public d:La/d;

.field public e:I

.field public f:J

.field public g:La/s;

.field public h:I

.field public i:J

.field public p:J

.field private currentRound:I

.field private currentAttempt:I

# Set while the round-timeout recovery is bringing the foreground back home.
.field public q:Z

# Set by q() when a round hits its deadline. The watch loop reads this to end
# only that round as a failure (TIMED_OUT) instead of cancelling the batch.
.field public roundTimedOut:Z

# Set when the daily reward allowance looks used up (progress missing and the
# benefits page shows only claimed tiers), so the batch can stop immediately.
.field public dailyRewardDone:Z
.field public advanceClicked:Z
.field private imageXAttempts:I
.field private imageXLastAttempt:J
.field private explicitAppLovinCloseAttempts:I
.field private timeoutBackAttempted:Z
.field private timeoutBackAttempts:I
.field private timeoutBackWindowExtended:Z
.field private mbridgeBackCloseAttempted:I
.field private adLinkAttempted:Z
.field private adLinkAttempts:I
.field private adLinkClicked:Z
.field private adLinkRetryReady:Z
.field private adLinkReturnTime:J
.field private externalLinkReturnAttempted:Z
.field private playableLeftAttempted:Z
.field private playableGameplaySwipeAttempted:Z
.field private transferListRecoveryAttempts:I
.field private royalKingdomSwipeAttempted:Z
.field private cocosGameplaySwipeDispatched:Z
.field private cocosLeftTransitionDispatched:Z
.field private cocosPostTransitionSwipeAttempts:I
.field private royalKingdomSwipeAttempts:I
.field private htmlStageTransitionAttempts:I
.field private htmlStageLastTransitionMs:J
.field private checkinCloseAttempts:I

# Top-left store badge handling for Cocos playables with no close X.
.field private cocosBadgeTapAttempts:I
.field private cocosBadgeProbeTapped:Z


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const-string v0, "tt_reward_full_endcard"

    const-string v1, "endcard"

    const-string v2, "tt_reward_browser_webview"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/t;->j:[Ljava/lang/String;

    const-string v0, "tt_"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/t;->k:[Ljava/lang/String;

    const-string v0, "(\\d+)\\s*/\\s*(\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, La/t;->l:Ljava/util/regex/Pattern;

    const-string v0, "tab_home"

    const-string v1, "home_tab"

    const-string v2, "llTabHome"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/t;->m:[Ljava/lang/String;

    const-string v0, "reward_entry"

    const-string v1, "treasure_chest"

    const-string v2, "bonus_bag"

    const-string v3, "daily_benefit"

    const-string v4, "benefit_entry"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/t;->n:[Ljava/lang/String;

    const/4 v0, 0x3

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, La/t;->o:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3fe66666    # 1.8f
        0x40266666    # 2.6f
        0x3f99999a    # 1.2f
    .end array-data
.end method

.method public constructor <init>(La/r;ZI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/t;->a:La/r;

    iput-boolean p2, p0, La/t;->b:Z

    const/16 p1, 0xc8

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, La/t;->c:I

    return-void
.end method

.method public static a(Ljava/util/List;)Ljava/lang/String;
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    const/16 v3, 0x14

    if-lt v1, v3, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-boolean v3, v2, La/A;->f:Z

    if-nez v3, :cond_1

    iget v3, v2, La/A;->m:F

    iget v4, v2, La/A;->n:F

    add-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    const v4, 0x3ecccccd    # 0.4f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_2

    const-string v3, " | "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    iget-object v3, v2, La/A;->b:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x20

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, La/A;->e()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " label="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, La/A;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " clk="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, v2, La/A;->f:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " en="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, v2, La/A;->g:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " vis="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, v2, La/A;->h:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " box="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v2, La/A;->i:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v3, 0x2c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v4, v2, La/A;->j:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v4, 0x2d

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v4, v2, La/A;->k:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v2, v2, La/A;->l:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_3
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static varargs b([Ljava/lang/Object;)Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const/4 v1, 0x0

    :goto_0
    add-int/lit8 v2, v1, 0x1

    array-length v3, p0

    if-ge v2, v3, :cond_0

    :try_start_0
    aget-object v3, p0, v1

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    aget-object v2, p0, v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static e(Ljava/lang/String;Ljava/util/List;)La/A;
    .locals 3

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/A;

    iget-object v1, v0, La/A;->a:Ljava/lang/String;

    const-string v2, "com.dubox.drive"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0, p0}, La/A;->g(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static g(Ljava/util/List;)Z
    .locals 2

    const-string v0, "watch_process"

    invoke-static {v0, p0}, La/t;->e(Ljava/lang/String;Ljava/util/List;)La/A;

    move-result-object v0

    if-nez v0, :cond_2

    const-string v0, "watch"

    invoke-static {v0, p0}, La/t;->e(Ljava/lang/String;Ljava/util/List;)La/A;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v0, "my_gold_num"

    invoke-static {v0, p0}, La/t;->e(Ljava/lang/String;Ljava/util/List;)La/A;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, La/m;->a:[Ljava/lang/String;

    sget-object v1, La/m;->b:[Ljava/lang/String;

    invoke-static {p0, v0, v1}, La/m;->f(Ljava/util/List;[Ljava/lang/String;[Ljava/lang/String;)La/A;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {p0}, La/m;->e(Ljava/util/List;)La/A;

    move-result-object p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static h(Ljava/lang/String;Ljava/util/List;)Z
    .locals 9

    const-string v0, ""

    if-nez p0, :cond_0

    move-object p0, v0

    :cond_0
    const-string v1, ".ui.MainActivity"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_2

    const-string v1, ".ui.Navigate"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "CommonWebViewActivity"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v3

    goto :goto_1

    :cond_2
    :goto_0
    move v1, v2

    :goto_1
    if-eqz p1, :cond_d

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3

    goto/16 :goto_4

    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4

    if-nez v1, :cond_4

    return v3

    :cond_4
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move p1, v3

    move v4, p1

    :cond_5
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La/A;

    iget-object v6, v5, La/A;->a:Ljava/lang/String;

    const-string v7, "com.dubox.drive"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    move p1, v2

    :cond_6
    invoke-virtual {v5}, La/A;->e()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "bottom_navigation"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_7

    const-string v8, "tab_home"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_7

    # Recognize current TeraBox native screens even when Android reports an
    # empty active-window class. This prevents the fallback from treating
    # ordinary home/transfer UI as an app-open advertisement.
    const-string v8, "rb_trans_btn"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_7

    const-string v8, "file_list_title_root"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_7

    const-string v8, "ll_transfer_download_root"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_7

    const-string v8, "web_view_title_bar"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_7

    const-string v8, "middle_title_text"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_7

    const-string v8, "home_tab"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_8

    :cond_7
    move v4, v2

    :cond_8
    invoke-virtual {v5}, La/A;->d()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_9

    move-object v5, v0

    goto :goto_3

    :cond_9
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    :goto_3
    const-string v6, "home"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a

    const-string v6, "\ud648"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a

    const-string v6, "\u9996\u9875"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    :cond_a
    move v4, v2

    goto :goto_2

    :cond_b
    if-eqz p1, :cond_d

    if-nez v1, :cond_c

    if-eqz v4, :cond_d

    :cond_c
    return v2

    :cond_d
    :goto_4
    return v3
.end method

.method private static isTransferListScreen(Ljava/util/List;)Z
    .locals 4

    if-eqz p0, :transfer_list_screen_false

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :transfer_list_screen_loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :transfer_list_screen_false

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    iget-object v2, v1, La/A;->a:Ljava/lang/String;

    const-string v3, "com.dubox.drive"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :transfer_list_screen_loop

    invoke-virtual {v1}, La/A;->e()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "file_list_title_root"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :transfer_list_screen_true

    const-string v3, "ll_transfer_download_root"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :transfer_list_screen_loop

    :transfer_list_screen_true
    const/4 v0, 0x1

    return v0

    :transfer_list_screen_false
    const/4 v0, 0x0

    return v0
.end method

.method private static w(Ljava/util/List;Ljava/lang/String;)Z
    .locals 3

    if-eqz p0, :onboard_text_missing

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0

    :onboard_text_loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :onboard_text_missing

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, La/A;
    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :onboard_text_loop

    const/4 v0, 0x1
    return v0

    :onboard_text_missing
    const/4 v0, 0x0
    return v0
.end method

.method private static x(Ljava/util/List;)Z
    .locals 6

    if-eqz p0, :onboard_home_missing
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0

    :onboard_home_loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :onboard_home_missing
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, La/A;
    iget-object v2, v1, La/A;->a:Ljava/lang/String;
    const-string v3, "com.dubox.drive"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :onboard_home_loop
    iget-boolean v2, v1, La/A;->h:Z
    if-eqz v2, :onboard_home_loop

    invoke-virtual {v1}, La/A;->e()Ljava/lang/String;
    move-result-object v2
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual {v2, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "bottom_navigation"
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v3
    if-nez v3, :onboard_home_found
    const-string v3, "tab_home"
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v3
    if-nez v3, :onboard_home_found
    const-string v3, "home_tab"
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v3
    if-eqz v3, :onboard_home_check_label
    goto :onboard_home_found

    :onboard_home_check_label
    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :onboard_home_loop
    invoke-virtual {v2, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "home"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :onboard_home_found
    const-string v3, "\ud648"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :onboard_home_found
    const-string v3, "\u9996\u9875"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :onboard_home_loop

    :onboard_home_found
    const/4 v0, 0x1
    return v0

    :onboard_home_missing
    const/4 v0, 0x0
    return v0
.end method

.method private final u()Z
    .locals 8

    iget-object v0, p0, La/t;->a:La/r;
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v2
    const-string v3, "\uc81c2\ub2e8\uacc4 \ubbf8\uc158 2:\ud074\ub9ad\ud558\uc5ec \uc601\uc0c1 \uc870\ud68c"
    invoke-static {v2, v3}, La/t;->w(Ljava/util/List;Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :onboard_skip_false
    const-string v3, "\ud574\ub2f9 \uc544\uc774\ucf58\uc744 \ud074\ub9ad\ud558\uba74 \ubaa8\ub4e0 \uc601\uc0c1\ub4e4\uc744 \uc870\ud68c\ud558\uc2e4 \uc218 \uc788\uc2b5\ub2c8\ub2e4."
    invoke-static {v2, v3}, La/t;->w(Ljava/util/List;Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :onboard_skip_false

    const-string v3, "tv_back"
    invoke-static {v3, v2}, La/t;->e(Ljava/lang/String;Ljava/util/List;)La/A;
    move-result-object v4
    if-eqz v4, :onboard_skip_false
    invoke-virtual {v4}, La/A;->d()Ljava/lang/String;
    move-result-object v5
    const-string v6, "\uac74\ub108\ub6f0\uae30"
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :onboard_skip_false
    iget-boolean v5, v4, La/A;->f:Z
    if-eqz v5, :onboard_skip_false
    iget-boolean v5, v4, La/A;->g:Z
    if-eqz v5, :onboard_skip_false
    iget-boolean v5, v4, La/A;->h:Z
    if-eqz v5, :onboard_skip_false

    invoke-virtual {v0, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->J(La/A;)Z
    move-result v5
    if-eqz v5, :onboard_skip_false
    const-wide/16 v1, 0x2bc
    invoke-virtual {p0, v1, v2}, La/t;->m(J)Z
    move-result v1
    if-eqz v1, :onboard_skip_false

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v2
    invoke-static {v2}, La/t;->x(Ljava/util/List;)Z
    move-result v3
    if-eqz v3, :onboard_skip_wait_home
    goto :onboard_skip_confirmed

    :onboard_skip_wait_home
    const-wide/16 v1, 0x1f4
    invoke-virtual {p0, v1, v2}, La/t;->m(J)Z
    move-result v1
    if-eqz v1, :onboard_skip_false
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v2
    invoke-static {v2}, La/t;->x(Ljava/util/List;)Z
    move-result v4
    if-eqz v4, :onboard_skip_false

    :onboard_skip_confirmed
    invoke-static {v2}, La/t;->x(Ljava/util/List;)Z
    move-result v4
    if-eqz v4, :onboard_skip_false
    const-string v3, "\uc81c2\ub2e8\uacc4 \ubbf8\uc158 2:\ud074\ub9ad\ud558\uc5ec \uc601\uc0c1 \uc870\ud68c"
    invoke-static {v2, v3}, La/t;->w(Ljava/util/List;Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :onboard_skip_false
    const-string v3, "\ud574\ub2f9 \uc544\uc774\ucf58\uc744 \ud074\ub9ad\ud558\uba74 \ubaa8\ub4e0 \uc601\uc0c1\ub4e4\uc744 \uc870\ud68c\ud558\uc2e4 \uc218 \uc788\uc2b5\ub2c8\ub2e4."
    invoke-static {v2, v3}, La/t;->w(Ljava/util/List;Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :onboard_skip_false

    const-string v3, "tv_back"
    invoke-static {v3, v2}, La/t;->e(Ljava/lang/String;Ljava/util/List;)La/A;
    move-result-object v3
    if-eqz v3, :onboard_skip_logged
    invoke-virtual {v3}, La/A;->d()Ljava/lang/String;
    move-result-object v4
    const-string v5, "\uac74\ub108\ub6f0\uae30"
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :onboard_skip_logged
    goto :onboard_skip_false

    :onboard_skip_logged

    const/4 v3, 0x1
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v3
    const-string v4, "confirmed"
    filled-new-array {v4, v3}, [Ljava/lang/Object;
    move-result-object v3
    invoke-static {v3}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v3
    const-string v4, "onboarding_skip_recovered"
    invoke-virtual {p0, v4, v3}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    const/4 v0, 0x1
    return v0

    :onboard_skip_false
    const/4 v0, 0x0
    return v0
.end method

.method private final v()Z
    .locals 8

    iget-object v0, p0, La/t;->a:La/r;
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v2
    const-string v3, "middle_title_text"
    invoke-static {v3, v2}, La/t;->e(Ljava/lang/String;Ljava/util/List;)La/A;
    move-result-object v3
    if-eqz v3, :mission_home_false
    invoke-virtual {v3}, La/A;->d()Ljava/lang/String;
    move-result-object v4
    const-string v5, "\ucd08\ubcf4\uc790 \ubbf8\uc158"
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :mission_home_false
    const-string v3, "\ubbf8\uc158\uc744 \ud074\ub9ac\uc5b4\ud558\uace0 100 Gold \ud68d\ub4dd\ud558\uae30"
    invoke-static {v2, v3}, La/t;->w(Ljava/util/List;Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :mission_home_false

    const/4 v3, 0x1
    invoke-virtual {v0, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->t(I)Z
    move-result v3
    if-eqz v3, :mission_home_false
    const-wide/16 v1, 0x2bc
    invoke-virtual {p0, v1, v2}, La/t;->m(J)Z
    move-result v1
    if-eqz v1, :mission_home_false

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v2
    invoke-static {v2}, La/t;->x(Ljava/util/List;)Z
    move-result v3
    if-eqz v3, :mission_home_false
    const-string v3, "middle_title_text"
    invoke-static {v3, v2}, La/t;->e(Ljava/lang/String;Ljava/util/List;)La/A;
    move-result-object v3
    if-eqz v3, :mission_home_confirmed
    invoke-virtual {v3}, La/A;->d()Ljava/lang/String;
    move-result-object v4
    const-string v5, "\ucd08\ubcf4\uc790 \ubbf8\uc158"
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :mission_home_confirmed
    goto :mission_home_false

    :mission_home_confirmed

    const/4 v3, 0x1
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v3
    const-string v4, "confirmed"
    filled-new-array {v4, v3}, [Ljava/lang/Object;
    move-result-object v3
    invoke-static {v3}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v3
    const-string v4, "mission_page_home_recovered"
    invoke-virtual {p0, v4, v3}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    const/4 v0, 0x1
    return v0

    :mission_home_false
    const/4 v0, 0x0
    return v0
.end method

.method public static k(Ljava/util/List;)La/s;
    .locals 3

    invoke-static {p0}, La/m;->e(Ljava/util/List;)La/A;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "watch_process"

    invoke-static {v0, p0}, La/t;->e(Ljava/lang/String;Ljava/util/List;)La/A;

    move-result-object v0

    :cond_0
    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    sget-object p0, La/t;->l:Ljava/util/regex/Pattern;

    invoke-virtual {v0}, La/A;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    :try_start_0
    new-instance v0, La/s;

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-direct {v0, v1, p0}, La/s;-><init>(II)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public final c(II)Z
    .locals 20

    move-object/from16 v1, p0

    # Never back/home/kill a Pangle reward video. The tree can be empty at the
    # instant the escape runs, so use the 60s flag set when ad_encountered saw a
    # Pangle container instead of re-reading F() here.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->isPangleAdRecent()Z

    move-result v0

    if-eqz v0, :c_pangle_no_escape

    iget-object v0, v1, La/t;->a:La/r;

    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->hasPangleContainer(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :c_pangle_no_escape

    const/4 v0, 0x1

    move v2, v0

    :goto_0
    const/4 v3, 0x2

    const-wide/16 v4, 0x384

    const/4 v6, 0x0

    iget-object v7, v1, La/t;->a:La/r;

    if-gt v2, v3, :cond_9

    check-cast v7, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v7, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->t(I)Z

    move-result v3

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v15

    const-string v12, "step"

    const-string v14, "dispatched"

    const-string v8, "round"

    const-string v10, "attempt"

    filled-new-array/range {v8 .. v15}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v8, "ad_escape_back"

    invoke-virtual {v1, v8, v3}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v1, v4, v5}, La/t;->m(J)Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_6

    :cond_0
    invoke-virtual {v7}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v1, v3}, La/t;->f(Ljava/util/List;)Z

    move-result v8

    if-nez v8, :cond_1

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const-string v11, "attempt"

    const-string v13, "step"

    const-string v9, "round"

    filled-new-array/range {v9 .. v14}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "ad_escaped_by_back"

    invoke-virtual {v1, v3, v2}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    return v0

    :cond_1
    invoke-static {v3}, La/m;->l(Ljava/util/List;)Z

    move-result v8

    const/4 v9, 0x0

    if-nez v8, :cond_2

    goto :goto_2

    :cond_2
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, La/A;

    invoke-static {v8}, La/m;->g(La/A;)Z

    move-result v10

    if-eqz v10, :cond_3

    sget-object v10, La/m;->o:[Ljava/lang/String;

    invoke-static {v8, v10}, La/m;->o(La/A;[Ljava/lang/String;)I

    move-result v10

    if-ltz v10, :cond_4

    goto :goto_1

    :cond_4
    sget-object v10, La/m;->y:[Ljava/lang/String;

    invoke-static {v8, v10}, La/m;->q(La/A;[Ljava/lang/String;)I

    move-result v10

    if-gez v10, :cond_5

    sget-object v10, La/m;->z:[Ljava/lang/String;

    invoke-static {v8, v10}, La/m;->c(La/A;[Ljava/lang/String;)I

    move-result v10

    if-ltz v10, :cond_3

    :cond_5
    move-object v9, v8

    :cond_6
    :goto_2
    if-eqz v9, :cond_8

    invoke-virtual {v7, v9}, Lcom/dualcore/teracookie/RewardAccessibilityService;->J(La/A;)Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v9}, La/A;->d()Ljava/lang/String;

    move-result-object v19

    iget-object v3, v9, La/A;->c:Ljava/lang/String;

    const-string v10, "round"

    const-string v12, "attempt"

    const-string v14, "step"

    const-string v16, "resourceId"

    const-string v18, "label"

    move-object/from16 v17, v3

    filled-new-array/range {v10 .. v19}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v8, "ad_close_confirmation_accepted_while_escaping"

    invoke-virtual {v1, v8, v3}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v1, v4, v5}, La/t;->m(J)Z

    move-result v3

    if-nez v3, :cond_7

    goto/16 :goto_6

    :cond_7
    invoke-virtual {v7}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v1, v3}, La/t;->f(Ljava/util/List;)Z

    move-result v3

    if-nez v3, :cond_8

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v6, "attempt"

    const-string v8, "step"

    const-string v4, "round"

    filled-new-array/range {v4 .. v9}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "ad_escaped_by_confirmation"

    invoke-virtual {v1, v3, v2}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    return v0

    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_9
    check-cast v7, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v7, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->t(I)Z

    move-result v2

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    const-string v10, "attempt"

    const-string v12, "dispatched"

    const-string v8, "round"

    filled-new-array/range {v8 .. v13}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "ad_escape_home"

    invoke-virtual {v1, v3, v2}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v1, v4, v5}, La/t;->m(J)Z

    move-result v2

    if-nez v2, :cond_a

    goto/16 :goto_6

    :cond_a
    invoke-virtual {v7}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v2

    if-nez v2, :cond_b

    goto :goto_3

    :cond_b
    invoke-static {v7}, Lcom/dualcore/teracookie/RewardAccessibilityService;->s(Landroid/content/Context;)Z

    :goto_3
    const-wide/16 v2, 0x1388

    invoke-virtual {v1, v2, v3}, La/t;->m(J)Z

    move-result v4

    if-nez v4, :cond_c

    goto/16 :goto_6

    :cond_c
    invoke-virtual {v7}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v1, v4}, La/t;->f(Ljava/util/List;)Z

    move-result v4

    if-nez v4, :cond_d

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "round"

    const-string v5, "attempt"

    filled-new-array {v4, v2, v5, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "ad_escaped_by_clear_top"

    invoke-virtual {v1, v3, v2}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    return v0

    :cond_d
    invoke-virtual {v7}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v4

    if-nez v4, :cond_e

    :goto_4
    move v0, v6

    goto :goto_5

    :cond_e
    const-class v4, Landroid/app/ActivityManager;

    invoke-virtual {v7, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/ActivityManager;

    if-nez v4, :cond_f

    goto :goto_4

    :cond_f
    :try_start_0
    invoke-virtual {v7}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v5

    if-nez v5, :cond_10

    goto :goto_4

    :cond_10
    const-string v5, "com.dubox.drive"

    invoke-virtual {v4, v5}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v4, "error"

    filled-new-array {v4, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "kill_background_rejected"

    invoke-static {v7, v4, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    goto :goto_4

    :goto_5
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    const-string v10, "attempt"

    const-string v12, "killed"

    const-string v8, "round"

    filled-new-array/range {v8 .. v13}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "ad_escape_killed_target"

    invoke-virtual {v1, v4, v0}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    const-wide/16 v4, 0xfa0

    invoke-virtual {v1, v4, v5}, La/t;->m(J)Z

    move-result v0

    if-nez v0, :cond_11

    :goto_6
    return v6

    :cond_11
    invoke-virtual {v7}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v0

    if-nez v0, :cond_12

    goto :goto_7

    :cond_12
    invoke-static {v7}, Lcom/dualcore/teracookie/RewardAccessibilityService;->s(Landroid/content/Context;)Z

    :goto_7
    invoke-virtual {v1, v2, v3}, La/t;->m(J)Z

    move-result v0

    return v0

    :c_pangle_no_escape
    const/4 v0, 0x0

    return v0
.end method

.method public final d(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    # Compact monotonic performance spans are emitted only on phase changes.
    # The original structured event sink remains unchanged.
    invoke-static {p1, p2}, Lcom/dualcore/teracookie/PerfProfiler;->onEvent(Ljava/lang/String;Lorg/json/JSONObject;)V

    iget-object v0, p0, La/t;->a:La/r;

    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, p1, p2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public final f(Ljava/util/List;)Z
    .locals 6

    # TeraBox's own busy dialog ("로딩중입니다...") is not an ad. Treating it as
    # one made the helper escape out of TeraBox and break the next rounds.
    # Pangle reward ads show their own full-screen loading view
    # (tt_full_reward_video_loading_container + "Loading") which must count as the
    # ad still being on screen - otherwise the watcher scores it as a finished ad
    # 94ms in and the following rounds fail while the ad loads.
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->isPangleLoadingScreen(Ljava/util/List;)Z
    move-result v0
    if-eqz v0, :ad_check_loading_dialog
    const/4 v0, 0x1
    return v0

    :ad_check_loading_dialog
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->isHostLoadingDialog(Ljava/util/List;)Z
    move-result v0
    if-eqz v0, :ad_check_not_loading
    const/4 v0, 0x0
    return v0

    :ad_check_not_loading
    # A live reward countdown IS an ad, whatever its activity is called.
    # Measured live on 0.9.259, 2026-12-04 13:58:05-13:58:18: a real MBridge ad was
    # counting down inside com.dubox.drive.ui.Navigate - "19s left to be rewarded"
    # in nodeCount=38 - and none of the SDK class markers matched. f() answered
    # false, so the ad_loading loop declared NOT_STARTED and three rounds failed
    # while the ad played on. Six consecutive scans saw the same countdown fall
    # 19s -> 17s -> 14s -> 11s -> 9s -> 6s.
    #
    # AdCountdownProbe accepts only text that names the reward, so a CTA timer is
    # never mistaken for one. Checking here covers every f() caller at once.
    #
    # The decision is a boolean tested with `if-eqz`.
    #
    # History, and the actual mechanism (established on 0.9.290, 2026-12-04
    # 17:51:45, by running every zero-comparison opcode on -1 in an isolated class
    # with no accessibility data):
    #
    #   cmp_probe {"value":-1,"ltz":true,"gez":false,"gtz":false,"lez":true}
    #
    # which matches the Dalvik reference exactly. `if-gez` means "if GREATER OR
    # EQUAL to zero", not "if negative", so an earlier revision that wrote
    # `if-gez v0, :ad_check_not_countdown` to mean "no countdown (-1) -> skip" was
    # reading the opcode backwards: -1 is not >= 0, the branch was not taken, and
    # a real ad-free screen was scored as "countdown present". `if-eqz` on a
    # boolean is unambiguous, which is why it is used here.
    #
    # rewardCountdownOnScreen() keeps the markRewardCountdownSeen side effect.
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->rewardCountdownOnScreen(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :ad_check_not_countdown

    const/4 v0, 0x1

    return v0

    :ad_check_not_countdown
    # The TeraBox home dashboard is not an ad either. Measured live on 0.9.261,
    # 2026-12-04 14:30:37-14:31:00: activeWindowClass was empty, nodeCount=155,
    # candidates held bg_statusbar / photoDecorate / rb_trans_btn, and every round
    # treated this ordinary home screen as a blocking ad and failed NOT_REWARDED.
    # A screenshot at 14:37 confirmed the home dashboard (storage ring, mission
    # cards, tab bar). Checked after the SDK markers and the reward countdown, so a
    # real ad can never reach this.
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->isHostHomeDashboard(Ljava/util/List;)Z

    move-result v0

    # if-eqz jumps when the value is ZERO, so this continues (to the class-marker
    # scan) only when the screen is NOT the home dashboard. The first version used
    # if-nez here, which jumped on a TRUE answer and let the home dashboard fall
    # straight through into the emit - the exact opposite of the intent, and why
    # 0.9.269-0.9.272 still emitted ad_encountered_while_opening on the home screen.
    if-eqz v0, :ad_check_not_home

    const/4 v0, 0x0

    return v0

    :ad_check_not_home
    iget-object v0, p0, La/t;->a:La/r;

    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    iget-object v0, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    if-eqz p1, :cond_7

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    iget-object v4, v2, La/A;->a:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "com.dubox.drive"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "android"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "com.android.systemui"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v2}, La/A;->e()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "video-container"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, "playable"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, "adview"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, "fullscreen"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, "interstitial"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_mbridge_root_check

    goto :goto_1

    # Pangle/MBridge reward containers use underscores, not the hyphenated
    # video-container above. The Pháp Sư loading screen (tt_full_reward_video_
    # loading_container / tt_video_reward_container) was missed here, so the
    # worker treated it as a missing benefit dialog and escaped after 2s.
    :cond_mbridge_root_check
    const-string v4, "tt_video_reward"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_pangle_full_reward_check

    goto :goto_1

    :cond_pangle_full_reward_check
    const-string v4, "tt_full_reward"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_pangle_reward_video_check

    goto :goto_1

    :cond_pangle_reward_video_check
    const-string v4, "reward_video"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_mbridge_root_check2

    goto :goto_1

    :cond_mbridge_root_check2
    const-string v4, "mbridge_reward_root_container"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_1

    :cond_3
    sget-object v4, La/t;->k:[Ljava/lang/String;

    aget-object v3, v4, v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_4
    invoke-static {p1}, La/t;->g(Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "tv_get_success"

    invoke-static {v1, p1}, La/t;->e(Ljava/lang/String;Ljava/util/List;)La/A;

    move-result-object v1

    if-nez v1, :cond_6

    const-string v1, "fl_continue"

    invoke-static {v1, p1}, La/t;->e(Ljava/lang/String;Ljava/util/List;)La/A;

    move-result-object v1

    if-nez v1, :cond_6

    const-string v1, "tv_get_failed"

    invoke-static {v1, p1}, La/t;->e(Ljava/lang/String;Ljava/util/List;)La/A;

    move-result-object v1

    if-eqz v1, :cond_5

    goto :goto_0

    :cond_5
    invoke-static {v0, p1}, La/t;->h(Ljava/lang/String;Ljava/util/List;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_1

    :cond_6
    :goto_0
    return v3

    :cond_7
    :goto_1
    const/4 p1, 0x1

    return p1
.end method

.method public final i()V
    .locals 6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, La/t;->i:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x2710

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    goto/16 :goto_2

    :cond_0
    iput-wide v0, p0, La/t;->i:J

    iget-object v0, p0, La/t;->a:La/r;

    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v0}, Lcom/dualcore/teracookie/WakeActivity;->b(Landroid/content/Context;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->q()Z

    move-result v0

    xor-int/lit8 v2, v0, 0x1

    goto :goto_1

    :cond_2
    const-class v1, Landroid/app/KeyguardManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/KeyguardManager;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/app/KeyguardManager;->isDeviceSecure()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v1}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v1

    if-eqz v1, :cond_3

    move v1, v3

    goto :goto_0

    :cond_3
    move v1, v2

    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v4, "secureKeyguard"

    filled-new-array {v4, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v4, "display_dark_during_run"

    invoke-static {v0, v4, v1}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->c()V

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_1

    :cond_5
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->M()V

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->q()Z

    move-result v1

    if-nez v1, :cond_6

    invoke-static {v0}, Lcom/dualcore/teracookie/WakeActivity;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_6

    move v2, v3

    :cond_6
    :goto_1
    if-nez v2, :cond_7

    iget v0, p0, La/t;->e:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "completedRounds"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "display_still_dark"

    invoke-virtual {p0, v1, v0}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_7
    :goto_2
    return-void
.end method

.method public final j(II)Z
    .locals 40

    move-object/from16 v0, p0

    const/4 v1, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    iput v10, v0, La/t;->transferListRecoveryAttempts:I

    const/16 v39, 0x0

    :goto_0
    # Scan budget for one attempt at opening the benefits page.
    #
    # Was 0x1e (30). MEASURED 2026-12-09 09:14-09:50 on the Motorola Edge 30: with
    # every account's reward pool empty, each missing-entry scan waits ~9.5 s and an
    # attempt ran 29 steps, so ONE ROUND took 15 minutes and three rounds took 36.
    # The step counter is v3 and this is its only ceiling.
    #
    # 6 keeps enough tries for a page that is merely slow (the scan re-checks after
    # navigation, a bag search and a host restart) while cutting the worst case to
    # ~1 minute. A page that exists is found in the first one or two steps; one that
    # does not exist is not discovered by waiting longer.
    const/16 v9, 0x6

    if-ge v3, v9, :cond_1

    iget-object v9, v0, La/t;->a:La/r;

    check-cast v9, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v9}, Lcom/dualcore/teracookie/RewardAccessibilityService;->r()Z

    move-result v9

    if-nez v9, :cond_1

    invoke-virtual {v0}, La/t;->i()V

    iget-object v9, v0, La/t;->a:La/r;

    check-cast v9, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-static {v9}, Lcom/dualcore/teracookie/Automation;->readOpeningWindow(Lcom/dualcore/teracookie/RewardAccessibilityService;)Ljava/util/List;

    move-result-object v9
    if-nez v9, :opening_tree_ready
    const/4 v1, 0x0
    return v1

    :opening_tree_ready
    # The transfer activity can be left in selection mode after a previous
    # interrupted run. Back out at most twice, then re-read the accessibility
    # tree before attempting to locate the benefits entry.
    invoke-static {v9}, La/t;->isTransferListScreen(Ljava/util/List;)Z

    move-result v10

    if-eqz v10, :transfer_list_recovery_not_needed

    iget v10, v0, La/t;->transferListRecoveryAttempts:I

    const/4 v11, 0x2

    if-ge v10, v11, :goto_2

    add-int/lit8 v10, v10, 0x1

    iput v10, v0, La/t;->transferListRecoveryAttempts:I

    move/from16 v38, v10

    iget-object v10, v0, La/t;->a:La/r;

    check-cast v10, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Lcom/dualcore/teracookie/RewardAccessibilityService;->t(I)Z

    move-result v11

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static/range {v38 .. v38}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v16

    const-string v17, "round"

    move-object/from16 v18, v12

    const-string v19, "attempt"

    move-object/from16 v20, v13

    const-string v21, "step"

    move-object/from16 v22, v14

    const-string v23, "backAttempt"

    move-object/from16 v24, v15

    const-string v25, "dispatched"

    move-object/from16 v26, v16

    filled-new-array/range {v17 .. v26}, [Ljava/lang/Object;

    move-result-object v12

    invoke-static {v12}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v12

    const-string v13, "transfer_list_recovery_back"

    invoke-virtual {v0, v13, v12}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    const-wide/16 v12, 0x384

    invoke-virtual {v0, v12, v13}, La/t;->m(J)Z

    move-result v10

    if-nez v10, :transfer_list_recovery_waited

    goto :goto_2

    :transfer_list_recovery_waited
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :transfer_list_recovery_not_needed

    iget-object v10, v0, La/t;->a:La/r;

    check-cast v10, Lcom/dualcore/teracookie/RewardAccessibilityService;

    iget-object v10, v10, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    const-string v11, "com.android.systemui"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    const-wide/16 v12, 0x384

    if-eqz v11, :cond_3

    if-nez v4, :cond_0

    move-wide v13, v12

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    move-wide v15, v13

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    move-wide/from16 v17, v15

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    iget-object v4, v0, La/t;->a:La/r;

    check-cast v4, Lcom/dualcore/teracookie/RewardAccessibilityService;

    iget-object v4, v4, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    const-string v19, "activeWindowClass"

    const-string v21, "nodeCount"

    const-string v11, "round"

    const-string v13, "attempt"

    const-string v15, "step"

    move-wide/from16 v23, v17

    const-string v17, "foregroundPackage"

    move-object/from16 v20, v4

    move-object/from16 v18, v10

    move-wide/from16 v9, v23

    filled-new-array/range {v11 .. v22}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v11, "system_ui_blocker_while_opening"

    invoke-virtual {v0, v11, v4}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    move v4, v1

    goto :goto_1

    :cond_0
    move-wide v9, v12

    :goto_1
    invoke-virtual {v0, v9, v10}, La/t;->m(J)Z

    move-result v9

    if-nez v9, :cond_2

    :cond_1
    :goto_2
    const/16 v18, 0x0

    goto/16 :goto_36

    :cond_2
    move/from16 v16, v1

    move/from16 v21, v3

    goto/16 :goto_35

    :cond_3
    move-wide v13, v12

    # A check-in success modal can cover the benefits page. Close only its
    # top-right X after the exact Korean title has been found, then re-read.
    invoke-direct {v0, v9}, La/t;->dismissCheckinSuccessDialog(Ljava/util/List;)I

    move-result v10

    if-eqz v10, :checkin_dialog_not_present

    const/4 v11, 0x1

    if-ne v10, v11, :checkin_dialog_not_closed

    const/16 v18, 0x1

    return v18

    :checkin_dialog_not_closed
    const/4 v11, 0x3

    if-ne v10, v11, :checkin_dialog_retry

    const/16 v18, 0x0

    return v18

    :checkin_dialog_retry
    const-wide/16 v12, 0x384

    invoke-virtual {v0, v12, v13}, La/t;->m(J)Z

    move-result v10

    if-nez v10, :checkin_dialog_retry_ready

    goto/16 :cond_1

    :checkin_dialog_retry_ready
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :checkin_dialog_not_present

    invoke-static {v9}, La/t;->g(Ljava/util/List;)Z

    move-result v10

    if-eqz v10, :cond_4

    return v1

    :cond_4
    iget-object v10, v0, La/t;->a:La/r;

    check-cast v10, Lcom/dualcore/teracookie/RewardAccessibilityService;

    iget-object v10, v10, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    const/4 v11, 0x4

    if-nez v10, :cond_6

    sget-object v10, La/m;->a:[Ljava/lang/String;

    :cond_5
    move/from16 v16, v1

    const/4 v1, 0x0

    goto :goto_4

    :cond_6
    sget-object v12, La/m;->p:[Ljava/lang/String;

    const/4 v15, 0x0

    :goto_3
    if-ge v15, v11, :cond_5

    move/from16 v16, v1

    aget-object v1, v12, v15

    invoke-virtual {v1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    move/from16 v1, v16

    goto :goto_4

    :cond_7
    add-int/lit8 v15, v15, 0x1

    move/from16 v1, v16

    goto :goto_3

    :goto_4
    if-nez v1, :cond_8

    :goto_5
    const/4 v1, 0x0

    goto/16 :goto_9

    :cond_8
    if-eqz v9, :cond_c

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_8

    :cond_9
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const v10, 0x7fffffff

    const/4 v15, 0x0

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v12, v18

    check-cast v12, La/A;

    invoke-static {v12}, La/m;->g(La/A;)Z

    move-result v18

    if-eqz v18, :cond_a

    iget-object v2, v12, La/A;->a:Ljava/lang/String;

    sget-object v20, La/m;->p:[Ljava/lang/String;

    const/4 v13, 0x0

    :goto_7
    if-ge v13, v11, :cond_a

    aget-object v14, v20, v13

    invoke-virtual {v14, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_b

    sget-object v2, La/m;->q:[Ljava/lang/String;

    invoke-static {v12, v2}, La/m;->c(La/A;[Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_a

    invoke-static {v12, v2, v15, v10}, La/m;->h(La/A;ILa/A;I)Z

    move-result v13

    if-eqz v13, :cond_a

    move v10, v2

    move-object v15, v12

    :cond_a
    const-wide/16 v13, 0x190

    goto :goto_6

    :cond_b
    add-int/lit8 v13, v13, 0x1

    goto :goto_7

    :cond_c
    :goto_8
    const/4 v15, 0x0

    :cond_d
    if-nez v15, :cond_e

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    iget-object v1, v1, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    const-string v29, "package"

    const-string v25, "round"

    const-string v27, "attempt"

    move-object/from16 v30, v1

    filled-new-array/range {v25 .. v30}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "system_dialog_without_dismiss"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v1, v2, v9}, Lcom/dualcore/teracookie/RewardAccessibilityService;->n(Ljava/lang/String;Ljava/util/List;)V

    goto :goto_5

    :cond_e
    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v1, v15}, Lcom/dualcore/teracookie/RewardAccessibilityService;->J(La/A;)Z

    move-result v1

    if-nez v1, :cond_f

    goto/16 :goto_5

    :cond_f
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    iget-object v1, v1, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    invoke-virtual {v15}, La/A;->d()Ljava/lang/String;

    move-result-object v32

    const-string v25, "round"

    const-string v31, "label"

    const-string v27, "attempt"

    const-string v29, "package"

    move-object/from16 v30, v1

    filled-new-array/range {v25 .. v32}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "system_dialog_dismissed"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    const-wide/16 v13, 0x190

    invoke-virtual {v0, v13, v14}, La/t;->m(J)Z

    move-result v1

    :goto_9
    if-eqz v1, :cond_10

    move/from16 v21, v3

    move/from16 v25, v4

    goto/16 :goto_1a

    :cond_10
    invoke-virtual {v0, v9}, La/t;->f(Ljava/util/List;)Z

    move-result v1

    const-string v2, "com.dubox.drive"

    if-eqz v1, :cond_2b

    # The helper's own dashboard is not an ad. Measured live 2026-12-04 13:13:40
    # on 0.9.255: firstPackage=com.dualcore.teracookie with candidates holding
    # ringGauge / rewardProgressCurrent / round1..round300 while TeraBox was still
    # launching. It was scored as a blocking ad, three attempts 2.4s apart logged
    # benefit_dialog_unavailable, and the round failed.
    invoke-static {v9}, Lcom/dualcore/teracookie/Automation;->isOwnWindowOnly(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_10_not_own_window

    # This is j(II)Z - it returns whether the benefits dialog was found. Our own
    # dashboard is NOT that dialog, so answer false and do nothing else.
    #
    # The first attempt used `goto :goto_5`, which re-entered the scan and looped
    # at thousands of events per second (267,435 own_window_ignored in ~4 minutes
    # on 0.9.256). isOwnWindowOnly() already logged the evidence.
    const/4 v1, 0x0

    return v1

    :cond_10_not_own_window
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    const/4 v11, 0x0

    goto :goto_a

    :cond_11
    const/4 v1, 0x0

    invoke-interface {v9, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, La/A;

    const/4 v1, 0x0

    :goto_a
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    iget-object v1, v1, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v32

    const-string v12, ""

    if-nez v11, :cond_12

    move-object/from16 v34, v12

    goto :goto_b

    :cond_12
    iget-object v13, v11, La/A;->a:Ljava/lang/String;

    move-object/from16 v34, v13

    :goto_b
    if-nez v11, :cond_13

    :goto_c
    move-object/from16 v36, v12

    goto :goto_d

    :cond_13
    iget-object v12, v11, La/A;->b:Ljava/lang/String;

    goto :goto_c

    :goto_d
    invoke-static {v9}, La/t;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v38

    # Deterministic Pangle marker from the exact candidate summary that is
    # about to be logged. F() can already be empty by the time c(II) checks it,
    # which made the escape guard miss and kill NetShort reward ads.
    const-string v3, "tt_video_reward_container"

    move-object/from16 v2, v38

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :no_pangle_mark_candidates

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->markPangleAdSeen()V

    :no_pangle_mark_candidates
    const-string v33, "firstPackage"

    const-string v35, "firstClass"

    const-string v25, "round"

    const-string v27, "attempt"

    const-string v29, "activeWindowClass"

    const-string v31, "nodeCount"

    const-string v37, "candidates"

    move-object/from16 v30, v1

    filled-new-array/range {v25 .. v38}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v9, "ad_encountered_while_opening"

    invoke-virtual {v0, v9, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    # An ad landing page (Play Store or a stock browser) has no close control on
    # the ad side; waiting 60s just burned the round and the next scans ran into
    # the same page, which failed three rounds in a row on 11-08. Pull TeraBox
    # back to the front before continuing to watch.
    iget-object v9, v0, La/t;->a:La/r;

    invoke-static {v9}, Lcom/dualcore/teracookie/Automation;->closeAdLandingPage(Ljava/lang/Object;)V

    # A live Pangle reward ad can also be sitting on the benefits page. Its X is
    # an unlabeled top-right control that the normal close scan skips, and the
    # 60s wait below only looks for the endcard, so three rounds burned here on
    # 11-08. Tap that X when present; harmless when there is nothing to tap.
    iget-object v9, v0, La/t;->a:La/r;

    invoke-static {v9}, Lcom/dualcore/teracookie/Automation;->tapPangleCloseIfPresent(Ljava/lang/Object;)V

    # Before settling in for the 60s wait, use any close control that is already on
    # screen. On 11-09 a Vungle "close-or-skip-button" sat at [970,142]-[1026,198]
    # while three rounds failed; the wait below never taps it because it only looks
    # for the endcard frame.
    iget-object v9, v0, La/t;->a:La/r;

    invoke-static {v9}, Lcom/dualcore/teracookie/Automation;->tapKnownCloseControl(Ljava/lang/Object;)Z

    # No jump here: a close tap only needs to happen once, and the wait below then
    # observes the result. Jumping back to :goto_e re-entered the loop with
    # registers the verifier had not defined on this path (VerifyError on 0.9.72).

    # A leftover ad with no tags at all: on 11-10 an ad_encountered_while_opening
    # screen had nodeCount=24 and candidates="" - TeraBox was showing something, but
    # no node carried a close id, a label, or clickable=true, so tapKnownCloseControl
    # found nothing and the following three rounds failed in 2.5s each with
    # benefit_dialog_unavailable. The helper already owns a guarded Back escape; this
    # path just never called it. It refuses before the watch gate, so it cannot end a
    # paying ad early.
    iget-object v9, v0, La/t;->a:La/r;

    invoke-static {v9}, Lcom/dualcore/teracookie/Automation;->escapeUntaggedAdSurface(Ljava/lang/Object;)Z

    # A full-screen WebView with no control is the other inert surface. run25 hit it:
    # candidates was exactly "android.webkit.WebView clk=true box=0,89-1080,2340", the
    # page body itself, so tapKnownCloseControl tapped the page and nothing changed -
    # four rounds failed inside 12 seconds. isUntaggedSurface cannot help because the
    # WebView IS clickable; this accepts that one case and presses Back, falling back to
    # Home. Both are refused before the watch gate.
    iget-object v9, v0, La/t;->a:La/r;

    invoke-static {v9}, Lcom/dualcore/teracookie/Automation;->escapeWebViewOnlySurface(Ljava/lang/Object;)Z

    :ad_encounter_after_known_close
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    # Observed live (11-07): the NetShort app-open ad shows its close X
    # (tt_video_ad_close_layout) only after the 8s countdown and endcard, about
    # 45s in. Thirty seconds was too short and forced a restart; keep scanning
    # for 60s and tap the real X when it appears.
    const-wide/16 v13, 0xea60

    add-long/2addr v11, v13

    const/4 v1, 0x0

    :goto_e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    cmp-long v9, v13, v11

    if-gez v9, :cond_27

    iget-object v9, v0, La/t;->a:La/r;

    check-cast v9, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v9}, Lcom/dualcore/teracookie/RewardAccessibilityService;->r()Z

    move-result v13

    if-nez v13, :cond_27

    # The ad we ran into may already be finished and showing only its close
    # button ("close-or-skip-button" at [970,142]-[1026,198], seen on 11-09).
    # Tapping it here ends the ad immediately instead of waiting out the 60s
    # window and then failing the following rounds on the same leftover screen.
    invoke-static {v9}, Lcom/dualcore/teracookie/Automation;->tapKnownCloseControl(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :ad_encounter_after_close

    move/from16 v21, v3

    move/from16 v25, v4

    move/from16 v1, v16

    goto/16 :goto_e

    :ad_encounter_after_close
    invoke-virtual {v9}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v13

    invoke-virtual {v0, v13}, La/t;->f(Ljava/util/List;)Z

    move-result v14

    if-nez v14, :cond_14

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    const-string v29, "taps"

    const-string v25, "round"

    const-string v27, "attempt"

    filled-new-array/range {v25 .. v30}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "app_open_ad_gone"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    move/from16 v21, v3

    move/from16 v25, v4

    move/from16 v1, v16

    goto/16 :goto_19

    :cond_14
    iget-object v14, v0, La/t;->d:La/d;

    sget-object v15, La/m;->a:[Ljava/lang/String;

    if-eqz v13, :cond_15

    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_16

    :cond_15
    move/from16 v21, v3

    move/from16 v25, v4

    goto/16 :goto_16

    :cond_16
    if-nez v14, :cond_19

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    move/from16 v10, v16

    :goto_f
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_18

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move/from16 v21, v3

    move-object/from16 v3, v17

    check-cast v3, La/A;

    if-eqz v3, :cond_17

    iget v3, v3, La/A;->k:I

    invoke-static {v10, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    move v10, v3

    :cond_17
    move/from16 v3, v21

    goto :goto_f

    :cond_18
    move/from16 v21, v3

    goto :goto_10

    :cond_19
    move/from16 v21, v3

    iget v10, v14, La/d;->e:I

    :goto_10
    if-nez v14, :cond_1b

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move/from16 v14, v16

    :cond_1a
    :goto_11
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_1c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, La/A;

    if-eqz v15, :cond_1a

    iget v15, v15, La/A;->l:I

    invoke-static {v14, v15}, Ljava/lang/Math;->max(II)I

    move-result v14

    goto :goto_11

    :cond_1b
    iget v14, v14, La/d;->f:I

    :cond_1c
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v15, 0x0

    :goto_12
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_23

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v22, v3

    move-object/from16 v3, v17

    check-cast v3, La/A;

    invoke-static {v3}, La/m;->g(La/A;)Z

    move-result v17

    move/from16 v25, v4

    if-eqz v17, :cond_22

    iget-object v4, v3, La/A;->a:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_22

    sget-object v4, La/m;->o:[Ljava/lang/String;

    invoke-static {v3, v4}, La/m;->o(La/A;[Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_1d

    move/from16 v4, v16

    goto :goto_13

    :cond_1d
    const/4 v4, 0x0

    :goto_13
    if-eqz v4, :cond_1e

    goto :goto_15

    :cond_1e
    sget-object v4, La/m;->k:[Ljava/lang/String;

    invoke-static {v3, v4}, La/m;->q(La/A;[Ljava/lang/String;)I

    move-result v4

    if-gez v4, :cond_20

    sget-object v4, La/m;->l:[Ljava/lang/String;

    invoke-static {v3, v4}, La/m;->o(La/A;[Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_1f

    move/from16 v4, v16

    goto :goto_14

    :cond_1f
    const/4 v4, 0x0

    :goto_14
    if-nez v4, :cond_20

    goto :goto_15

    :cond_20
    const v4, 0x3e19999a    # 0.15f

    invoke-static {v3, v10, v14, v4}, La/m;->n(La/A;IIF)Z

    move-result v4

    if-eqz v4, :cond_22

    invoke-static {v3, v10, v14}, La/m;->k(La/A;II)Z

    move-result v4

    if-nez v4, :cond_21

    goto :goto_15

    :cond_21
    invoke-static {v3, v15, v10}, La/m;->i(La/A;La/A;I)Z

    move-result v4

    if-eqz v4, :cond_22

    move-object v15, v3

    :cond_22
    :goto_15
    move-object/from16 v3, v22

    move/from16 v4, v25

    goto :goto_12

    :cond_23
    move/from16 v25, v4

    goto :goto_17

    :goto_16
    const/4 v15, 0x0

    :goto_17
    if-nez v15, :cond_24

    # Before falling back to the generic matcher, take the exact Pangle X. The
    # generic matcher can miss it (it rejects non-clickable inner images) or pick a
    # neighbouring control, which is why this ad kept sending Back/Home instead of
    # closing on the visible X at [933,145]-[1012,224].
    invoke-static {v13}, Lcom/dualcore/teracookie/Automation;->findPangleCloseNode(La/util/List;)La/A;

    move-result-object v15

    if-nez v15, :cond_24

    iget-object v3, v0, La/t;->d:La/d;

    invoke-static {v13, v3, v2}, La/m;->d(Ljava/util/List;La/d;Ljava/lang/String;)La/A;

    move-result-object v15

    :cond_24
    if-eqz v15, :cond_25

    const/4 v3, 0x2

    if-ge v1, v3, :cond_25

    invoke-virtual {v9, v15}, Lcom/dualcore/teracookie/RewardAccessibilityService;->J(La/A;)Z

    move-result v3

    if-eqz v3, :cond_25

    add-int/lit8 v1, v1, 0x1

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v31

    invoke-virtual {v15}, La/A;->d()Ljava/lang/String;

    move-result-object v35

    iget-object v3, v15, La/A;->c:Ljava/lang/String;

    const-string v30, "tap"

    const-string v34, "label"

    const-string v26, "round"

    const-string v28, "attempt"

    const-string v32, "resourceId"

    move-object/from16 v33, v3

    filled-new-array/range {v26 .. v35}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "app_open_ad_close_tapped"

    invoke-virtual {v0, v4, v3}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_25
    const-wide/16 v13, 0x190

    invoke-virtual {v0, v13, v14}, La/t;->m(J)Z

    move-result v3

    if-nez v3, :cond_26

    :goto_18
    const/4 v1, 0x0

    goto :goto_19

    :cond_26
    move/from16 v3, v21

    move/from16 v4, v25

    goto/16 :goto_e

    :cond_27
    move/from16 v21, v3

    move/from16 v25, v4

    goto :goto_18

    :goto_19
    if-eqz v1, :cond_28

    goto :goto_1a

    :cond_28
    const/4 v3, 0x2

    if-ge v6, v3, :cond_1

    # Give the screen a moment before re-attempting. Without this the next scan
    # hits the same leftover ad screen and three rounds failed within 0.4s on
    # 11-09 (rounds 33-35), ending the batch while ~270 rewards were still owed.
    const-wide/16 v13, 0x7d0

    invoke-virtual {v0, v13, v14}, La/t;->m(J)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual/range {p0 .. p2}, La/t;->c(II)Z

    move-result v1

    if-nez v1, :cond_29

    goto/16 :goto_2

    :cond_29
    add-int/lit8 v6, v6, 0x1

    :cond_2a
    :goto_1a
    move/from16 v4, v25

    goto/16 :goto_35

    :cond_2b
    move/from16 v21, v3

    move/from16 v25, v4

    sget-object v1, La/m;->j:[Ljava/lang/String;

    sget-object v3, La/m;->l:[Ljava/lang/String;

    invoke-static {v9, v1, v3}, La/m;->f(Ljava/util/List;[Ljava/lang/String;[Ljava/lang/String;)La/A;

    move-result-object v1

    if-eqz v1, :cond_2c

    const-string v3, "iv_close"

    invoke-virtual {v1, v3}, La/A;->g(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2c

    iget-object v3, v0, La/t;->a:La/r;

    check-cast v3, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v3, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->J(La/A;)Z

    move-result v3

    if-eqz v3, :cond_2c

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    iget-object v15, v1, La/A;->c:Ljava/lang/String;

    const-string v12, "attempt"

    const-string v14, "resourceId"

    const-string v10, "round"

    filled-new-array/range {v10 .. v15}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "safe_mode_dialog_closed"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    const-wide/16 v13, 0x190

    invoke-virtual {v0, v13, v14}, La/t;->m(J)Z

    move-result v1

    if-nez v1, :cond_2a

    goto/16 :goto_2

    :cond_2c
    const-string v1, "tv_get_success"

    invoke-static {v1, v9}, La/t;->e(Ljava/lang/String;Ljava/util/List;)La/A;

    move-result-object v1

    const-string v3, "tv_get_failed"

    if-nez v1, :cond_2e

    const-string v1, "fl_continue"

    invoke-static {v1, v9}, La/t;->e(Ljava/lang/String;Ljava/util/List;)La/A;

    move-result-object v1

    if-nez v1, :cond_2e

    invoke-static {v3, v9}, La/t;->e(Ljava/lang/String;Ljava/util/List;)La/A;

    move-result-object v1

    if-eqz v1, :cond_2d

    goto :goto_1b

    :cond_2d
    const/4 v1, 0x0

    goto :goto_1c

    :cond_2e
    :goto_1b
    move/from16 v1, v16

    :goto_1c
    if-eqz v1, :cond_37

    invoke-static {v3, v9}, La/t;->e(Ljava/lang/String;Ljava/util/List;)La/A;

    move-result-object v1

    if-eqz v1, :cond_2f

    move/from16 v1, v16

    goto :goto_1d

    :cond_2f
    const/4 v1, 0x0

    :goto_1d
    if-nez v9, :cond_30

    goto :goto_1e

    :cond_30
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_31
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_32

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/A;

    if-eqz v4, :cond_31

    iget-boolean v10, v4, La/A;->h:Z

    if-eqz v10, :cond_31

    invoke-virtual {v4, v3}, La/A;->g(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_31

    sget-object v2, La/m;->j:[Ljava/lang/String;

    sget-object v3, La/m;->l:[Ljava/lang/String;

    invoke-static {v9, v2, v3}, La/m;->f(Ljava/util/List;[Ljava/lang/String;[Ljava/lang/String;)La/A;

    move-result-object v2

    goto :goto_1f

    :cond_32
    :goto_1e
    sget-object v2, La/m;->f:[Ljava/lang/String;

    sget-object v3, La/m;->g:[Ljava/lang/String;

    invoke-static {v9, v2, v3}, La/m;->f(Ljava/util/List;[Ljava/lang/String;[Ljava/lang/String;)La/A;

    move-result-object v2

    if-eqz v2, :cond_33

    goto :goto_1f

    :cond_33
    sget-object v2, La/m;->j:[Ljava/lang/String;

    sget-object v3, La/m;->l:[Ljava/lang/String;

    invoke-static {v9, v2, v3}, La/m;->f(Ljava/util/List;[Ljava/lang/String;[Ljava/lang/String;)La/A;

    move-result-object v2

    :goto_1f
    if-eqz v2, :cond_36

    iget-object v3, v0, La/t;->a:La/r;

    check-cast v3, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v3, v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->J(La/A;)Z

    move-result v2

    if-nez v2, :cond_34

    goto :goto_21

    :cond_34
    if-eqz v1, :cond_35

    iget v2, v0, La/t;->h:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, La/t;->h:I

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    iget v2, v0, La/t;->h:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const-string v11, "attempt"

    const-string v13, "consecutiveRefusals"

    const-string v9, "round"

    filled-new-array/range {v9 .. v14}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "claim_refused"

    invoke-virtual {v0, v3, v2}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    goto :goto_20

    :cond_35
    const/4 v2, 0x0

    iput v2, v0, La/t;->h:I

    :goto_20
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    const-string v11, "attempt"

    const-string v13, "refused"

    const-string v9, "round"

    filled-new-array/range {v9 .. v14}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "claim_dialog_closed"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    const-wide/16 v13, 0x190

    invoke-virtual {v0, v13, v14}, La/t;->m(J)Z

    move-result v1

    if-nez v1, :cond_2a

    goto/16 :goto_2

    :cond_36
    :goto_21
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    const-string v11, "attempt"

    const-string v13, "refused"

    const-string v9, "round"

    filled-new-array/range {v9 .. v14}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "claim_dialog_could_not_be_closed"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    const/16 v18, 0x0

    return v18

    :cond_37
    sget-object v1, La/t;->n:[Ljava/lang/String;

    array-length v3, v1

    const/4 v4, 0x0

    :goto_22
    if-ge v4, v3, :cond_39

    aget-object v10, v1, v4

    iget-object v11, v0, La/t;->a:La/r;

    check-cast v11, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v11, v10}, Lcom/dualcore/teracookie/RewardAccessibilityService;->j(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_38

    const-string v1, "resourceId"

    filled-new-array {v1, v10}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "benefit_opened_by_resource"

    invoke-virtual {v0, v3, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    move/from16 v1, v16

    goto :goto_23

    :cond_38
    add-int/lit8 v4, v4, 0x1

    goto :goto_22

    :cond_39
    iget-object v3, v0, La/t;->a:La/r;

    # Close promo/event dialogs before looking for the chest. MEASURED 2026-12-09:
    # a freshly cleared TeraBox showed "2026을 열어보세요 나의 이야기" over the home
    # screen, the chest was covered, and `tapBonusBag` reported
    # bonus_bag_search_timeout for the whole round. The X of these dialogs has no
    # resource id, so dismissStartupPopup finds it by shape.
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->dismissStartupPopup(Ljava/lang/Object;)Z

    iget-object v3, v0, La/t;->a:La/r;

    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->openBenefitFromGiftCard(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :no_bonus_bag

    const/4 v1, 0x1

    goto :goto_23

    :no_bonus_bag
    const/4 v1, 0x0

    :goto_23
    if-eqz v1, :cond_3a

    const-wide/16 v13, 0x190

    invoke-virtual {v0, v13, v14}, La/t;->m(J)Z

    move-result v1

    if-nez v1, :cond_2a

    goto/16 :goto_2

    :cond_3a
    if-nez v9, :cond_3b

    const/4 v3, 0x0

    goto :goto_25

    :cond_3b
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    const v10, 0x7fffffff

    :cond_3c
    :goto_24
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/A;

    invoke-static {v4}, La/m;->j(La/A;)Z

    move-result v11

    if-nez v11, :cond_3d

    goto :goto_24

    :cond_3d
    sget-object v11, La/m;->i:[Ljava/lang/String;

    invoke-static {v4, v11}, La/m;->c(La/A;[Ljava/lang/String;)I

    move-result v11

    if-ltz v11, :cond_3c

    invoke-static {v4, v11, v3, v10}, La/m;->h(La/A;ILa/A;I)Z

    move-result v12

    if-eqz v12, :cond_3c

    move-object v3, v4

    move v10, v11

    goto :goto_24

    :cond_3e
    :goto_25
    if-eqz v3, :cond_3f

    # Detect the second "취소" popup of this attempt and show a "2-promo" banner for five
    # seconds. Nothing is stopped: the earlier versions halted the run here, but the
    # signal only arrives ~27s after the ad ended, so there was never an ad on screen to
    # inspect. The user asked for the marker only.
    #
    # Counted per ATTEMPT: two popups after one ad, not "one popup in attempt 1 and one
    # in attempt 2", which is two ordinary ads. Measured on 1112-run1: all 37 two-popup
    # attempts had both popups inside one attempt, ~13.8s apart.
    move/from16 v23, p1

    move/from16 v24, p2

    invoke-static/range {v23 .. v24}, Lcom/dualcore/teracookie/Automation;->promoDismissedThisAttempt(II)Z

    move-result v24

    if-eqz v24, :promo_first_of_attempt

    # Second popup of this attempt: mark it and carry on.
    #
    # The old "2-promo" banner is gone (user request, 2026-12-09). The per-ad verdict
    # badge replaces it: it reports whether the ad itself was handled, which the
    # 2-promo marker never did. The counter below still runs because the second
    # popup tells the close path that this attempt is a repeat.
    #
    # Takes no arguments on purpose: the previous form passed the service through the
    # `v23..v24` pair, but v23 holds an Integer at this point and the verifier
    # rejected the class - `register v23 has type Integer but expected Reference
    # java.lang.Object` at 0x5CA. The round number is not needed for the event.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->notePromoBannerOnly()V

    :promo_first_of_attempt
    # Only the "취소" modal is the promo the user means. The same matcher also catches
    # other dismiss buttons ("나중에" was logged in 1112-4). The comparison itself lives in
    # Java (isManualCheckPromoLabel) so a test pins it down - flipping this branch in
    # smali twice already made "취소" skip the whole block, and 1112-5 logged zero
    # target_promo_dismissed across 18 rounds that way.
    #
    # MEASURED 2026-12-09 on the Samsung A55: an MBridge ad was closed at 46.9 s with
    # `approved_ad_close_tapped`, the screen returned, and immediately afterwards a
    # "취소" dialog was tapped (`target_promo_dismissed`) which turned the round into
    # `earned:false`. The ad's own reward panel carries a "취소" button, so tapping
    # every "취소" blindly can cancel the very reward this round just earned. Refuse it
    # while a reward panel or a live reward countdown is on screen.
    iget-object v1, v0, La/t;->a:La/r;

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->promoLooksLikeRewardUi(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :promo_is_reward_ui

    invoke-virtual {v3}, La/A;->d()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->isManualCheckPromoLabel(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :promo_is_reward_ui

    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v1, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->J(La/A;)Z

    move-result v1

    if-eqz v1, :promo_is_reward_ui

    :promo_skip_not_reward

    # Count this modal as dismissed for the current (round, attempt), so the next popup
    # of the same attempt is recognised as the second.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->notePromoDismissedThisAttempt()V

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v3}, La/A;->d()Ljava/lang/String;

    move-result-object v15

    const-string v10, "round"

    const-string v12, "attempt"

    const-string v14, "label"

    filled-new-array/range {v10 .. v15}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "target_promo_dismissed"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    # The old abandonment policy used to return false here to end the round on a second
    # modal. It is gone: the round now continues normally and the only trace of a
    # 2-promo ad is the five-second banner and this log line.

    const-wide/16 v13, 0x190

    invoke-virtual {v0, v13, v14}, La/t;->m(J)Z

    move-result v1

    if-nez v1, :cond_2a

    :cond_3f

    # Reached both from the normal path and from `promo_is_reward_ui`, i.e. when the
    # "취소" was part of a reward panel and was deliberately NOT tapped.
    :promo_is_reward_ui

    const/4 v1, 0x3

    if-ge v5, v1, :cond_40

    sget-object v1, La/m;->a:[Ljava/lang/String;

    sget-object v3, La/m;->b:[Ljava/lang/String;

    invoke-static {v9, v1, v3}, La/m;->f(Ljava/util/List;[Ljava/lang/String;[Ljava/lang/String;)La/A;

    move-result-object v1

    goto :goto_26

    :cond_40
    const/4 v1, 0x0

    :goto_26
    if-eqz v1, :cond_41

    # A dry-run may inspect this candidate but must not dispatch its tap.
    iget-boolean v3, v0, La/t;->b:Z
    if-eqz v3, :benefit_watch_entry_dispatch
    const/4 v0, 0x1
    return v0

    :benefit_watch_entry_dispatch

    iget-object v3, v0, La/t;->a:La/r;

    check-cast v3, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v3, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->J(La/A;)Z

    move-result v3

    if-eqz v3, :cond_41

    add-int/lit8 v5, v5, 0x1

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;

    move-result-object v14

    const-string v9, "round"

    const-string v11, "attempt"

    const-string v13, "label"

    filled-new-array/range {v9 .. v14}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "web_benefit_watch_entry_tapped"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    const-wide/16 v13, 0x190

    invoke-virtual {v0, v13, v14}, La/t;->m(J)Z

    move-result v1

    if-nez v1, :cond_2a

    goto/16 :goto_2

    :cond_41
    invoke-static {v9}, La/m;->r(Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_gold_recovery

    # If TeraBox resumed on the Benefits webview, return to its main screen
    # before considering any generic gift-card entry.
    invoke-static {v9}, La/m;->s(Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_gold_recovery

    const/4 v1, 0x0

    new-array v3, v1, [Ljava/lang/String;

    sget-object v1, La/m;->h:[Ljava/lang/String;

    invoke-static {v9, v3, v1}, La/m;->f(Ljava/util/List;[Ljava/lang/String;[Ljava/lang/String;)La/A;

    move-result-object v1

    if-eqz v1, :cond_42

    iget-object v3, v0, La/t;->a:La/r;

    check-cast v3, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v3, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->J(La/A;)Z

    move-result v3

    if-eqz v3, :cond_42

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;

    move-result-object v15

    const-string v10, "round"

    const-string v12, "attempt"

    const-string v14, "label"

    filled-new-array/range {v10 .. v15}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "web_benefit_entry_tapped"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    const-wide/16 v13, 0x190

    invoke-virtual {v0, v13, v14}, La/t;->m(J)Z

    move-result v1

    if-nez v1, :cond_2a

    goto/16 :goto_2

    :cond_gold_recovery
    if-nez v39, :cond_42

    const/16 v39, 0x1

    invoke-direct {v0}, La/t;->n()Z

    move-result v1

    if-eqz v1, :cond_42

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const-string v10, "round"

    const-string v12, "attempt"

    filled-new-array {v10, v11, v12, v13}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "reward_webview_home_recovery"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    const/16 v16, 0x1

    goto/16 :goto_35

    :cond_42
    if-nez v7, :cond_45

    sget-object v1, La/t;->m:[Ljava/lang/String;

    array-length v3, v1

    const/4 v4, 0x0

    :goto_27
    if-ge v4, v3, :cond_44

    aget-object v15, v1, v4

    iget-object v10, v0, La/t;->a:La/r;

    check-cast v10, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v10, v15}, Lcom/dualcore/teracookie/RewardAccessibilityService;->j(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_43

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const-string v10, "round"

    const-string v12, "attempt"

    const-string v14, "resourceId"

    filled-new-array/range {v10 .. v15}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "home_tab_selected"

    invoke-virtual {v0, v3, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    move/from16 v7, v16

    goto :goto_28

    :cond_43
    add-int/lit8 v4, v4, 0x1

    goto :goto_27

    :cond_44
    :goto_28
    if-eqz v7, :cond_45

    const-wide/16 v13, 0x190

    invoke-virtual {v0, v13, v14}, La/t;->m(J)Z

    move-result v1

    if-nez v1, :cond_2a

    goto/16 :goto_2

    :cond_45
    if-eqz v9, :cond_4d

    iget-object v1, v0, La/t;->d:La/d;

    if-nez v1, :cond_46

    goto/16 :goto_2a

    :cond_46
    iget v3, v1, La/d;->e:I

    iget v1, v1, La/d;->f:I

    if-lez v3, :cond_4d

    if-gtz v1, :cond_47

    goto/16 :goto_2a

    :cond_47
    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    move/from16 v3, v16

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_48
    :goto_29
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/A;

    iget-object v10, v4, La/A;->a:Ljava/lang/String;

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_48

    iget-boolean v10, v4, La/A;->h:Z

    if-eqz v10, :cond_48

    iget-boolean v10, v4, La/A;->f:Z

    if-nez v10, :cond_49

    goto :goto_29

    :cond_49
    invoke-virtual {v4}, La/A;->e()Ljava/lang/String;

    move-result-object v10

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "close"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4a

    goto :goto_29

    :cond_4a
    invoke-virtual {v4}, La/A;->f()I

    move-result v10

    if-lez v10, :cond_48

    invoke-virtual {v4}, La/A;->c()I

    move-result v10

    if-lez v10, :cond_48

    invoke-virtual {v4}, La/A;->f()I

    move-result v10

    if-gt v10, v1, :cond_48

    invoke-virtual {v4}, La/A;->c()I

    move-result v10

    if-le v10, v1, :cond_4b

    goto :goto_29

    :cond_4b
    iget v10, v4, La/A;->m:F

    iget v11, v4, La/A;->n:F

    add-float/2addr v10, v11

    const/high16 v11, 0x40000000    # 2.0f

    div-float/2addr v10, v11

    const/high16 v11, 0x3e800000    # 0.25f

    cmpg-float v10, v10, v11

    if-gez v10, :cond_4c

    goto :goto_29

    :cond_4c
    move-object v12, v4

    goto :goto_2b

    :cond_4d
    :goto_2a
    const/4 v12, 0x0

    :goto_2b
    if-nez v12, :cond_50

    :cond_4e
    :goto_2c
    move/from16 v17, v5

    move/from16 v20, v6

    :cond_4f
    :goto_2d
    const/4 v1, 0x0

    goto/16 :goto_34

    :cond_50
    iget-object v1, v0, La/t;->d:La/d;

    if-nez v1, :cond_51

    const/4 v3, 0x0

    goto :goto_2e

    :cond_51
    iget v3, v1, La/d;->e:I

    :goto_2e
    if-nez v1, :cond_52

    const/4 v1, 0x0

    goto :goto_2f

    :cond_52
    iget v1, v1, La/d;->f:I

    :goto_2f
    if-lez v3, :cond_4e

    if-gtz v1, :cond_53

    goto :goto_2c

    :cond_53
    invoke-virtual {v12}, La/A;->a()I

    move-result v4

    const/16 v20, 0x2

    mul-int/lit8 v4, v4, 0x2

    if-lt v4, v3, :cond_54

    const/4 v4, -0x1

    goto :goto_30

    :cond_54
    const/4 v4, 0x1

    :goto_30
    sget-object v10, La/t;->o:[F

    array-length v11, v10

    const/4 v13, 0x0

    :goto_31
    if-ge v13, v11, :cond_4e

    aget v14, v10, v13

    iget-object v15, v0, La/t;->a:La/r;

    check-cast v15, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v15}, Lcom/dualcore/teracookie/RewardAccessibilityService;->r()Z

    move-result v15

    if-eqz v15, :cond_55

    goto :goto_2c

    :cond_55
    invoke-virtual {v12}, La/A;->a()I

    move-result v15

    move/from16 v17, v5

    int-to-float v5, v4

    mul-float/2addr v5, v14

    move/from16 v19, v4

    invoke-virtual {v12}, La/A;->f()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    add-int/2addr v4, v15

    invoke-virtual {v12}, La/A;->b()I

    move-result v5

    invoke-virtual {v12}, La/A;->c()I

    move-result v15

    int-to-float v15, v15

    mul-float/2addr v15, v14

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    add-int/2addr v15, v5

    if-ltz v4, :cond_56

    if-ltz v15, :cond_56

    if-ge v4, v3, :cond_56

    if-lt v15, v1, :cond_58

    :cond_56
    :goto_32
    move/from16 v22, v1

    move/from16 v20, v6

    :cond_57
    const/16 v16, 0x1

    goto/16 :goto_33

    :cond_58
    iget v5, v12, La/A;->i:I

    if-gt v5, v4, :cond_59

    iget v5, v12, La/A;->k:I

    if-gt v4, v5, :cond_59

    iget v5, v12, La/A;->j:I

    if-gt v5, v15, :cond_59

    iget v5, v12, La/A;->l:I

    if-gt v15, v5, :cond_59

    goto :goto_32

    :cond_59
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    iget-object v5, v12, La/A;->c:Ljava/lang/String;

    move-object/from16 v31, v5

    move/from16 v20, v6

    float-to-double v5, v14

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v33

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v35

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v37

    const-string v30, "badgeResourceId"

    const-string v32, "factor"

    const-string v26, "round"

    const-string v28, "attempt"

    const-string v34, "x"

    const-string v36, "y"

    filled-new-array/range {v26 .. v37}, [Ljava/lang/Object;

    move-result-object v14

    invoke-static {v14}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v14

    move/from16 v22, v1

    const-string v1, "chest_anchor_tap"

    invoke-virtual {v0, v1, v14}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v1, v4, v15, v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4f

    const-wide/16 v14, 0x384

    invoke-virtual {v0, v14, v15}, La/t;->m(J)Z

    move-result v1

    if-nez v1, :cond_5a

    goto/16 :goto_2d

    :cond_5a
    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, La/t;->g(Ljava/util/List;)Z

    move-result v4

    if-eqz v4, :cond_5b

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v31

    const-string v30, "factor"

    const-string v26, "round"

    const-string v28, "attempt"

    filled-new-array/range {v26 .. v31}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "benefit_opened_by_chest_anchor"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    const/4 v1, 0x1

    goto :goto_34

    :cond_5b
    iget-object v4, v0, La/t;->a:La/r;

    check-cast v4, Lcom/dualcore/teracookie/RewardAccessibilityService;

    iget-object v4, v4, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    invoke-static {v4, v1}, La/t;->h(Ljava/lang/String;Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_57

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v31

    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    iget-object v1, v1, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    const-string v26, "round"

    const-string v28, "attempt"

    const-string v30, "factor"

    const-string v32, "windowClass"

    move-object/from16 v33, v1

    filled-new-array/range {v26 .. v33}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v4, "chest_anchor_tap_reverted"

    invoke-virtual {v0, v4, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->t(I)Z

    const-wide/16 v14, 0x384

    invoke-virtual {v0, v14, v15}, La/t;->m(J)Z

    move-result v1

    if-nez v1, :cond_57

    goto/16 :goto_2d

    :goto_33
    add-int/lit8 v13, v13, 0x1

    move/from16 v5, v17

    move/from16 v4, v19

    move/from16 v6, v20

    move/from16 v1, v22

    goto/16 :goto_31

    :goto_34
    if-eqz v1, :cond_5d

    const-wide/16 v13, 0x190

    invoke-virtual {v0, v13, v14}, La/t;->m(J)Z

    move-result v1

    if-nez v1, :cond_5c

    goto/16 :goto_2

    :cond_5c
    move/from16 v5, v17

    move/from16 v6, v20

    move/from16 v4, v25

    const/16 v16, 0x1

    goto :goto_35

    :cond_5d
    invoke-direct {v0}, La/t;->u()Z
    move-result v1
    if-eqz v1, :onboard_skip_try_mission
    goto :onboard_skip_ready

    :onboard_skip_try_mission
    invoke-direct {v0}, La/t;->v()Z
    move-result v1
    if-eqz v1, :onboard_skip_not_applied

    :onboard_skip_ready

    const-wide/16 v13, 0x190
    invoke-virtual {v0, v13, v14}, La/t;->m(J)Z
    move-result v1
    if-nez v1, :onboard_skip_applied
    goto/16 :goto_2

    :onboard_skip_applied
    move/from16 v5, v17
    move/from16 v6, v20
    move/from16 v4, v25
    const/16 v16, 0x1
    goto :goto_35

    :onboard_skip_not_applied
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v31

    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    iget-object v1, v1, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    const-string v30, "step"

    const-string v32, "windowClass"

    const-string v26, "round"

    const-string v28, "attempt"

    const-string v34, "reason"

    const-string v35, "no benefit-entry resource id and no verifiable chest badge anchor"

    move-object/from16 v33, v1

    filled-new-array/range {v26 .. v35}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "benefit_entry_not_visible"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    # This is a SCAN, not a TRY: the try counter is bumped once per failed
    # round on the round_failed path, so a withheld page cannot spend the
    # three-try budget in one attempt. The report below watches tries.

    # Once the count reaches the limit, tell the user in the app that this account
    # cannot progress right now - before the round budget expires - so the screen
    # never looks idle while the helper is stuck on a withheld page.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->benefitEntryFailures()I
    move-result v1
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->shouldReportProgressUnavailable(I)Z
    move-result v1
    if-eqz v1, :benefit_entry_limit_not_reached

    iget-object v1, v0, La/t;->a:La/r;
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->reportProgressUnavailable(Ljava/lang/Object;)V

    :benefit_entry_limit_not_reached

    # The entry was not visible. On a freshly installed TeraBox the rewarded-video
    # entry lives behind the floating chest on the home screen, which opens the
    # "일일 혜택 제공" panel (id=watch "영상 시청 (0/5)"). Try that before anything
    # else - once per round, and only from a confirmed home screen. The result is
    # ignored here on purpose: this scan keeps its existing flow and the next pass
    # finds the panel if the tap landed.
    iget-object v1, v0, La/t;->a:La/r;
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->openBenefitFromGiftCard(Ljava/lang/Object;)Z

    # The benefit scan can fail because an ad is still on screen. Close it here
    # before retrying, otherwise the next scans hit the same screen and three
    # rounds fail in a row within a second (11-09 00:48, rounds 33-35).
    iget-object v1, v0, La/t;->a:La/r;
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->tapKnownCloseControl(Ljava/lang/Object;)Z

    # A blank WebView (10 nodes, no id, no text) swallows the whole screen and never
    # turns into the benefits page; two batches lost three rounds in a row to it on
    # 11-09 (02:07, 02:10). Restart TeraBox immediately instead of scanning a dead
    # page until the step budget runs out.
    iget-object v1, v0, La/t;->a:La/r;
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->restartIfBlankWebView(Ljava/lang/Object;)V

    # A mis-tap on the treasure chest can land on "비밀공간"(SafeBox) or another
    # promo sub-page. Those never contain the benefits entry, so leave at once
    # instead of scanning them for the rest of the round (11-09).
    iget-object v1, v0, La/t;->a:La/r;
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->escapeWrongTeraPage(Ljava/lang/Object;)Z

    # Same screen three times in a row means nothing here can dismiss it (a stuck
    # "Confirm to close?" dialog did exactly that on 11-09 and ended a batch with
    # 283 rewards owed). Reset the host once instead of failing again.
    iget-object v1, v0, La/t;->a:La/r;
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->resetHostIfStuck(Ljava/lang/Object;)V

    # The page never showed the benefit entry. One cause is a Play Store page left
    # inside TeraBox's WebView after the store was force-stopped: the 18:39:53 case
    # reached ad_encountered, but a page reached through this path would otherwise
    # never be checked. Press Back for it here too.
    iget-object v1, v0, La/t;->a:La/r;
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->escapeHostedStorePage(Ljava/lang/Object;)Z

    # The wrong page was left. Do not jump to :goto_0 here: that label expects the
    # step counter in v3 and the verifier rejects this path's register types
    # (VerifyError on 0.9.66). Falling through just retries on the next scan.
    # This build's home screen has no benefits entry: the daily-benefits page is
    # only reachable through the avatar menu ("Gold 센터"). Measured 2026-12-08:
    # tapping the old "기프트카드" candidate opened the share-link verifier instead
    # and the round never started an ad. Open the Gold Centre first; if that
    # succeeds the next scan finds the page and steps 1..13 stop repeating.
    #
    # But on TeraBox 3.12.1 the Gold Centre is the EXCHANGE CATALOGUE (나의 Gold /
    # 상품 교환), which has no reward-video entry at all - verified on all three
    # accounts including one at 0/200. When that catalogue is on screen there is
    # nothing to find, so report it once and stop burning ~14 s per scan.
    iget-object v1, v0, La/t;->a:La/r;
    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;
    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v1
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->isGoldExchangeCatalogue(Ljava/util/List;)Z
    move-result v1
    if-eqz v1, :benefits_page_absent

    iget-object v1, v0, La/t;->a:La/r;
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->openBenefitFromGiftCard(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :gold_centre_not_opened

    # The page was just opened; re-scan on the next pass instead of spending this
    # one on a tree that is still mid-transition.
    goto :benefit_scan_no_restart

    :benefits_page_absent
    # Report once per round that this build offers no benefits page. Only the
    # detection is kept: the scan loop's exit is driven by the step counter in the
    # caller and an earlier attempt to force it here (const v13/v21) did not shorten
    # the loop in live testing, so it is not claimed to.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->noteGoldExchangeCatalogueSeen()Z

    # The Gold centre on this build is the exchange catalogue, not the reward panel.
    # MEASURED 2026-12-09 with a fresh TeraBox install: the rewarded-video entry is
    # behind the floating treasure chest on the HOME screen, which opens the
    # "일일 혜택 제공" panel with id=watch "영상 시청 (0/5)". Tap it once per round
    # instead of leaving the run with nothing to press. The result is ignored: the
    # next scan finds the panel if the tap landed.
    iget-object v1, v0, La/t;->a:La/r;
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->openBenefitFromGiftCard(Ljava/lang/Object;)Z

    :benefits_absent_already_noted

    :gold_centre_not_opened
    # A newly added account opens the benefits page on the Gold centre (daily
    # check-in) instead of the panel with the watch button. Claim the check-in,
    # dismiss its dialog and tap the video entry; that reaches the panel without
    # restarting anything. Tried once per round and before the restart below,
    # because a restart only lands on the same page again.
    iget-object v1, v0, La/t;->a:La/r;
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->openBenefitFromGiftCard(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :benefit_scan_no_restart

    # TeraBox can sit on another page (the Gold center) where the benefits entry
    # never appears. After enough failed scans, restart TeraBox once so the next
    # scans start from its home screen. Only v1 is touched here: every other
    # register in this method is still live. restartHost logs the event itself.
    invoke-static/range {v21 .. v21}, Lcom/dualcore/teracookie/Automation;->shouldRestartHostForBenefits(I)Z
    move-result v1
    if-eqz v1, :benefit_scan_no_restart

    iget-object v1, v0, La/t;->a:La/r;
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->restartHost(Ljava/lang/Object;)V

    :benefit_scan_no_restart
    if-nez v8, :cond_5e

    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v1, v2, v9}, Lcom/dualcore/teracookie/RewardAccessibilityService;->n(Ljava/lang/String;Ljava/util/List;)V

    const/4 v8, 0x1

    :cond_5e
    const-wide/16 v13, 0x190

    invoke-virtual {v0, v13, v14}, La/t;->m(J)Z

    move-result v1

    if-nez v1, :cond_5c

    goto/16 :goto_2

    :goto_35
    add-int/lit8 v3, v21, 0x1

    move/from16 v1, v16

    goto/16 :goto_0

    :goto_36
    return v18
.end method

.method private final dismissCheckinSuccessDialog(Ljava/util/List;)I
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :checkin_dialog_none

    iget-object v2, v0, La/t;->a:La/r;

    check-cast v2, Lcom/dualcore/teracookie/RewardAccessibilityService;

    iget-object v3, v2, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    const-string v4, "com.dubox.drive"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :checkin_dialog_none

    const/4 v5, 0x0

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :checkin_title_scan
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :checkin_title_scan_done

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La/A;

    invoke-virtual {v6}, La/A;->d()Ljava/lang/String;

    move-result-object v7

    const-string v8, "출석체크 성공"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :checkin_title_scan

    move-object v5, v6

    :checkin_title_scan_done
    if-eqz v5, :checkin_dialog_reset_none

    iget v6, v0, La/t;->checkinCloseAttempts:I

    const/4 v7, 0x2

    if-ge v6, v7, :checkin_dialog_retry_limit

    iget v7, v5, La/A;->k:I

    iget v8, v5, La/A;->j:I

    const/4 v13, 0x0

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :checkin_close_scan
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :checkin_close_scan_done

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, La/A;

    iget-boolean v14, v10, La/A;->g:Z

    if-eqz v14, :checkin_close_scan

    iget-boolean v14, v10, La/A;->h:Z

    if-eqz v14, :checkin_close_scan

    iget-object v11, v10, La/A;->b:Ljava/lang/String;

    const-string v12, "android.widget.TextView"

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :checkin_close_class_ok

    const-string v12, "android.widget.Image"

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :checkin_close_class_ok

    const-string v12, "android.widget.ImageView"

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :checkin_close_scan

    :checkin_close_class_ok
    invoke-virtual {v10}, La/A;->d()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :checkin_close_label_ok

    const-string v14, "X"

    invoke-virtual {v14, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :checkin_close_label_ok

    const-string v14, "×"

    invoke-virtual {v14, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :checkin_close_scan

    :checkin_close_label_ok
    iget v14, v10, La/A;->k:I

    add-int/lit8 v15, v7, -0x19

    if-lt v14, v15, :checkin_close_scan

    add-int/lit8 v15, v7, 0xa

    if-gt v14, v15, :checkin_close_scan

    iget v14, v10, La/A;->i:I

    add-int/lit16 v15, v7, -0x82

    if-lt v14, v15, :checkin_close_scan

    add-int/lit8 v15, v7, -0x14

    if-gt v14, v15, :checkin_close_scan

    iget v14, v10, La/A;->j:I

    add-int/lit16 v15, v8, -0xbe

    if-lt v14, v15, :checkin_close_scan

    add-int/lit8 v15, v8, -0x14

    if-gt v14, v15, :checkin_close_scan

    invoke-virtual {v10}, La/A;->f()I

    move-result v14

    const/16 v15, 0x1e

    if-lt v14, v15, :checkin_close_scan

    const/16 v15, 0x6e

    if-gt v14, v15, :checkin_close_scan

    invoke-virtual {v10}, La/A;->c()I

    move-result v14

    const/16 v15, 0x1e

    if-lt v14, v15, :checkin_close_scan

    const/16 v15, 0x6e

    if-gt v14, v15, :checkin_close_scan

    move-object v13, v10

    goto :checkin_close_scan_done

    :checkin_close_scan_done
    if-eqz v13, :checkin_close_target_missing

    add-int/lit8 v6, v6, 0x1

    iput v6, v0, La/t;->checkinCloseAttempts:I

    invoke-virtual {v2, v13}, Lcom/dualcore/teracookie/RewardAccessibilityService;->J(La/A;)Z

    move-result v14

    move v3, v14

    const-string v5, "checkin_success_dialog_close_attempted"

    invoke-direct {v0, v5, v3}, La/t;->logCheckinClose(Ljava/lang/String;Z)V

    if-eqz v3, :checkin_close_dispatch_failed

    const-wide/16 v20, 0x320

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v21}, La/t;->m(J)Z

    move-result v4

    if-nez v4, :checkin_close_verify

    const/4 v4, 0x3

    return v4

    :checkin_close_verify
    iget-object v2, v0, La/t;->a:La/r;

    check-cast v2, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, La/t;->checkinSuccessTitleVisible(Ljava/util/List;)Z

    move-result v4

    if-nez v4, :checkin_close_unverified

    const/4 v5, 0x0

    iput v5, v0, La/t;->checkinCloseAttempts:I

    const-string v5, "checkin_success_dialog_closed"

    invoke-direct {v0, v5, v3}, La/t;->logCheckinClose(Ljava/lang/String;Z)V

    const/4 v4, 0x1

    return v4

    :checkin_close_unverified
    const-string v5, "checkin_success_dialog_close_unverified"

    invoke-direct {v0, v5, v3}, La/t;->logCheckinClose(Ljava/lang/String;Z)V

    iget v6, v0, La/t;->checkinCloseAttempts:I

    const/4 v7, 0x2

    if-ge v6, v7, :checkin_close_retry_exhausted

    const/4 v4, 0x2

    return v4

    :checkin_close_retry_exhausted
    const/4 v4, 0x3

    return v4

    :checkin_close_dispatch_failed
    iget v6, v0, La/t;->checkinCloseAttempts:I

    const/4 v7, 0x2

    if-ge v6, v7, :checkin_close_dispatch_exhausted

    const/4 v4, 0x2

    return v4

    :checkin_close_dispatch_exhausted
    const/4 v4, 0x3

    return v4

    :checkin_close_target_missing
    const-string v5, "checkin_success_dialog_close_target_missing"

    const/4 v3, 0x0

    invoke-direct {v0, v5, v3}, La/t;->logCheckinClose(Ljava/lang/String;Z)V

    const/4 v4, 0x3

    return v4

    :checkin_dialog_retry_limit
    const-string v5, "checkin_success_dialog_close_retry_limit"

    const/4 v3, 0x0

    invoke-direct {v0, v5, v3}, La/t;->logCheckinClose(Ljava/lang/String;Z)V

    const/4 v4, 0x3

    return v4

    :checkin_dialog_reset_none
    const/4 v6, 0x0

    iput v6, v0, La/t;->checkinCloseAttempts:I

    :checkin_dialog_none
    const/4 v4, 0x0

    return v4
.end method

.method private static checkinSuccessTitleVisible(Ljava/util/List;)Z
    .locals 5

    if-eqz p0, :checkin_title_not_visible

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :checkin_title_verify_scan
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :checkin_title_not_visible

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;

    move-result-object v2

    const-string v3, "출석체크 성공"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :checkin_title_verify_scan

    const/4 v4, 0x1

    return v4

    :checkin_title_not_visible
    const/4 v4, 0x0

    return v4
.end method

.method private final logCheckinClose(Ljava/lang/String;Z)V
    .locals 6

    const-string v0, "round"

    iget v1, p0, La/t;->currentRound:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "attempt"

    iget v3, p0, La/t;->currentAttempt:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "dispatchAccepted"

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public final l()V
    # v84..v87 reserved for safe /range bridges to Java diagnostics/helpers.
    .locals 88

    move-object/from16 v0, p0

    const/16 v63, 0x0

    const/16 v78, 0x0

    const-wide/16 v79, 0x0

    const-string v1, "com.dubox.drive"
    # Preserve a typed package constant; v1 is reused across multiple verifier paths.
    const-string v83, "com.dubox.drive"

    iget-object v2, v0, La/t;->a:La/r;

    check-cast v2, Lcom/dualcore/teracookie/RewardAccessibilityService;


    invoke-virtual {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->r()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_33

    :cond_0
    const-string v2, "package"

    const-string v3, "TeraBox 3.12.1 is required; found "

    iget v9, v0, La/t;->e:I

    iget-object v10, v0, La/t;->a:La/r;

    move-object v4, v10

    check-cast v4, Lcom/dualcore/teracookie/RewardAccessibilityService;

    iget-boolean v7, v0, La/t;->b:Z

    const/4 v8, 0x0

    const-string v6, "Verifying TeraBox version"

    const/4 v5, 0x4

    invoke-virtual/range {v4 .. v9}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    :try_start_0
    move-object v5, v10

    check-cast v5, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x21

    const/4 v8, 0x0

    if-lt v6, v7, :cond_1

    invoke-static {}, La/o;->b()Landroid/content/pm/PackageManager$PackageInfoFlags;

    move-result-object v6

    invoke-static {v5, v6}, La/o;->a(Landroid/content/pm/PackageManager;Landroid/content/pm/PackageManager$PackageInfoFlags;)Landroid/content/pm/PackageInfo;

    move-result-object v5

    goto :goto_0

    :catch_0
    nop

    const/16 v12, 0xf

    goto/16 :goto_32

    :cond_1
    invoke-virtual {v5, v1, v8}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v5

    :goto_0
    iget-object v5, v5, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v6, ""

    if-nez v5, :cond_2

    move-object v5, v6

    goto :goto_1

    :cond_2
    :try_start_1
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    :goto_1
    const-string v7, "3.12.1"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5c

    const-string v3, "target_verified"

    const-string v7, "version"

    filled-new-array {v2, v1, v7, v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    iget-object v2, v0, La/t;->a:La/r;

    check-cast v2, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, La/d;->b(Landroid/content/Context;)La/d;

    move-result-object v2

    iput-object v2, v0, La/t;->d:La/d;

    iget v3, v2, La/d;->h:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_3

    const-string v3, "landscape"

    :goto_2
    move-object v14, v3

    goto :goto_3

    :cond_3
    const-string v3, "portrait"

    goto :goto_2

    :goto_3
    iget v2, v2, La/d;->e:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    iget-object v2, v0, La/t;->d:La/d;

    iget v2, v2, La/d;->f:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    iget-object v2, v0, La/t;->d:La/d;

    iget v2, v2, La/d;->m:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v20

    const-string v17, "height"

    const-string v19, "fallbackConfidence"

    const-string v13, "orientation"

    const-string v15, "width"

    filled-new-array/range {v13 .. v20}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "device_profile"

    invoke-virtual {v0, v3, v2}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    iget-object v2, v0, La/t;->a:La/r;

    check-cast v2, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->r()Z

    move-result v2

    if-eqz v2, :cond_4

    goto/16 :goto_33

    :cond_4
    iget-object v2, v0, La/t;->a:La/r;

    iget-boolean v3, v0, La/t;->b:Z

    iget v5, v0, La/t;->e:I

    move-object v13, v2

    check-cast v13, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const-string v15, "Launching TeraBox"

    const/16 v17, 0x0

    const/16 v19, 0x5

    move/from16 v16, v3

    move/from16 v18, v5

    move/from16 v14, v19

    invoke-virtual/range {v13 .. v18}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    iget-object v2, v0, La/t;->a:La/r;

    check-cast v2, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->r()Z

    move-result v2

    if-eqz v2, :cond_5

    goto/16 :goto_33

    :cond_5
    iget-object v2, v0, La/t;->a:La/r;

    check-cast v2, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v3

    if-nez v3, :cond_6

    move v2, v8

    goto :goto_4

    :cond_6
    invoke-static {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->s(Landroid/content/Context;)Z

    move-result v2

    :goto_4
    if-eqz v2, :cond_7

    # 0.9.195: preserve the original five-second post-launch settle before
    # entering benefits. A just-switched account showed its storage line in
    # 0.46s but the benefits page was not ready, losing the first round.
    const-wide/16 v2, 0x1388
    invoke-virtual {v0, v2, v3}, La/t;->m(J)Z

    move-result v2

    if-nez v2, :cond_8

    :cond_7
    const/16 v12, 0xf

    goto/16 :goto_31

    :cond_8
    # TeraBox has just been launched and given five seconds to settle, so its home
    # screen is up - the only place the storage line ("7684GB/8024GB") is readable,
    # and that line is what tells the three accounts apart. The per-round snapshot
    # runs on the benefits page where the line is absent, so without this the round
    # counter stayed attached to whichever account was recorded last. Once per run.
    iget-object v2, v0, La/t;->a:La/r;

    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->prepareRun(Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, La/t;->f:J

    move v3, v8

    const/4 v15, 0x1

    :goto_5
    iget v5, v0, La/t;->c:I

    iget v12, v0, La/t;->e:I

    const-string v7, "run_cancelled"

    const-string v10, "completedRounds"

    const-string v11, ")"

    const-string v13, "/"

    const-string v14, "round"

    # Count only rewarded rounds (La/t;->e) against the target (La/t;->c),
    # so failed rounds do not consume the 200-round budget.
    if-ge v12, v5, :cond_5a

    iget-object v5, v0, La/t;->a:La/r;

    check-cast v5, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->r()Z

    move-result v5

    if-nez v5, :cond_5a

    move-object v5, v13

    iput v15, v0, La/t;->currentRound:I

    # A NEW round begins here, so clear the per-round ad tally the verdict badge
    # reports. It must NOT live in l(): that runs once per ATTEMPT, which reset the
    # tally between attempt 1 and attempt 2 and made every badge read attempt:1.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetAdsThisRound()V

    # Start the total two-minute wall-clock deadline for this round.
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    iput-wide v12, v0, La/t;->p:J

    iget-wide v12, v0, La/t;->f:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    const-wide/16 v25, 0x0

    cmp-long v18, v12, v25

    const-wide/32 v27, 0x1d4c0

    if-lez v18, :cond_9

    sub-long v16, v16, v12

    cmp-long v12, v16, v27

    if-ltz v12, :cond_9

    const/4 v12, 0x1

    goto :goto_6

    :cond_9
    move v12, v8

    :goto_6
    const-string v13, ", \uc9c4\ud589 "

    const-string v9, "\ud68c"

    move-object v8, v14

    if-eqz v12, :cond_e

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v7, v0, La/t;->f:J

    sub-long/2addr v3, v7

    iget-object v1, v0, La/t;->g:La/s;

    if-nez v1, :cond_a

    move-object v1, v6

    goto :goto_7

    :cond_a
    invoke-virtual {v1}, La/s;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_7
    iget-object v5, v0, La/t;->g:La/s;

    if-eqz v5, :cond_b

    iget v7, v5, La/s;->b:I

    if-lez v7, :cond_b

    iget v5, v5, La/s;->a:I

    if-lt v5, v7, :cond_b

    const/4 v8, 0x1

    goto :goto_8

    :cond_b
    const/4 v8, 0x0

    :goto_8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    invoke-static {v10, v11}, Ljava/lang/Math;->round(D)J

    move-result-wide v10

    move/from16 v17, v15

    const-wide/16 v14, 0x1

    invoke-static {v14, v15, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    invoke-virtual {v2, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "\ubd84 \uc774\uc0c1 \uc0c8 \uad11\uace0\uac00 \ub098\uc624\uc9c0 \uc54a\uc544 \uc790\ub3d9 \uc885\ub8cc\ud588\uc2b5\ub2c8\ub2e4. \uc644\ub8cc "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v0, La/t;->e:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_c

    move-object v5, v6

    goto :goto_9

    :cond_c
    invoke-virtual {v13, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_9
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v8, :cond_d

    const-string v6, " (\uc77c\uc77c \ucd5c\ub300 \ub3c4\ub2ec)"

    :cond_d
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "."

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    iget v2, v0, La/t;->e:I

    iget-object v5, v0, La/t;->a:La/r;

    move-object v13, v5

    check-cast v13, Lcom/dualcore/teracookie/RewardAccessibilityService;

    iget-boolean v5, v0, La/t;->b:Z

    move/from16 v18, v2

    move/from16 v16, v5

    const/16 v14, 0xd

    invoke-virtual/range {v13 .. v18}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v32

    invoke-static/range {v27 .. v28}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v34

    iget v2, v0, La/t;->e:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v36

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v40

    const-string v33, "idleTimeoutMs"

    const-string v35, "completedRounds"

    const-string v29, "round"

    const-string v31, "idleMs"

    const-string v37, "progress"

    const-string v39, "progressAtMax"

    move-object/from16 v38, v1

    filled-new-array/range {v29 .. v40}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "run_stopped_no_ads"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void

    :cond_e
    move/from16 v17, v15

    const/16 v12, 0xd

    invoke-virtual {v0}, La/t;->i()V

    iget-object v14, v0, La/t;->a:La/r;

    iget-boolean v15, v0, La/t;->b:Z

    iget v12, v0, La/t;->e:I

    move-object/from16 v18, v14

    check-cast v18, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const-string v20, "Opening daily benefits"

    move/from16 v23, v12

    move/from16 v21, v15

    move/from16 v22, v17

    invoke-virtual/range {v18 .. v23}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    move/from16 v15, v22

    const/4 v12, 0x1

    # Attempt budget for this round. v4 still holds 0x2 from the orientation check
    # earlier in this method, where it is compared against La/d;->h. Overwriting it
    # here keeps that comparison untouched while raising the round's attempt cap from
    # 2 to 3: an attempt-2 blip used to end the round even though the load-failure
    # guard had just fired and another retry would have helped (run26 round 21:
    # ad_load_failed_retrying watchedMs:2332 followed straight by round_failed).
    const/4 v4, 0x3

    :goto_a
    if-gt v12, v4, :cond_51

    iget-object v14, v0, La/t;->a:La/r;

    check-cast v14, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v14}, Lcom/dualcore/teracookie/RewardAccessibilityService;->r()Z

    move-result v14

    if-nez v14, :cond_51

    invoke-virtual {v0, v15, v12}, La/t;->j(II)Z

    move-result v14

    const-string v2, "attempt"

    if-nez v14, :cond_f

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v8, v14, v2, v4}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "benefit_dialog_unavailable"

    invoke-virtual {v0, v4, v2}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    # An EMPTY accessibility tree is not a failed benefits page - the framework
    # has not filled the tree yet. Measured live 2026-12-04 12:20:19-12:20:26:
    # all three attempts reported nodeCount=0 and firstPackage="" 2.4s apart, so
    # the round failed without one real look; the next round found the page at
    # once. Wait for a tree before spending the attempt.
    #
    # v84..v87 are the reserved /range bridge registers in this method. Using
    # v4/v5 here instead broke verification: `move-object/from16 v44, v5` below
    # expects v5 to stay a reference, and `move-result-wide v4` had made it wide
    # (VerifyError "copy-reference v44<-v5 type=Conflict" on 0.9.253).
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->lastBenefitsTreeWasEmpty()Z

    move-result v84

    if-nez v84, :benefits_tree_ok

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->emptyTreeRetryMs()J

    move-result-wide v84

    # v84 is past v15, so the pair must travel through the /range form.
    invoke-static/range {v84 .. v85}, Lcom/dualcore/teracookie/Automation;->awaitBenefitsTree(J)Z

    goto :benefits_tree_settled

    # Non-empty tree, but still not a readable benefits page. Measured live
    # 0.9.310, 2026-12-07 04:19:43: round 201 completed and three attempts of
    # round 202 each read a 154-node post-claim screen 33-45 ms apart, never
    # reaching `resource_clicked watch`, so the round failed 73 ms after the
    # previous one credited. Rounds 203 and 204 failed the same way and the run
    # ended, handing over an account that still had 101 rounds of allowance.
    # Every healthy transition in that run took 414-457 ms, so the page simply
    # had not redrawn yet; pause instead of hammering it.
    :benefits_tree_ok
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->pauseBeforeBenefitsRetry()V

    :benefits_tree_settled
    # This is an inner scan, not a try: the try counter is bumped once per
    # failed round on the round_failed path, so a round's three inner attempts
    # cannot spend the three-try budget.

    nop

    move/from16 v23, v3

    move-object/from16 v44, v5

    move-object/from16 v31, v6

    move-object/from16 v49, v7

    const-string v38, "\ud68c"

    const-string v43, "completedRounds"

    move-object/from16 v37, v13

    goto/16 :goto_2a

    :cond_f
    iget-object v4, v0, La/t;->a:La/r;

    iget-boolean v14, v0, La/t;->b:Z

    move/from16 v23, v3

    iget v3, v0, La/t;->e:I

    check-cast v4, Lcom/dualcore/teracookie/RewardAccessibilityService;

    move/from16 v17, v15

    const-string v15, "Reading current reward progress"

    move/from16 v16, v14

    const/16 v18, 0x4

    const/4 v14, 0x6

    move/from16 v62, v18

    move/from16 v18, v3

    move/from16 v3, v62

    move-object/from16 v62, v13

    move-object v13, v4

    move-object/from16 v4, v62

    invoke-virtual/range {v13 .. v18}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    iget-object v13, v0, La/t;->a:La/r;

    check-cast v13, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v13}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v13

    invoke-static {v13}, La/t;->k(Ljava/util/List;)La/s;

    move-result-object v14

    sget-object v15, La/m;->d:[Ljava/lang/String;

    sget-object v3, La/m;->e:[Ljava/lang/String;

    invoke-static {v13, v15, v3}, La/m;->f(Ljava/util/List;[Ljava/lang/String;[Ljava/lang/String;)La/A;

    move-result-object v3

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v32

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v34

    if-nez v14, :cond_10

    move-object/from16 v36, v6

    goto :goto_b

    :cond_10
    invoke-virtual {v14}, La/s;->toString()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v36, v15

    :goto_b
    if-nez v3, :cond_11

    move-object/from16 v38, v6

    goto :goto_c

    :cond_11
    invoke-virtual {v3}, La/A;->d()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v38, v3

    :goto_c
    const-string v31, "round"

    const-string v33, "attempt"

    const-string v35, "progress"

    const-string v37, "gold"

    filled-new-array/range {v31 .. v38}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v15, "progress_before"

    invoke-virtual {v0, v15, v3}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    # Sync lagging local counter up to TeraBox's live stage reading right at start.
    iget-object v1, v0, La/t;->a:La/r;

    move-object/from16 v84, v1

    move-object/from16 v85, v36

    invoke-static/range {v84 .. v85}, Lcom/dualcore/teracookie/Automation;->syncProgressOnStart(Ljava/lang/Object;Ljava/lang/String;)V

    # A round's promo counter must start at its FIRST attempt. Clearing it only at
    # round end (round_complete / round_failed) carried the previous round's count across
    # the boundary: run36 logged target_promo_dismissed for round 14 while the abandonment
    # event still said round 13, because round 13's counter had survived. Resetting here,
    # where the round and attempt are known, ties each event to the round that produced it.
    # v12 is the attempt counter and v1 is free at this point.
    const/4 v1, 0x1

    if-ne v12, v1, :promo_reset_done

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetPromoCount()V

    # Same place, same reason: the load-failure retry allowance is per round, and a new
    # round must start with it full or a long run would run out for good.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetLoadRetryBudget()V

    :promo_reset_done

    # Pair the live Gold text in v38 with this service, never a previous log entry.
    iget-object v3, v0, La/t;->a:La/r;
    move-object/from16 v37, v3
    invoke-static/range {v37 .. v38}, Lcom/dualcore/teracookie/Automation;->rememberAccountSnapshotSafe(Ljava/lang/Object;Ljava/lang/Object;)V

    if-nez v14, :cond_12

    # No progress counter. If the benefits page shows only claimed tiers the
    # daily allowance is used up, so mark it and stop instead of retrying.
    iget-object v3, v0, La/t;->a:La/r;
    check-cast v3, Lcom/dualcore/teracookie/RewardAccessibilityService;
    invoke-virtual {v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v3
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->dailyRewardUsedUp(Ljava/util/List;)Z
    move-result v3
    if-eqz v3, :daily_reward_check_done
    const/4 v3, 0x1
    iput-boolean v3, v0, La/t;->dailyRewardDone:Z

    :daily_reward_check_done
    # No progress counter on the page. 0.9.311 added the retry pause only to the
    # `benefit_dialog_unavailable` branch, which does not cover this path: on
    # 2026-12-08 11:26:46 round 117 credited and the next round read the SAME
    # post-claim screen, then spent three attempts 39/44/36 ms apart and failed.
    # Rounds 118 and 119 repeated it, ending the run at 11:26:47 with 158 rounds
    # of allowance left (account_spent_snapshot progress="" counted=116).
    #
    #   :cond_12 progress="" -> dailyRewardUsedUp() -> :goto_2a (attempt++) -> :goto_a
    #
    # so the pause belongs here too. It is safe on every caller: this branch is
    # only reached when the page showed no readable N/M counter, i.e. the page is
    # not a usable benefits page yet. A round that does have a counter goes to
    # :cond_12 and pays nothing extra.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->pauseBeforeBenefitsRetry()V

    nop

    move-object/from16 v37, v4

    move-object/from16 v44, v5

    move-object/from16 v31, v6

    move-object/from16 v49, v7

    const-string v38, "\ud68c"

    const-string v43, "completedRounds"

    move/from16 v15, v17

    goto/16 :goto_2a

    :cond_12
    iput-object v14, v0, La/t;->g:La/s;

    iget-boolean v3, v0, La/t;->b:Z

    if-eqz v3, :cond_13

    nop

    move-object/from16 v37, v4

    move-object/from16 v44, v5

    move-object/from16 v31, v6

    move-object/from16 v49, v7

    const-string v38, "\ud68c"

    const-string v43, "completedRounds"

    move/from16 v15, v17

    const/4 v1, 0x2

    :goto_d
    const/4 v7, 0x2

    goto/16 :goto_2b

    :cond_13
    # Safety checks must never tap the rewarded-video entry. If progress could not be
    # verified, report the limitation and finish before any ad-start action.
    iget-boolean v3, v0, La/t;->b:Z
    if-eqz v3, :dry_run_progress_unavailable_normal
    invoke-direct {v0}, La/t;->finishDryRunNoVideo()V
    return-void

    :dry_run_progress_unavailable_normal
    iget-object v3, v0, La/t;->a:La/r;

    iget v15, v0, La/t;->e:I

    check-cast v3, Lcom/dualcore/teracookie/RewardAccessibilityService;

    move/from16 v18, v15

    const-string v15, "Starting an in-app rewarded video"

    const/16 v16, 0x0

    move-object/from16 v31, v14

    const/4 v14, 0x7

    move-object/from16 v62, v13

    move-object v13, v3

    move-object/from16 v3, v62

    move-object/from16 v62, v31

    move-object/from16 v31, v6

    move-object/from16 v6, v62

    invoke-virtual/range {v13 .. v18}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    invoke-static {v3}, La/t;->g(Ljava/util/List;)Z

    move-result v13

    if-nez v13, :cond_15

    :cond_14
    nop

    move-object/from16 v37, v4

    move-object/from16 v44, v5

    move-object/from16 v49, v7

    const-string v38, "\ud68c"

    const-string v43, "completedRounds"

    move/from16 v15, v17

    goto/16 :goto_29

    :cond_15
    iget-object v13, v0, La/t;->a:La/r;

    check-cast v13, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const-string v14, "watch"

    invoke-virtual {v13, v14}, Lcom/dualcore/teracookie/RewardAccessibilityService;->j(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_16

    goto :goto_e

    :cond_16
    sget-object v14, La/m;->a:[Ljava/lang/String;

    sget-object v15, La/m;->b:[Ljava/lang/String;

    invoke-static {v3, v14, v15}, La/m;->f(Ljava/util/List;[Ljava/lang/String;[Ljava/lang/String;)La/A;

    move-result-object v3

    if-eqz v3, :cond_14

    invoke-virtual {v13, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->J(La/A;)Z

    move-result v3

    if-eqz v3, :cond_14

    :goto_e
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    filled-new-array {v8, v3, v2, v13}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v13, "watch_requested"

    invoke-virtual {v0, v13, v3}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    # Remember the tap time so the ad load latency can be measured when the ad
    # actually starts (or when the attempt is scored NOT_STARTED).
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->noteWatchRequested()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    # How long to wait for the ad to actually appear after tapping watch.
    #
    # History: 10s, cut to 6s from a 242-start sample, restored to 10s after
    # 0.9.259 caught a real ad that took ~8s. Measured again on 0.9.291 over 140
    # real starts (live log, 3.3h):
    #
    #     p50 = 0 s   p90 = 1 s   max = 6 s     starts over 2 s: 0
    #
    # while NOT_STARTED paid the full window 29 times: 296 s wasted on a single
    # run. A fixed 10s is therefore wrong in both directions - it costs 10s per
    # no-fill, yet must stay long enough for a rare slow creative.
    #
    # The window is adaptive: Automation.adLoadingWindowMs() returns 4s normally
    # and 10s after a start that recently needed longer. The window is a ceiling,
    # so f() still returns the moment an ad surface appears (normally <1s).
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->adLoadingWindowMs()J

    move-result-wide v15

    add-long/2addr v13, v15

    :goto_f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    cmp-long v3, v15, v13

    const/4 v15, 0x5

    if-gez v3, :cond_44

    iget-object v3, v0, La/t;->a:La/r;

    check-cast v3, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->r()Z

    move-result v3

    if-nez v3, :cond_44

    iget-object v3, v0, La/t;->a:La/r;

    check-cast v3, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v0, v3}, La/t;->f(Ljava/util/List;)Z

    move-result v3

    if-eqz v3, :cond_42

    iget-object v3, v0, La/t;->a:La/r;

    iget v13, v0, La/t;->e:I

    check-cast v3, Lcom/dualcore/teracookie/RewardAccessibilityService;

    move v14, v15

    const-string v15, "Watching ad; close controls are disabled for 33 seconds"

    const/16 v16, 0x0

    move/from16 v18, v14

    const/16 v14, 0x8

    move/from16 v62, v13

    move-object v13, v3

    move/from16 v3, v18

    move/from16 v18, v62

    invoke-virtual/range {v13 .. v18}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    move/from16 v15, v17

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    iput v15, v0, La/t;->currentRound:I

    iput v12, v0, La/t;->currentAttempt:I

    iput-wide v13, v0, La/t;->f:J

    # Deadline for this ad. Kept at the original 135s (0x20fb8). Raising it was tried:
    # 300s (0x493e0) turned the 135s wall into round_timeout_detected at 266s, and 150s
    # (0x24a20) raised force restarts from 3 to 9 across two runs - the extra wait only
    # gives a dead surface more time to sit there. The wall was never the bug: the ad on
    # 11-17 never returns at all, and the fix belongs in recognising its close control.
    const-wide/32 v16, 0x20fb8

    add-long v16, v13, v16

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-wide/from16 v32, v13

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    filled-new-array {v8, v3, v2, v13}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v13, "ad_started"

    invoke-virtual {v0, v13, v3}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    # An ad really started, so the "no ad started" streak is over.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetAdStartFailures()V

    # markAdStarted() internally records the start latency from noteWatchRequested(),
    # so nothing has to be threaded through this method's registers. An earlier
    # version called watchRequestedElapsedMs() here and used v11/v12; both are wide
    # in l()V, which produced "copy-cat1 ... type=Long" VerifyError at 0x51C.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->markAdStarted()V

    # Tell the verdict badge that a new ad started, so the outcome is attributed to
    # the right attempt. Takes NO arguments on purpose: this method's registers are
    # all live around this point - an earlier attempt read currentRound/currentAttempt
    # into v3/v13 here and v13 is reassigned as a wide pair two lines below, which
    # produced `VerifyError: register v23 has type Integer` at 0x5CA and killed the
    # process on launch.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->noteAdStarting()V

    move-wide/from16 v13, v16

    move-wide/from16 v34, v25

    const/4 v3, 0x0
    iput-boolean v3, v0, La/t;->advanceClicked:Z
    iput-boolean v3, v0, La/t;->roundTimedOut:Z
    iput v3, v0, La/t;->imageXAttempts:I
    iput v3, v0, La/t;->explicitAppLovinCloseAttempts:I
    iput-boolean v3, v0, La/t;->timeoutBackAttempted:Z
    iput v3, v0, La/t;->timeoutBackAttempts:I
    iput-boolean v3, v0, La/t;->timeoutBackWindowExtended:Z
    iput v3, v0, La/t;->mbridgeBackCloseAttempted:I
    iput-boolean v3, v0, La/t;->adLinkAttempted:Z
    iput v3, v0, La/t;->adLinkAttempts:I
    iput-boolean v3, v0, La/t;->adLinkClicked:Z
    iput-boolean v3, v0, La/t;->adLinkRetryReady:Z
    iput-boolean v3, v0, La/t;->externalLinkReturnAttempted:Z
    iput-boolean v3, v0, La/t;->playableLeftAttempted:Z
    iput-boolean v3, v0, La/t;->playableGameplaySwipeAttempted:Z
    iput-boolean v3, v0, La/t;->royalKingdomSwipeAttempted:Z
    iput-boolean v3, v0, La/t;->cocosGameplaySwipeDispatched:Z
    iput-boolean v3, v0, La/t;->cocosLeftTransitionDispatched:Z
    iput v3, v0, La/t;->cocosPostTransitionSwipeAttempts:I
    iput v3, v0, La/t;->royalKingdomSwipeAttempts:I
    iput v3, v0, La/t;->htmlStageTransitionAttempts:I
    iput v3, v0, La/t;->cocosBadgeTapAttempts:I
    iput-boolean v3, v0, La/t;->cocosBadgeProbeTapped:Z

    # Stall detection keeps its state in Automation, so clear it per ad too.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetStallTracking()V

    # Media-advance tap budget lives in Automation as well; one per round.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetMediaAdvanceTracking()V

    # Top-right ">>" page advance budget (Pangle express-video creatives).
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetAdvancePageTracking()V

    # A reward countdown only extends the budget for the ad that showed it.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetRewardCountdown()V

    # Pangle/landing markers are per-ad too: a sighting in one round must not
    # inflate the next round's budget.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetAdPatternTracking()V

    # One wrong-page escape per round.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetWrongPageGuard()V

    # Stuck-screen detection is per round as well.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetStuckScreen()V

    # The close-tap dedupe is per round too.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetCloseTapDedupe()V

    # Android's "TeraBox isn't responding" dialog steals focus and makes every node
    # read return the dialog instead of TeraBox, which looked like a missing benefits
    # page. Clear it at the top of each round; it is a no-op when absent.
    iget-object v3, v0, La/t;->a:La/r;

    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->clearNotResponding(Ljava/lang/Object;)V

    # A freshly installed or freshly cleared TeraBox shows onboarding popups instead
    # of the home screen: the tutorial overlay ("건너뛰기" = tv_back) and promo web
    # pages whose only exit is the title-bar left button. Measured 2026-12-09: after
    # clearing app data every launch landed on one of these and the benefits scan
    # never saw the home screen at all. The daily-benefit panel is deliberately left
    # alone by this call - it holds the `watch` entry the round needs.
    iget-object v3, v0, La/t;->a:La/r;

    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->dismissStartupPopup(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetEarlyCloseProbe()V

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetGoldCentreRecovery()V

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v36, 0x0

    :goto_10
    iget-boolean v3, v0, La/t;->timeoutBackAttempted:Z
    if-eqz v3, :goto_10_deadline_check
    iget-boolean v3, v0, La/t;->timeoutBackWindowExtended:Z
    if-nez v3, :goto_10_deadline_check
    const/4 v3, 0x1
    iput-boolean v3, v0, La/t;->timeoutBackWindowExtended:Z
    const-wide/32 v37, 0xea60
    add-long v13, v13, v37
    :goto_10_deadline_check
    # Keep the historical 135s cap for ordinary creatives. Two real Vungle
    # samples retained a visible X after Android accepted clicks; one stayed
    # open after a physical tap at ~115s, so only a positively identified
    # Vungle gets a later, bounded close opportunity. Never use blanket 300s.
    move-wide/from16 v84, v13
    move-wide/from16 v86, v32
    invoke-static/range {v84 .. v87}, Lcom/dualcore/teracookie/AdCloseController;->extendVungleWatchDeadline(JJ)J
    move-result-wide v13
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v37

    cmp-long v37, v37, v13

    # Unchanged from the shipped build. Verified against the 0.9.172 APK: it reads
    # if-gez here too, and paid rounds work, so the polarity is right - :cond_3f is the
    # keep-watching arm, not the timeout arm, and the timeout is reached from :goto_21.
    if-gez v37, :cond_3f

    move-object/from16 v37, v4

    iget-object v4, v0, La/t;->a:La/r;

    check-cast v4, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->r()Z

    move-result v4

    if-nez v4, :cond_3e

    invoke-virtual {v0}, La/t;->i()V

    # Close an image-only X or a small clickable upper-right overlay when
    # AppLovin omits its label. Prefer this over a left-side next control.
    invoke-direct {v0}, La/t;->tryCloseEndcardImageX()Z
    move-result v39
    if-eqz v39, :ad_try_left_transition
    invoke-direct {v0}, La/t;->waitForEndcardSettle()Z
    move-result v39
    if-eqz v39, :goto_23
    goto :ad_transition_not_clicked

    :ad_try_left_transition
    # Some Liftoff/AppLovin creatives reveal another explicit next/close
    # button after the first end-card transition. Keep advancing only the
    # known upper-right next-button IDs, with a three-stage cap.
    invoke-direct {v0}, La/t;->tryCloseExplicitAppLovinButton()Z
    move-result v39
    if-eqz v39, :ad_try_mbridge_close
    invoke-direct {v0}, La/t;->waitForEndcardSettle()Z
    move-result v39
    if-eqz v39, :goto_23
    goto :ad_transition_not_clicked

    :ad_try_mbridge_close
    invoke-direct {v0}, La/t;->tryCloseMBridgeImageX()Z
    move-result v39
    if-eqz v39, :ad_try_left_transition_action
    invoke-direct {v0}, La/t;->waitForEndcardSettle()Z
    move-result v39
    if-eqz v39, :goto_23
    goto :ad_transition_not_clicked

    :ad_try_left_transition_action
    # AppLovin may expose a small left-side next control only briefly after
    # the minimum watch interval. Scan while the ad is active, not just at the
    # round timeout, then re-read the window after the transition tap.
    invoke-direct {v0}, La/t;->tryAdvanceEndcard()Z
    move-result v39
    if-eqz v39, :ad_transition_not_clicked
    invoke-direct {v0}, La/t;->waitForEndcardSettle()Z
    move-result v39
    if-eqz v39, :goto_23
    :ad_transition_not_clicked

    iget-object v4, v0, La/t;->a:La/r;

    check-cast v4, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v0, v4}, La/t;->f(Ljava/util/List;)Z

    move-result v38

    if-nez v38, :cond_17

    # The ad surface just disappeared. If the ad only started a moment ago, nothing
    # real played (a 217ms/337ms blip happens when the creative never loads, and
    # TeraBox stays on the benefits page); scoring that as a return failed three
    # rounds in a row on 11-09 08:00 while 5 rewards were still owed. Keep watching
    # instead - :cond_17 is the loop's continue path (v4 still holds the node list),
    # and the loop still ends on its own budget.
    # NOTE: if-eqz, not if-nez. The guard returns TRUE for "too young"; jumping on
    # zero is what confirms a genuine return. Written as if-nez on 0.9.77-0.9.79 it
    # jumped on TRUE and emitted the return for exactly the blips it was meant to
    # suppress - the log showed ad_return_guard verdict=young at 186ms followed by
    # ad_returned_naturally at 219ms, 26ms later.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->isAdTooYoungToReturn()Z

    move-result v38

    if-eqz v38, :ad_return_confirmed

    goto/16 :cond_17

    :ad_return_confirmed
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v40

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long v3, v3, v32

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v44

    const-string v41, "attempt"

    const-string v43, "watchedMs"

    const-string v39, "round"

    filled-new-array/range {v39 .. v44}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "ad_returned_naturally"

    invoke-virtual {v0, v4, v3}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    # Confirmed screen transition is distinct from accepting a gesture.
    invoke-static {v15, v12}, Lcom/dualcore/teracookie/AdPatternTrace;->onReturned(II)V

    # The ad is over. Drop its start time so the "no close control, restart TeraBox"
    # verdict cannot fire on a later screen: on 11-09 08:24 a stale start time made
    # that verdict relaunch TeraBox right after a Temu/Vungle ad had already paid,
    # throwing away the advance and scoring the round NOT_REWARDED.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->clearAdStart()V

    # clearAdStart only zeroes Automation.lastAdStartMs; the round deadline in q() reads
    # La/t;->f:J. A flag-based fix here (0.9.154) was reverted: the next attempt's
    # markAdStarted cleared the flag before q() read it, and run5 was worse than run4.
    nop

    move-object/from16 v44, v5

    move-object/from16 v49, v7

    const-string v38, "\ud68c"

    const-string v43, "completedRounds"

    const/4 v3, 0x5

    const/4 v14, 0x1

    goto/16 :goto_24

    :cond_17
    # Keep a dedicated snapshot of the confirmed TeraBox node list. Other
    # branches reuse v4 for resource IDs and timestamps before list checks.
    move-object/from16 v68, v4

    const-string v38, "\ud68c"

    iget-object v9, v0, La/t;->a:La/r;

    check-cast v9, Lcom/dualcore/teracookie/RewardAccessibilityService;

    # Diagnostic only: log structural ad markers and persistent close controls.
    # Never touches the screen and is throttled in the Java helper.
    move-object/from16 v84, v68
    move-object/from16 v85, v9
    move/from16 v86, v15
    move/from16 v87, v12
    invoke-static/range {v84 .. v87}, Lcom/dualcore/teracookie/AdPatternTrace;->observe(Ljava/util/List;Ljava/lang/Object;II)V

    iget-object v9, v9, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    if-eqz v9, :cond_18

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v39

    if-nez v39, :cond_18

    move-object/from16 v1, v83

invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v39

    if-nez v39, :cond_18

    nop

    const-string v1, "android"

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v67

    if-nez v67, :external_escape_wait_entry

    # Once a foreign foreground has been confirmed, record it once and keep
    # watching until the two-minute ad deadline. Do not send Back/Home early.
    if-nez v63, :external_escape_wait_entry

    const-string v1, "com.android.systemui"

    invoke-virtual {v9, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v67

    if-nez v67, :external_escape_wait_entry

    const-string v1, "com.dualcore.teracookie"

    invoke-virtual {v9, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v67

    if-nez v67, :external_escape_wait_entry

    # Confirm the foreign foreground once; keep the ad run alive until its
    # two-minute deadline instead of sending Back/Home during this branch.
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v39

    sub-long v39, v39, v32

    const-wide/16 v41, 0x2710

    cmp-long v64, v39, v41

    if-ltz v64, :external_escape_wait_entry

    # A foreground change during a long-running ad can be transient. Confirm
    # the same foreign package before acting, capped by the ad deadline. The
    # confirmation length comes from Automation: it used to be a flat 10s, which
    # sat on the critical path for the ~69% of ads that can only be dismissed via
    # the store. v41/v42 is the wide pair the min() below reads, so writing it
    # from the helper keeps the register layout unchanged.
    move-object/from16 v48, v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v39

    sub-long v39, v13, v39

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->storeSettleMs()J

    move-result-wide v41

    invoke-static/range {v39 .. v42}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v65

    # Keep this result in a dedicated register. The state machine reuses v3
    # with different types, which caused a verifier conflict at a later branch.
    cmp-long v64, v65, v25

    if-lez v64, :external_no_budget

    move-wide/from16 v1, v65

    invoke-virtual {v0, v1, v2}, La/t;->o(J)Z

    move-result v67

    if-eqz v67, :external_package_not_stable

    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    iget-object v1, v1, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v67

    if-nez v67, :external_package_stable

    :external_package_not_stable
    move-object/from16 v2, v48

    move-object/from16 v1, v83

    goto :external_escape_wait_entry

    :external_package_stable
    move-object/from16 v2, v48

    const/16 v63, 0x1

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v40

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v65

    sub-long v65, v65, v32

    invoke-static/range {v65 .. v66}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v46

    const-string v39, "round"

    const-string v41, "attempt"

    const-string v43, "foregroundPackage"

    const-string v45, "watchedMs"

    move-object/from16 v44, v9

    filled-new-array/range {v39 .. v46}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    # Preserve v5 before using it for this event name, then restore v5 below.
    move-object/from16 v44, v5

    const-string v5, "ad_external_package_waiting"

    invoke-virtual {v0, v5, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-direct {v0, v9, v1}, La/t;->requestExternalStoreReturn(Ljava/lang/String;Lorg/json/JSONObject;)Z
    move-result v67

    move-object/from16 v49, v7

    const-string v43, "completedRounds"

    move-object/from16 v4, v37

    const-string v9, "\ud68c"

    const-string v10, "completedRounds"

    const-string v5, "/"

    move-object/from16 v1, v83

    const-string v7, "run_cancelled"

    goto :external_escape_wait_entry

    :external_no_budget
    move-object/from16 v2, v48

    move-object/from16 v1, v83

    goto :external_escape_wait_entry

    :cond_18
    invoke-direct/range {p0 .. p0}, La/t;->logAdLinkReturnIfNeeded()V
    const/16 v63, 0x0
    nop

    :cond_19
    :external_escape_wait_entry
    move-object/from16 v1, v83

    :external_escape_wait
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v39

    sub-long v39, v39, v32

    # Same close gate, read from AdTimingPolicy. Kept in step with the tap
    # gates below so the escape wait cannot end 1s before they open.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->closeGateMs()J

    move-result-wide v41

    cmp-long v1, v39, v41

    if-gez v1, :cond_1b

    const-string v43, "completedRounds"

    const-wide/16 v9, 0x3e8

    move-object/from16 v44, v5

    sub-long v4, v41, v39

    invoke-static {v9, v10, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, La/t;->o(J)Z

    move-result v1

    if-nez v1, :cond_1a

    move-object/from16 v49, v7

    goto/16 :goto_23

    :cond_1a
    # v37 holds a log label (String) here, NOT the node list. Handing it to
    # La/t;->a(Ljava/util/List;) crashed the worker with
    # IncompatibleClassChangeError: "Class 'java.lang.String' does not implement
    # interface 'java.util.List'". Measured twice on 2026-12-04 (01:12:42 and
    # 03:08:34) right after an ad store link opened and TeraBox came back - the
    # external-link return path. v68 still holds the list captured right after the
    # F() call (move-object/from16 v68, v4); v84 is the profiler's copy of the
    # same value, not a node list.
    move-object/from16 v4, v68

    const-string v9, "\ud68c"

    const-string v10, "completedRounds"

    const-string v5, "/"

    move-object/from16 v1, v83

    goto/16 :goto_10

    :cond_1b
    move-object/from16 v44, v5

    const-string v43, "completedRounds"

    # Do not run ad-close matching against a foreground store or another
    # external app. Keep observing until TeraBox returns or the round deadline.
    iget-object v9, v0, La/t;->a:La/r;
    check-cast v9, Lcom/dualcore/teracookie/RewardAccessibilityService;
    iget-object v9, v9, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    if-eqz v9, :external_foreground_wait_only
    const-string v10, "com.dubox.drive"
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-nez v9, :external_foreground_is_terabox

    :external_foreground_wait_only
    const-wide/16 v9, 0x3e8
    invoke-virtual {v0, v9, v10}, La/t;->o(J)Z
    move-result v9
    if-eqz v9, :goto_23
    goto/16 :goto_10

    :external_foreground_is_terabox
    move-object/from16 v4, v68

    const-string v9, "\ud68c"
    const-string v10, "completedRounds"

    invoke-static {v4}, La/t;->a(Ljava/util/List;)Ljava/lang/String;
    move-result-object v57
    invoke-virtual/range {v57 .. v57}, Ljava/lang/String;->hashCode()I
    move-result v5
    add-int/lit8 v5, v5, 0x1
    move/from16 v78, v5
    xor-int v5, v36, v78
    if-nez v5, :ad_close_candidate_summary_changed
    goto :cond_1c

    :ad_close_candidate_summary_changed
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v49

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v51

    invoke-static/range {v39 .. v40}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v53

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v55

    # ad_close_candidates dumped every close candidate as JSON on each scan. That was
    # 351 lines in a 25-minute run and changed no behaviour, so the list is no longer
    # logged. The tap result that follows is still recorded.
    move/from16 v36, v78

    :cond_1c
    const/16 v78, 0x0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    cmp-long v5, v9, v34

    if-gez v5, :cond_1d

    const/4 v5, 0x2

    goto :goto_11

    :cond_1d
    move/from16 v5, v17

    :goto_11
    iget-object v9, v0, La/t;->d:La/d;

    const/4 v10, 0x0

    if-gez v1, :cond_1e

    new-instance v1, La/q;

    const/4 v5, 0x1

    invoke-direct {v1, v5, v10}, La/q;-><init>(ILa/A;)V

    move-object/from16 v49, v7

    goto/16 :goto_1f

    :cond_1e
    invoke-static/range {v68 .. v68}, La/m;->l(Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_1f

    move-object/from16 v49, v7

    :goto_12
    const/4 v1, 0x2

    goto/16 :goto_19

    :cond_1f
    invoke-interface/range {v68 .. v68}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object/from16 v41, v10

    move-object/from16 v42, v41

    move-object/from16 v46, v42

    move-object/from16 v48, v46

    const/4 v10, 0x0

    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v49

    if-eqz v49, :cond_29

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v49

    move-object/from16 v50, v1

    move-object/from16 v1, v49

    check-cast v1, La/A;

    invoke-static {v1}, La/m;->g(La/A;)Z

    move-result v49

    if-eqz v49, :cond_28

    move-object/from16 v49, v7

    sget-object v7, La/m;->o:[Ljava/lang/String;

    invoke-static {v1, v7}, La/m;->o(La/A;[Ljava/lang/String;)I

    move-result v7

    if-ltz v7, :cond_20

    const/4 v7, 0x1

    goto :goto_14

    :cond_20
    const/4 v7, 0x0

    :goto_14
    if-eqz v7, :cond_21

    goto :goto_18

    :cond_21
    add-int/lit8 v10, v10, 0x1

    sget-object v7, La/m;->y:[Ljava/lang/String;

    invoke-static {v1, v7}, La/m;->q(La/A;[Ljava/lang/String;)I

    move-result v7

    if-gez v7, :cond_23

    sget-object v7, La/m;->z:[Ljava/lang/String;

    invoke-static {v1, v7}, La/m;->c(La/A;[Ljava/lang/String;)I

    move-result v7

    if-ltz v7, :cond_22

    goto :goto_15

    :cond_22
    const/4 v7, 0x0

    goto :goto_16

    :cond_23
    :goto_15
    const/4 v7, 0x1

    :goto_16
    if-nez v41, :cond_24

    if-nez v7, :cond_24

    move/from16 v51, v7

    sget-object v7, La/m;->w:[Ljava/lang/String;

    invoke-static {v1, v7}, La/m;->q(La/A;[Ljava/lang/String;)I

    move-result v7

    if-ltz v7, :cond_25

    move-object/from16 v41, v1

    goto :goto_17

    :cond_24
    move/from16 v51, v7

    :cond_25
    :goto_17
    if-nez v42, :cond_26

    if-nez v51, :cond_26

    sget-object v7, La/m;->x:[Ljava/lang/String;

    invoke-static {v1, v7}, La/m;->c(La/A;[Ljava/lang/String;)I

    move-result v7

    if-ltz v7, :cond_26

    move-object/from16 v42, v1

    :cond_26
    if-eqz v51, :cond_27

    move-object/from16 v46, v1

    goto :goto_18

    :cond_27
    move-object/from16 v48, v1

    :goto_18
    const-string v7, "run_cancelled"

    move-object/from16 v1, v50

    goto :goto_13

    :cond_28
    move-object/from16 v49, v7

    goto :goto_18

    :cond_29
    move-object/from16 v49, v7

    if-eqz v41, :cond_2a

    move-object/from16 v10, v41

    goto/16 :goto_12

    :cond_2a
    if-eqz v42, :cond_2b

    move-object/from16 v10, v42

    goto/16 :goto_12

    :cond_2b
    const/4 v1, 0x2

    if-ne v10, v1, :cond_2c

    if-eqz v46, :cond_2c

    if-eqz v48, :cond_2c

    move-object/from16 v10, v48

    goto :goto_19

    :cond_2c
    const/4 v10, 0x0

    :goto_19
    if-eqz v10, :cond_2d

    new-instance v5, La/q;

    invoke-direct {v5, v1, v10}, La/q;-><init>(ILa/A;)V

    move-object v1, v5

    goto/16 :goto_1f

    :cond_2d
    invoke-static/range {v68 .. v68}, La/m;->l(Ljava/util/List;)Z

    move-result v7

    if-nez v7, :cond_2e

    invoke-static/range {v68 .. v68}, La/m;->m(Ljava/util/List;)Z

    move-result v7

    if-eqz v7, :cond_2f

    :cond_2e
    const/4 v5, 0x1

    const/4 v9, 0x0

    goto :goto_1e

    :cond_2f
    if-ge v5, v1, :cond_30

    move-object/from16 v69, v9

    invoke-static/range {v68 .. v69}, La/m;->d(Ljava/util/List;La/d;)La/A;

    move-result-object v5

    goto :goto_1a

    :cond_30
    const/4 v5, 0x0

    :goto_1a
    if-eqz v5, :cond_31

    new-instance v7, La/q;

    const/4 v9, 0x3

    invoke-direct {v7, v9, v5}, La/q;-><init>(ILa/A;)V

    move-object v1, v7

    goto :goto_1f

    :cond_31
    if-ge v3, v1, :cond_36

    if-nez v4, :cond_32

    goto :goto_1d

    :cond_32
    invoke-interface/range {v68 .. v68}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_33
    :goto_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_36

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La/A;

    if-eqz v5, :cond_33

    iget-boolean v7, v5, La/A;->h:Z

    if-nez v7, :cond_34

    goto :goto_1b

    :cond_34
    invoke-virtual {v5}, La/A;->e()Ljava/lang/String;

    move-result-object v5

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    sget-object v7, La/t;->j:[Ljava/lang/String;

    const/4 v10, 0x0

    :goto_1c
    const/4 v9, 0x3

    if-ge v10, v9, :cond_33

    aget-object v9, v7, v10

    invoke-virtual {v5, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_35

    new-instance v1, La/q;

    const/4 v5, 0x4

    const/4 v9, 0x0

    invoke-direct {v1, v5, v9}, La/q;-><init>(ILa/A;)V

    goto :goto_1f

    :cond_35
    const/4 v9, 0x0

    add-int/lit8 v10, v10, 0x1

    goto :goto_1c

    :cond_36
    :goto_1d
    const/4 v9, 0x0

    new-instance v1, La/q;

    const/4 v5, 0x1

    invoke-direct {v1, v5, v9}, La/q;-><init>(ILa/A;)V

    goto :goto_1f

    :goto_1e
    new-instance v1, La/q;

    invoke-direct {v1, v5, v9}, La/q;-><init>(ILa/A;)V

    :goto_1f
    iget v5, v1, La/q;->a:I

    const-wide/32 v41, 0x1d4c0

    const-wide/16 v9, 0x384

    const/4 v7, 0x2

    # Vungle has a *second* close X on its post-ad Android product panel.
    # Samsung real UI: android-product-view-close-button at [984,274][1029,319].
    # Never guess coordinates or touch Install; the Java helper requires
    # verified original X + secondary X + a completed >=118s late gesture.
    # Preserve v1 (La/q) and all original watch-budget registers on return.
    move-object/from16 v84, v68
    # iget-object uses two 4-bit register fields: bridge through low v7 and
    # restore its original int 2 for the existing decision immediately below.
    iget-object v7, v0, La/t;->a:La/r;
    check-cast v7, Lcom/dualcore/teracookie/RewardAccessibilityService;
    move-object/from16 v85, v7
    const/4 v7, 0x2
    move-wide/from16 v86, v39
    invoke-static/range {v84 .. v87}, Lcom/dualcore/teracookie/AdCloseController;->tryCloseSecondaryPanel(Ljava/util/List;Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z
    move-result v84
    if-eqz v84, :secondary_vungle_panel_no_action
    goto/16 :cond_3b
    :secondary_vungle_panel_no_action

    # Verified, mature MBridge playable end-card only: the exact skip ID
    # remained on-screen at 100s+ in real Samsung tests but the generic
    # close matcher never acted on it. This special path requires >=90s,
    # no active reward countdown, stable bounds and a freshly matched live
    # node. No store CTA, unnamed target or global Back action.
    move-object/from16 v84, v68
    iget-object v7, v0, La/t;->a:La/r;
    check-cast v7, Lcom/dualcore/teracookie/RewardAccessibilityService;
    move-object/from16 v85, v7
    const/4 v7, 0x2
    move-wide/from16 v86, v39
    invoke-static/range {v84 .. v87}, Lcom/dualcore/teracookie/MBridgeSkipClose;->tryMatureSkip(Ljava/util/List;Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z
    move-result v84
    if-eqz v84, :mbridge_mature_skip_no_action
    goto/16 :cond_3b

    :mbridge_mature_skip_no_action

    # Exactly one Android Back is allowed for a *real* Vungle X after:
    # the 44s reward-watch floor, both early and >=118s X gestures having
    # actually completed, >=130s elapsed and >=7s since the late gesture,
    # no countdown ever seen, no second-stage product/Install panel, and a
    # stable original X verified again in the current live node tree.
    # The service.t(1) wrapper checks the foreground root package.
    # Android dispatch != SDK dismissal; the regular watch/reward verification
    # and full 160s safety recovery remain unchanged.
    move-object/from16 v84, v68
    iget-object v7, v0, La/t;->a:La/r;
    check-cast v7, Lcom/dualcore/teracookie/RewardAccessibilityService;
    move-object/from16 v85, v7
    const/4 v7, 0x2
    move-wide/from16 v86, v39
    invoke-static/range {v84 .. v87}, Lcom/dualcore/teracookie/AdCloseController;->tryOneBackAfterStalledVungleX(Ljava/util/List;Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z
    move-result v84
    if-eqz v84, :vungle_one_back_no_action
    goto/16 :cond_3b
    :vungle_one_back_no_action

    if-ne v5, v7, :cond_3a

    iget-object v4, v0, La/t;->a:La/r;

    iget-object v5, v1, La/q;->b:La/A;

    check-cast v4, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v4, v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->J(La/A;)Z

    move-result v4

    move-object/from16 v70, p0
    move-object/from16 v71, v1
    const-string v72, "confirmation_node"
    move/from16 v73, v4
    move/from16 v74, v15
    move/from16 v75, v12
    move-wide/from16 v76, v39
    invoke-direct/range {v70 .. v77}, La/t;->logCloseActionResult(La/q;Ljava/lang/String;ZIIJ)V

    if-nez v4, :cond_38

    # Retry wait after a failed close action. Same phase as the watch loop poll
    # (post-33s), so shortening it does not touch the reward condition.
    const-wide/16 v4, 0x4b0

    invoke-virtual {v0, v4, v5}, La/t;->o(J)Z

    move-result v1

    if-nez v1, :cond_37

    goto/16 :goto_23

    :cond_37
    move-object/from16 v4, v37

    const-string v9, "\ud68c"

    const-string v10, "completedRounds"

    const-string v5, "/"

    move-object/from16 v1, v83

    const-string v7, "run_cancelled"

    goto/16 :goto_10

    :cond_38
    add-int/lit8 v16, v16, 0x1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v34, 0x4e20

    add-long v34, v4, v34

    add-long v4, v32, v41

    invoke-static {v13, v14, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v13

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v51

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v53

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v55

    iget-object v1, v1, La/q;->b:La/A;

    iget-object v4, v1, La/A;->c:Ljava/lang/String;

    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;

    move-result-object v59

    invoke-static/range {v39 .. v40}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v61

    const-string v54, "declined"

    const-string v56, "resourceId"

    const-string v50, "round"

    const-string v52, "attempt"

    const-string v58, "label"

    const-string v60, "watchedMs"

    move-object/from16 v57, v4

    filled-new-array/range {v50 .. v61}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v4, "ad_close_confirmation_declined"

    invoke-virtual {v0, v4, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v9, v10}, La/t;->o(J)Z

    move-result v1

    if-nez v1, :cond_39

    goto/16 :goto_23

    :cond_39
    move-object/from16 v4, v37

    const-string v9, "\ud68c"

    const-string v10, "completedRounds"

    const-string v5, "/"

    move-object/from16 v1, v83

    const-string v7, "run_cancelled"

    const/16 v17, 0x0

    goto/16 :goto_10

    :cond_3a
    const/4 v7, 0x3

    if-ne v5, v7, :cond_3b

    iget-object v5, v0, La/t;->a:La/r;

    iget-object v7, v1, La/q;->b:La/A;

    check-cast v5, Lcom/dualcore/teracookie/RewardAccessibilityService;

    # A first eligible close attempt remains at 44s, avoiding needless
    # waiting on cooperative Vungle creatives. If the click was dispatched
    # but the WebView stayed open, defer the next attempt to >=118s instead
    # of hammering the same X twice within ~1s, then giving up at 135s.
    move-object/from16 v84, v7
    move-wide/from16 v85, v39
    invoke-static/range {v84 .. v86}, Lcom/dualcore/teracookie/AdCloseController;->shouldDeferVungleClose(La/A;J)Z
    move-result v84
    if-eqz v84, :vungle_approved_close_retry_ready
    goto/16 :cond_3b
    :vungle_approved_close_retry_ready

    # Only the exact, verified top-right Vungle WebView X may first use
    # ACTION_CLICK. Every other ad uses the previously validated J() path.
    move-object/from16 v84, v5
    move-object/from16 v85, v7
    move-wide/from16 v86, v39
    invoke-static/range {v84 .. v87}, Lcom/dualcore/teracookie/AdCloseController;->tapVerifiedClose(Lcom/dualcore/teracookie/RewardAccessibilityService;La/A;J)Z

    move-result v5

    move-object/from16 v70, p0
    move-object/from16 v71, v1
    # A verified Vungle X may use node ACTION_CLICK; this name covers both.
    const-string v72, "approved_close_dispatch"
    move/from16 v73, v5
    move/from16 v74, v15
    move/from16 v75, v12
    move-wide/from16 v76, v39
    invoke-direct/range {v70 .. v77}, La/t;->logCloseActionResult(La/q;Ljava/lang/String;ZIIJ)V

    if-eqz v5, :cond_3b

    add-int/lit8 v17, v17, 0x1

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v51

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v53

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v55

    iget-object v1, v1, La/q;->b:La/A;

    iget-object v4, v1, La/A;->c:Ljava/lang/String;

    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;

    move-result-object v59

    invoke-static/range {v39 .. v40}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v61

    const-string v54, "gesture"

    const-string v56, "resourceId"

    const-string v50, "round"

    const-string v52, "attempt"

    const-string v58, "label"

    const-string v60, "watchedMs"

    move-object/from16 v57, v4

    filled-new-array/range {v50 .. v61}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v4, "approved_ad_close_tapped"

    invoke-virtual {v0, v4, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    # The ad is still in front here. Report good/miss now so the badge never
    # has to be drawn over the benefits page after the ad returns.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->noteAdCloseDispatched()V

    invoke-virtual {v0, v9, v10}, La/t;->o(J)Z

    move-result v1

    if-nez v1, :cond_37

    goto/16 :goto_23

    :cond_3b
    iget v1, v1, La/q;->a:I

    const/4 v5, 0x4

    if-ne v1, v5, :cond_3c
    # Generic endcard markers are not close controls. Do not send repeated Back.
    goto :cond_3c

    add-int/lit8 v3, v3, 0x1

    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->t(I)Z

    move-result v1

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v51

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v53

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v55

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v57

    invoke-static/range {v39 .. v40}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v59

    const-string v52, "attempt"

    const-string v54, "step"

    const-string v50, "round"

    const-string v56, "dispatched"

    const-string v58, "watchedMs"

    filled-new-array/range {v50 .. v59}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v4, "ad_endcard_overlay_left"

    invoke-virtual {v0, v4, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v9, v10}, La/t;->o(J)Z

    move-result v1

    if-nez v1, :cond_37

    goto/16 :goto_23

    :cond_3c
    invoke-static/range {v68 .. v68}, La/m;->m(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_3d

    add-long v4, v32, v41

    invoke-static {v13, v14, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    move-wide v13, v4

    :cond_3d
    # Read-only close-aware polling. A verified visible X gets 550ms polling
    # while waiting for the unchanged 44s reward eligibility gate; otherwise
    # remain at 1200ms, especially after any dispatch (no double tap storm).
    invoke-static {}, Lcom/dualcore/teracookie/AdPatternTrace;->recommendedWatchPollMs()J
    move-result-wide v4

    invoke-virtual {v0, v4, v5}, La/t;->o(J)Z

    move-result v1

    if-nez v1, :cond_37

    goto :goto_23

    :cond_3e
    :goto_20
    nop

    move-object/from16 v44, v5

    move-object/from16 v49, v7

    const-string v38, "\ud68c"

    const-string v43, "completedRounds"

    goto :goto_21

    :cond_3f
    move-object/from16 v37, v4

    goto :goto_20

    :goto_21
    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->r()Z

    move-result v1

    if-nez v1, :cond_40

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long v3, v3, v32

    move-wide/from16 v79, v3

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v51

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v53

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v55

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v57

    const-string v50, "round"

    const-string v52, "attempt"

    const-string v54, "watchedMs"

    const-string v56, "declinedConfirmations"

    filled-new-array/range {v50 .. v57}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "no_approved_ad_close"

    invoke-virtual {v0, v3, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->n(Ljava/lang/String;Ljava/util/List;)V

    # Leave an unclosed ad untouched at the deadline. Reward progress is
    # checked separately; this event does not count the round as complete.
    # Only this round fails: recover to the TeraBox home and report TIMED_OUT
    # so the batch continues under the consecutive-failure tolerance.
    iget-object v1, v0, La/t;->a:La/r;
    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;
    iget-object v5, v1, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;
    const-string v2, "ad_watch_timeout_left_open"
    const-string v3, "windowClass"
    filled-new-array {v3, v5}, [Ljava/lang/Object;
    move-result-object v1
    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    # No close was ever approved: this ad is being abandoned ("보기 실패").
    # The ad is still on screen here, so the fail badge is allowed.
    # v1 held the JSONObject for the log above, so re-read the service first.
    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->noteAdWatchFailed(Ljava/lang/Object;)V

    # Only a fully exhausted verified Vungle X enters the fast recovery
    # credit-verification state. Any unpaid result restores 160s in Java.
    invoke-static {}, Lcom/dualcore/teracookie/AdCloseController;->onExpiredWatchRecovery()V
    invoke-virtual {v0}, La/t;->s()Z

    const/4 v3, 0x5

    const/4 v14, 0x4

    goto :goto_24

    :cond_40
    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->r()Z

    move-result v1

    if-eqz v1, :cond_41

    :goto_23
    const/4 v3, 0x5

    # Distinguish a round deadline from a real cancellation: q() sets
    # roundTimedOut, so report TIMED_OUT(4) and let the normal
    # consecutive-failure tolerance continue the batch. Stop requests and
    # unexpected-screen failures keep reporting CANCELLED(5).
    iget-boolean v14, v0, La/t;->roundTimedOut:Z

    if-eqz v14, :round_watch_cancelled

    const/4 v14, 0x4
    goto :goto_24

    :round_watch_cancelled
    const/4 v14, 0x5
    goto :goto_24

    :cond_41
    const/4 v3, 0x5

    const/4 v14, 0x4

    goto :goto_24

    :cond_42
    nop

    move-object/from16 v37, v4

    move-object/from16 v44, v5

    move-object/from16 v49, v7

    const-string v38, "\ud68c"

    const-string v43, "completedRounds"

    move/from16 v15, v17

    const-wide/16 v3, 0x1f4

    invoke-virtual {v0, v3, v4}, La/t;->o(J)Z

    move-result v1

    if-nez v1, :cond_43

    goto :goto_23

    :cond_43
    move/from16 v17, v15

    move-object/from16 v4, v37

    const-string v9, "\ud68c"

    const-string v10, "completedRounds"

    const-string v5, "/"

    move-object/from16 v1, v83

    const-string v7, "run_cancelled"

    goto/16 :goto_f

    :cond_44
    nop

    move-object/from16 v37, v4

    move-object/from16 v44, v5

    move-object/from16 v49, v7

    const-string v38, "\ud68c"

    const-string v43, "completedRounds"

    move/from16 v15, v17

    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->r()Z

    move-result v1

    if-eqz v1, :cond_45

    goto :goto_23

    :cond_45
    const/4 v3, 0x5

    const/4 v14, 0x2

    :goto_24
    if-ne v14, v3, :cond_46

    :goto_25
    const/4 v1, 0x4

    goto/16 :goto_d

    :cond_46
    const-string v1, "ad_not_completed"

    const/4 v7, 0x2

    if-ne v14, v7, :cond_49

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v51

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v53

    invoke-static {v14}, La/p;->a(I)Ljava/lang/String;

    move-result-object v55

    const-string v52, "attempt"

    const-string v54, "result"

    const-string v50, "round"

    filled-new-array/range {v50 .. v55}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    # A NOT_STARTED means no ad appeared, so its wait is NOT a start latency and must
    # not widen the loading window. Just clear the pending tap so a later ad_started
    # cannot be attributed to this attempt.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->clearWatchRequested()V

    # The X is not the only way out. Try the labelled close/skip control, then one
    # guarded Back - but only after the minimum watch time, so this can never cost
    # a payment. Covers creatives whose X never appears but which do honour Back.
    iget-object v1, v0, La/t;->a:La/r;

    iget-wide v2, v0, La/t;->f:J

    invoke-static {v1, v2, v3}, Lcom/dualcore/teracookie/Automation;->tryAlternateAdEscape(Ljava/lang/Object;J)Z

    # A run of "no ad started" answers usually means the ad SDK is wedged
    # ("another fullscreen ad is already showing"). Clear TeraBox's task after the
    # second one instead of paying 25s per attempt for dozens of rounds.
    iget-object v1, v0, La/t;->a:La/r;

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->clearHostAfterAdStartFailures(Ljava/lang/Object;)Z

    iget-wide v1, v0, La/t;->f:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long v5, v1, v25

    if-lez v5, :cond_47

    sub-long/2addr v3, v1

    cmp-long v1, v3, v27

    if-ltz v1, :cond_47

    const/4 v1, 0x1

    goto :goto_26

    :cond_47
    const/4 v1, 0x0

    :goto_26
    # `v1` is "an ad was running AND it ran long enough to be a real watch". A round
    # whose ad never started (NOT_STARTED / TIMED_OUT) has lastAdStartMs == 0, so v1 is
    # 0 and this fell through to :cond_48, ending the round at two attempts no matter
    # what the budget said. That was the one remaining run27 failure (round 23:
    # NOT_STARTED twice, then round_failed). Retry via :cond_50 while attempt < 3, and
    # stop when the budget is spent.
    #
    # The budget is compared against a literal 3 rather than v4: on this path v4 holds
    # a wide (long) value, and an int-vs-long `if` throws "args to 'if' (Integer, Long
    # (High Half)) must be integral" (VerifyError on 0.9.136). v4 keeps its 2 for the
    # orientation check and is raised to 3 only at :goto_a, which this path bypasses.
    if-eqz v1, :ad_start_failed_retry_ok
    goto :cond_48

    :ad_start_failed_retry_ok
    # Retry while attempt < 3, stop at 3.
    #
    # if-ge jumps when attempt >= 3, i.e. exactly the stop case, so the fall-through is
    # the retry. Three earlier attempts had this inverted and a NOT_STARTED round kept
    # ending at one attempt (run30 round 4, run31 rounds 5 and 13).
    const/4 v1, 0x3
    if-ge v12, v1, :cond_48
    goto :cond_50

    :cond_48
    const/4 v1, 0x3

    goto/16 :goto_d

    :cond_49
    const/16 v63, 0x0

    const/4 v5, 0x1

    if-eq v14, v5, :cond_4a

    const/16 v63, 0x1

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v51

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v53

    invoke-static {v14}, La/p;->a(I)Ljava/lang/String;

    move-result-object v55

    const-string v52, "attempt"

    const-string v54, "result"

    const-string v50, "round"

    filled-new-array/range {v50 .. v55}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_4a
    iget-object v1, v0, La/t;->a:La/r;

    iget v3, v0, La/t;->e:I

    move-object v13, v1

    check-cast v13, Lcom/dualcore/teracookie/RewardAccessibilityService;

    move/from16 v17, v15

    const-string v15, "Checking reward progress"

    const/16 v16, 0x0

    const/16 v14, 0x9

    move/from16 v18, v3

    invoke-virtual/range {v13 .. v18}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    move/from16 v15, v17

    invoke-virtual {v0, v15, v12}, La/t;->j(II)Z

    move-result v1

    if-nez v1, :cond_4b

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v8, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "benefit_dialog_missing_after_ad"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    # The benefits page was not found because an ad is still in front of it. The
    # finished ad often leaves a clickable "close-or-skip-button" (seen 11-09),
    # which the scan never taps, so the following rounds fail on the same screen.
    iget-object v1, v0, La/t;->a:La/r;

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->tapKnownCloseControl(Ljava/lang/Object;)Z

    move-result v1

    # When that tap landed, the ad is being dismissed. Spend the retry on it
    # instead of the round's attempt budget: measured live 2026-12-04 12:56:58
    # on 0.9.254, a dismissed ad left "benefit_dialog_missing_after_ad" followed
    # by a second detection of the same closing dialog, costing 3.1-3.6s per
    # occurrence and pushing reward_settlement from ~1s to 6-7s.
    #
    # The attempt counter is not incremented on this path, so a successful close
    # is followed by an immediate re-read rather than a fresh attempt.
    if-nez v1, :benefit_missing_retry_as_attempt

    goto :goto_2a_no_increment

    :benefit_missing_retry_as_attempt
    goto :goto_2a

    :cond_4b
    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, La/t;->k(Ljava/util/List;)La/s;

    move-result-object v1

    if-eqz v1, :cond_4c

    iput-object v1, v0, La/t;->g:La/s;

    :cond_4c
    if-eqz v1, :cond_4e

    iget v2, v1, La/s;->a:I

    iget v3, v6, La/s;->a:I

    if-gt v2, v3, :cond_4d

    iget v2, v1, La/s;->b:I

    iget v3, v6, La/s;->b:I

    if-eq v2, v3, :cond_4e

    :cond_4d
    const/4 v2, 0x1

    goto :goto_27

    :cond_4e
    const/4 v2, 0x0

    :goto_27
    # The progress text alone mis-reads stage boundaries: TeraBox splits the daily 200
    # into stages and shows only the current one, so a round that crossed a boundary
    # looked unrewarded and ended the run early. Confirm against Gold, which rises on
    # every paid round. Called unconditionally so the comparison value and the per
    # account round count stay current even when the text did read correctly.
    # v3 is reassigned a few lines below, so borrowing it here is safe.
    iget-object v3, v0, La/t;->a:La/r;

    # A creative that never loaded "returns" after 2-5s with nothing paid. Measured on
    # 11-10: 2-5s paid 0 of 9, while 45-70s paid 140 of 150, so those short watches are
    # failed loads rather than unpaid ads and should retry instead of failing the round.
    #
    # The condition is "progress did NOT advance" (v2 == 0), which is exactly the blip
    # case. This was inverted until 0.9.128: the branch skipped the guard when v2 was 0,
    # so the guard only ran on rounds that had already paid - which is why
    # ad_load_failed_retrying was 0 across every production batch while the forced
    # 70s build proved the code itself worked.
    #
    # Register-safe by construction: v80, v81 and v82 are unused everywhere in this
    # method (checked across all of l()), so nothing live is disturbed. Earlier tries
    # borrowed v3 (holds the progress boolean), v32 (reused for another type) and
    # La/t;->f:J (already zeroed by clearAdStart) and each threw VerifyError. The whole
    # check is one no-arg call, so no long has to cross the call boundary either.
    if-nez v2, :reward_check_normal

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->shouldRetryAsLoadFailure()Z

    move-result v80

    if-eqz v80, :reward_check_normal

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->clearAdStart()V

    # Retry the SAME attempt number. A failed load is not an attempt's fault - the
    # creative never arrived - so spending the budget on it ends the round for a reason
    # the helper cannot fix. Measured on 11-20: three rounds hit
    # ad_load_failed_retrying {"watchedMs":2343} on attempt 3 and went straight to
    # round_failed in the same millisecond, because :goto_2a increments v12 and the loop
    # guard at 5966 then saw 4 > 3.
    #
    # :goto_2a is still used because five other paths also jump there and all of them
    # must spend an attempt. Decrementing first cancels its increment, which keeps every
    # register state identical to the paths that already verify.
    #
    # The cap lives in Java and is read through a no-argument call: invoke-static
    # arguments are limited to v0..v15 and every one of those is live here.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->loadRetryAllowedThisRound()Z

    move-result v80

    if-nez v80, :reward_check_normal

    add-int/lit8 v12, v12, -0x1

    goto/16 :goto_2a

    :reward_check_normal
    iget-object v3, v0, La/t;->a:La/r;

    invoke-static {v3, v2}, Lcom/dualcore/teracookie/Automation;->rewardEarned(Ljava/lang/Object;Z)Z

    move-result v2

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v51

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v53

    if-nez v1, :cond_4f

    const-string v55, ""

    goto :goto_28

    :cond_4f
    invoke-virtual {v1}, La/s;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v55, v1

    :goto_28
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v57

    const-string v50, "round"

    const-string v52, "attempt"

    const-string v54, "progress"

    const-string v56, "advanced"

    filled-new-array/range {v50 .. v57}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "progress_after"

    invoke-virtual {v0, v3, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    if-eqz v2, :cond_50

    if-nez v78, :round_timeout_progress_advanced

    const/4 v1, 0x1

    goto/16 :goto_d

    :round_timeout_progress_advanced
    const/4 v1, 0x5

    goto/16 :goto_d

    :goto_29
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v8, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "watch_button_unavailable"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_50
    :goto_2a
    add-int/lit8 v12, v12, 0x1

    :goto_2a_no_increment
    :goto_attempt_increment
    move/from16 v3, v23

    const-string v6, ""

    const-string v13, ", \uc9c4\ud589 "

    const-string v9, "\ud68c"

    const-string v10, "completedRounds"

    const-string v5, "/"

    move-object/from16 v1, v83

    const-string v7, "run_cancelled"

    # Re-assert the budget on every retry. This used to be `const/4 v4, 0x2`, which
    # reset the cap to two on each loop even after the entry path had raised it, so the
    # 2->3 change only affected the first attempt.
    const/4 v4, 0x3

    goto/16 :goto_a

    :cond_51
    nop

    move/from16 v23, v3

    move-object/from16 v44, v5

    move-object/from16 v31, v6

    move-object/from16 v49, v7

    const-string v38, "\ud68c"

    const-string v43, "completedRounds"

    move-object/from16 v37, v13

    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->r()Z

    move-result v1

    if-eqz v1, :cond_48

    goto/16 :goto_25

    :goto_2b
    if-ne v1, v7, :cond_52

    iget-object v1, v0, La/t;->a:La/r;

    iget v2, v0, La/t;->e:I

    move-object v13, v1

    check-cast v13, Lcom/dualcore/teracookie/RewardAccessibilityService;

    move/from16 v17, v15

    const-string v15, "Progress read; no video was started"

    const/16 v16, 0x1

    const/16 v14, 0xb

    move/from16 v18, v2

    invoke-virtual/range {v13 .. v18}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v8, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "dry_run_complete"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void

    :cond_52
    move/from16 v17, v15

    const/4 v5, 0x1

    if-ne v1, v5, :cond_54

    iget v1, v0, La/t;->e:I

    add-int/2addr v1, v5

    iput v1, v0, La/t;->e:I

    const/4 v2, 0x0

    iput v2, v0, La/t;->h:I

    iget-object v1, v0, La/t;->a:La/r;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Reward progress advanced ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v0, La/t;->e:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, La/t;->c:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    iget v3, v0, La/t;->e:I

    move-object v13, v1

    check-cast v13, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/16 v16, 0x0

    const/16 v14, 0xa

    move/from16 v18, v3

    invoke-virtual/range {v13 .. v18}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v3, v0, La/t;->e:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "completedRounds"

    filled-new-array {v8, v1, v4, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "round_complete"

    invoke-virtual {v0, v3, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    # A rewarded round breaks any streak of benefit-entry failures, so the
    # handover rule only ever sees CONSECUTIVE entry failures.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->clearBenefitEntryFailures()V

    # Stop on the final credited round without another entry attempt.
    iget-object v1, v0, La/t;->a:La/r;
    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->dailyGoalsMet(Landroid/content/Context;)Z
    move-result v1
    if-nez v1, :daily_goals_met

    move v3, v2

    const/16 v20, 0x1

    :cond_53
    const/16 v12, 0xf

    goto/16 :goto_30

    :cond_54
    const/4 v2, 0x0

    const/4 v5, 0x4

    if-ne v1, v5, :cond_55

    iget-object v1, v0, La/t;->a:La/r;

    iget-boolean v2, v0, La/t;->b:Z

    iget v3, v0, La/t;->e:I

    move-object v13, v1

    check-cast v13, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const-string v15, "Stopped by user"

    move/from16 v16, v2

    move/from16 v18, v3

    const/16 v14, 0xe

    invoke-virtual/range {v13 .. v18}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v8, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "run_cancelled"

    invoke-virtual {v0, v3, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void

    :cond_55
    iget v3, v0, La/t;->h:I

    const/4 v9, 0x3

    if-lt v3, v9, :cond_58

    iget-object v1, v0, La/t;->g:La/s;

    if-nez v1, :cond_56

    const-string v9, ""

    goto :goto_2c

    :cond_56
    invoke-virtual {v1}, La/s;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v9, v1

    :goto_2c
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "TeraBox\uac00 \ubcf4\uc0c1 \uc9c0\uae09\uc744 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v0, La/t;->h:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\ud68c \uc5f0\uc18d \uac70\ubd80\ud588\uc2b5\ub2c8\ub2e4(\ubcf4\uc0c1 \uc218\ub839 \uc2e4\ud328). \uc644\ub8cc "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, La/t;->e:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\ud68c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_57

    const-string v6, ""

    goto :goto_2d

    :cond_57
    const-string v4, ", \uc9c4\ud589 "

    invoke-virtual {v4, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_2d
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". \uc77c\uc77c \ubcf4\uc0c1 \ud55c\ub3c4\uc5d0 \ub3c4\ub2ec\ud588\uc744 \uc218 \uc788\uc73c\ub2c8 \ub098\uc911\uc5d0 \ub2e4\uc2dc \uc2dc\ub3c4\ud558\uc2ed\uc2dc\uc624."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    iget v1, v0, La/t;->e:I

    iget-object v2, v0, La/t;->a:La/r;

    move-object v13, v2

    check-cast v13, Lcom/dualcore/teracookie/RewardAccessibilityService;

    iget-boolean v2, v0, La/t;->b:Z

    move/from16 v18, v1

    move/from16 v16, v2

    const/16 v14, 0xd

    invoke-virtual/range {v13 .. v18}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v1, v0, La/t;->h:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v1, v0, La/t;->e:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v2, "round"

    const-string v8, "progress"

    const-string v4, "consecutiveRefusals"

    const-string v6, "completedRounds"

    filled-new-array/range {v2 .. v9}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "run_stopped_claims_refused"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void

    :cond_58
    const/16 v20, 0x1

    add-int/lit8 v3, v23, 0x1

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v1}, La/p;->b(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    iget v4, v0, La/t;->e:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const-string v12, "consecutiveFailures"

    const-string v14, "completedRounds"

    const-string v8, "round"

    const-string v10, "reason"

    filled-new-array/range {v8 .. v15}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    # Running out of the daily allowance is not a failed round. Logging it as
    # round_failed inflated the failure count in every batch analysis, so name
    # the event differently while keeping the same payload. Both branches leave a
    # String in v5, so the register types agree where they meet.
    iget-boolean v5, v0, La/t;->dailyRewardDone:Z
    if-eqz v5, :round_fail_name_normal
    const-string v5, "round_skipped_daily_done"
    goto :round_fail_name_ready

    :round_fail_name_normal
    const-string v5, "round_failed"

    :round_fail_name_ready
    invoke-virtual {v0, v5, v4}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    # One TRY on this account just ended. The user's rule (2026-12-09) is
    # "진행 시도를 3번해보고 안되면 진행불가하고 다음 계정으로 로그인해서 진행해":
    # three tries, then declare this account unavailable and sign in to the next one.
    # 2026-12-11 correction: "3회연속보상이 아니라 광고진입으로 해야해". The Java
    # method ignores this call when an ad actually started this round
    # (adsThisRound > 0), so a watched ad that paid nothing never spends the
    # three-try budget. noteAdStarting() also clears the streak.
    #
    # No `dailyRewardDone` check: that flag means the allowance is gone, and this
    # path is only reached when the round produced nothing, which is exactly the
    # condition the try counter exists to measure. Skipping it made
    # entryFailures stay at 0 while three rounds failed (measured 0.9.335).
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->noteBenefitEntryFailure()V

    const/4 v9, 0x3

    # The daily allowance being used up is not a malfunction: stop right away
    # with a clear message instead of waiting for three failed rounds.
    iget-boolean v9, v0, La/t;->dailyRewardDone:Z
    if-eqz v9, :daily_done_not_detected

    :daily_goals_met

    iget-object v2, v0, La/t;->a:La/r;

    # TeraBox hides the progress counter once the allowance is gone, so record the
    # full count here; otherwise the dashboard freezes at the last value read
    # (199/200) even though the day really is finished. v2 stays a service
    # reference, so no register types change.
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->markDailyRewardComplete(Ljava/lang/Object;)V

    # With multi-account on, this account being finished is not the end of the
    # night: switch TeraBox to one that has not run today and book a fresh run.
    # The switch and the booking both happen here, on the device; the worker still
    # returns normally and the RUN_SLOT_0 alarm picks the new account up, so the
    # loop itself is untouched. Returns false (and changes nothing) when the
    # setting is off or every account has already run.
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->onDailyRewardDone(Ljava/lang/Object;)Z

    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "\uc624\ub298\uc740 \ubcf4\uc0c1\uc744 \ubaa8\ub4e0 \ubc1b\uc558\uc2b5\ub2c8\ub2e4. \uc774\ubc88 \uc2e4\ud589 \uc644\ub8cc "
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v4, v0, La/t;->e:I
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v4, "\ud68c. \ub2e4\uc2dc \ucd08\uae30\ud654\ub41c \ub4a4 \uc2e4\ud589\ud558\uc2ed\uc2dc\uc624."
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    move-object v13, v3

    iget-boolean v14, v0, La/t;->b:Z
    iget v3, v0, La/t;->e:I
    move-object v11, v2
    check-cast v11, Lcom/dualcore/teracookie/RewardAccessibilityService;
    move/from16 v16, v3
    move/from16 v15, v17
    const/16 v12, 0xc
    invoke-virtual/range {v11 .. v16}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    iget v4, v0, La/t;->e:I
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    const-string v2, "round"
    const-string v4, "completedRounds"
    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/Object;
    move-result-object v2
    invoke-static {v2}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v2
    const-string v3, "run_daily_reward_done"
    invoke-virtual {v0, v3, v2}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    return-void

    :daily_done_not_detected
    # 2026-12-11 user correction: entry failures, not reward failures.
    # Stop/hand over only after three rounds that never ENTERED an ad. A watched
    # ad that paid nothing (v3 = consecutiveFailures) keeps the same account in
    # the round loop. benefitEntryFailures() is incremented only when no ad
    # started, so reward-only failures can no longer end the run.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->benefitEntryFailures()I

    move-result v3

    const/4 v9, 0x3

    if-lt v3, v9, :cond_53

    iget-object v2, v0, La/t;->a:La/r;

    iget v3, v0, La/t;->e:I

    if-lez v3, :cond_59

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "3\ud68c \uc5f0\uc18d \uad11\uace0 \uc9c4\uc785\uc5d0 \uc2e4\ud328\ud574 \uc911\ub2e8\ud588\uc2b5\ub2c8\ub2e4. \uc644\ub8cc "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v0, La/t;->e:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "\ud68c. \uc77c\uc77c \uad11\uace0 \uc7ac\uace0\uac00 \uc18c\uc9c4\ub418\uc5c8\uc744 \uc218 \uc788\uc2b5\ub2c8\ub2e4."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_2e
    move-object v13, v3

    goto :goto_2f

    :cond_59
    const-string v3, "\ud61c\ud0dd \uc0c1\uc790\uac00 \ubcf4\uc774\uc9c0 \uc54a\uac70\ub098 \ubcf4\uc0c1 \uc9c4\ud589\uc744 \ud655\uc778\ud558\uc9c0 \ubabb\ud588\uc2b5\ub2c8\ub2e4. TeraBox\uc5d0\uc11c \ud61c\ud0dd \uc0c1\uc790\ub97c \uc9c1\uc811 \uc5f0 \ub4a4 \uc7ac\uc2dc\ub3c4\ud558\uc2ed\uc2dc\uc624."

    goto :goto_2e

    :goto_2f
    iget-boolean v14, v0, La/t;->b:Z

    iget v3, v0, La/t;->e:I

    move-object v11, v2

    check-cast v11, Lcom/dualcore/teracookie/RewardAccessibilityService;

    move/from16 v16, v3

    move/from16 v15, v17

    const/16 v12, 0xf

    invoke-virtual/range {v11 .. v16}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1}, La/p;->b(I)Ljava/lang/String;

    move-result-object v5

    iget v1, v0, La/t;->e:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v4, "reason"

    const-string v6, "completedRounds"

    const-string v2, "round"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "run_failed"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    # Multi-account handover on the "3 rounds produced nothing" path.
    #
    # This path used to log run_failed and return, which is where multi-account
    # stalled: dailyRewardDone (and therefore onDailyRewardDone) is only set when
    # the counter is absent or the tiers read claimed. An account whose counter
    # still renders, e.g. "0/70" with no inventory, matched neither, so the run
    # ended and the other accounts were never tried.
    #
    # v84..v87 are reserved for /range bridges to Java helpers. v0 (this) is
    # untouched, and the event above has already been emitted, so a switch here
    # cannot distort the failure record.
    #
    # Signature is (Object service, String progressText, int failures). The
    # progress text is deliberately empty here: the caller re-reads the live
    # counter inside onRunEndedWithoutRewards, which is more accurate than the
    # value captured before this round's ad.
    iget-object v1, v0, La/t;->a:La/r;
    move-object/from16 v84, v1
    const-string v2, ""
    move-object/from16 v85, v2
    const/4 v1, 0x3
    move/from16 v86, v1
    invoke-static/range {v84 .. v86}, Lcom/dualcore/teracookie/Automation;->onRunEndedWithoutRewards(Ljava/lang/Object;Ljava/lang/String;I)Z

    return-void

    :goto_30
    # Start the no-new-ad idle window after this round resolves, not when its ad began.
    invoke-direct {v0}, La/t;->resetNoAdIdleClock()V

    add-int/lit8 v15, v17, 0x1

    move v8, v2

    move v4, v7

    const-string v6, ""

    move-object/from16 v1, v83

    goto/16 :goto_5

    :cond_5a
    move-object v3, v7

    move-object v4, v10

    move-object v5, v13

    move-object v8, v14

    const/16 v21, 0xe

    iget-object v1, v0, La/t;->a:La/r;

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->r()Z

    move-result v1

    if-eqz v1, :cond_5b

    iget-object v1, v0, La/t;->a:La/r;

    iget-boolean v2, v0, La/t;->b:Z

    iget v4, v0, La/t;->e:I

    move-object/from16 v20, v1

    check-cast v20, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const-string v22, "Stopped by user"

    move/from16 v25, v4

    move/from16 v23, v2

    move/from16 v24, v4

    invoke-virtual/range {v20 .. v25}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    iget v1, v0, La/t;->e:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v8, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void

    :cond_5b
    iget-object v1, v0, La/t;->a:La/r;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Configured rounds completed ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v0, La/t;->e:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, La/t;->c:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget v9, v0, La/t;->c:I

    iget v10, v0, La/t;->e:I

    move-object v5, v1

    check-cast v5, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v8, 0x0

    const/16 v6, 0xc

    invoke-virtual/range {v5 .. v10}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    iget v1, v0, La/t;->c:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, v0, La/t;->e:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "configuredRounds"

    filled-new-array {v3, v1, v4, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "run_complete"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    iget-object v1, v0, La/t;->a:La/r;

    iget v2, v0, La/t;->c:I

    iget v3, v0, La/t;->e:I

    invoke-static {v1, v2, v3}, Lcom/dualcore/teracookie/Automation;->onConfiguredRoundsComplete(Ljava/lang/Object;II)V

    return-void

    :goto_31
    iget-object v1, v0, La/t;->a:La/r;

    iget-boolean v14, v0, La/t;->b:Z

    iget v2, v0, La/t;->e:I

    move-object v11, v1

    check-cast v11, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const-string v13, "Could not launch TeraBox"

    const/4 v15, 0x0

    move/from16 v16, v2

    invoke-virtual/range {v11 .. v16}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    return-void

    :cond_5c
    nop

    const/16 v12, 0xf

    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    iget-boolean v14, v0, La/t;->b:Z

    iget v1, v0, La/t;->e:I

    move-object v11, v10

    check-cast v11, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v15, 0x0

    move/from16 v16, v1

    invoke-virtual/range {v11 .. v16}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    const-string v1, "target_version_rejected"

    const-string v3, "foundVersion"

    filled-new-array {v3, v5}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_2
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_2} :catch_1

    return-void

    :catch_1
    :goto_32
    iget v1, v0, La/t;->e:I

    iget-boolean v14, v0, La/t;->b:Z

    const/4 v15, 0x0

    const-string v13, "TeraBox is not installed"

    move/from16 v16, v1

    move-object v11, v4

    invoke-virtual/range {v11 .. v16}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    move-object/from16 v1, v83

    filled-new-array {v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "target_missing"

    invoke-virtual {v0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    :goto_33
    return-void
.end method

.method public final p()Z
    .locals 5

    iget-boolean v0, p0, La/t;->q:Z
    if-nez v0, :unexpected_screen_not_found

    iget-object v0, p0, La/t;->a:La/r;
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;
    const-string v2, "com.dubox.drive"
    iget-object v3, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :unexpected_screen_not_found

    iget-object v1, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;
    if-eqz v1, :unexpected_screen_not_found
    const-string v2, "LocalMediaBackupListActivity"
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :unexpected_screen_not_found

    invoke-virtual {p0}, La/t;->s()Z
    move-result v3
    if-eqz v3, :unexpected_screen_try_home_recovery

    :unexpected_screen_home_confirmed
    # Fail this round only after TeraBox MainActivity has been confirmed.
    const-wide/16 v0, 0x0
    iput-wide v0, p0, La/t;->p:J
    iget v0, p0, La/t;->e:I
    add-int/lit8 v0, v0, 0x1
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    iget-object v4, p0, La/t;->a:La/r;
    check-cast v4, Lcom/dualcore/teracookie/RewardAccessibilityService;
    iget-object v4, v4, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;
    const-string v1, "round"
    const-string v2, "windowClass"
    filled-new-array {v1, v3, v2, v4}, [Ljava/lang/Object;
    move-result-object v0
    invoke-static {v0}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v0
    const-string v2, "unexpected_screen_recovered"
    invoke-virtual {p0, v2, v0}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    const/4 v0, 0x0
    return v0

    :unexpected_screen_try_home_recovery
    # Back navigation did not reach MainActivity. Use guarded home recovery,
    # then continue only if the target activity is confirmed.
    const/4 v2, 0x1
    iput-boolean v2, p0, La/t;->q:Z
    iget v2, p0, La/t;->e:I
    add-int/lit8 v2, v2, 0x1
    const/4 v3, 0x1
    invoke-virtual {p0, v2, v3}, La/t;->c(II)Z
    const/4 v2, 0x0
    iput-boolean v2, p0, La/t;->q:Z
    invoke-virtual {p0}, La/t;->s()Z
    move-result v3
    if-eqz v3, :unexpected_screen_recovery_unconfirmed
    goto :unexpected_screen_home_confirmed

    :unexpected_screen_recovery_unconfirmed
    const-string v2, "unexpected_screen_recovery_failed"
    const-string v4, "TeraBox \ud648 \ubcf5\uadc0\ub97c \ud655\uc778\ud558\uc9c0 \ubabb\ud574 \ub77c\uc6b4\ub4dc\ub97c \uc2e4\ud328 \ucc98\ub9ac\ud558\uace0 \uc790\ub3d9 \uc2e4\ud589\uc744 \uba48\ucd94\uc2b5\ub2c8\ub2e4. \ud654\uba74\uc744 \uc218\ub3d9\uc73c\ub85c \ud655\uc778\ud558\uc138\uc694."
    invoke-virtual {p0, v2, v4, v1}, La/t;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    const/4 v0, 0x1
    return v0

    :unexpected_screen_not_found
    const/4 v0, 0x0
    return v0
.end method

.method public final q()Z
    .locals 12

    # This round's deadline was already handled: report "no timeout" so the
    # waits that follow (ad escape, reward check) actually run. Otherwise every
    # wait returned instantly and the reward check saw the old ad screen.
    iget-boolean v9, p0, La/t;->roundTimedOut:Z
    if-nez v9, :round_timeout_recovery_wait

    # Allow short recovery waits to finish after the deadline.
    iget-boolean v9, p0, La/t;->q:Z
    if-nez v9, :round_timeout_recovery_wait

    iget-wide v0, p0, La/t;->p:J
    const-wide/16 v2, 0x0
    cmp-long v4, v0, v2
    if-lez v4, :round_deadline_not_reached

    # The deadline is set once per round, but a round can take a second attempt,
    # and that attempt inherits whatever budget the first one left. When the first
    # attempt used it all, the retry was declared timed out the instant its ad
    # started (observed 0.04s after ad_started) and the round failed without the
    # retry ever getting a chance. Give an attempt whose ad has only just begun a
    # little room; the attempt count is bounded elsewhere, so a round cannot stretch
    # indefinitely.
    iget-wide v2, p0, La/t;->f:J
    invoke-static {v2, v3}, Lcom/dualcore/teracookie/Automation;->adTooYoungToTimeOut(J)Z
    move-result v4
    if-nez v4, :round_deadline_not_reached

    # Round budget comes from Automation so the shorter trial budget can be
    # compared against the current one inside a single batch. v2/v3 were only
    # holding the zero compared above, so reusing them here is safe.
    #
    # f:J is the ad start time, and clearAdStart() zeroes Automation.lastAdStartMs when
    # the ad returns, but this field is untouched, so a finished ad keeps its start time.
    # A zero therefore means "no ad is running" and the deadline must not fire.
    #
    # A flag-based version of this (0.9.154) was tried and reverted: attempt 3 starts by
    # calling markAdStarted via the normal ad-start path, which cleared the flag before
    # q() ever read it, and run5 came out worse than run4 (14/3 vs 31/2). The field
    # check stays because it cannot be cleared by a later attempt.
    iget-wide v2, p0, La/t;->f:J

    const-wide/16 v10, 0x0

    cmp-long v4, v2, v10

    if-lez v4, :round_deadline_not_reached

    invoke-static {v2, v3}, Lcom/dualcore/teracookie/Automation;->adTooYoungToTimeOut(J)Z
    move-result v4
    if-nez v4, :round_deadline_not_reached

    # A Pangle reward video shows a bare "13s" ticker and only reveals its X once
    # the countdown ends; sampling it here lets roundDeadlineMs extend the budget
    # instead of abandoning a healthy ad at 120s (11-08 r12 timed out that way).
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->sampleRewardCountdownFromService()V
    iget v2, p0, La/t;->currentRound:I
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->roundDeadlineMs(I)J
    move-result-wide v2
    add-long/2addr v0, v2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    cmp-long v4, v2, v0
    if-ltz v4, :round_deadline_not_reached

    iget-boolean v9, p0, La/t;->advanceClicked:Z
    if-eqz v9, :round_timeout_try_endcard_transition

    # Give a successfully advanced end card 15 seconds to expose its X.
    const-wide/16 v10, 0x3a98
    add-long/2addr v0, v10
    cmp-long v4, v2, v0
    if-gez v4, :round_timeout_return_home
    goto :round_deadline_not_reached

    :round_timeout_try_endcard_transition
    invoke-direct {p0}, La/t;->tryAdvanceEndcard()Z
    move-result v9
    if-eqz v9, :round_timeout_return_home
    const/4 v0, 0x0
    return v0

    :round_timeout_return_home
    # If AppLovin left the ad open after its full watch and transition grace,
    # retry system Back up to three times with the confirmation wait between tries.
    iget v9, p0, La/t;->timeoutBackAttempts:I
    const/4 v10, 0x3
    if-ge v9, v10, :round_timeout_log_failure

    iget-object v0, p0, La/t;->a:La/r;
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;
    iget-object v1, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;
    if-eqz v1, :round_timeout_log_failure
    const-string v2, "AppLovinFullscreenActivity"
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v3
    if-eqz v3, :round_timeout_log_failure

    const/4 v3, 0x1
    iput-boolean v3, p0, La/t;->timeoutBackAttempted:Z
    add-int/lit8 v9, v9, 0x1
    iput v9, p0, La/t;->timeoutBackAttempts:I

    const/4 v4, 0x1
    invoke-virtual {v0, v4}, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z
    move-result v9

    # Start a 15-second confirmation window after each Back attempt.
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v10
    const-wide/32 v0, 0x1d4c0
    sub-long/2addr v10, v0
    iget-boolean v0, p0, La/t;->advanceClicked:Z
    if-nez v0, :timeout_back_deadline_set
    const-wide/16 v0, 0x3a98
    add-long/2addr v10, v0
    :timeout_back_deadline_set
    iput-wide v10, p0, La/t;->p:J

    const-string v1, "round"
    iget v2, p0, La/t;->currentRound:I
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    const-string v3, "attempt"
    iget v4, p0, La/t;->currentAttempt:I
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    const-string v5, "dispatchAccepted"
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v6
    const-string v7, "windowClass"
    iget-object v0, p0, La/t;->a:La/r;
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;
    iget-object v8, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;
    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;
    move-result-object v1
    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "round_timeout_back_recovery"
    invoke-virtual {p0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    if-eqz v9, :round_timeout_log_failure
    const/4 v0, 0x0
    return v0

    :round_timeout_log_failure
    # Handle the deadline once per round. Without this guard the checks that
    # run right after the timeout (progress read, dialog handling) trip the
    # same branch again and restart TeraBox repeatedly, which leaves the next
    # round without the benefits page.
    iget-boolean v9, p0, La/t;->roundTimedOut:Z
    if-eqz v9, :round_timeout_first_time
    const/4 v0, 0x1
    return v0

    :round_timeout_first_time
    iget-object v0, p0, La/t;->a:La/r;
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;
    iget v9, p0, La/t;->currentRound:I
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v9
    const-string v1, "round"
    move-object v2, v9
    iget v9, p0, La/t;->currentAttempt:I
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v9
    const-string v3, "attempt"
    move-object v4, v9
    const-string v5, "windowClass"
    iget-object v6, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;
    const-string v7, "package"
    iget-object v8, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;
    move-result-object v5
    invoke-static {v5}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v5
    const-string v6, "round_timeout_detected"
    invoke-virtual {p0, v6, v5}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    # Record what is actually on screen at the deadline. The 11-17 investigation had to
    # guess between "blank surface" and "ad with no reachable X" because nothing was
    # logged here; one line settles it next time.
    iget-object v1, p0, La/t;->a:La/r;
    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;
    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v4
    const-string v5, "round_timeout"
    invoke-virtual {v1, v5, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->n(Ljava/lang/String;Ljava/util/List;)V

    const-string v1, "round_timeout_ad_left_open"
    const-string v2, "Ad observation timed out after the end-card transition grace; no close X appeared and three Back recovery attempts did not return to TeraBox."
    iget-object v3, p0, La/t;->a:La/r;
    check-cast v3, Lcom/dualcore/teracookie/RewardAccessibilityService;
    iget-object v4, v3, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;
    filled-new-array {v1, v4}, [Ljava/lang/Object;
    move-result-object v5
    invoke-static {v5}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v5
    invoke-virtual {p0, v1, v5}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    # End only this round: the watch loop reads roundTimedOut and reports
    # TIMED_OUT, so the batch keeps going until three rounds fail in a row.
    # Escape the ad surface (Back/Home/clear-top) instead of the plain home
    # recovery, because the reward check right after this needs the TeraBox
    # benefits page: the ad often did pay out even though it never closed.
    const/4 v1, 0x1
    iput-boolean v1, p0, La/t;->roundTimedOut:Z

    # Bring TeraBox back to the front. c() is not used here: once the stop flag
    # is set its internal waits are skipped, so it returned instantly and the
    # reward check still saw the ad surface.
    invoke-virtual {p0}, La/t;->s()Z

    # Give TeraBox a moment to draw its own screen again before the reward
    # check that runs right after this.
    const-wide/16 v1, 0xbb8
    :try_start_timeout_settle
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_timeout_settle
    .catch Ljava/lang/InterruptedException; {:try_start_timeout_settle .. :try_end_timeout_settle} :catch_timeout_settle
    goto :timeout_settled

    :catch_timeout_settle
    move-exception v1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    :timeout_settled
    const/4 v0, 0x1
    return v0

    :round_timeout_recovery_wait
    const/4 v0, 0x0
    return v0

    :round_deadline_not_reached
    const/4 v0, 0x0
    return v0
.end method

.method private static isExternalStorePackage(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :external_store_package_false

    # A home launcher counts too. MEASURED 2026-12-09 on the Samsung A55: an
    # AppLovin creative dropped the phone to com.sec.android.app.launcher 11.6 s into
    # the watch, this check did not include launchers, and the round sat with
    # home_probe home:false until it was cancelled - the reward was lost. Launchers
    # differ per OEM, so Java matches them by shape.
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->isHomeLauncherPackage(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :external_store_package_true

    const-string v0, "com.android.vending"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :external_store_package_true

    const-string v0, "com.sec.android.app.samsungapps"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :external_store_package_true

    # Browsers belong here too. A miBridge creative opened com.sec.android.app.sbrowser
    # right after its X was accepted, and because this check did not cover the browser
    # nothing closed it: the round sat 96s with no event, hit no_approved_ad_close at
    # 135s and force-restarted TeraBox (1113-run8 round 1). Chrome and the Samsung
    # browser in beta are the same case.
    const-string v0, "com.sec.android.app.sbrowser"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :external_store_package_true

    const-string v0, "com.sec.android.app.sbrowser.beta"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :external_store_package_true

    const-string v0, "com.android.chrome"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :external_store_package_true

    :external_store_package_false
    const/4 v0, 0x0
    return v0

    :external_store_package_true
    const/4 v1, 0x1
    return v1
.end method

.method private final logAdLinkReturnIfNeeded()V
    .locals 5

    iget-boolean v0, p0, La/t;->adLinkClicked:Z
    if-eqz v0, :link_return_log_done
    iget-boolean v0, p0, La/t;->externalLinkReturnAttempted:Z
    if-eqz v0, :link_return_log_done

    const-string v0, "round"
    iget v1, p0, La/t;->currentRound:I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    const-string v2, "attempt"
    iget v3, p0, La/t;->currentAttempt:I
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;
    move-result-object v4
    invoke-static {v4}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v4
    const-string v0, "foregroundPackage"
    const-string v1, "com.dubox.drive"
    invoke-static {v4, v0, v1}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v0, "linkAttempt"
    iget v1, p0, La/t;->adLinkAttempts:I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static {v4, v0, v1}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v0, "ad_link_returned_to_terabox"
    invoke-virtual {p0, v0, v4}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    const/4 v0, 0x0
    iput-boolean v0, p0, La/t;->adLinkClicked:Z
    iput-boolean v0, p0, La/t;->externalLinkReturnAttempted:Z
    iget v1, p0, La/t;->adLinkAttempts:I
    const/4 v2, 0x1
    if-ne v1, v2, :link_return_no_retry
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v1
    iput-wide v1, p0, La/t;->adLinkReturnTime:J
    const/4 v0, 0x1
    iput-boolean v0, p0, La/t;->adLinkRetryReady:Z

    :link_return_no_retry

    :link_return_log_done
    return-void
.end method

.method private static storeStillForeground(La/t;)Z
    .locals 3

    # True while a store app is still in front, so the caller knows whether
    # another close attempt is needed.
    iget-object v0, p0, La/t;->a:La/r;
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;
    iget-object v1, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    invoke-static {v1}, La/t;->isExternalStorePackage(Ljava/lang/String;)Z
    move-result v2
    return v2
.end method

.method private final requestExternalStoreReturn(Ljava/lang/String;Lorg/json/JSONObject;)Z
    .locals 5

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->isOverlayPaused()Z
    move-result v0
    if-eqz v0, :external_store_return_not_paused
    const/4 v0, 0x0
    return v0

    :external_store_return_not_paused
    invoke-static {p1}, La/t;->isExternalStorePackage(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :external_return_package_allowed
    iget-boolean v0, p0, La/t;->adLinkClicked:Z
    if-eqz v0, :external_store_return_not_requested
    iget-boolean v0, p0, La/t;->externalLinkReturnAttempted:Z
    if-nez v0, :external_store_return_not_requested

    :external_return_package_allowed

    iget-object v0, p0, La/t;->a:La/r;
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;
    iget-object v1, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    if-eqz v1, :external_store_return_not_requested
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :external_store_return_not_requested

    const/4 v1, 0x1
    iput-boolean v1, p0, La/t;->externalLinkReturnAttempted:Z

    iget-boolean v1, p0, La/t;->adLinkClicked:Z
    if-eqz v1, :external_store_return_legacy_back

    # Close the store and check whether TeraBox is back before trying again,
    # instead of always repeating three times.
    const/4 v3, 0x0
    const/4 v4, 0x0

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->closeStoreIfForeground()Z
    move-result v2
    if-eqz v2, :external_store_return_log_result
    const/4 v3, 0x1
    add-int/lit8 v4, v4, 0x1
    # sleep reads v1/v2 as a wide pair; v2 is only clobbered by the move-result after it,
    # so the original form is fine. v10 would be out of range here (.locals 5).
    const-wide/16 v1, 0x384
    invoke-static {v1, v2}, Landroid/os/SystemClock;->sleep(J)V

    invoke-static {p0}, La/t;->storeStillForeground(La/t;)Z
    move-result v2
    if-eqz v2, :external_store_return_log_result

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->closeStoreIfForeground()Z
    move-result v2
    if-eqz v2, :external_store_return_log_result
    add-int/lit8 v4, v4, 0x1
    const-wide/16 v1, 0x384
    invoke-static {v1, v2}, Landroid/os/SystemClock;->sleep(J)V

    invoke-static {p0}, La/t;->storeStillForeground(La/t;)Z
    move-result v2
    if-eqz v2, :external_store_return_log_result

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->closeStoreIfForeground()Z
    move-result v2
    if-eqz v2, :external_store_return_log_result
    add-int/lit8 v4, v4, 0x1
    goto :external_store_return_log_result

    :external_store_return_legacy_back
    # Do not dispatch Back to leave the store; terminate the foreground store
    # process and bring TeraBox back instead.
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->closeStoreIfForeground()Z
    move-result v2
    move v3, v2
    move v4, v2

    :external_store_return_log_result
    move v1, v3
    move v2, v4
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v3
    const-string v4, "dispatchAccepted"
    invoke-static {p2, v4, v3}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    const-string v4, "backDispatchesAccepted"
    invoke-static {p2, v4, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    iget-boolean v3, p0, La/t;->adLinkClicked:Z
    if-eqz v3, :external_store_return_store_event
    const-string v4, "ad_external_link_return_requested"
    goto :external_store_return_log

    :external_store_return_store_event
    const-string v4, "ad_external_store_return_requested"

    :external_store_return_log
    invoke-virtual {p0, v4, p2}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    return v1

    :external_store_return_not_requested
    const/4 v0, 0x0
    return v0
.end method

.method private final logCloseActionResult(La/q;Ljava/lang/String;ZIIJ)V
    .locals 9

    move-object v1, p0
    iget-object v2, p1, La/q;->b:La/A;
    move-object v3, p2
    move v4, p3
    move v5, p4
    move v6, p5
    move-wide/from16 v7, p6
    invoke-direct/range {v1 .. v8}, La/t;->logCloseActionResult(La/A;Ljava/lang/String;ZIIJ)V
    return-void
.end method

.method private final logCloseActionResult(La/A;Ljava/lang/String;ZIIJ)V
    .locals 4

    new-instance v0, Lorg/json/JSONObject;
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "round"
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "attempt"
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "path"
    invoke-static {v0, v1, p2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "dispatchAccepted"
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v2
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "watchedMs"
    invoke-static {p6, p7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v2
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v3, p0, La/t;->a:La/r;
    check-cast v3, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const-string v1, "windowPackage"
    iget-object v2, v3, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "windowClass"
    iget-object v2, v3, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "nodePackage"
    iget-object v2, p1, La/A;->a:Ljava/lang/String;
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "nodeClass"
    iget-object v2, p1, La/A;->b:Ljava/lang/String;
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "resourceId"
    iget-object v2, p1, La/A;->c:Ljava/lang/String;
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "resourceIdSegment"
    invoke-virtual {p1}, La/A;->e()Ljava/lang/String;
    move-result-object v2
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "label"
    invoke-virtual {p1}, La/A;->d()Ljava/lang/String;
    move-result-object v2
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "clickable"
    iget-boolean v2, p1, La/A;->f:Z
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v2
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "enabled"
    iget-boolean v2, p1, La/A;->g:Z
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v2
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "visible"
    iget-boolean v2, p1, La/A;->h:Z
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v2
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "boundsLeft"
    iget v2, p1, La/A;->i:I
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "boundsTop"
    iget v2, p1, La/A;->j:I
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "boundsRight"
    iget v2, p1, La/A;->k:I
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "boundsBottom"
    iget v2, p1, La/A;->l:I
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "centerX"
    invoke-virtual {p1}, La/A;->a()I
    move-result v2
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "centerY"
    invoke-virtual {p1}, La/A;->b()I
    move-result v2
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "ad_close_action_result"
    invoke-virtual {p0, v1, v0}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    # Dispatch means an attempt was queued, not that the ad screen closed.
    invoke-static/range {p1 .. p7}, Lcom/dualcore/teracookie/AdPatternTrace;->onCloseAttempt(La/A;Ljava/lang/String;ZIIJ)V
    return-void
.end method

.method private final tryAdvanceHtmlStageLeft()Z
    .locals 15

    # The observed Gacha interactive HTML ad has a small upper-left transition
    # control represented as an unlabeled, non-clickable View. Some creatives
    # need a second bounded-node tap to reach the end card; cap this at two.
    iget v0, p0, La/t;->htmlStageTransitionAttempts:I
    const/4 v1, 0x2
    if-ge v0, v1, :html_left_rejected
    if-lez v0, :html_left_attempt_ready
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    iget-wide v4, p0, La/t;->htmlStageLastTransitionMs:J
    sub-long/2addr v2, v4
    const-wide/16 v4, 0x1388
    cmp-long v6, v2, v4
    if-ltz v6, :html_left_rejected

    :html_left_attempt_ready

    iget-object v1, p0, La/t;->a:La/r;
    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;
    const-string v2, "com.dubox.drive"
    iget-object v3, v1, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :html_left_rejected

    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v5
    if-eqz v5, :html_left_rejected
    invoke-static {v1}, La/d;->b(Landroid/content/Context;)La/d;
    move-result-object v6
    iget v7, v6, La/d;->e:I
    iget v8, v6, La/d;->f:I
    invoke-static {v5, v7, v8}, La/m;->ac(Ljava/util/List;II)Z
    move-result v13
    const/4 v11, 0x0
    if-eqz v13, :html_left_generic_playable_probe
    invoke-static {v5, v7, v8}, La/m;->ae(Ljava/util/List;II)La/A;
    move-result-object v10
    if-eqz v10, :html_left_find_parent_view
    goto :html_left_control_ready

    :html_left_find_parent_view
    invoke-static {v5, v7, v8}, La/m;->ad(Ljava/util/List;II)La/A;
    move-result-object v10
    goto :html_left_control_ready

    :html_left_generic_playable_probe
    # Cocos playables have their own observed Play Now transition. Do not
    # mistake an unrelated small image inside the game canvas for that button.
    invoke-static {v5, v7, v8}, La/m;->z(Ljava/util/List;II)Z
    move-result v12
    if-eqz v12, :html_left_generic_not_cocos
    goto :html_left_generic_no_control

    :html_left_generic_not_cocos
    # Other AppLovin playable screens can use the same upper-left transition
    # control. Require a full-screen playable root and reject store badges.
    invoke-static {v5, v7, v8}, La/m;->af(Ljava/util/List;II)Z
    move-result v11
    if-eqz v11, :html_left_generic_no_control
    invoke-static {v5, v7, v8}, La/m;->ag(Ljava/util/List;II)La/A;
    move-result-object v10
    goto :html_left_control_ready

    :html_left_generic_no_control
    const/4 v10, 0x0

    :html_left_control_ready

    # The html stage-transition probe lived here. It logged, at most twice per run,
    # which marker and control the HTML ad stage exposed, and changed no behaviour.
    # Removed as debug-only; the branches below still do the real work.
    goto :html_left_probe_done

    :html_left_probe_done
    if-eqz v13, :html_left_require_generic_marker
    if-eqz v10, :html_left_rejected
    goto :html_left_stage_marker_ready

    :html_left_require_generic_marker
    if-eqz v11, :html_left_rejected
    if-eqz v10, :html_left_rejected

    :html_left_stage_marker_ready

    # Leave a real close control to the normal close-X scanner.
    invoke-static {v5, v7, v8}, La/m;->w(Ljava/util/List;II)La/A;
    move-result-object v9
    if-nez v9, :html_left_rejected
    invoke-static {v5, v7, v8}, La/m;->y(Ljava/util/List;II)La/A;
    move-result-object v9
    if-nez v9, :html_left_rejected

    if-eqz v10, :html_left_rejected

    const/4 v8, 0x0
    if-eqz v13, :html_left_route_kind_ready
    const/4 v8, 0x1

    :html_left_route_kind_ready
    const/4 v0, 0x1
    iput-boolean v0, p0, La/t;->playableLeftAttempted:Z
    iput-boolean v0, p0, La/t;->advanceClicked:Z
    const-string v3, "android.widget.Image"
    iget-object v4, v10, La/A;->b:Ljava/lang/String;
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :html_left_parent_point
    # The small Image node is the observed left transition control. Its bounds
    # move between creatives, so tap its own center instead of a fixed x.
    invoke-virtual {v10}, La/A;->a()I
    move-result v11
    invoke-virtual {v10}, La/A;->b()I
    move-result v12
    goto :html_left_point_ready

    :html_left_parent_point
    # The outer view includes invisible padding; target the visible circle's
    # center, which sits about one-third across and 44% down this observed node.
    iget v11, v10, La/A;->i:I
    invoke-virtual {v10}, La/A;->f()I
    move-result v3
    mul-int/lit8 v3, v3, 0x21
    div-int/lit8 v3, v3, 0x64
    add-int/2addr v11, v3
    iget v12, v10, La/A;->j:I
    invoke-virtual {v10}, La/A;->c()I
    move-result v3
    mul-int/lit8 v3, v3, 0x2c
    div-int/lit8 v3, v3, 0x64
    add-int/2addr v12, v3

    :html_left_point_ready
    iget v0, p0, La/t;->htmlStageTransitionAttempts:I
    add-int/lit8 v0, v0, 0x1
    iput v0, p0, La/t;->htmlStageTransitionAttempts:I
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v4
    iput-wide v4, p0, La/t;->htmlStageLastTransitionMs:J
    invoke-virtual {v1, v11, v12, v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z
    move-result v13

    const-string v3, "round"
    iget v4, p0, La/t;->currentRound:I
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    const-string v6, "attempt"
    iget v9, p0, La/t;->currentAttempt:I
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v9
    filled-new-array {v3, v4, v6, v9}, [Ljava/lang/Object;
    move-result-object v14
    invoke-static {v14}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v14

    const-string v3, "tapX"
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "tapY"
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "transitionStep"
    iget v4, p0, La/t;->htmlStageTransitionAttempts:I
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "dispatchAccepted"
    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "action"
    if-eqz v8, :html_left_generic_action_name
    const-string v4, "applovin_interactive_html_stage_left_button"
    goto :html_left_action_name_ready

    :html_left_generic_action_name
    const-string v4, "applovin_playable_left_transition_button"

    :html_left_action_name_ready
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz v13, :html_left_dispatch_rejected
    const-string v3, "ad_playable_left_transition_clicked"
    invoke-virtual {p0, v3, v14}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    :html_left_transition_done
    const/4 v0, 0x1
    return v0

    :html_left_dispatch_rejected
    const-string v3, "ad_playable_left_transition_dispatch_rejected"
    invoke-virtual {p0, v3, v14}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    :html_left_rejected
    const/4 v0, 0x0
    return v0
.end method

.method private final tryAdvanceCocosLeft()Z
    .locals 12

    # The classifier returns a small unlabeled upper-left icon only inside a
    # Cocos3d playable, after the tutorial swipe was accepted and no X exists.
    iget-boolean v0, p0, La/t;->cocosGameplaySwipeDispatched:Z
    if-eqz v0, :cocos_left_rejected
    iget-boolean v0, p0, La/t;->playableLeftAttempted:Z
    if-nez v0, :cocos_left_rejected
    iget-object v1, p0, La/t;->a:La/r;
    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;
    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v2
    if-eqz v2, :cocos_left_rejected
    invoke-static {v1}, La/d;->b(Landroid/content/Context;)La/d;
    move-result-object v3
    iget v4, v3, La/d;->e:I
    iget v5, v3, La/d;->f:I
    invoke-static {v2, v4, v5}, La/m;->ai(Ljava/util/List;II)La/A;
    move-result-object v6
    if-eqz v6, :cocos_left_rejected

    invoke-virtual {v6}, La/A;->a()I
    move-result v7
    invoke-virtual {v6}, La/A;->b()I
    move-result v8
    const/4 v0, 0x1
    iput-boolean v0, p0, La/t;->playableLeftAttempted:Z
    const-string v9, "com.dubox.drive"
    invoke-virtual {v1, v7, v8, v9}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z
    move-result v10

    const-string v0, "round"
    iget v11, p0, La/t;->currentRound:I
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v11
    const-string v1, "attempt"
    iget v3, p0, La/t;->currentAttempt:I
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    filled-new-array {v0, v11, v1, v3}, [Ljava/lang/Object;
    move-result-object v11
    invoke-static {v11}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v11
    const-string v0, "centerX"
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static {v11, v0, v1}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v0, "centerY"
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static {v11, v0, v1}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v0, "dispatchAccepted"
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v1
    invoke-static {v11, v0, v1}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v0, "action"
    const-string v1, "cocos3d_top_left_stage_transition_button"
    invoke-static {v11, v0, v1}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    if-eqz v10, :cocos_left_dispatch_rejected
    const/4 v0, 0x1
    iput-boolean v0, p0, La/t;->cocosLeftTransitionDispatched:Z
    const-string v0, "ad_playable_cocos_left_transition_clicked"
    invoke-virtual {p0, v0, v11}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    const/4 v0, 0x1
    return v0

    :cocos_left_dispatch_rejected
    const-string v0, "ad_playable_cocos_left_transition_dispatch_rejected"
    invoke-virtual {p0, v0, v11}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cocos_left_rejected
    const/4 v0, 0x0
    return v0
.end method
.method private final tryAdvanceCocosPostTransitionSwipe()Z
    .locals 15

    # The accepted Cocos left transition opens a swipe-to-move stage on the
    # observed KingShot creative. Permit at most three bounded movements on
    # that confirmed canvas, always checking for a close X before each one.
    iget-boolean v0, p0, La/t;->cocosGameplaySwipeDispatched:Z
    if-eqz v0, :cocos_post_swipe_rejected
    iget-boolean v0, p0, La/t;->cocosLeftTransitionDispatched:Z
    if-eqz v0, :cocos_post_swipe_rejected
    iget-boolean v0, p0, La/t;->playableLeftAttempted:Z
    if-eqz v0, :cocos_post_swipe_rejected
    iget v0, p0, La/t;->cocosPostTransitionSwipeAttempts:I
    const/4 v1, 0x3
    if-ge v0, v1, :cocos_post_swipe_rejected

    iget-object v1, p0, La/t;->a:La/r;
    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;
    const-string v2, "com.dubox.drive"
    iget-object v3, v1, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :cocos_post_swipe_rejected

    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v4
    if-eqz v4, :cocos_post_swipe_rejected
    invoke-static {v1}, La/d;->b(Landroid/content/Context;)La/d;
    move-result-object v5
    iget v6, v5, La/d;->e:I
    iget v7, v5, La/d;->f:I
    invoke-static {v4, v6, v7}, La/m;->z(Ljava/util/List;II)Z
    move-result v8
    if-eqz v8, :cocos_post_swipe_rejected

    invoke-static {v4, v6, v7}, La/m;->w(Ljava/util/List;II)La/A;
    move-result-object v8
    if-nez v8, :cocos_post_swipe_rejected
    invoke-static {v4, v6, v7}, La/m;->y(Ljava/util/List;II)La/A;
    move-result-object v8
    if-eqz v8, :cocos_post_no_close
    goto :cocos_post_swipe_rejected

    :cocos_post_no_close
    invoke-static {v4}, La/m;->aj(Ljava/util/List;)Z
    move-result v8
    if-eqz v8, :cocos_post_swipe_ready
    goto :cocos_post_swipe_rejected

    :cocos_post_swipe_ready
    iget v8, p0, La/t;->cocosPostTransitionSwipeAttempts:I
    add-int/lit8 v8, v8, 0x1
    iput v8, p0, La/t;->cocosPostTransitionSwipeAttempts:I

    # The observed joystick is centered near 58% width and 73% height.
    # Drag it up-left toward the visible green path marker. Later bounded
    # retries only run while this Cocos canvas remains and no X is visible.
    mul-int/lit8 v9, v6, 0x3a
    div-int/lit8 v9, v9, 0x64
    mul-int/lit8 v10, v7, 0x49
    div-int/lit8 v10, v10, 0x64
    mul-int/lit8 v11, v6, 0x32
    div-int/lit8 v11, v11, 0x64
    mul-int/lit8 v12, v7, 0x42
    div-int/lit8 v12, v12, 0x64

    # gestureSwipe's final argument is the expected foreground package. The
    # action name belongs only in the event payload below.
    const-string v2, "com.dubox.drive"
    move-object v5, v2
    move-object v0, v1
    move v1, v9
    move v2, v10
    move v3, v11
    move v4, v12
    invoke-virtual/range {v0 .. v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->gestureSwipe(IIIILjava/lang/String;)Z
    move-result v0

    const-string v3, "round"
    iget v13, p0, La/t;->currentRound:I
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v13
    const-string v4, "attempt"
    iget v14, p0, La/t;->currentAttempt:I
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v14
    filled-new-array {v3, v13, v4, v14}, [Ljava/lang/Object;
    move-result-object v13
    invoke-static {v13}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v14

    const-string v3, "startX"
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "startY"
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "endX"
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "endY"
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "dispatchAccepted"
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "dispatchAttempt"
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "action"
    const-string v4, "cocos3d_post_transition_tutorial_up_left_swipe"
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz v0, :cocos_post_swipe_dispatch_rejected
    const-string v3, "ad_playable_cocos_post_transition_swipe_dispatched"
    invoke-virtual {p0, v3, v14}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    const/4 v0, 0x1
    return v0

    :cocos_post_swipe_dispatch_rejected
    const-string v3, "ad_playable_cocos_post_transition_swipe_rejected"
    invoke-virtual {p0, v3, v14}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cocos_post_swipe_rejected
    const/4 v0, 0x0
    return v0
.end method

.method private final tryAdvanceCocosSwipe()Z
    .locals 15

    # On the observed KingShot/Lord Rush playable, follow the visible
    # swipe-to-move tutorial once. Its left transition is handled separately.
    iget-boolean v0, p0, La/t;->playableGameplaySwipeAttempted:Z
    if-nez v0, :cocos_swipe_rejected

    iget-object v1, p0, La/t;->a:La/r;
    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;
    const-string v2, "com.dubox.drive"
    iget-object v3, v1, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :cocos_swipe_rejected

    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v4
    if-eqz v4, :cocos_swipe_rejected
    invoke-static {v1}, La/d;->b(Landroid/content/Context;)La/d;
    move-result-object v5
    iget v6, v5, La/d;->e:I
    iget v7, v5, La/d;->f:I
    invoke-static {v4, v6, v7}, La/m;->z(Ljava/util/List;II)Z
    move-result v8
    if-eqz v8, :cocos_swipe_rejected

    invoke-static {v4, v6, v7}, La/m;->w(Ljava/util/List;II)La/A;
    move-result-object v8
    if-nez v8, :cocos_swipe_rejected
    invoke-static {v4, v6, v7}, La/m;->y(Ljava/util/List;II)La/A;
    move-result-object v8
    if-eqz v8, :cocos_swipe_ready
    goto :cocos_swipe_rejected

    :cocos_swipe_ready
    const/4 v0, 0x1
    iput-boolean v0, p0, La/t;->playableGameplaySwipeAttempted:Z

    # The observed joystick is centered around (63% width, 75% height).
    # Swipe down-left toward the marked group visible on the playable board.
    mul-int/lit8 v9, v6, 0x3f
    div-int/lit8 v9, v9, 0x64
    mul-int/lit8 v10, v7, 0x4b
    div-int/lit8 v10, v10, 0x64
    mul-int/lit8 v11, v6, 0x32
    div-int/lit8 v11, v11, 0x64
    mul-int/lit8 v12, v7, 0x4f
    div-int/lit8 v12, v12, 0x64
    move-object v5, v2
    move-object v0, v1
    move v1, v9
    move v2, v10
    move v3, v11
    move v4, v12
    invoke-virtual/range {v0 .. v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->gestureSwipe(IIIILjava/lang/String;)Z
    move-result v0

    const-string v3, "round"
    iget v13, p0, La/t;->currentRound:I
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v13
    const-string v4, "attempt"
    iget v14, p0, La/t;->currentAttempt:I
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v14
    filled-new-array {v3, v13, v4, v14}, [Ljava/lang/Object;
    move-result-object v13
    invoke-static {v13}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v14

    const-string v3, "startX"
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "startY"
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "endX"
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "endY"
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "dispatchAccepted"
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "action"
    const-string v4, "cocos3d_tutorial_down_left_swipe"
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz v0, :cocos_swipe_dispatch_rejected
    const/4 v3, 0x1
    iput-boolean v3, p0, La/t;->cocosGameplaySwipeDispatched:Z
    const-string v3, "ad_playable_cocos_swipe_dispatched"
    invoke-virtual {p0, v3, v14}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    const/4 v0, 0x1
    return v0

    :cocos_swipe_dispatch_rejected
    const-string v3, "ad_playable_cocos_swipe_dispatch_rejected"
    invoke-virtual {p0, v3, v14}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cocos_swipe_rejected
    const/4 v0, 0x0
    return v0
.end method

.method private final tryAdvancePlayableLeft()Z
    .locals 15

    iget-boolean v0, p0, La/t;->playableLeftAttempted:Z
    if-nez v0, :playable_left_rejected
    iget-boolean v0, p0, La/t;->advanceClicked:Z
    if-eqz v0, :playable_left_rejected

    iget-object v1, p0, La/t;->a:La/r;
    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;
    const-string v2, "com.dubox.drive"
    iget-object v3, v1, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :playable_left_rejected

    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v4
    if-eqz v4, :playable_left_rejected
    invoke-static {v4}, La/m;->v(Ljava/util/List;)Z
    move-result v5
    if-eqz v5, :playable_left_rejected

    invoke-static {v1}, La/d;->b(Landroid/content/Context;)La/d;
    move-result-object v5
    iget v6, v5, La/d;->e:I
    iget v7, v5, La/d;->f:I
    invoke-static {v4, v6, v7}, La/m;->x(Ljava/util/List;II)Z
    move-result v8
    if-eqz v8, :playable_left_check_cocos
    const/4 v0, 0x0
    goto :playable_left_layout_found

    :playable_left_check_cocos
    invoke-static {v4, v6, v7}, La/m;->z(Ljava/util/List;II)Z
    move-result v8
    if-eqz v8, :playable_left_rejected
    const/4 v0, 0x1

    :playable_left_layout_found

    # A visible upper-right close control takes priority over this left action.
    invoke-static {v4, v6, v7}, La/m;->w(Ljava/util/List;II)La/A;
    move-result-object v8
    if-nez v8, :playable_left_rejected
    invoke-static {v4, v6, v7}, La/m;->y(Ljava/util/List;II)La/A;
    move-result-object v8
    if-eqz v8, :playable_left_dispatch
    goto :playable_left_rejected

    :playable_left_dispatch
    const/4 v8, 0x1
    iput-boolean v8, p0, La/t;->playableLeftAttempted:Z
    if-nez v0, :playable_left_cocos_coordinates
    mul-int/lit8 v8, v6, 0x12
    div-int/lit8 v8, v8, 0x64
    mul-int/lit8 v9, v7, 0x3d
    div-int/lit8 v9, v9, 0x64
    goto :playable_left_coordinates_ready

    :playable_left_cocos_coordinates
    mul-int/lit8 v8, v6, 0x19
    div-int/lit8 v8, v8, 0x64
    mul-int/lit8 v9, v7, 0xf
    div-int/lit8 v9, v9, 0x64

    :playable_left_coordinates_ready
    invoke-virtual {v1, v8, v9, v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z
    move-result v10

    const-string v11, "round"
    iget v12, p0, La/t;->currentRound:I
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v12
    const-string v13, "attempt"
    iget v14, p0, La/t;->currentAttempt:I
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v14
    filled-new-array {v11, v12, v13, v14}, [Ljava/lang/Object;
    move-result-object v11
    invoke-static {v11}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v11

    const-string v12, "centerX"
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v13
    invoke-static {v11, v12, v13}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v12, "centerY"
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v13
    invoke-static {v11, v12, v13}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v12, "dispatchAccepted"
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v13
    invoke-static {v11, v12, v13}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v12, "action"
    if-nez v0, :playable_left_cocos_action
    const-string v13, "laya_playable_left_arrow"
    goto :playable_left_action_ready

    :playable_left_cocos_action
    const-string v13, "cocos3d_left_transition_button"

    :playable_left_action_ready
    invoke-static {v11, v12, v13}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz v10, :playable_left_dispatch_rejected
    const-string v12, "ad_playable_left_transition_clicked"
    invoke-virtual {p0, v12, v11}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    const/4 v0, 0x1
    return v0

    :playable_left_dispatch_rejected
    const-string v12, "ad_playable_left_transition_dispatch_rejected"
    invoke-virtual {p0, v12, v11}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    :playable_left_rejected
    const/4 v0, 0x0
    return v0
.end method

.method private final tryAdvancePlayableCanvasSwipe()Z
    .locals 15

    # The observed Candy Crush playable has no accessible cell nodes. Once its
    # guarded left transition has opened the canvas, make one swipe across the
    # highlighted special-tile pair, then resume the normal X scan.
    iget-boolean v0, p0, La/t;->playableGameplaySwipeAttempted:Z
    if-nez v0, :playable_canvas_swipe_rejected
    iget-boolean v0, p0, La/t;->playableLeftAttempted:Z
    if-eqz v0, :playable_canvas_swipe_rejected
    iget-object v1, p0, La/t;->a:La/r;
    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;
    const-string v2, "com.dubox.drive"
    iget-object v3, v1, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :playable_canvas_swipe_rejected

    # The outer ad-watch loop already waits after a transition. Do not call
    # its o(J) watch loop recursively from this recognizer.
    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v4
    if-eqz v4, :playable_canvas_swipe_rejected
    invoke-static {v1}, La/d;->b(Landroid/content/Context;)La/d;
    move-result-object v5
    iget v6, v5, La/d;->e:I
    iget v7, v5, La/d;->f:I
    invoke-static {v4, v6, v7}, La/m;->aa(Ljava/util/List;II)Z
    move-result v8
    if-eqz v8, :playable_canvas_swipe_rejected

    # X always wins. A canvas marker alone must never justify a game move
    # when a close control is visible.
    invoke-static {v4, v6, v7}, La/m;->w(Ljava/util/List;II)La/A;
    move-result-object v8
    if-nez v8, :playable_canvas_swipe_rejected
    invoke-static {v4, v6, v7}, La/m;->y(Ljava/util/List;II)La/A;
    move-result-object v8
    if-eqz v8, :playable_canvas_swipe_ready
    goto :playable_canvas_swipe_rejected

    :playable_canvas_swipe_ready
    const/4 v8, 0x1
    iput-boolean v8, p0, La/t;->playableGameplaySwipeAttempted:Z

    # The highlighted adjacent special pieces are at roughly 40% and 50% of
    # the display width, 37% down the screen on the observed playable.
    mul-int/lit8 v9, v6, 0x28
    div-int/lit8 v9, v9, 0x64
    mul-int/lit8 v10, v7, 0x25
    div-int/lit8 v10, v10, 0x64
    mul-int/lit8 v11, v6, 0x32
    div-int/lit8 v11, v11, 0x64
    move v12, v10

    move-object v5, v2
    move-object v0, v1
    move v1, v9
    move v2, v10
    move v3, v11
    move v4, v12
    invoke-virtual/range {v0 .. v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->gestureSwipe(IIIILjava/lang/String;)Z
    move-result v0

    const-string v3, "round"
    iget v13, p0, La/t;->currentRound:I
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v13
    const-string v4, "attempt"
    iget v14, p0, La/t;->currentAttempt:I
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v14
    filled-new-array {v3, v13, v4, v14}, [Ljava/lang/Object;
    move-result-object v13
    invoke-static {v13}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v14

    const-string v3, "startX"
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "startY"
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "endX"
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "endY"
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "dispatchAccepted"
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "action"
    const-string v4, "applovin_canvas_highlighted_pair_swipe"
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz v0, :playable_canvas_swipe_dispatch_rejected
    const-string v3, "ad_playable_canvas_gameplay_swipe_dispatched"
    invoke-virtual {p0, v3, v14}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    const/4 v0, 0x1
    return v0

    :playable_canvas_swipe_dispatch_rejected
    const-string v3, "ad_playable_canvas_gameplay_swipe_rejected"
    invoke-virtual {p0, v3, v14}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    :playable_canvas_swipe_rejected
    const/4 v0, 0x0
    return v0
.end method

.method private final tryAdvanceRoyalKingdomTutorialSwipe()Z
    .locals 15

    # The captured Royal Kingdom playable shows a tutorial hand over a red
    # tile directly above a blue tile. Only try this after the guarded left
    # transition and the generic canvas attempt, with X and store CTAs absent.
    iget-boolean v0, p0, La/t;->royalKingdomSwipeAttempted:Z
    if-nez v0, :royal_kingdom_swipe_rejected
    iget v0, p0, La/t;->royalKingdomSwipeAttempts:I
    const/4 v1, 0x2
    if-ge v0, v1, :royal_kingdom_swipe_rejected
    iget-boolean v0, p0, La/t;->playableLeftAttempted:Z
    if-eqz v0, :royal_kingdom_swipe_rejected
    iget-boolean v0, p0, La/t;->playableGameplaySwipeAttempted:Z
    if-eqz v0, :royal_kingdom_swipe_rejected

    iget-object v1, p0, La/t;->a:La/r;
    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;
    const-string v2, "com.dubox.drive"
    iget-object v3, v1, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :royal_kingdom_swipe_rejected

    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v4
    if-eqz v4, :royal_kingdom_swipe_rejected
    invoke-static {v1}, La/d;->b(Landroid/content/Context;)La/d;
    move-result-object v5
    iget v6, v5, La/d;->e:I
    iget v7, v5, La/d;->f:I
    invoke-static {v4, v6, v7}, La/m;->aa(Ljava/util/List;II)Z
    move-result v8
    if-eqz v8, :royal_kingdom_swipe_rejected

    invoke-static {v4, v6, v7}, La/m;->w(Ljava/util/List;II)La/A;
    move-result-object v8
    if-nez v8, :royal_kingdom_swipe_rejected
    invoke-static {v4, v6, v7}, La/m;->y(Ljava/util/List;II)La/A;
    move-result-object v8
    if-eqz v8, :royal_kingdom_no_close
    goto :royal_kingdom_swipe_rejected

    :royal_kingdom_no_close
    invoke-static {v4}, La/m;->aj(Ljava/util/List;)Z
    move-result v8
    if-eqz v8, :royal_kingdom_swipe_ready
    goto :royal_kingdom_swipe_rejected

    :royal_kingdom_swipe_ready
    iget v8, p0, La/t;->royalKingdomSwipeAttempts:I
    add-int/lit8 v8, v8, 0x1
    iput v8, p0, La/t;->royalKingdomSwipeAttempts:I

    # Screen capture: the highlighted red/blue pair is at about 82% width,
    # with cell centers near 54% and 58% of screen height.
    mul-int/lit8 v9, v6, 0x52
    div-int/lit8 v9, v9, 0x64
    mul-int/lit8 v10, v7, 0x36
    div-int/lit8 v10, v10, 0x64
    move v11, v9
    mul-int/lit8 v12, v7, 0x3a
    div-int/lit8 v12, v12, 0x64

    # gestureSwipe's final argument must remain the validated window package.
    const-string v2, "com.dubox.drive"
    move-object v5, v2
    move-object v0, v1
    move v1, v9
    move v2, v10
    move v3, v11
    move v4, v12
    invoke-virtual/range {v0 .. v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->gestureSwipe(IIIILjava/lang/String;)Z
    move-result v0

    const-string v3, "round"
    iget v13, p0, La/t;->currentRound:I
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v13
    const-string v4, "attempt"
    iget v14, p0, La/t;->currentAttempt:I
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v14
    filled-new-array {v3, v13, v4, v14}, [Ljava/lang/Object;
    move-result-object v13
    invoke-static {v13}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v14

    const-string v3, "startX"
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "startY"
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "endX"
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "endY"
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "dispatchAccepted"
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "dispatchAttempt"
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v3, "action"
    const-string v4, "royal_kingdom_tutorial_vertical_match_swipe"
    invoke-static {v14, v3, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz v0, :royal_kingdom_swipe_dispatch_rejected
    const/4 v8, 0x1
    iput-boolean v8, p0, La/t;->royalKingdomSwipeAttempted:Z
    const-string v3, "ad_playable_royal_kingdom_tutorial_swipe_dispatched"
    invoke-virtual {p0, v3, v14}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    const/4 v0, 0x1
    return v0

    :royal_kingdom_swipe_dispatch_rejected
    const-string v3, "ad_playable_royal_kingdom_tutorial_swipe_rejected"
    invoke-virtual {p0, v3, v14}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    :royal_kingdom_swipe_rejected
    const/4 v0, 0x0
    return v0
.end method

.method private final waitForEndcardSettle()Z
    .locals 2

    const-wide/16 v0, 0x1f4
    # This is a fixed settle delay. Calling o(J) here re-enters the ad-watch
    # workflow and recursively invokes end-card recognition.
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V
    const/4 v0, 0x1
    return v0
.end method

.method private final tryCloseExplicitAppLovinButton()Z
    .locals 15

    # Accept only TeraBox's named next-button controls in the upper-right
    # after their accessible label explicitly says they are closable.
    # This avoids spending the generic gesture budget on unlabeled targets.
    iget v0, p0, La/t;->explicitAppLovinCloseAttempts:I
    const/4 v1, 0x3
    if-ge v0, v1, :explicit_close_button_rejected

    iget-object v2, p0, La/t;->a:La/r;
    check-cast v2, Lcom/dualcore/teracookie/RewardAccessibilityService;
    const-string v3, "com.dubox.drive"
    iget-object v4, v2, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :explicit_close_button_rejected

    invoke-virtual {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v4
    if-eqz v4, :explicit_close_button_rejected
    invoke-static {v2}, La/d;->b(Landroid/content/Context;)La/d;
    move-result-object v5
    iget v6, v5, La/d;->e:I
    iget v7, v5, La/d;->f:I
    if-lez v6, :explicit_close_button_rejected
    if-lez v7, :explicit_close_button_rejected
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v8

    :explicit_close_button_scan
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z
    move-result v9
    if-eqz v9, :explicit_close_button_rejected
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v9
    check-cast v9, La/A;
    if-eqz v9, :explicit_close_button_scan

    iget-boolean v10, v9, La/A;->f:Z
    if-eqz v10, :explicit_close_button_scan
    iget-boolean v10, v9, La/A;->g:Z
    if-eqz v10, :explicit_close_button_scan
    iget-boolean v10, v9, La/A;->h:Z
    if-eqz v10, :explicit_close_button_scan
    iget-object v10, v9, La/A;->a:Ljava/lang/String;
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-eqz v10, :explicit_close_button_scan
    iget-object v10, v9, La/A;->b:Ljava/lang/String;
    const-string v11, "android.widget.Button"
    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-eqz v10, :explicit_close_button_scan

    invoke-virtual {v9}, La/A;->e()Ljava/lang/String;
    move-result-object v10
    const-string v11, "next-button"
    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v11
    if-nez v11, :explicit_close_button_id_ready
    const-string v11, "lcec-next-button"
    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v11
    if-eqz v11, :explicit_close_button_scan

    :explicit_close_button_id_ready
    move-object v14, v10
    invoke-virtual {v9}, La/A;->d()Ljava/lang/String;
    move-result-object v12
    move-object v13, v12
    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual {v12, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v12
    const-string v11, "close"
    invoke-virtual {v12, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v11
    if-nez v11, :explicit_close_button_label_ready
    const-string v11, "\ub2eb"
    invoke-virtual {v12, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v11
    if-eqz v11, :explicit_close_button_scan

    :explicit_close_button_label_ready
    # Restrict this path to a small control in the top-right close region.
    iget v10, v9, La/A;->i:I
    mul-int/lit8 v11, v6, 0x50
    div-int/lit8 v11, v11, 0x64
    if-lt v10, v11, :explicit_close_button_scan
    iget v10, v9, La/A;->j:I
    mul-int/lit8 v11, v7, 0x12
    div-int/lit8 v11, v11, 0x64
    if-gt v10, v11, :explicit_close_button_scan
    invoke-virtual {v9}, La/A;->f()I
    move-result v10
    if-lez v10, :explicit_close_button_scan
    mul-int/lit8 v11, v6, 0x18
    div-int/lit8 v11, v11, 0x64
    if-gt v10, v11, :explicit_close_button_scan
    invoke-virtual {v9}, La/A;->c()I
    move-result v10
    if-lez v10, :explicit_close_button_scan
    mul-int/lit8 v11, v7, 0x10
    div-int/lit8 v11, v11, 0x64
    if-gt v10, v11, :explicit_close_button_scan

    invoke-virtual {v9}, La/A;->a()I
    move-result v10
    invoke-virtual {v9}, La/A;->b()I
    move-result v11
    iget v0, p0, La/t;->explicitAppLovinCloseAttempts:I
    add-int/lit8 v0, v0, 0x1
    iput v0, p0, La/t;->explicitAppLovinCloseAttempts:I
    invoke-virtual {v2, v10, v11, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z
    move-result v4
    move v0, v10
    move v1, v11
    move v2, v4
    move-object v5, v13
    move-object v6, v14

    const-string v8, "round"
    iget v9, p0, La/t;->currentRound:I
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v9
    const-string v10, "attempt"
    iget v11, p0, La/t;->currentAttempt:I
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v11
    const-string v12, "resourceId"
    move-object v13, v6
    filled-new-array/range {v8 .. v13}, [Ljava/lang/Object;
    move-result-object v14
    invoke-static {v14}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v14
    const-string v8, "label"
    invoke-static {v14, v8, v5}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v8, "dispatchAccepted"
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v9
    invoke-static {v14, v8, v9}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v8, "centerX"
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v9
    invoke-static {v14, v8, v9}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v8, "centerY"
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v9
    invoke-static {v14, v8, v9}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v8, "action"
    const-string v9, "explicit_upper_right_next_button"
    invoke-static {v14, v8, v9}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v8, "ad_explicit_appLovin_close_button_attempted"
    invoke-virtual {p0, v8, v14}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    const/4 v0, 0x1
    return v0

    :explicit_close_button_rejected
    const/4 v0, 0x0
    return v0
.end method

# Vungle reward-earned fast path. Delegates to AdCloseController, which owns
# every safety condition (exact live X, countdown-id absent across two
# snapshots, 30s floor, pixel gate). Returns true only when a close was
# dispatched, so the caller can return immediately.
.method private final tryVungleRewardEarlyClose(J)Z
    .locals 4

    iget-object v0, p0, La/t;->a:La/r;
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;
    invoke-static {v0, p1, p2}, Lcom/dualcore/teracookie/AdCloseController;->tryVungleRewardEarlyClose(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z
    move-result v0
    return v0
.end method

.method private final tryCloseEndcardImageX()Z
    .locals 15

    iget v0, p0, La/t;->imageXAttempts:I
    const/4 v1, 0x3
    if-ge v0, v1, :image_close_x_attempts_exhausted

    # Retry a missed gesture at most once every 1.5 seconds.
    iget-wide v0, p0, La/t;->imageXLastAttempt:J
    const-wide/16 v2, 0x0
    cmp-long v4, v0, v2
    if-lez v4, :image_close_x_check_age
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, La/t;->imageXLastAttempt:J
    sub-long/2addr v0, v2
    const-wide/16 v2, 0x5dc
    cmp-long v4, v0, v2
    if-ltz v4, :image_close_x_rejected

    :image_close_x_check_age
    iget-wide v0, p0, La/t;->f:J
    const-wide/16 v2, 0x0
    cmp-long v4, v0, v2
    if-lez v4, :image_close_x_rejected
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, La/t;->f:J
    sub-long/2addr v0, v2
    # Vungle reward-earned fast path. Measured 2026-11-24: the SDK sets
    # `rewardGranted` 4.2-44.7s after ad start, and Vungle never shows the close
    # X while a reward countdown is visible (158 sightings, 0 exceptions). When
    # the countdown is gone and the exact X is live, AdCloseController may close
    # without waiting for the gate. It enforces its own 30s floor and a
    # two-snapshot confirmation, and returns false for every other family.
    # NOTE: this method declares .locals 15, so only v0..v14 and p0/p1 are
    # addressable here. Using v84 caused a VerifyError in 0.9.222.
    move-object v4, p0
    invoke-direct {v4, v0, v1}, La/t;->tryVungleRewardEarlyClose(J)Z
    move-result v4
    if-eqz v4, :image_close_x_after_early
    const/4 v0, 0x1
    return v0
    :image_close_x_after_early    # v0 now holds the watched age. Read the gate from AdTimingPolicy instead of
    # hardcoding it here: this site used to embed 0xabe0 (44000) and silently
    # kept tapping at 44.0-44.5s after the policy was raised to 45s in 0.9.218.
    # Live 0.9.218 evidence: 5 of 33 taps still landed at 44002-44539ms because
    # only this path bypassed the policy. move-wide keeps v0 intact for the
    # probe call below.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->closeGateMs()J
    move-result-wide v2
    cmp-long v4, v0, v2
    if-gez v4, :early_close_gate_open

    # Gate still closed: observe only. Check whether a close control is already on
    # screen and log it, then reject exactly as before. This answers "could the
    # 33s gate be shorter?" from data instead of guessing, at no risk - nothing is
    # tapped here. v5..v11 are free at this point; the original flow assigns them
    # only after the gate opens.
    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->shouldProbeEarlyClose(J)Z
    move-result v5
    if-eqz v5, :image_close_x_rejected

    iget-object v5, p0, La/t;->a:La/r;
    check-cast v5, Lcom/dualcore/teracookie/RewardAccessibilityService;
    invoke-virtual {v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v6
    if-eqz v6, :image_close_x_rejected
    invoke-static {v5}, La/d;->b(Landroid/content/Context;)La/d;
    move-result-object v7
    iget v8, v7, La/d;->e:I
    iget v9, v7, La/d;->f:I
    invoke-static {v6, v8, v9}, La/m;->w(Ljava/util/List;II)La/A;
    move-result-object v10
    const/4 v11, 0x0
    if-eqz v10, :early_close_probe_log
    const/4 v11, 0x1

    :early_close_probe_log
    invoke-static {v0, v1, v11}, Lcom/dualcore/teracookie/Automation;->logEarlyCloseProbe(JZ)V
    goto :image_close_x_rejected

    :early_close_gate_open

    iget-object v0, p0, La/t;->a:La/r;
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;
    move-object v14, v0

    const-string v1, "com.dubox.drive"
    # TouchMarker can change cached window state. Require a live full-screen
    # ad marker and a bounded close candidate from the accessibility snapshot.
    invoke-virtual {v14}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v1
    invoke-static {v1}, La/m;->ab(Ljava/util/List;)Z
    move-result v2
    if-eqz v2, :image_close_x_rejected
    invoke-static {v14}, La/d;->b(Landroid/content/Context;)La/d;
    move-result-object v2
    iget v3, v2, La/d;->e:I
    iget v4, v2, La/d;->f:I
    invoke-static {v1, v3, v4}, La/m;->w(Ljava/util/List;II)La/A;
    move-result-object v5
    if-eqz v5, :image_close_x_find_frame_overlay
    goto :image_close_x_candidate_ready

    :image_close_x_find_frame_overlay
    invoke-static {v1, v3, v4}, La/m;->y(Ljava/util/List;II)La/A;
    move-result-object v5
    if-eqz v5, :image_close_x_rejected

    :image_close_x_candidate_ready

    # A Pangle creative exposes the real X as tt_video_ad_close_layout. The
    # generic matcher can return a neighbouring control first (observed tapping
    # (982,324) and only then the true X at (972,273) on 11-08), so when a Pangle
    # container is present, replace the candidate with the exact X node.
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->hasPangleContainer(Ljava/util/List;)Z
    move-result v6
    if-eqz v6, :image_close_x_keep_candidate
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->findPangleCloseNode(Ljava/util/List;)La/A;
    move-result-object v6
    if-nez v6, :image_close_x_keep_candidate
    move-object v5, v6

    :image_close_x_keep_candidate
    invoke-virtual {v5}, La/A;->a()I
    move-result v6
    invoke-virtual {v5}, La/A;->b()I
    move-result v7
    const-string v8, "com.dubox.drive"
    invoke-virtual {v14, v6, v7, v8}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z
    move-result v8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v9
    iput-wide v9, p0, La/t;->imageXLastAttempt:J
    iget v11, p0, La/t;->imageXAttempts:I
    add-int/lit8 v11, v11, 0x1
    iput v11, p0, La/t;->imageXAttempts:I

    move-object v1, p0
    move-object v2, v5
    const-string v3, "applovin_endcard_close_x"
    move v4, v8
    iget v5, p0, La/t;->currentRound:I
    iget v6, p0, La/t;->currentAttempt:I
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v7
    iget-wide v9, p0, La/t;->f:J
    sub-long/2addr v7, v9
    invoke-direct/range {v1 .. v8}, La/t;->logCloseActionResult(La/A;Ljava/lang/String;ZIIJ)V

    if-eqz v4, :image_close_x_rejected
    const/4 v0, 0x1
    return v0

    :image_close_x_attempts_exhausted
    :image_close_x_rejected
    const/4 v0, 0x0
    return v0
.end method

.method private final tryCloseMBridgeImageX()Z
    .locals 15

    # MBridge renders its upper-right X inside a WebView and may omit it from
    # the accessibility tree. After the first guarded Back, try the observed
    # close-X position once per Back attempt, and only in MBridge's TeraBox window.
    iget v0, p0, La/t;->timeoutBackAttempts:I
    if-lez v0, :mbridge_x_rejected
    iget v1, p0, La/t;->mbridgeBackCloseAttempted:I
    if-lt v1, v0, :mbridge_x_check_window
    goto :mbridge_x_rejected

    :mbridge_x_check_window
    iget-object v1, p0, La/t;->a:La/r;
    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;
    iget-object v2, v1, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;
    if-eqz v2, :mbridge_x_rejected
    const-string v3, "MBRewardVideoActivity"
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :mbridge_x_rejected

    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v4
    if-eqz v4, :mbridge_x_rejected
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-nez v2, :mbridge_x_rejected
    const/4 v2, 0x0
    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, La/A;
    iget-object v2, v2, La/A;->a:Ljava/lang/String;
    const-string v3, "com.dubox.drive"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :mbridge_x_rejected

    invoke-static {v1}, La/d;->b(Landroid/content/Context;)La/d;
    move-result-object v5
    iget v6, v5, La/d;->e:I
    iget v7, v5, La/d;->f:I
    invoke-static {v4, v6, v7}, La/m;->w(Ljava/util/List;II)La/A;
    move-result-object v8
    if-nez v8, :mbridge_x_rejected
    invoke-static {v4, v6, v7}, La/m;->y(Ljava/util/List;II)La/A;
    move-result-object v8
    if-nez v8, :mbridge_x_rejected

    iput v0, p0, La/t;->mbridgeBackCloseAttempted:I
    mul-int/lit8 v8, v6, 0x5c
    const/16 v9, 0x64
    div-int/2addr v8, v9
    mul-int/lit8 v9, v7, 0x4b
    const/16 v10, 0x3e8
    div-int/2addr v9, v10
    invoke-virtual {v1, v8, v9, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z
    move-result v10

    const-string v11, "round"
    iget v12, p0, La/t;->currentRound:I
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v12
    const-string v13, "attempt"
    iget v14, p0, La/t;->currentAttempt:I
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v14
    filled-new-array {v11, v12, v13, v14}, [Ljava/lang/Object;
    move-result-object v11
    invoke-static {v11}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v11
    const-string v12, "centerX"
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v13
    invoke-static {v11, v12, v13}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v12, "centerY"
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v13
    invoke-static {v11, v12, v13}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v12, "dispatchAccepted"
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v13
    invoke-static {v11, v12, v13}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v12, "backAttempt"
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v13
    invoke-static {v11, v12, v13}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    if-eqz v10, :mbridge_x_dispatch_rejected
    const-string v12, "mbridge_endcard_close_x"
    invoke-virtual {p0, v12, v11}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    const/4 v0, 0x1
    return v0

    :mbridge_x_dispatch_rejected
    const-string v12, "mbridge_endcard_close_x_dispatch_rejected"
    invoke-virtual {p0, v12, v11}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    :mbridge_x_rejected
    const/4 v0, 0x0
    return v0
.end method

.method private final tryOpenAdLink()Z
    .locals 15

    # DISABLED 2026-12-04 after direct on-screen observation.
    #
    # This path taps an ad's own "Install" / "Google Play" CTA. Watched live at
    # 12:15:27: the helper tapped Install on an AppLovin playable, the phone
    # switched to com.android.vending, and it took 2 minutes of Back recovery and
    # a second store tap to get TeraBox back (ageMs reached 137546).
    #
    # It never earns anything. The reward is granted for watch time, and every
    # credited round in this project's history closes through the ad's own X or
    # the reward countdown expiring. Across all retained logs this fired 28 times
    # (`ad_store_link_clicked`) with no reward attributed to it, while the store
    # trip itself costs tens of seconds each time. Leaving an ad for the store is
    # also exactly the case the project rules forbid: never tap install/purchase.
    #
    # Return "no action" at the top so every caller takes its normal watch path.
    const/4 v0, 0x0
    return v0

    :ad_link_original_body
    iget-boolean v0, p0, La/t;->adLinkAttempted:Z
    if-nez v0, :ad_link_retry_check
    goto :ad_link_attempt_allowed

    :ad_link_retry_check
    iget v0, p0, La/t;->adLinkAttempts:I
    const/4 v1, 0x1
    if-ne v0, v1, :ad_link_rejected
    iget-boolean v0, p0, La/t;->adLinkRetryReady:Z
    if-eqz v0, :ad_link_rejected
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v8
    iget-wide v10, p0, La/t;->adLinkReturnTime:J
    sub-long/2addr v8, v10
    const-wide/16 v10, 0x1770
    cmp-long v12, v8, v10
    if-ltz v12, :ad_link_rejected

    :ad_link_attempt_allowed

    iget-object v0, p0, La/t;->a:La/r;
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;
    const-string v1, "com.dubox.drive"
    iget-object v2, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :ad_link_rejected

    # Wait until the rewarded ad has had its normal viewing window.
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v8
    iget-wide v10, p0, La/t;->f:J
    sub-long/2addr v8, v10
    # Read the gate from AdTimingPolicy; this used to embed 0xabe0 (44000).
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->closeGateMs()J
    move-result-wide v10
    cmp-long v12, v8, v10
    if-ltz v12, :ad_link_rejected

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v3
    if-eqz v3, :ad_link_rejected

    # Only act on a recognized AppLovin end card or the observed Cocos3d
    # playable. Never treat an arbitrary in-app control as an ad link.
    invoke-static {v3}, La/m;->v(Ljava/util/List;)Z
    move-result v4
    if-eqz v4, :ad_link_check_cocos_root
    goto :ad_link_root_confirmed

    :ad_link_check_cocos_root
    invoke-static {v0}, La/d;->b(Landroid/content/Context;)La/d;
    move-result-object v4
    iget v5, v4, La/d;->e:I
    iget v6, v4, La/d;->f:I
    invoke-static {v3, v5, v6}, La/m;->z(Ljava/util/List;II)Z
    move-result v7
    if-eqz v7, :ad_link_rejected

    :ad_link_root_confirmed
    invoke-static {v0}, La/d;->b(Landroid/content/Context;)La/d;
    move-result-object v4
    iget v5, v4, La/d;->e:I
    iget v6, v4, La/d;->f:I

    invoke-static {v3, v5, v6}, La/m;->w(Ljava/util/List;II)La/A;
    move-result-object v7
    if-nez v7, :ad_link_rejected
    invoke-static {v3, v5, v6}, La/m;->y(Ljava/util/List;II)La/A;
    move-result-object v7
    if-nez v7, :ad_link_rejected

    # The CTA must have an explicit store/install label. Some ad WebViews mark
    # the Play Store text non-clickable while its visible center still opens it.
    invoke-static {v3}, La/m;->al(Ljava/util/List;)La/A;
    move-result-object v7
    if-eqz v7, :ad_link_rejected

    const/4 v8, 0x1
    iput-boolean v8, p0, La/t;->adLinkAttempted:Z
    iget v9, p0, La/t;->adLinkAttempts:I
    add-int/lit8 v9, v9, 0x1
    iput v9, p0, La/t;->adLinkAttempts:I
    const/4 v8, 0x0
    iput-boolean v8, p0, La/t;->adLinkRetryReady:Z
    invoke-virtual {v7}, La/A;->d()Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v0, v7}, Lcom/dualcore/teracookie/RewardAccessibilityService;->J(La/A;)Z
    move-result v10

    const-string v11, "round"
    iget v12, p0, La/t;->currentRound:I
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v12
    const-string v13, "attempt"
    iget v14, p0, La/t;->currentAttempt:I
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v14
    filled-new-array {v11, v12, v13, v14}, [Ljava/lang/Object;
    move-result-object v11
    invoke-static {v11}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v11

    const-string v12, "ctaLabel"
    invoke-static {v11, v12, v9}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    iget-boolean v13, v7, La/A;->f:Z
    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v14
    const-string v12, "nodeClickable"
    invoke-static {v11, v12, v14}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v12, "dispatchAccepted"
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v13
    invoke-static {v11, v12, v13}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v12, "windowClass"
    iget-object v13, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;
    invoke-static {v11, v12, v13}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v12, "linkAttempt"
    iget v13, p0, La/t;->adLinkAttempts:I
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v14
    invoke-static {v11, v12, v14}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz v10, :ad_link_dispatch_rejected
    const/4 v12, 0x1
    iput-boolean v12, p0, La/t;->adLinkClicked:Z
    const-string v12, "ad_store_link_clicked"
    invoke-virtual {p0, v12, v11}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    return v10

    :ad_link_dispatch_rejected
    const-string v12, "ad_store_link_dispatch_rejected"
    invoke-virtual {p0, v12, v11}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    return v10

    :ad_link_rejected
    const/4 v0, 0x0
    return v0
.end method

.method private final tryAdvanceCocosBadgeTap()Z
    .locals 12

    # Some Cocos3d playables have no close X and no usable transition control.
    # Touching the canvas makes a small store badge appear in the top-left
    # corner; tapping it opens the store, and the existing store-return path
    # brings TeraBox back so the end card can be closed.
    # Runs at most twice per ad and only while the canvas is still showing.
    iget v0, p0, La/t;->cocosBadgeTapAttempts:I
    const/4 v1, 0x2
    if-lt v0, v1, :cocos_badge_attempts_left
    const/4 v0, 0x0
    return v0

    :cocos_badge_attempts_left
    iget-object v2, p0, La/t;->a:La/r;
    check-cast v2, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const-string v3, "com.dubox.drive"
    iget-object v4, v2, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :cocos_badge_package_ok
    const/4 v0, 0x0
    return v0

    :cocos_badge_package_ok
    invoke-virtual {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v4
    if-nez v4, :cocos_badge_have_nodes
    const/4 v0, 0x0
    return v0

    :cocos_badge_have_nodes
    # An actual MBridge m-playable-skip was observed while this Cocos canvas
    # probe sent a centre-screen tap and later an unrelated top-left tap.
    # These are not Cocos playables. Do not probe or open a store when the
    # original live node tree already identifies a different SDK's Skip.
    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->hasVerifiedMBridgePlayableSkip(Ljava/util/List;)Z
    move-result v8
    if-eqz v8, :cocos_badge_not_mbridge_skip
    const/4 v0, 0x0
    return v0

    :cocos_badge_not_mbridge_skip
    invoke-static {v2}, La/d;->b(Landroid/content/Context;)La/d;
    move-result-object v5
    iget v6, v5, La/d;->e:I
    iget v7, v5, La/d;->f:I

    # Only act on a confirmed Cocos canvas that shows no close X.
    invoke-static {v4, v6, v7}, La/m;->z(Ljava/util/List;II)Z
    move-result v8
    if-nez v8, :cocos_badge_canvas_ok
    const/4 v0, 0x0
    return v0

    :cocos_badge_canvas_ok
    invoke-static {v4, v6, v7}, La/m;->w(Ljava/util/List;II)La/A;
    move-result-object v8
    if-eqz v8, :cocos_badge_no_close_x
    const/4 v0, 0x0
    return v0

    :cocos_badge_no_close_x
    invoke-static {v4, v6, v7}, La/m;->y(Ljava/util/List;II)La/A;
    move-result-object v8
    if-eqz v8, :cocos_badge_find
    const/4 v0, 0x0
    return v0

    :cocos_badge_find
    invoke-static {v4, v6, v7}, Lcom/dualcore/teracookie/Automation;->findTopLeftStoreBadge(Ljava/util/List;II)La/A;
    move-result-object v8
    if-nez v8, :cocos_badge_found

    # No badge yet: touch the middle of the canvas once so the ad reveals it,
    # then let the next pass look again.
    iget-boolean v0, p0, La/t;->cocosBadgeProbeTapped:Z
    if-eqz v0, :cocos_badge_probe
    const/4 v0, 0x0
    return v0

    :cocos_badge_probe
    const/4 v0, 0x1
    iput-boolean v0, p0, La/t;->cocosBadgeProbeTapped:Z
    div-int/lit8 v9, v6, 0x2
    div-int/lit8 v10, v7, 0x2
    invoke-virtual {v2, v9, v10, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z
    move-result v11

    const-string v0, "round"
    iget v1, p0, La/t;->currentRound:I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    const-string v5, "attempt"
    iget v7, p0, La/t;->currentAttempt:I
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v7
    filled-new-array {v0, v1, v5, v7}, [Ljava/lang/Object;
    move-result-object v0
    invoke-static {v0}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v0
    const-string v1, "centerX"
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-static {v0, v1, v5}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v1, "centerY"
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-static {v0, v1, v5}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v1, "dispatchAccepted"
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v5
    invoke-static {v0, v1, v5}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v1, "ad_cocos_badge_probe_tapped"
    invoke-virtual {p0, v1, v0}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    move v0, v11
    return v0

    :cocos_badge_found
    iget v0, p0, La/t;->cocosBadgeTapAttempts:I
    add-int/lit8 v0, v0, 0x1
    iput v0, p0, La/t;->cocosBadgeTapAttempts:I

    invoke-virtual {v8}, La/A;->a()I
    move-result v9
    invoke-virtual {v8}, La/A;->b()I
    move-result v10
    invoke-virtual {v2, v9, v10, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z
    move-result v11

    const-string v0, "round"
    iget v1, p0, La/t;->currentRound:I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    const-string v5, "attempt"
    iget v7, p0, La/t;->currentAttempt:I
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v7
    filled-new-array {v0, v1, v5, v7}, [Ljava/lang/Object;
    move-result-object v0
    invoke-static {v0}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v0
    const-string v1, "label"
    invoke-virtual {v8}, La/A;->d()Ljava/lang/String;
    move-result-object v5
    invoke-static {v0, v1, v5}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v1, "centerX"
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-static {v0, v1, v5}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v1, "centerY"
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-static {v0, v1, v5}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v1, "dispatchAccepted"
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v5
    invoke-static {v0, v1, v5}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v1, "badgeAttempt"
    iget v5, p0, La/t;->cocosBadgeTapAttempts:I
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-static {v0, v1, v5}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz v11, :cocos_badge_dispatch_rejected
    # Reuse the existing store-return handling: it waits for the store, closes
    # it and brings TeraBox back, then the close-X scan runs again.
    const/4 v1, 0x1
    iput-boolean v1, p0, La/t;->adLinkClicked:Z
    iput-boolean v1, p0, La/t;->adLinkAttempted:Z
    const-string v1, "ad_cocos_badge_store_clicked"
    invoke-virtual {p0, v1, v0}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    const/4 v0, 0x1
    return v0

    :cocos_badge_dispatch_rejected
    const-string v1, "ad_cocos_badge_dispatch_rejected"
    invoke-virtual {p0, v1, v0}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    const/4 v0, 0x0
    return v0
.end method

.method private final tryTapStalledControl()Z
    .locals 12

    # Last resort for playable ads that freeze with a small control left in the
    # top-left corner. Batch logs showed the same node tree repeating for over
    # 100 seconds with no action taken, because the stage probe does not accept
    # the control and it is not marked clickable, so the round wasted its whole
    # budget. Automation.findStalledTopLeftControl only returns a node once the
    # layout has stopped changing, and caps taps per round.
    iget-object v2, p0, La/t;->a:La/r;
    check-cast v2, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const-string v3, "com.dubox.drive"
    iget-object v4, v2, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :stall_package_ok
    const/4 v0, 0x0
    return v0

    :stall_package_ok
    invoke-virtual {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v4
    if-nez v4, :stall_have_nodes
    const/4 v0, 0x0
    return v0

    :stall_have_nodes
    # A verified Vungle X already exists at top-right. Probing a seemingly
    # stalled top-left control in this exact situation hit (88,340) four
    # times on a live ad and did not dismiss it. Avoid this unrelated input.
    invoke-static {v4}, Lcom/dualcore/teracookie/AdCloseController;->shouldAvoidStallProbe(Ljava/util/List;)Z
    move-result v8
    if-eqz v8, :stall_probe_not_vungle
    const/4 v0, 0x0
    return v0
    :stall_probe_not_vungle
    invoke-static {v2}, La/d;->b(Landroid/content/Context;)La/d;
    move-result-object v5
    iget v6, v5, La/d;->e:I
    iget v7, v5, La/d;->f:I

    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->hasPangleContainer(Ljava/util/List;)Z

    move-result v8

    if-eqz v8, :stall_not_pangle

    # Only close a Pangle reward ad after we actually watched it. The ad has
    # f == 0 while it is still an app-open/loading screen, and the 33s watch
    # gate has not elapsed yet. Tapping the top-right X here closed ads before
    # the countdown ever started.
    iget-wide v10, p0, La/t;->f:J

    const-wide/16 v8, 0x0

    cmp-long v8, v10, v8

    if-eqz v8, :stall_pangle_wait

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    iget-wide v10, p0, La/t;->f:J

    sub-long/2addr v8, v10
    # Read the gate from AdTimingPolicy (single source of truth). This path
    # used to embed 0xabe0 (44000) and would keep a Pangle X tap at 44s after
    # the policy moved to 45s.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->closeGateMs()J
    move-result-wide v10
    cmp-long v8, v8, v10
    if-gez v8, :stall_pangle_wait

    invoke-static {v4, v6, v7}, Lcom/dualcore/teracookie/Automation;->findTopRightClose(Ljava/util/List;II)La/A;

    move-result-object v8

    if-eqz v8, :pangle_fixed_close

    invoke-virtual {v8}, La/A;->a()I

    move-result v9

    invoke-virtual {v8}, La/A;->b()I

    move-result v10

    invoke-virtual {v2, v9, v10, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z

    move-result v11

    return v11

    :pangle_fixed_close
    const/16 v8, 0x5b

    mul-int/2addr v8, v6

    const/16 v9, 0x64

    div-int/2addr v8, v9

    const/16 v9, 0x7d

    mul-int/2addr v9, v7

    const/16 v10, 0x3e8

    div-int/2addr v9, v10

    invoke-virtual {v2, v8, v9, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z

    move-result v11

    return v11

    :stall_pangle_wait
    const/4 v0, 0x0

    return v0

    :stall_not_pangle
    invoke-static {v4, v6, v7}, Lcom/dualcore/teracookie/Automation;->findStalledTopLeftControl(Ljava/util/List;II)La/A;
    move-result-object v8
    if-nez v8, :stall_found
    const/4 v0, 0x0
    return v0

    :stall_found
    invoke-virtual {v8}, La/A;->a()I
    move-result v9
    invoke-virtual {v8}, La/A;->b()I
    move-result v10
    invoke-virtual {v2, v9, v10, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z
    move-result v11

    const-string v0, "round"
    iget v1, p0, La/t;->currentRound:I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    const-string v5, "attempt"
    iget v7, p0, La/t;->currentAttempt:I
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v7
    filled-new-array {v0, v1, v5, v7}, [Ljava/lang/Object;
    move-result-object v0
    invoke-static {v0}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v0
    const-string v1, "centerX"
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-static {v0, v1, v5}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v1, "centerY"
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-static {v0, v1, v5}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v1, "dispatchAccepted"
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v5
    invoke-static {v0, v1, v5}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v1, "ad_stalled_control_tapped"
    invoke-virtual {p0, v1, v0}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    move v0, v11
    return v0
.end method

.method private final tryTapMediaAdvance()Z
    .locals 13

    # One-shot transition for video ads whose first page only shows a small
    # top-left media control (play/pause disc): tapping it moves the ad to its
    # next page, where the close X appears. Runs after the Cocos badge path and
    # before the stall path, inside the post-gate endcard chain, so the close-X
    # scan has already run and the 33s gate has passed. The tap budget (one per
    # round) and all target filtering live in Automation.findTopLeftMediaAdvance;
    # close/skip ids, store labels and TeraBox chrome are refused there.
    iget-object v2, p0, La/t;->a:La/r;
    check-cast v2, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const-string v3, "com.dubox.drive"
    iget-object v4, v2, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :media_advance_package_ok
    const/4 v0, 0x0
    return v0

    :media_advance_package_ok
    invoke-virtual {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v4
    if-nez v4, :media_advance_have_nodes
    const/4 v0, 0x0
    return v0

    :media_advance_have_nodes
    # Pangle reward ads render the >| control over a store CTA. Tapping it at
    # 33s opened AliExpress and lost the reward; wait for the countdown/X.
    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->hasPangleContainer(Ljava/util/List;)Z

    move-result v5

    if-eqz v5, :media_advance_not_pangle

    const/4 v0, 0x0

    return v0

    :media_advance_not_pangle
    invoke-static {v2}, La/d;->b(Landroid/content/Context;)La/d;
    move-result-object v5
    iget v6, v5, La/d;->e:I
    iget v7, v5, La/d;->f:I

    invoke-static {v4, v6, v7}, Lcom/dualcore/teracookie/Automation;->findTopLeftMediaAdvance(Ljava/util/List;II)La/A;
    move-result-object v8
    if-nez v8, :media_advance_found
    const/4 v0, 0x0
    return v0

    :media_advance_found
    invoke-virtual {v8}, La/A;->a()I
    move-result v9
    invoke-virtual {v8}, La/A;->b()I
    move-result v10
    invoke-virtual {v2, v9, v10, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z
    move-result v11

    const-string v0, "round"
    iget v1, p0, La/t;->currentRound:I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    const-string v5, "attempt"
    iget v7, p0, La/t;->currentAttempt:I
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v7
    filled-new-array {v0, v1, v5, v7}, [Ljava/lang/Object;
    move-result-object v0
    invoke-static {v0}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v0
    const-string v1, "centerX"
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-static {v0, v1, v5}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v1, "centerY"
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-static {v0, v1, v5}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v1, "dispatchAccepted"
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v5
    invoke-static {v0, v1, v5}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v1, "clickable"
    iget-boolean v12, v8, La/A;->f:Z
    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v5
    invoke-static {v0, v1, v5}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v1, "ad_media_advance_tapped"
    invoke-virtual {p0, v1, v0}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    move v0, v11
    return v0
.end method

.method private final tryAdvanceEndcard()Z
    .locals 14

    iget-boolean v0, p0, La/t;->advanceClicked:Z
    if-eqz v0, :endcard_next_check_age
    # Re-scan the recognized HTML stage for its next left control after the
    # bounded cooldown. The close-X scan runs before this method on each pass.
    invoke-direct {p0}, La/t;->tryAdvanceHtmlStageLeft()Z
    move-result v0
    if-eqz v0, :endcard_next_already_advanced_fallback
    return v0

    :endcard_next_already_advanced_fallback
    invoke-direct {p0}, La/t;->tryAdvancePlayableLeft()Z
    move-result v0
    if-eqz v0, :endcard_next_gameplay_swipe
    return v0

    :endcard_next_gameplay_swipe
    invoke-direct {p0}, La/t;->tryOpenAdLink()Z
    move-result v0
    if-eqz v0, :endcard_next_cocos_followup_swipe
    return v0

    :endcard_next_cocos_followup_swipe
    invoke-direct {p0}, La/t;->tryAdvanceCocosPostTransitionSwipe()Z
    move-result v0
    if-eqz v0, :endcard_next_canvas_swipe_after_cocos
    return v0

    :endcard_next_canvas_swipe_after_cocos
    invoke-direct {p0}, La/t;->tryAdvancePlayableCanvasSwipe()Z
    move-result v0
    if-eqz v0, :endcard_try_royal_kingdom_after_advanced
    return v0

    :endcard_try_royal_kingdom_after_advanced
    invoke-direct {p0}, La/t;->tryAdvanceRoyalKingdomTutorialSwipe()Z
    move-result v0
    if-eqz v0, :endcard_try_ad_link_after_advanced
    return v0

    :endcard_try_ad_link_after_advanced
    invoke-direct {p0}, La/t;->tryOpenAdLink()Z
    move-result v0
    return v0

    :endcard_next_check_age
    iget-wide v0, p0, La/t;->f:J
    const-wide/16 v2, 0x0
    cmp-long v4, v0, v2
    if-lez v4, :endcard_next_action_rejected
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, La/t;->f:J
    sub-long/2addr v0, v2
    # Read the gate from AdTimingPolicy; see the endcard X path above.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->closeGateMs()J
    move-result-wide v2
    cmp-long v4, v0, v2
    if-ltz v4, :endcard_next_action_rejected

    invoke-direct {p0}, La/t;->tryAdvanceCocosSwipe()Z
    move-result v4
    if-eqz v4, :endcard_next_html_stage
    return v4

    :endcard_next_html_stage
    invoke-direct {p0}, La/t;->tryAdvanceCocosLeft()Z
    move-result v4
    if-eqz v4, :endcard_next_cocos_post_transition_swipe
    return v4

    :endcard_next_cocos_post_transition_swipe
    invoke-direct {p0}, La/t;->tryOpenAdLink()Z
    move-result v4
    if-eqz v4, :endcard_next_cocos_post_transition_move
    return v4

    :endcard_next_cocos_post_transition_move
    invoke-direct {p0}, La/t;->tryAdvanceCocosPostTransitionSwipe()Z
    move-result v4
    if-eqz v4, :endcard_next_html_stage_probe
    return v4

    :endcard_next_html_stage_probe
    invoke-direct {p0}, La/t;->tryAdvanceHtmlStageLeft()Z
    move-result v4
    if-eqz v4, :endcard_next_canvas_gameplay
    return v4

    :endcard_next_canvas_gameplay
    invoke-direct {p0}, La/t;->tryAdvancePlayableCanvasSwipe()Z
    move-result v4
    if-eqz v4, :endcard_next_royal_kingdom_canvas
    return v4

    :endcard_next_royal_kingdom_canvas
    invoke-direct {p0}, La/t;->tryAdvanceRoyalKingdomTutorialSwipe()Z
    move-result v4
    if-eqz v4, :endcard_next_cocos_badge
    return v4

    :endcard_next_cocos_badge
    invoke-direct {p0}, La/t;->tryAdvanceCocosBadgeTap()Z
    move-result v4
    if-eqz v4, :endcard_next_media_advance
    return v4

    :endcard_next_media_advance
    invoke-direct {p0}, La/t;->tryTapMediaAdvance()Z
    move-result v4
    if-eqz v4, :endcard_next_stalled_control
    return v4

    :endcard_next_stalled_control
    invoke-direct {p0}, La/t;->tryTapStalledControl()Z
    move-result v4
    if-eqz v4, :endcard_next_resolve_service
    return v4

    :endcard_next_resolve_service

    iget-object v0, p0, La/t;->a:La/r;
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;
    move-object v13, v0

    const-string v1, "com.dubox.drive"
    iget-object v2, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :endcard_next_action_rejected

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;
    move-result-object v1
    invoke-static {v1}, La/m;->v(Ljava/util/List;)Z
    move-result v2
    if-eqz v2, :endcard_next_action_rejected
    invoke-static {v0}, La/d;->b(Landroid/content/Context;)La/d;
    move-result-object v2
    iget v3, v2, La/d;->e:I
    iget v4, v2, La/d;->f:I
    invoke-static {v1, v3, v4}, La/m;->t(Ljava/util/List;II)La/A;
    move-result-object v5
    if-eqz v5, :endcard_next_action_rejected

    invoke-virtual {v5}, La/A;->a()I
    move-result v6
    invoke-virtual {v5}, La/A;->b()I
    move-result v7
    const-string v8, "com.dubox.drive"
    invoke-virtual {v13, v6, v7, v8}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z
    move-result v8

    const-string v9, "round"
    iget v10, p0, La/t;->currentRound:I
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v10
    const-string v11, "attempt"
    iget v12, p0, La/t;->currentAttempt:I
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v12
    filled-new-array {v9, v10, v11, v12}, [Ljava/lang/Object;
    move-result-object v9
    invoke-static {v9}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v9
    const-string v10, "centerX"
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v11
    invoke-static {v9, v10, v11}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v10, "centerY"
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v11
    invoke-static {v9, v10, v11}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v10, "dispatchAccepted"
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v11
    invoke-static {v9, v10, v11}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    const-string v10, "windowClass"
    iget-object v11, v13, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;
    invoke-static {v9, v10, v11}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz v8, :endcard_next_dispatch_rejected
    const-string v10, "ad_endcard_transition_candidates"
    invoke-virtual {v13, v10, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->n(Ljava/lang/String;Ljava/util/List;)V
    const-string v10, "ad_endcard_next_clicked"
    invoke-virtual {p0, v10, v9}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    const/4 v0, 0x1
    iput-boolean v0, p0, La/t;->advanceClicked:Z
    const/4 v0, 0x1
    return v0

    :endcard_next_dispatch_rejected
    const-string v10, "ad_endcard_next_dispatch_rejected"
    invoke-virtual {p0, v10, v9}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    :endcard_next_action_rejected
    invoke-direct {p0}, La/t;->tryOpenAdLink()Z
    move-result v0
    return v0
.end method
.method public final r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    iget-object v0, p0, La/t;->a:La/r;

    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;




    const/16 v1, 0xf

    move-object v2, p2

    iget-boolean v3, p0, La/t;->b:Z

    iget v4, p0, La/t;->c:I

    iget v5, p0, La/t;->e:I

    invoke-virtual/range {v0 .. v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    iget-object v1, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->z(Landroid/content/Context;)V

    const-string v1, "reason"

    move-object v2, p1

    const-string v3, "windowClass"

    move-object v4, p3

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {p0, p1, v5}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    return-void
.end method

.method public final s()Z
    .locals 8

    iget-object v0, p0, La/t;->a:La/r;

    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v3, 0x0

    :home_recovery_back_loop
    iget-object v1, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    if-eqz v1, :home_recovery_not_confirmed

    const-string v2, "com.dubox.drive"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :home_recovery_dispatch_back

    iget-object v1, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    if-eqz v1, :home_recovery_not_confirmed

    const-string v2, ".ui.MainActivity"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :home_recovery_confirmed

    :home_recovery_dispatch_back
    const/4 v4, 0x4

    if-ge v3, v4, :home_recovery_verify

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->t(I)Z

    const-wide/16 v4, 0x1f4

    :try_start_home_recovery
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_home_recovery
    .catch Ljava/lang/InterruptedException; {:try_start_home_recovery .. :try_end_home_recovery} :catch_home_recovery_interrupted

    add-int/lit8 v3, v3, 0x1

    goto :home_recovery_back_loop

    :catch_home_recovery_interrupted
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    :home_recovery_verify
    iget-object v1, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    if-eqz v1, :home_recovery_not_confirmed

    const-string v2, "com.dubox.drive"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :home_recovery_not_confirmed

    iget-object v1, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    if-eqz v1, :home_recovery_not_confirmed

    const-string v2, ".ui.MainActivity"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :home_recovery_not_confirmed

    :home_recovery_confirmed
    const/4 v0, 0x1

    return v0

    :home_recovery_not_confirmed
    # 0.9.198 observed two extra close taps on the same Vungle X after a
    # timeout because normal launch restored its WebView. Prefer a verified
    # CLEAR_TASK recovery first, preserving the legacy fallback on failure.
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->recoverTimedOutAd(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :home_recovery_legacy_fallback
    const/4 v0, 0x1
    return v0

    :home_recovery_legacy_fallback
    # Back-based recovery failed (TeraBox webview can hang). killBackgroundProcesses
    # only affects background processes, so first send HOME to move TeraBox off
    # the foreground, then kill it, relaunch it and re-check for MainActivity.
    const/4 v1, 0x2
    invoke-virtual {v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->t(I)Z

    const-wide/16 v4, 0x3e8
    :try_start_hang_home_wait
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_hang_home_wait
    .catch Ljava/lang/InterruptedException; {:try_start_hang_home_wait .. :try_end_hang_home_wait} :catch_hang_home_wait
    goto :home_recovery_hang_kill

    :catch_hang_home_wait
    move-exception v4
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/Thread;->interrupt()V

    :home_recovery_hang_kill
    const-class v1, Landroid/app/ActivityManager;
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/ActivityManager;
    if-eqz v1, :home_recovery_hang_failed

    :try_start_hang_kill
    const-string v2, "com.dubox.drive"
    invoke-virtual {v1, v2}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V
    :try_end_hang_kill
    .catch Ljava/lang/RuntimeException; {:try_start_hang_kill .. :try_end_hang_kill} :catch_hang_kill
    goto :home_recovery_hang_relaunch

    :catch_hang_kill
    move-exception v2

    :home_recovery_hang_relaunch
    const-string v1, "round"
    iget v2, p0, La/t;->currentRound:I
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    const-string v3, "attempt"
    iget v4, p0, La/t;->currentAttempt:I
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Object;
    move-result-object v1
    invoke-static {v1}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "terabox_hang_force_restart"
    invoke-virtual {p0, v2, v1}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->s(Landroid/content/Context;)Z

    const-wide/16 v4, 0xbb8
    :try_start_hang_sleep
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_hang_sleep
    .catch Ljava/lang/InterruptedException; {:try_start_hang_sleep .. :try_end_hang_sleep} :catch_hang_sleep
    goto :home_recovery_hang_verify

    :catch_hang_sleep
    move-exception v4
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/Thread;->interrupt()V

    :home_recovery_hang_verify
    iget-object v1, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    if-eqz v1, :home_recovery_hang_failed
    const-string v2, "com.dubox.drive"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :home_recovery_hang_failed
    iget-object v1, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;
    if-eqz v1, :home_recovery_hang_failed
    const-string v2, ".ui.MainActivity"
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :home_recovery_hang_failed
    const/4 v0, 0x1
    return v0

    :home_recovery_hang_failed
    const/4 v0, 0x0
    return v0
.end method

.method public final m(J)Z
    .locals 10

    # v4/v5: inclusive wait timer; v6/v7: requested delay, never mutated;
    # v8/v9: one actual Thread.sleep sample. Original v0-v3 untouched.
    invoke-static {}, Lcom/dualcore/teracookie/PerfProfiler;->begin()J
    move-result-wide v4
    move-wide v6, p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    add-long/2addr p1, v0

    :goto_0
    invoke-virtual {p0}, La/t;->p()Z

    move-result v0

    if-eqz v0, :check_round_timeout

    const/4 v0, 0x0

    invoke-static {v4, v5, v6, v7, v0}, Lcom/dualcore/teracookie/PerfProfiler;->endWait(JJZ)V
    return v0

    :check_round_timeout
    invoke-virtual {p0}, La/t;->q()Z

    move-result v0

    if-eqz v0, :continue_wait

    const/4 v0, 0x0

    invoke-static {v4, v5, v6, v7, v0}, Lcom/dualcore/teracookie/PerfProfiler;->endWait(JJZ)V
    return v0

    :continue_wait
    iget-object v0, p0, La/t;->a:La/r;

    move-object v1, v0

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->r()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    cmp-long v1, v1, p1

    if-gez v1, :cond_0

    invoke-virtual {p0}, La/t;->i()V

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long v0, p1, v0

    const-wide/16 v2, 0xfa

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {}, Lcom/dualcore/teracookie/PerfProfiler;->begin()J
    move-result-wide v8
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    invoke-static {v8, v9}, Lcom/dualcore/teracookie/PerfProfiler;->endSleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    const/4 p1, 0x0

    invoke-static {v4, v5, v6, v7, p1}, Lcom/dualcore/teracookie/PerfProfiler;->endWait(JJZ)V
    return p1

    :cond_0
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->r()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-static {v4, v5, v6, v7, p1}, Lcom/dualcore/teracookie/PerfProfiler;->endWait(JJZ)V
    return p1
.end method

.method public final o(J)Z
    .locals 6

    # Wait for at most one poll slice of the current advertisement. The value
    # handed to m() must never be zero here.
    #
    # Measured 2026-12-03 13:03 on the Motorola device (ad_load_failed_retrying
    # attempt): the ad_loading phase reported scanCount=1264 and scanNodes=95928
    # in 6.0s - about 200 tree scans per second. Ad-watch scanning is paced in
    # PerfProfiler, but only while the phase is "ad_watch"; the loading phase is
    # not paced, so this method's zero wait made it a busy loop.
    #
    # The old body returned 0 as soon as the 4s slice had elapsed (and always
    # returned 0 before an ad start time existed), because the remainder
    # (f + slice - now) went negative and was clamped to zero. Flooring the
    # remainder at Automation.watchWaitFloorMs() - the granularity m() already
    # sleeps in - restores a bounded scan rate without changing any close decision.
    iget-wide v0, p0, La/t;->f:J

    # AdTimingPolicy is package-private, so a.t (package "a") must not reference it
    # directly: doing so throws IllegalAccessError at runtime and kills the run.
    # Measured 2026-12-03 14:33:11 on the Motorola device - the first ad watch after
    # the account switch died with exactly that error, leaving the workflow stopped.
    # Automation is public and already re-exports the same value.
    iget v4, p0, La/t;->currentRound:I

    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->adWatchCapMs(I)J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    add-long/2addr v0, v2

    sub-long/2addr v0, v4

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->watchWaitFloorMs()J

    move-result-wide v2

    cmp-long v4, v0, v2

    # cmp-long leaves the sign of (remainder - floor) in v4. if-gez branches when
    # v4 >= 0, i.e. the remainder already meets the floor and is kept; a smaller
    # or negative remainder falls through and the floor is applied.
    if-gez v4, :ad_watch_wait_floor_ready

    move-wide v0, v2

    :ad_watch_wait_floor_ready
    move-wide v2, p1
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J
    move-result-wide v0
    invoke-virtual {p0, v0, v1}, La/t;->m(J)Z
    move-result v0
    return v0
.end method

.method private final resetNoAdIdleClock()V
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, La/t;->f:J

    return-void
.end method

.method private final n()Z
    .locals 5

    iget-object v0, p0, La/t;->a:La/r;

    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-static {v0}, La/m;->r(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v0, p0, La/t;->a:La/r;

    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->t(I)Z

    move-result v1

    if-eqz v1, :cond_4

    const-wide/16 v2, 0x384

    invoke-virtual {p0, v2, v3}, La/t;->m(J)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v0, p0, La/t;->a:La/r;

    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-static {v0}, La/m;->r(Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-static {v0}, La/m;->s(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v0, p0, La/t;->a:La/r;

    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->t(I)Z

    move-result v1

    if-eqz v1, :cond_4

    const-wide/16 v2, 0x384

    invoke-virtual {p0, v2, v3}, La/t;->m(J)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v0, p0, La/t;->a:La/r;

    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-static {v0}, La/m;->r(Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-static {v0}, La/m;->s(Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_4

    :cond_3
    const/4 v0, 0x1

    return v0

    :cond_4
    const/4 v0, 0x0

    return v0
.end method

.method private final finishDryRunNoVideo()V
    .locals 6

    iget-object v0, p0, La/t;->a:La/r;
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;
    const/16 v1, 0xb
    const-string v2, "Safety check ended before video entry because TeraBox reward progress was not verified."
    const/4 v3, 0x1
    iget v4, p0, La/t;->currentRound:I
    iget v5, p0, La/t;->e:I
    invoke-virtual/range {v0 .. v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->H(ILjava/lang/String;ZII)V

    const-string v0, "round"
    iget v1, p0, La/t;->currentRound:I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    const-string v2, "progressVerified"
    const/4 v3, 0x0
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v3
    const-string v4, "adStartPrevented"
    const/4 v5, 0x1
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v5
    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;
    move-result-object v0
    invoke-static {v0}, La/t;->b([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v0
    const-string v1, "dry_run_complete"
    invoke-virtual {p0, v1, v0}, La/t;->d(Ljava/lang/String;Lorg/json/JSONObject;)V
    return-void
.end method
