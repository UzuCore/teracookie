.class public final Lcom/dualcore/teracookie/Automation;
.super Ljava/lang/Object;
.source "Automation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dualcore/teracookie/Automation$Condition;,
        Lcom/dualcore/teracookie/Automation$EventSnapshot;
    }
.end annotation


# static fields
.field static final AD_VERDICT_FAIL:I = 0x2

.field static final AD_VERDICT_GOOD:I = 0x0

.field static final AD_VERDICT_MISS:I = 0x1

.field private static final ALI_PKG:Ljava/lang/String; = "com.alibaba.aliexpresshd"

.field private static final AVATAR_X_PERMILLE:I = 0x4f

.field private static final AVATAR_Y_PERMILLE:I = 0x3e

.field private static final CATCHUP_DELAY_MS:J = 0xea60L

.field private static final CHEST_X_PERMILLE:I = 0x35d

.field private static final CHEST_Y_PERMILLE:I = 0x294

.field static final CLOSE_LABELS:[Ljava/lang/String;

.field static final CONFIRM_LABELS:[Ljava/lang/String;

.field private static final CORNER_X_PERMILLE:I = 0x47

.field private static final CORNER_Y_PERMILLE:I = 0x49

.field private static final COUNTDOWN_BUDGET_EXTRA_MS:J = 0x2bf20L

.field private static final CYCLE_STALE_MS:J = 0x927c0L

.field private static final CYCLE_START_DELAY_MS:J = 0x3a98L

.field public static final DAILY_TARGET:I = 0xc8

.field private static final EARLY_CLOSE_PROBE_ENABLED:Z = false

.field private static final END_CARD_MIN_WATCH_MS:J = 0x7530L

.field private static final END_CARD_X_PERMILLE:I = 0x38a

.field private static final END_CARD_Y_PERMILLE:I = 0x68

.field static final ENTRY_FAILURE_LIMIT:I = 0x3

.field private static final FAST_LOAD_WINDOW_MS:J = 0x1770L

.field static final FORBIDDEN_LABELS:[Ljava/lang/String;

.field static final FORCE_STOP_LABELS:[Ljava/lang/String;

.field private static final GOLD_CENTRE_ROW_X_PERMILLE:I = 0x11a

.field private static final GOLD_CENTRE_ROW_Y_PERMILLE:I = 0x2cc

.field private static final GOLD_NUM:Ljava/util/regex/Pattern;

.field static final GOOD_WATCH_LIMIT_MS:J = 0xea60L

.field private static final HOSTED_STORE_ESCAPE_COOLDOWN_MS:J = 0xfa0L

.field private static final INERT_ESCAPE_COOLDOWN_MS:J = 0x3a98L

.field private static final KEY_ACCOUNTS_DAY:Ljava/lang/String; = "accounts_done_day"

.field private static final KEY_ACCOUNTS_DONE:Ljava/lang/String; = "accounts_done_today"

.field private static final KEY_ACCOUNT_ID:Ljava/lang/String; = "account_id"

.field private static final KEY_ACCOUNT_ORDER:Ljava/lang/String; = "account_order"

.field private static final KEY_ALI_CHECKIN:Ljava/lang/String; = "ali_checkin"

.field private static final KEY_ALI_DAY:Ljava/lang/String; = "ali_done_day"

.field private static final KEY_ALLOWANCE_DAY:Ljava/lang/String; = "allowance_done_day"

.field private static final KEY_ALL_SPENT_DAY:Ljava/lang/String; = "all_accounts_spent_day"

.field private static final KEY_CYCLE_AT:Ljava/lang/String; = "account_cycle_booked_at"

.field private static final KEY_CYCLE_COUNT:Ljava/lang/String; = "account_cycle_count"

.field private static final KEY_CYCLE_DAY:Ljava/lang/String; = "account_cycle_day"

.field private static final KEY_CYCLE_PENDING:Ljava/lang/String; = "account_cycle_pending"

.field private static final KEY_GOLD_DAY:Ljava/lang/String; = "gold_seen_day"

.field private static final KEY_GOLD_SEEN:Ljava/lang/String; = "gold_seen"

.field private static final KEY_MULTI_ACCOUNT:Ljava/lang/String; = "multi_account"

.field private static final KEY_NAME_PREFIX:Ljava/lang/String; = "name_of_"

.field private static final KEY_OWED_DAY:Ljava/lang/String; = "owed_runs_day"

.field private static final KEY_OWED_RUNS:Ljava/lang/String; = "owed_runs_today"

.field private static final KEY_SINCE_RESTART:Ljava/lang/String; = "rounds_since_host_restart"

.field private static final MAX_ADVANCE_PAGE_TAPS_PER_ROUND:I = 0x6

.field private static final MAX_CYCLES_PER_DAY:I = 0xc

.field private static final MAX_MEDIA_ADVANCE_TAPS_PER_ROUND:I = 0x1

.field private static final MAX_OWED_RUNS_PER_DAY:I = 0x28

.field private static final MAX_RETRIES:I = 0x3

.field private static final MAX_ROUNDS:I = 0x12c

.field private static final MAX_STALL_TAPS_PER_ROUND:I = 0x4

.field private static final MIN_CLAIMED_TIERS:I = 0x3

.field private static final MISSED_SCHEDULE_GRACE_MIN:I = 0x1e

.field private static final NAV_INSET_TAG:Ljava/lang/Object;

.field private static final OWED_START_DELAY_MS:J = 0xafc8L

.field private static final OWN_WINDOW_LOG_INTERVAL_MS:J = 0xbb8L

.field private static final OWN_WINDOW_WAIT_MS:J = 0x1770L

.field private static final PREF_RETRY_COUNT:Ljava/lang/String; = "schedule_retry_count"

.field private static final PREF_RETRY_DAY:Ljava/lang/String; = "schedule_retry_day"

.field private static final PROBE_EVERY_MS:J = 0xfa0L

.field private static final PROBE_FROM_MS:J = 0x1f40L

.field private static final PROGRESS:Ljava/util/regex/Pattern;

.field private static final RETRY_DELAY_MS:J = 0x36ee80L

.field private static final REWARD_RESET_HOUR:I = 0x1

.field private static final ROUNDS_PER_HOST_RESTART:I = 0x32

.field static final SETTINGS_PACKAGES:[Ljava/lang/String;

.field private static final SETTINGS_PKG:Ljava/lang/String; = "com.android.settings"

.field private static final SLOW_LOAD_WINDOW_MS:J = 0x2710L

.field private static final SLOW_START_MEMORY_MS:J = 0x927c0L

.field private static final STALL_HOLD_MS:J = 0x2710L

.field static final STATE_PROGRESS_UNAVAILABLE:I = 0x5

.field private static final STORAGE:Ljava/util/regex/Pattern;

.field private static final STORE_KILL_RECENT_MS:J = 0x4e20L

.field static final TOUCH_MARKER_VISIBLE_MS:J = 0x1f4L

.field static final WAIT_LABELS:[Ljava/lang/String;

.field public static final WATCH_WAIT_FLOOR_MS:J = 0xfaL

.field private static final activeService:Lcom/dualcore/teracookie/ServiceHandle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/dualcore/teracookie/ServiceHandle<",
            "Lcom/dualcore/teracookie/RewardAccessibilityService;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile adFamilyLabelFamily:Ljava/lang/String;

.field private static volatile adFamilyLabelRequested:Z

.field private static volatile adFamilyLabelType:Ljava/lang/String;

.field private static volatile adFamilyLabelView:Landroid/view/View;

.field private static volatile adFamilyLabelWindow:Landroid/view/WindowManager;

.field private static adStartFailures:I

.field private static adStartForLoadCheck:J

.field private static volatile adsThisRound:I

.field private static advancePageTaps:I

.field private static volatile badgeAdStartMs:J

.field private static chestTappedThisRound:Z

.field private static consecutiveEntryFailures:I

.field private static countdownSeenAt:J

.field private static final emailsTriedThisRun:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static eventSnapshotCache:Lcom/dualcore/teracookie/Automation$EventSnapshot;

.field private static giftCardFallbackCooldown:Z

.field private static goldCatalogueSeenThisRound:Z

.field private static goldCatchupDone:Z

.field private static goldCentreTried:Z

.field private static goldMenuOpenedThisRound:Z

.field private static lastAdStartMs:J

.field private static lastAdvanceDiagnosticAt:J

.field private static lastBonusBagNodes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "La/A;",
            ">;"
        }
    .end annotation
.end field

.field private static lastCloseTapAt:J

.field private static lastCloseTapX:I

.field private static lastCloseTapY:I

.field private static lastHostedStoreEscapeAt:J

.field private static volatile lastInertEscapeAt:J

.field private static lastOwnWindowLogAt:J

.field private static lastPickedEmail:Ljava/lang/String;

.field private static lastPickerLabel:Ljava/lang/String;

.field private static lastProbeAt:J

.field private static volatile lastRewardCountdownSampleAt:J

.field private static volatile lastService:Ljava/lang/Object;

.field private static lastStuckSignature:Ljava/lang/String;

.field private static final loadRetries:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final loadRetryCountThisRound:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static volatile mbridgePlayableSkipSeenThisAd:Z

.field private static mediaAdvanceTaps:I

.field private static pairingsBackfilled:Z

.field private static pangleAdSeenAt:J

.field private static pickedDisplayName:Ljava/lang/String;

.field private static pickerDay:Ljava/lang/String;

.field private static final pickerRoster:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile promoAttemptSeen:I

.field private static final promoCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final promoCountThisAttempt:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static volatile promoRoundSeen:I

.field private static slowStartUntilMs:J

.field private static stallSignature:Ljava/lang/String;

.field private static stallSince:J

.field private static stallTaps:I

.field private static storeKilledAtMs:J

.field private static stuckRepeats:I

.field static volatile usedFallbackCloseLastAd:Z

.field private static volatile vungleAdSeenAt:J

.field private static volatile vungleCloseSeenAt:J

.field private static watchRequestedAtMs:J

.field private static wrongPageEscaped:Z


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 28
    const-string v0, "(\\d+)\\s*/\\s*(\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/dualcore/teracookie/Automation;->PROGRESS:Ljava/util/regex/Pattern;

    const/4 v0, 0x0

    .line 195
    sput v0, Lcom/dualcore/teracookie/Automation;->consecutiveEntryFailures:I

    .line 580
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCatalogueSeenThisRound:Z

    const-wide/16 v1, 0x0

    .line 1097
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->lastAdvanceDiagnosticAt:J

    .line 1112
    sput v0, Lcom/dualcore/teracookie/Automation;->advancePageTaps:I

    .line 1178
    sput v0, Lcom/dualcore/teracookie/Automation;->mediaAdvanceTaps:I

    .line 1313
    const-string v3, ""

    sput-object v3, Lcom/dualcore/teracookie/Automation;->stallSignature:Ljava/lang/String;

    .line 1314
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->stallSince:J

    .line 1315
    sput v0, Lcom/dualcore/teracookie/Automation;->stallTaps:I

    .line 1366
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->pangleAdSeenAt:J

    .line 1367
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->vungleAdSeenAt:J

    .line 1368
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->vungleCloseSeenAt:J

    .line 1560
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->wrongPageEscaped:Z

    .line 1561
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->giftCardFallbackCooldown:Z

    .line 2196
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->lastCloseTapAt:J

    .line 2197
    sput v0, Lcom/dualcore/teracookie/Automation;->lastCloseTapX:I

    .line 2198
    sput v0, Lcom/dualcore/teracookie/Automation;->lastCloseTapY:I

    .line 2274
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->adStartForLoadCheck:J

    .line 2359
    new-instance v4, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v4}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v4, Lcom/dualcore/teracookie/Automation;->loadRetryCountThisRound:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 2371
    new-instance v4, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v4}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v4, Lcom/dualcore/teracookie/Automation;->loadRetries:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 2391
    new-instance v4, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v4}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v4, Lcom/dualcore/teracookie/Automation;->promoCount:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 2488
    new-instance v4, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v4}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v4, Lcom/dualcore/teracookie/Automation;->promoCountThisAttempt:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v4, -0x1

    .line 2492
    sput v4, Lcom/dualcore/teracookie/Automation;->promoRoundSeen:I

    .line 2493
    sput v4, Lcom/dualcore/teracookie/Automation;->promoAttemptSeen:I

    .line 2588
    sput-object v3, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    .line 2589
    sput-object v3, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;

    .line 3004
    sput v0, Lcom/dualcore/teracookie/Automation;->adsThisRound:I

    .line 3007
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->usedFallbackCloseLastAd:Z

    .line 3239
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->slowStartUntilMs:J

    .line 3264
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->watchRequestedAtMs:J

    .line 3417
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->lastRewardCountdownSampleAt:J

    .line 3426
    new-instance v4, Lcom/dualcore/teracookie/ServiceHandle;

    invoke-direct {v4}, Lcom/dualcore/teracookie/ServiceHandle;-><init>()V

    sput-object v4, Lcom/dualcore/teracookie/Automation;->activeService:Lcom/dualcore/teracookie/ServiceHandle;

    .line 3666
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->storeKilledAtMs:J

    .line 3862
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->lastHostedStoreEscapeAt:J

    .line 3909
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    .line 3919
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->badgeAdStartMs:J

    .line 4726
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->countdownSeenAt:J

    .line 5167
    const-string v9, "com.vivo.permissionmanager"

    const-string v10, "com.iqoo.secure"

    const-string v5, "com.android.settings"

    const-string v6, "com.miui.securitycenter"

    const-string v7, "com.oplus.battery"

    const-string v8, "com.coloros.safecenter"

    filled-new-array/range {v5 .. v10}, [Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/dualcore/teracookie/Automation;->SETTINGS_PACKAGES:[Ljava/lang/String;

    .line 5249
    const-string v9, "force stop"

    const-string v10, "force-stop"

    const-string v5, "\uac15\uc81c \uc911\uc9c0"

    const-string v6, "\uac15\uc81c\uc911\uc9c0"

    const-string v7, "\uac15\uc81c \uc885\ub8cc"

    const-string v8, "\uac15\uc81c\uc885\ub8cc"

    filled-new-array/range {v5 .. v10}, [Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/dualcore/teracookie/Automation;->FORCE_STOP_LABELS:[Ljava/lang/String;

    .line 5256
    const-string v10, "\uac15\uc81c\uc885\ub8cc"

    const-string v11, "force stop"

    const-string v5, "\ud655\uc778"

    const-string v6, "ok"

    const-string v7, "\uac15\uc81c \uc911\uc9c0"

    const-string v8, "\uac15\uc81c\uc911\uc9c0"

    const-string v9, "\uac15\uc81c \uc885\ub8cc"

    filled-new-array/range {v5 .. v11}, [Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/dualcore/teracookie/Automation;->CONFIRM_LABELS:[Ljava/lang/String;

    .line 5269
    const-string v11, "\uc0ac\uc6a9 \uc911\uc9c0"

    const-string v12, "\uc0ac\uc6a9\uc911\uc9c0"

    const-string v5, "\uc0ad\uc81c"

    const-string v6, "\uc81c\uac70"

    const-string v7, "uninstall"

    const-string v8, "\uc5ec\uc5d0\uc11c \uc0ad\uc81c"

    const-string v9, "\uc5f0\uacb0 \ud574\uc81c"

    const-string v10, "disable"

    filled-new-array/range {v5 .. v12}, [Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/dualcore/teracookie/Automation;->FORBIDDEN_LABELS:[Ljava/lang/String;

    .line 5893
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->lastOwnWindowLogAt:J

    .line 5948
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->lastProbeAt:J

    .line 5989
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCentreTried:Z

    .line 5999
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldMenuOpenedThisRound:Z

    .line 6195
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->chestTappedThisRound:Z

    .line 6532
    const-string v4, "(\\d+(?:\\.\\d+)?)\\s*(MB|GB|TB)\\s*/\\s*(\\d+(?:\\.\\d+)?)\\s*(MB|GB|TB)"

    .line 6533
    invoke-static {v4}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v4

    sput-object v4, Lcom/dualcore/teracookie/Automation;->STORAGE:Ljava/util/regex/Pattern;

    .line 6689
    sput-object v3, Lcom/dualcore/teracookie/Automation;->pickerDay:Ljava/lang/String;

    .line 6690
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    sput-object v4, Lcom/dualcore/teracookie/Automation;->pickerRoster:Ljava/util/Set;

    .line 6858
    const-string v4, "^\\s*([\\d,]{1,9})\\s*$"

    invoke-static {v4}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v4

    sput-object v4, Lcom/dualcore/teracookie/Automation;->GOLD_NUM:Ljava/util/regex/Pattern;

    .line 6937
    sput v0, Lcom/dualcore/teracookie/Automation;->adStartFailures:I

    .line 6940
    sput-object v3, Lcom/dualcore/teracookie/Automation;->lastStuckSignature:Ljava/lang/String;

    .line 6941
    sput v0, Lcom/dualcore/teracookie/Automation;->stuckRepeats:I

    .line 8255
    const-string v4, "\ub300\uae30"

    const-string v5, "wait"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/dualcore/teracookie/Automation;->WAIT_LABELS:[Ljava/lang/String;

    .line 8264
    const-string v4, "close app"

    const-string v5, "close"

    const-string v6, "\uc571 \ub2eb\uae30"

    const-string v7, "\uc571 \uc885\ub8cc"

    const-string v8, "\ub2eb\uae30"

    filled-new-array {v6, v7, v8, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/dualcore/teracookie/Automation;->CLOSE_LABELS:[Ljava/lang/String;

    .line 9096
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->lastInertEscapeAt:J

    .line 9672
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 9673
    invoke-static {v1}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    sput-object v1, Lcom/dualcore/teracookie/Automation;->emailsTriedThisRun:Ljava/util/Set;

    .line 9708
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCatchupDone:Z

    .line 10930
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Lcom/dualcore/teracookie/Automation;->NAV_INSET_TAG:Ljava/lang/Object;

    .line 11450
    sput-object v3, Lcom/dualcore/teracookie/Automation;->pickedDisplayName:Ljava/lang/String;

    .line 11458
    sput-object v3, Lcom/dualcore/teracookie/Automation;->lastPickedEmail:Ljava/lang/String;

    .line 11461
    sput-object v3, Lcom/dualcore/teracookie/Automation;->lastPickerLabel:Ljava/lang/String;

    .line 11623
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->pairingsBackfilled:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static accent(Landroid/content/Context;)I
    .locals 2

    .line 10889
    const-string v0, "tj_accent"

    const v1, -0x657901

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$000()I
    .locals 1

    .line 19
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->chipElapsedSeconds()I

    move-result v0

    return v0
.end method

.method static synthetic access$100(Landroid/view/WindowManager;Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 19
    invoke-static/range {p0 .. p5}, Lcom/dualcore/teracookie/Automation;->addAdFamilyLabelOnMain(Landroid/view/WindowManager;Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$200()Landroid/view/View;
    .locals 1

    .line 19
    sget-object v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$300()Ljava/lang/String;
    .locals 1

    .line 19
    sget-object v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)Z
    .locals 0

    .line 19
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->adLabelScreenOn(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$500(Landroid/view/WindowManager;Landroid/view/View;ZJ)V
    .locals 0

    .line 19
    invoke-static {p0, p1, p2, p3, p4}, Lcom/dualcore/teracookie/Automation;->removeAdFamilyLabel(Landroid/view/WindowManager;Landroid/view/View;ZJ)V

    return-void
.end method

.method static synthetic access$600()Ljava/lang/String;
    .locals 1

    .line 19
    sget-object v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$700(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/A;
    .locals 0

    .line 19
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->findForceStopButton(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/A;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/A;
    .locals 0

    .line 19
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->findForceStopConfirm(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/A;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->showAccountDetails(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)V

    return-void
.end method

.method public static accountDoneToday(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 5

    .line 6602
    const-string v0, ""

    .line 0
    const-string v1, "|"

    const/4 v2, 0x0

    if-eqz p1, :cond_2

    .line 6602
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 6606
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 6607
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v3

    const-string v4, "accounts_done_day"

    invoke-interface {p0, v4, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    return v2

    .line 6610
    :cond_1
    const-string v3, "accounts_done_today"

    invoke-interface {p0, v3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_2
    :goto_0
    return v2
.end method

.method private static accountEmailFromNodes(Ljava/util/List;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 11766
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 11769
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_1

    .line 11770
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_2

    goto :goto_0

    .line 11773
    :cond_2
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v2

    .line 11774
    iget-object v3, v1, La/A;->c:Ljava/lang/String;

    if-eqz v3, :cond_3

    iget-object v1, v1, La/A;->c:Ljava/lang/String;

    const-string v3, "/tv_email"

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 11775
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    const/16 v1, 0x40

    .line 11777
    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :cond_1

    const/16 v1, 0x20

    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_1

    const/16 v1, 0x2a

    .line 11778
    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_1

    .line 11779
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    return-object v0
.end method

.method public static accountGold(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "gold_"

    .line 10715
    const-string v1, ""

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 10719
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_1
    :goto_0
    return-object v1
.end method

.method private static accountIdForEmailAndStorage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 9617
    const-string v0, ""

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 9620
    :cond_0
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 9621
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    .line 9626
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "email_of_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 9627
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {p1, v0}, Lcom/dualcore/teracookie/Automation;->emailMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-object p2

    .line 9630
    :cond_2
    invoke-static {p0, p2, p1}, Lcom/dualcore/teracookie/Automation;->isStorageSharedWithOtherEmail(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    .line 9631
    invoke-static {p2, p1, p0}, Lcom/dualcore/teracookie/Automation;->sharedStorageAccountId(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    :goto_0
    return-object v0
.end method

.method public static accountIdFromNodes(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 6507
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 6510
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_1

    .line 6511
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_2

    goto :goto_0

    .line 6514
    :cond_2
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v1

    .line 6515
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    .line 6518
    :cond_3
    sget-object v2, Lcom/dualcore/teracookie/Automation;->STORAGE:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 6519
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 6525
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x3

    invoke-virtual {v1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x4

    invoke-virtual {v1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    return-object v0
.end method

.method public static accountLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_1

    .line 11532
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 11535
    :cond_0
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->storedAccountEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 11536
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->storedAccountName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->shortName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 11535
    invoke-static {v0, p0, p1}, Lcom/dualcore/teracookie/Automation;->accountLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 11533
    :cond_1
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method static accountLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_0

    .line 11544
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 11545
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    if-eqz p1, :cond_1

    .line 11547
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1

    .line 11548
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    if-nez p2, :cond_2

    .line 11550
    const-string p2, ""

    :cond_2
    return-object p2
.end method

.method private static accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 9920
    const-string v0, ""

    .line 0
    const-string v1, "acct_of_"

    .line 9920
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v0
.end method

.method public static accountRounds(Landroid/content/Context;Ljava/lang/String;)I
    .locals 5

    const-string v0, "rounds_"

    const-string v1, "rounds_day_"

    const/4 v2, 0x0

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    .line 7131
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 7135
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 7136
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, ""

    invoke-interface {p0, v1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    .line 7139
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-gez p0, :cond_2

    return v2

    :cond_2
    const/16 p1, 0xc8

    .line 7143
    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_3
    :goto_0
    return v2
.end method

.method static accountRowChildCount(I)I
    .locals 0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    mul-int/lit8 p0, p0, 0x2

    :goto_0
    return p0
.end method

.method static adFamilyChipText(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 2702
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->adFamilyDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 2703
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->adTypeDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2704
    const-string v0, "\uc54c \uc218 \uc5c6\uc74c"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, " \u00b7 "

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    if-ltz p2, :cond_1

    .line 2706
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "s"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method static adFamilyColor(Ljava/lang/String;)I
    .locals 1

    .line 2713
    const-string v0, "applovin"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const p0, -0xf2b85f

    return p0

    .line 2714
    :cond_0
    const-string v0, "vungle"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const p0, -0xb5eb74

    return p0

    .line 2715
    :cond_1
    const-string v0, "mbridge"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const p0, -0xff9596

    return p0

    .line 2716
    :cond_2
    const-string v0, "pangle"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const p0, -0x109400

    return p0

    .line 2717
    :cond_3
    const-string v0, "unity"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    const p0, -0xbdbdbe

    return p0

    :cond_4
    const p0, -0xc8c8c9

    return p0
.end method

.method static adFamilyDisplayName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2683
    const-string v0, "applovin"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "AppLovin \uad11\uace0"

    return-object p0

    .line 2684
    :cond_0
    const-string v0, "vungle"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "Vungle \uad11\uace0"

    return-object p0

    .line 2685
    :cond_1
    const-string v0, "mbridge"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "MBridge \uad11\uace0"

    return-object p0

    .line 2686
    :cond_2
    const-string v0, "pangle"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "Pangle \uad11\uace0"

    return-object p0

    .line 2687
    :cond_3
    const-string v0, "unity"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    const-string p0, "Unity \uad11\uace0"

    return-object p0

    .line 2688
    :cond_4
    const-string p0, "\uae30\ud0c0 \uad11\uace0"

    return-object p0
.end method

.method private static adLabelScreenOn(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)Z
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 2525
    :cond_0
    iget-object v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    if-eqz v1, :cond_8

    .line 2526
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_2

    .line 2529
    :cond_1
    const-string v2, "com.dualcore.teracookie"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->isHomeLauncherPackage(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_2

    .line 2532
    :cond_2
    const-string v2, "com.dubox.drive"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_3

    return v2

    .line 2536
    :cond_3
    iget-object v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    if-nez v1, :cond_4

    const-string p0, ""

    goto :goto_0

    :cond_4
    iget-object p0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 2537
    :goto_0
    const-string v1, "applovin"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "mbridge"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "vungle"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "ttfull"

    .line 2538
    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "pangle"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "playable"

    .line 2539
    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "video"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "dialog"

    .line 2540
    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "loading"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_5

    goto :goto_1

    .line 2547
    :cond_5
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentAdElapsedMs()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long p0, v3, v5

    if-ltz p0, :cond_6

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    move v0, v2

    :cond_6
    return v0

    :cond_7
    :goto_1
    return v2

    :cond_8
    :goto_2
    return v0
.end method

.method public static adLoadingWindowMs()J
    .locals 6

    .line 3206
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 3207
    sget-wide v2, Lcom/dualcore/teracookie/Automation;->slowStartUntilMs:J

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-eqz v4, :cond_0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    const-wide/16 v0, 0x2710

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x1770

    return-wide v0
.end method

.method public static adStartForCloseGate()J
    .locals 2

    .line 3293
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    return-wide v0
.end method

.method public static adTooYoungToTimeOut(J)Z
    .locals 2

    .line 4829
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Lcom/dualcore/teracookie/AdTimingPolicy;->tooYoungForTimeout(JJ)Z

    move-result p0

    return p0
.end method

.method static adTypeDisplayName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2693
    const-string v0, "playable"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "\ud50c\ub808\uc774\uc5b4\ube14"

    return-object p0

    .line 2694
    :cond_0
    const-string v0, "endcard"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "\uc5d4\ub4dc\uce74\ub4dc"

    return-object p0

    .line 2695
    :cond_1
    const-string v0, "interstitial"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "\uc778\ud130\uc2a4\ud2f0\uc15c"

    return-object p0

    .line 2696
    :cond_2
    const-string v0, "video"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "\uc601\uc0c1"

    return-object p0

    .line 2697
    :cond_3
    const-string p0, "\uc54c \uc218 \uc5c6\uc74c"

    return-object p0
.end method

.method public static adVerdictFor(IZZ)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x2

    return p0

    :cond_0
    const/4 p1, 0x1

    if-gt p0, p1, :cond_2

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_0
    return p1
.end method

.method static adVerdictForWatch(IJZ)I
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_0

    const/4 p0, 0x2

    return p0

    :cond_0
    const/4 v0, 0x1

    if-gt p0, v0, :cond_2

    if-nez p3, :cond_2

    const-wide/32 v1, 0xea60

    cmp-long p0, p1, v1

    if-ltz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method static adVerdictLabel(I)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    .line 2508
    const-string p0, "fail"

    return-object p0

    .line 2506
    :cond_0
    const-string p0, "miss"

    return-object p0

    .line 2504
    :cond_1
    const-string p0, "good"

    return-object p0
.end method

.method public static adWatchCapMs(I)J
    .locals 2

    .line 4872
    invoke-static {}, Lcom/dualcore/teracookie/AdTimingPolicy;->watchPollSliceMs()J

    move-result-wide v0

    return-wide v0
.end method

.method private static addAdFamilyLabelOnMain(Landroid/view/WindowManager;Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const-string v4, "event ad_family_label_shown {\"family\":\""

    .line 2724
    sget-object v5, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    if-eqz v5, :cond_0

    return-void

    .line 2728
    :cond_0
    :try_start_0
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v6, p4

    .line 2729
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v6, -0x1

    .line 2730
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v6, 0x2

    const/high16 v7, 0x41300000    # 11.0f

    .line 2731
    invoke-virtual {v5, v6, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2732
    invoke-virtual {v5}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v6

    const/4 v7, 0x1

    invoke-virtual {v5, v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 v6, 0x11

    .line 2733
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 2738
    invoke-virtual/range {p1 .. p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->density:F

    const/high16 v7, 0x41000000    # 8.0f

    mul-float/2addr v7, v6

    .line 2739
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/high16 v9, 0x40200000    # 2.5f

    mul-float/2addr v9, v6

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 2740
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 2739
    invoke-virtual {v5, v8, v10, v11, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    move/from16 v8, p5

    .line 2741
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 2743
    new-instance v14, Landroid/view/WindowManager$LayoutParams;

    const/16 v12, 0x318

    const/4 v13, -0x3

    const/4 v9, -0x2

    const/4 v10, -0x2

    const/16 v11, 0x7f0

    move-object v8, v14

    invoke-direct/range {v8 .. v13}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v8, 0x33

    .line 2757
    iput v8, v14, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 2758
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v14, Landroid/view/WindowManager$LayoutParams;->x:I

    const/high16 v7, 0x42dc0000    # 110.0f

    mul-float/2addr v6, v7

    .line 2762
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v14, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 2764
    invoke-interface {p0, v5, v14}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2765
    sput-object v5, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    .line 2766
    sput-object v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelWindow:Landroid/view/WindowManager;

    .line 2767
    sput-object v2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    .line 2768
    sput-object v3, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    .line 2770
    :try_start_1
    const-string v6, "TBHelper"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\",\"type\":\""

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\"}"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 2776
    :catch_0
    :try_start_2
    invoke-static {p0, v5, v1}, Lcom/dualcore/teracookie/Automation;->startAdFamilyLabelLifetime(Landroid/view/WindowManager;Landroid/view/View;Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    const/4 v0, 0x0

    .line 2778
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelRequested:Z

    .line 2779
    const-string v0, ""

    sput-object v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    .line 2780
    sput-object v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;

    :goto_0
    return-void
.end method

.method public static advancePageBudgetLeft()Z
    .locals 2

    .line 1122
    sget v0, Lcom/dualcore/teracookie/Automation;->advancePageTaps:I

    const/4 v1, 0x6

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static aliDoneToday(Landroid/content/Context;)Z
    .locals 3

    .line 10258
    :try_start_0
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "ali_done_day"

    const-string v2, ""

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static allAccountsSpentToday(Landroid/content/Context;)Z
    .locals 5

    .line 6763
    const-string v0, "all_accounts_spent_day"

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->isMultiAccountEnabled(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->dailyGoalsMet(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    return p0

    .line 6764
    :cond_0
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, ""

    invoke-interface {v3, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    return v1

    .line 6784
    :cond_1
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6785
    const-string p0, "TBHelper"

    const-string v0, "event all_accounts_spent_cleared {\"reason\":\"never trusted\"}"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v1
.end method

.method private static allowanceDoneToday(Landroid/content/Context;)Z
    .locals 3

    .line 5700
    :try_start_0
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "allowance_done_day"

    const-string v2, ""

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static appendDayAudit(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    const-string v0, "\n\n=== day audit ===\n"

    const-string v1, "audit_"

    .line 7949
    instance-of v2, p0, Landroid/content/Context;

    if-eqz v2, :cond_2

    instance-of v2, p1, Landroid/widget/TextView;

    if-nez v2, :cond_0

    goto :goto_0

    .line 7953
    :cond_0
    :try_start_0
    check-cast p0, Landroid/content/Context;

    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 7954
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 7957
    :cond_1
    check-cast p1, Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    nop

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method

.method private static applyBottomNavigationInsets(Lcom/dualcore/teracookie/MainActivity;)V
    .locals 5

    .line 10938
    const-string v0, "bottomNavigation"

    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 10942
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lcom/dualcore/teracookie/Automation;->NAV_INSET_TAG:Ljava/lang/Object;

    if-ne v1, v2, :cond_1

    return-void

    .line 10945
    :cond_1
    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 10947
    invoke-virtual {p0}, Lcom/dualcore/teracookie/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 10948
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->bg(Landroid/content/Context;)I

    move-result p0

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result p0

    const/16 v2, 0x80

    const/4 v3, 0x0

    if-le p0, v2, :cond_2

    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    move p0, v3

    .line 10949
    :goto_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1e

    if-lt v2, v4, :cond_4

    invoke-virtual {v1}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 10952
    invoke-virtual {v1}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v1

    const/16 v2, 0x18

    if-eqz p0, :cond_3

    move v3, v2

    :cond_3
    invoke-interface {v1, v3, v2}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    goto :goto_2

    .line 10954
    :cond_4
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 10957
    invoke-virtual {v1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v2

    if-eqz p0, :cond_5

    or-int/lit16 p0, v2, 0x2010

    goto :goto_1

    :cond_5
    and-int/lit16 p0, v2, -0x2011

    .line 10958
    :goto_1
    invoke-virtual {v1, p0}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 10960
    :goto_2
    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result p0

    .line 10961
    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    .line 10962
    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    .line 10963
    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    .line 10964
    new-instance v4, Lcom/dualcore/teracookie/Automation$14;

    invoke-direct {v4, p0, v1, v2, v3}, Lcom/dualcore/teracookie/Automation$14;-><init>(IIII)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 10981
    invoke-virtual {v0}, Landroid/view/View;->requestApplyInsets()V

    return-void
.end method

.method public static applyScheduledRounds(Landroid/content/Context;)I
    .locals 0

    .line 666
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->scheduledRounds(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method private static asText(Landroid/view/View;)Landroid/widget/TextView;
    .locals 1

    .line 11299
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static auditAppend(Landroid/content/Context;Ljava/lang/String;)V
    .locals 6

    const-string v0, "audit_"

    .line 7912
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 7916
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 7917
    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 7918
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/dualcore/teracookie/Automation;->hhmm(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 7919
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 7920
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    .line 7923
    :cond_1
    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 7924
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 7925
    array-length v3, v1

    add-int/lit8 v3, v3, -0x4f

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 7926
    :goto_0
    array-length v4, v1

    const/16 v5, 0xa

    if-ge v3, v4, :cond_3

    .line 7927
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_2

    .line 7928
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 7930
    :cond_2
    aget-object v4, v1, v3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 7932
    :cond_3
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7933
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 8363
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 8364
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    cmp-long p1, p1, v0

    if-gez p1, :cond_1

    .line 8365
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->accountIdFromNodes(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const-wide/16 p1, 0x320

    .line 8368
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static awaitBenefitsTree(J)Z
    .locals 4

    .line 5920
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    add-long/2addr v0, p0

    .line 5921
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    cmp-long p0, p0, v0

    const/4 p1, 0x0

    const-string v2, "TBHelper"

    if-gez p0, :cond_1

    .line 5922
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentNodes()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 5923
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    .line 5924
    const-string p0, "event benefits_tree_recovered {}"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    :cond_0
    const-wide/16 v2, 0xfa

    .line 5929
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 5931
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return p1

    .line 5935
    :cond_1
    const-string p0, "event benefits_tree_still_empty {}"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p1
.end method

.method private static awaitCondition(JJLcom/dualcore/teracookie/Automation$Condition;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 5224
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p0

    .line 5226
    :goto_0
    invoke-interface {p4}, Lcom/dualcore/teracookie/Automation$Condition;->holds()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 5229
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    cmp-long p0, p0, v0

    if-ltz p0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 5232
    :cond_1
    invoke-static {p2, p3}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0
.end method

.method private static awaitForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;J)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 10438
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p3

    .line 10439
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p3

    cmp-long p3, p3, v0

    if-gez p3, :cond_1

    .line 10440
    invoke-static {p0, p1, p2}, Lcom/dualcore/teracookie/Automation;->hasForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const-wide/16 p3, 0x320

    .line 10443
    invoke-static {p3, p4}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    .line 10445
    :cond_1
    invoke-static {p0, p1, p2}, Lcom/dualcore/teracookie/Automation;->hasForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static awaitForeignLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;J)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 8650
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p3

    .line 8651
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p3

    cmp-long p3, p3, v0

    if-gez p3, :cond_1

    .line 8652
    invoke-static {p0, p1, p2}, Lcom/dualcore/teracookie/Automation;->hasForeignLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const-wide/16 p3, 0x320

    .line 8655
    invoke-static {p3, p4}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    .line 8657
    :cond_1
    invoke-static {p0, p1, p2}, Lcom/dualcore/teracookie/Automation;->hasForeignLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static awaitLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 8636
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p2

    .line 8637
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    cmp-long p2, p2, v0

    const/4 p3, 0x1

    if-gez p2, :cond_1

    .line 8638
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->findLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)La/A;

    move-result-object p2

    if-eqz p2, :cond_0

    return p3

    :cond_0
    const-wide/16 p2, 0x320

    .line 8641
    invoke-static {p2, p3}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    .line 8643
    :cond_1
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->findLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)La/A;

    move-result-object p0

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    const/4 p3, 0x0

    :goto_1
    return p3
.end method

.method private static awaitPackage(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 8764
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p2

    .line 8765
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    cmp-long p2, p2, v0

    if-gez p2, :cond_1

    .line 8766
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    .line 8767
    iget-object p2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const-wide/16 p2, 0x3e8

    .line 8770
    invoke-static {p2, p3}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    .line 8772
    :cond_1
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    .line 8773
    iget-object p0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static awaitResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 8623
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p2

    .line 8624
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    cmp-long p2, p2, v0

    const/4 p3, 0x1

    if-gez p2, :cond_1

    .line 8625
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->findResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)La/A;

    move-result-object p2

    if-eqz p2, :cond_0

    return p3

    :cond_0
    const-wide/16 p2, 0x320

    .line 8628
    invoke-static {p2, p3}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    .line 8630
    :cond_1
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->findResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)La/A;

    move-result-object p0

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    const/4 p3, 0x0

    :goto_1
    return p3
.end method

.method private static awaitSettingsOpen(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 5204
    new-instance v0, Lcom/dualcore/teracookie/Automation$13;

    invoke-direct {v0, p0}, Lcom/dualcore/teracookie/Automation$13;-><init>(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-wide/16 v1, 0x96

    invoke-static {p1, p2, v1, v2, v0}, Lcom/dualcore/teracookie/Automation;->awaitCondition(JJLcom/dualcore/teracookie/Automation$Condition;)Z

    move-result p0

    return p0
.end method

.method private static backfillAccountPairings(Landroid/content/Context;)V
    .locals 12

    .line 11574
    const-string v0, "storage_of_"

    const-string v1, ""

    const-string v2, "email_at_"

    const-string v3, "pairings_backfilled"

    if-eqz p0, :cond_9

    sget-boolean v4, Lcom/dualcore/teracookie/Automation;->pairingsBackfilled:Z

    if-eqz v4, :cond_0

    goto/16 :goto_1

    :cond_0
    const/4 v4, 0x1

    .line 11577
    sput-boolean v4, Lcom/dualcore/teracookie/Automation;->pairingsBackfilled:Z

    .line 11579
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v5, 0x0

    .line 11580
    invoke-interface {p0, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, "TBHelper"

    if-eqz v6, :cond_1

    .line 11581
    :try_start_1
    const-string p0, "event account_pairings_backfilled {\"count\":0,\"reason\":\"already_done\"}"

    invoke-static {v7, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 11585
    :cond_1
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 11586
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v8

    .line 11588
    invoke-interface {v8}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_2
    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .line 11589
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    if-eqz v10, :cond_2

    .line 11590
    const-string v11, "email_of_"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_3

    goto :goto_0

    .line 11593
    :cond_3
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    .line 11594
    instance-of v11, v9, Ljava/lang/String;

    if-nez v11, :cond_4

    goto :goto_0

    .line 11597
    :cond_4
    check-cast v9, Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    const/16 v11, 0x9

    .line 11598
    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    .line 11599
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_2

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_5

    goto :goto_0

    .line 11604
    :cond_5
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {p0, v11, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_6

    .line 11605
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v6, v11, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 11607
    :cond_6
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {p0, v11, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_7

    .line 11608
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v6, v9, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 11612
    :cond_8
    invoke-interface {v6, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-lez v5, :cond_9

    .line 11614
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "event account_pairings_backfilled {\"count\":"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_9
    :goto_1
    return-void
.end method

.method private static badgeElapsedMs()J
    .locals 9

    .line 2573
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->badgeAdStartMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    const-wide/16 v5, -0x1

    if-gtz v4, :cond_0

    return-wide v5

    .line 2577
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v0

    cmp-long v0, v7, v2

    if-ltz v0, :cond_2

    const-wide/32 v0, 0x2bf20

    cmp-long v0, v7, v0

    if-lez v0, :cond_1

    goto :goto_0

    :cond_1
    return-wide v7

    :cond_2
    :goto_0
    return-wide v5
.end method

.method public static benefitEntryFailures()I
    .locals 1

    .line 235
    sget v0, Lcom/dualcore/teracookie/Automation;->consecutiveEntryFailures:I

    return v0
.end method

.method public static benefitsPanelVisible(Ljava/util/List;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 6285
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_1

    .line 6286
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_2

    goto :goto_0

    .line 6289
    :cond_2
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v2

    .line 6290
    const-string v3, "\uc601\uc0c1 \uc2dc\uccad"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_4

    const-string v3, "\uc601\uc0c1\uc2dc\uccad"

    .line 6291
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    const-string v3, "\uc77c\uc77c \ud61c\ud0dd"

    .line 6292
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    const-string v3, "Claimed"

    .line 6293
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_1

    .line 6296
    :cond_3
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    const-string v3, "/watch"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v1, v1, La/A;->c:Ljava/lang/String;

    const-string v2, "watch_process"

    .line 6297
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_4
    :goto_1
    return v4

    :cond_5
    return v0
.end method

.method public static bg(Landroid/content/Context;)I
    .locals 2

    .line 10879
    const-string v0, "tj_bg"

    const v1, -0xf2eee9

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static bonusBagShape(Ljava/util/List;)Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 1949
    const-string p0, "null"

    return-object p0

    .line 1957
    :cond_0
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 1958
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    move v4, v3

    move v5, v4

    move v6, v5

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La/A;

    if-eqz v7, :cond_1

    .line 1959
    iget-boolean v8, v7, La/A;->h:Z

    if-nez v8, :cond_2

    goto :goto_0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    .line 1963
    iget-object v8, v7, La/A;->c:Ljava/lang/String;

    if-eqz v8, :cond_3

    iget-object v8, v7, La/A;->c:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_3

    add-int/lit8 v2, v2, 0x1

    .line 1966
    :cond_3
    iget-object v8, v7, La/A;->d:Ljava/lang/String;

    if-eqz v8, :cond_4

    iget-object v8, v7, La/A;->d:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_4

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 1968
    :cond_4
    iget-object v8, v7, La/A;->e:Ljava/lang/String;

    if-eqz v8, :cond_5

    iget-object v8, v7, La/A;->e:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_5

    goto :goto_1

    .line 1971
    :cond_5
    :goto_2
    iget-boolean v8, v7, La/A;->f:Z

    if-eqz v8, :cond_6

    add-int/lit8 v4, v4, 0x1

    .line 1974
    :cond_6
    iget-object v8, v7, La/A;->b:Ljava/lang/String;

    if-nez v8, :cond_7

    const-string v8, ""

    goto :goto_3

    :cond_7
    iget-object v8, v7, La/A;->b:Ljava/lang/String;

    .line 1975
    :goto_3
    const-string v9, "WebView"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_8

    add-int/lit8 v5, v5, 0x1

    .line 1978
    :cond_8
    iget-object v8, v7, La/A;->a:Ljava/lang/String;

    if-eqz v8, :cond_1

    const-string v8, "com.dubox.drive"

    iget-object v9, v7, La/A;->a:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1

    const-string v8, "com.dualcore.teracookie"

    iget-object v9, v7, La/A;->a:Ljava/lang/String;

    .line 1979
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1

    add-int/lit8 v6, v6, 0x1

    .line 1981
    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->size()I

    move-result v8

    const/4 v9, 0x3

    if-ge v8, v9, :cond_1

    .line 1982
    iget-object v7, v7, La/A;->a:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 1986
    :cond_9
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v7, "nodes="

    invoke-direct {p0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",ids="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",labels="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",clickable="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",webviews="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",foreign="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",pkgs="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static bookOwedRounds(Landroid/content/Context;I)Z
    .locals 20

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 825
    const-string v2, "account_cycle_pending"

    const-string v3, "owed_runs_day"

    .line 0
    const-string v4, "event owed_rounds_booked {\"owed\":"

    const-string v5, "event owed_rounds_not_booked {\"owed\":"

    const/4 v6, 0x0

    .line 825
    :try_start_0
    invoke-static/range {p0 .. p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v7

    if-nez v7, :cond_0

    return v6

    .line 843
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->rememberedAccount(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v8

    const/16 v9, 0xc8

    if-lt v8, v9, :cond_1

    return v6

    :cond_1
    sub-int/2addr v9, v8

    if-gtz v9, :cond_2

    return v6

    .line 851
    :cond_2
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v8

    .line 853
    const-string v10, ""

    invoke-interface {v7, v3, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v15, "owed_runs_today"

    if-eqz v10, :cond_3

    .line 854
    :try_start_1
    invoke-interface {v7, v15, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v10

    move/from16 v16, v10

    goto :goto_0

    :cond_3
    move/from16 v16, v6

    .line 871
    :goto_0
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->allowanceDoneToday(Landroid/content/Context;)Z

    move-result v17

    .line 873
    invoke-interface {v7, v2, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v11

    .line 874
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->allAccountsSpentToday(Landroid/content/Context;)Z

    move-result v14

    .line 875
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->rememberedAccount(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10}, Lcom/dualcore/teracookie/Automation;->accountDoneToday(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v18

    move v10, v9

    move/from16 v12, v16

    move/from16 v13, v17

    move-object/from16 v19, v15

    move/from16 v15, v18

    .line 872
    invoke-static/range {v10 .. v15}, Lcom/dualcore/teracookie/Automation;->owedBookingSkipReason(IZIZZZ)Ljava/lang/String;

    move-result-object v10
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 876
    const-string v11, ",\"completed\":"

    const-string v12, "TBHelper"

    if-eqz v10, :cond_5

    if-eqz v17, :cond_4

    .line 880
    :try_start_2
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->rememberedAccount(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/dualcore/teracookie/Automation;->markAccountDone(Landroid/content/Context;Ljava/lang/String;)Z

    .line 882
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",\"reason\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    .line 887
    :cond_5
    const-string v5, "alarm"

    invoke-virtual {v0, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/AlarmManager;

    .line 888
    invoke-static {v0, v6}, La/g;->q(Landroid/content/Context;I)Landroid/app/PendingIntent;

    move-result-object v0

    if-eqz v5, :cond_7

    if-nez v0, :cond_6

    goto :goto_1

    .line 894
    :cond_6
    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    const/4 v10, 0x1

    invoke-interface {v7, v2, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v7, "account_cycle_booked_at"

    .line 895
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    invoke-interface {v2, v7, v13, v14}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 896
    invoke-interface {v2, v3, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    add-int/lit8 v3, v16, 0x1

    move-object/from16 v7, v19

    .line 897
    invoke-interface {v2, v7, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 898
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 899
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/32 v13, 0xafc8

    add-long/2addr v7, v13

    invoke-static {v5, v7, v8, v0}, Lcom/dualcore/teracookie/Automation;->setAlarm(Landroid/app/AlarmManager;JLandroid/app/PendingIntent;)V

    .line 900
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",\"followUp\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    return v10

    :catch_0
    :cond_7
    :goto_1
    return v6
.end method

.method public static bringHostToFront(Ljava/lang/Object;)Z
    .locals 4

    .line 3839
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 3842
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 3844
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v2, "com.dubox.drive"

    .line 3845
    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    const/high16 v2, 0x10000000

    .line 3849
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 v2, 0x200000

    .line 3850
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3851
    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->startActivity(Landroid/content/Intent;)V

    const-wide/16 v2, 0x384

    .line 3852
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    return v1

    .line 3855
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v1
.end method

.method private static buildAccountRowChild(Lcom/dualcore/teracookie/MainActivity;Landroid/view/ViewGroup;I)Landroid/view/View;
    .locals 5

    .line 11311
    rem-int/lit8 p1, p2, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    if-nez p2, :cond_1

    move p2, v0

    goto :goto_1

    :cond_1
    move p2, v1

    :goto_1
    const/4 v2, -0x1

    if-eqz p1, :cond_4

    .line 11314
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 11315
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-nez p2, :cond_2

    const/16 v2, 0x9

    .line 11319
    invoke-static {p0, v2}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v2

    iput v2, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 11321
    :cond_2
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 11322
    invoke-virtual {p1, v0, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 11323
    const-string v0, "glassCard"

    invoke-static {p1, v0}, Lcom/dualcore/teracookie/GlassSurface;->apply(Landroid/view/View;Ljava/lang/String;)V

    const v0, 0x800013

    .line 11324
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v0, 0x10

    .line 11325
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v2

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v3

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v4

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v0

    invoke-virtual {p1, v2, v3, v4, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 11327
    invoke-virtual {p0}, Lcom/dualcore/teracookie/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "drawable"

    invoke-virtual {p0}, Lcom/dualcore/teracookie/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "person"

    invoke-virtual {v0, v4, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 11326
    invoke-virtual {p1, v0, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    const/16 v0, 0xc

    .line 11328
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    if-eqz p2, :cond_3

    .line 11329
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->dim(Landroid/content/Context;)I

    move-result p0

    goto :goto_2

    :cond_3
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->text(Landroid/content/Context;)I

    move-result p0

    :goto_2
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p1

    .line 11332
    :cond_4
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 11333
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, 0x2

    .line 11334
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v0

    invoke-direct {p2, v2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0x12

    .line 11335
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v0

    iput v0, p2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v0, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/4 v0, 0x3

    .line 11336
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v0

    iput v0, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 11337
    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 11338
    const-string p2, "tj_track"

    invoke-static {p0, p2}, Lcom/dualcore/teracookie/Automation;->colorOf(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/16 p2, 0x8

    .line 11339
    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 11340
    new-instance p2, Landroid/view/View;

    invoke-direct {p2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 11341
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 11343
    invoke-virtual {p2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 11344
    const-string v0, "tj_accent"

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->colorOf(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p2, p0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 11345
    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-object p1
.end method

.method private static calibrateAllAccounts(Landroid/content/Context;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    .line 7349
    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->knownAccounts(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 7350
    invoke-static {p0, v3}, Lcom/dualcore/teracookie/Automation;->calibrateCountToStages(Landroid/content/Context;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static calibrateCountToStages(Landroid/content/Context;Ljava/lang/String;)V
    .locals 11

    .line 7290
    const-string v0, ""

    .line 0
    const-string v1, "calib "

    const-string v2, "event round_count_calibrated {\"account\":\""

    const-string v3, "rounds_day_"

    const-string v4, "rounds_"

    if-eqz p1, :cond_a

    .line 7290
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    goto/16 :goto_1

    .line 7294
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    if-nez v5, :cond_1

    return-void

    .line 7298
    :cond_1
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->stageImpliedTotal(Landroid/content/Context;Ljava/lang/String;)I

    move-result v6

    .line 7299
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 7300
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 7301
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_2

    invoke-interface {v5, v4, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    goto :goto_0

    :cond_2
    move v7, v8

    :goto_0
    const/16 v9, 0xc7

    if-ne v6, v9, :cond_3

    .line 7307
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->finalStageCredit(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_4

    :cond_3
    if-ne v7, v9, :cond_5

    .line 7308
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountDoneToday(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    :cond_4
    const/4 v8, 0x1

    :cond_5
    const/16 v9, 0xc8

    if-gtz v6, :cond_6

    if-nez v8, :cond_6

    if-gt v7, v9, :cond_6

    return-void

    :cond_6
    if-eqz v8, :cond_7

    move v6, v9

    .line 7312
    :cond_7
    invoke-static {v9, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-le v7, v9, :cond_8

    .line 7314
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v4, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    :cond_8
    if-ge v7, v6, :cond_a

    .line 7316
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v5, v3, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 7317
    const-string v3, "TBHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\",\"from\":"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",\"to\":"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",\"final\":"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "}"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7320
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "->"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-eqz v8, :cond_9

    .line 7321
    const-string v0, " final"

    :cond_9
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 7320
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->auditAppend(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_a
    :goto_1
    return-void
.end method

.method public static catchMissedSchedule(Landroid/content/Context;)Z
    .locals 9

    .line 10500
    const-string v0, "account_cycle_pending"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    .line 10504
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 10505
    const-string v3, "schedule_enabled"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 10509
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->allAccountsSpentToday(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_6

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->roundsToday(Landroid/content/Context;)I

    move-result v3

    if-lez v3, :cond_2

    goto :goto_0

    .line 10514
    :cond_2
    const-string v3, "run_requested"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_6

    .line 10515
    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_0

    .line 10519
    :cond_3
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    const/16 v4, 0xb

    .line 10520
    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    mul-int/lit8 v4, v4, 0x3c

    const/16 v5, 0xc

    .line 10521
    invoke-virtual {v3, v5}, Ljava/util/Calendar;->get(I)I

    move-result v3

    add-int/2addr v4, v3

    const/16 v3, 0x65

    if-ge v4, v3, :cond_4

    return v1

    .line 10525
    :cond_4
    const-string v3, "alarm"

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/AlarmManager;

    .line 10526
    invoke-static {p0, v1}, La/g;->q(Landroid/content/Context;I)Landroid/app/PendingIntent;

    move-result-object p0

    if-eqz v3, :cond_6

    if-nez p0, :cond_5

    goto :goto_0

    .line 10530
    :cond_5
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const/4 v4, 0x1

    invoke-interface {v2, v0, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "account_cycle_booked_at"

    .line 10531
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-interface {v0, v2, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 10532
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/32 v7, 0xea60

    add-long/2addr v5, v7

    invoke-static {v3, v5, v6, p0}, Lcom/dualcore/teracookie/Automation;->setAlarm(Landroid/app/AlarmManager;JLandroid/app/PendingIntent;)V

    .line 10533
    const-string p0, "TBHelper"

    const-string v0, "event schedule_missed_catchup_booked {}"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return v4

    :catch_0
    :cond_6
    :goto_0
    return v1
.end method

.method private static chipElapsedSeconds()I
    .locals 5

    .line 2556
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentAdElapsedMs()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    .line 2558
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->badgeElapsedMs()J

    move-result-wide v0

    :cond_0
    cmp-long v2, v0, v2

    if-gez v2, :cond_1

    const/4 v0, -0x1

    return v0

    :cond_1
    const-wide/16 v2, 0x3e8

    .line 2563
    div-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method public static clearAccountDone(Landroid/content/Context;Ljava/lang/String;)V
    .locals 6

    .line 6638
    const-string v0, "accounts_done_today"

    .line 0
    const-string v1, "event account_done_cleared {\"account\":\""

    const-string v2, "|"

    if-eqz p1, :cond_2

    .line 6638
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 6642
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 6643
    const-string v3, ""

    invoke-interface {p0, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 6644
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 6645
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    return-void

    .line 6648
    :cond_1
    invoke-virtual {v3, v4, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 6649
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6650
    const-string p0, "TBHelper"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\"}"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method

.method public static clearAdStart()V
    .locals 2

    .line 3972
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->hideAdFamilyLabel()V

    const-wide/16 v0, 0x0

    .line 3973
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    const/4 v0, 0x0

    .line 3974
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->mbridgePlayableSkipSeenThisAd:Z

    return-void
.end method

.method public static clearBenefitEntryFailures()V
    .locals 1

    const/4 v0, 0x0

    .line 217
    sput v0, Lcom/dualcore/teracookie/Automation;->consecutiveEntryFailures:I

    return-void
.end method

.method public static clearHostAfterAdStartFailures(Ljava/lang/Object;)Z
    .locals 5

    .line 7005
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 7008
    :cond_0
    sget v0, Lcom/dualcore/teracookie/Automation;->adStartFailures:I

    const/4 v2, 0x1

    add-int/2addr v0, v2

    sput v0, Lcom/dualcore/teracookie/Automation;->adStartFailures:I

    const/4 v3, 0x2

    if-ge v0, v3, :cond_1

    return v1

    .line 7012
    :cond_1
    sput v1, Lcom/dualcore/teracookie/Automation;->adStartFailures:I

    .line 7013
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 7015
    :try_start_0
    const-string v0, "TBHelper"

    const-string v3, "event ad_start_failures_reset_host {}"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7016
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->forceStopHost(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 7017
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->resetHostTask(Ljava/lang/Object;)Z

    :cond_2
    const-wide/16 v3, 0x9c4

    .line 7019
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    :catch_0
    return v1

    .line 7022
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v1
.end method

.method public static clearLoadCheckStart()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 3985
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->adStartForLoadCheck:J

    return-void
.end method

.method public static clearNotResponding(Ljava/lang/Object;)V
    .locals 1

    .line 7970
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-eqz v0, :cond_0

    .line 7971
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->rememberService(Ljava/lang/Object;)V

    .line 7972
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->dismissNotRespondingDialog(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    :cond_0
    return-void
.end method

.method public static clearRetries(Landroid/content/Context;)V
    .locals 2

    .line 12017
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 12019
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "schedule_retry_count"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public static clearStoreForceStopped()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 3678
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->storeKilledAtMs:J

    return-void
.end method

.method public static clearWatchRequested()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 3277
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->watchRequestedAtMs:J

    return-void
.end method

.method public static closeAdLandingPage(Ljava/lang/Object;)V
    .locals 6

    const-string v0, "event ad_landing_page_closed {\"foreground\":\""

    .line 3543
    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v1, :cond_0

    return-void

    .line 3546
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 3550
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "event landing_page_check {\"foreground\":\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3551
    iget-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    const-string v3, ""

    if-nez v2, :cond_1

    move-object v2, v3

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\",\"window\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3552
    iget-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    if-nez v2, :cond_2

    move-object v2, v3

    goto :goto_1

    :cond_2
    iget-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\",\"storeKilledRecently\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3553
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->storeWasJustKilled()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3550
    const-string v2, "TBHelper"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3555
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->closeStoreIfForeground()Z

    move-result v1

    if-nez v1, :cond_3

    .line 3561
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->escapeHostedStorePage(Ljava/lang/Object;)Z

    return-void

    .line 3564
    :cond_3
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->storeSettleMs()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 3565
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3567
    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    iget-object v3, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    :goto_2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\"}"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3565
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3573
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->isHostedStorePage(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 3574
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->escapeHostedStorePage(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_3

    .line 3577
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :catch_1
    :cond_5
    :goto_3
    return-void
.end method

.method private static closeAliPoplayer(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z
    .locals 5

    .line 10395
    const-string v0, "com.alibaba.aliexpresshd"

    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->readForeignWindow(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 10399
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-eqz v2, :cond_1

    .line 10400
    iget-boolean v3, v2, La/A;->h:Z

    if-eqz v3, :cond_1

    iget-object v3, v2, La/A;->c:Ljava/lang/String;

    if-nez v3, :cond_2

    goto :goto_0

    .line 10403
    :cond_2
    iget-object v3, v2, La/A;->c:Ljava/lang/String;

    const-string v4, "iv_close_poplayer_image"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_0

    .line 10406
    :cond_3
    invoke-virtual {v2}, La/A;->a()I

    move-result v3

    .line 10407
    invoke-virtual {v2}, La/A;->b()I

    move-result v4

    if-lez v3, :cond_1

    if-gtz v4, :cond_4

    goto :goto_0

    .line 10411
    :cond_4
    invoke-virtual {p0, v3, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 10412
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "event ali_poplayer_closed {\"resourceId\":\""

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v2, La/A;->c:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\"}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TBHelper"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    :cond_5
    return v1
.end method

.method public static closeGateMs()J
    .locals 2

    const-wide/32 v0, 0xafc8

    return-wide v0
.end method

.method private static closeSitsNear(Ljava/util/List;III)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;III)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    mul-int/lit8 p3, p3, 0x3

    .line 6211
    div-int/lit8 p3, p3, 0xa

    .line 6212
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_1

    .line 6213
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    if-nez v2, :cond_2

    goto :goto_0

    .line 6216
    :cond_2
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    const-string v3, "/close"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    .line 6219
    :cond_3
    invoke-virtual {v1}, La/A;->a()I

    move-result v2

    sub-int/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    .line 6220
    invoke-virtual {v1}, La/A;->b()I

    move-result v1

    sub-int/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-gt v2, p3, :cond_1

    if-gt v1, p3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_4
    return v0
.end method

.method public static color(Landroid/content/Context;Ljava/lang/String;I)I
    .locals 3

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 10868
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "color"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_1

    return p2

    .line 10872
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_2
    :goto_0
    return p2
.end method

.method private static colorOf(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)I
    .locals 3

    .line 11359
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 11360
    invoke-virtual {p0}, Lcom/dualcore/teracookie/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "color"

    invoke-virtual {p0}, Lcom/dualcore/teracookie/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p1, v2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 11359
    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method static completeRoster(ZII[I)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    if-ne p2, p1, :cond_3

    .line 6707
    array-length p0, p3

    if-eq p0, p1, :cond_0

    goto :goto_1

    .line 6708
    :cond_0
    array-length p0, p3

    move p1, v0

    :goto_0
    if-ge p1, p0, :cond_2

    aget p2, p3, p1

    const/16 v1, 0xc8

    if-ge p2, v1, :cond_1

    return v0

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_1
    return v0
.end method

.method private static containsStoreLabel(Ljava/util/List;La/A;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;",
            "La/A;",
            ")Z"
        }
    .end annotation

    .line 1276
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/A;

    if-eqz v0, :cond_0

    if-eq v0, p1, :cond_0

    .line 1277
    iget-boolean v1, v0, La/A;->h:Z

    if-nez v1, :cond_1

    goto :goto_0

    .line 1280
    :cond_1
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v1

    .line 1281
    invoke-static {v1}, La/m;->ak(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    .line 1284
    :cond_2
    invoke-virtual {v0}, La/A;->a()I

    move-result v1

    .line 1285
    invoke-virtual {v0}, La/A;->b()I

    move-result v0

    .line 1286
    iget v2, p1, La/A;->i:I

    if-lt v1, v2, :cond_0

    iget v2, p1, La/A;->k:I

    if-gt v1, v2, :cond_0

    iget v1, p1, La/A;->j:I

    if-lt v0, v1, :cond_0

    iget v1, p1, La/A;->l:I

    if-gt v0, v1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method private static countClaimedTiersOnScreen(Lcom/dualcore/teracookie/RewardAccessibilityService;)I
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 495
    :cond_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object p0

    :goto_0
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 496
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    .line 500
    :cond_1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_2

    .line 501
    iget-boolean v2, v1, La/A;->h:Z

    if-eqz v2, :cond_2

    const-string v2, "com.dubox.drive"

    iget-object v3, v1, La/A;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, v1, La/A;->d:Ljava/lang/String;

    .line 502
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->isClaimedLabel(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v1, v1, La/A;->e:Ljava/lang/String;

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->isClaimedLabel(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    :goto_2
    return v0
.end method

.method private static countPickerEmails(Ljava/util/List;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 9358
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_1

    .line 9359
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_2

    goto :goto_0

    .line 9362
    :cond_2
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x40

    .line 9363
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_1

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return v0
.end method

.method private static countRound(Landroid/content/Context;)V
    .locals 6

    .line 7110
    const-string v0, ""

    .line 0
    const-string v1, "rounds_day_"

    const-string v2, "rounds_"

    .line 7110
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 7111
    const-string v4, "account_id"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 7112
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    return-void

    .line 7115
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 7116
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 7117
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v5, 0x0

    if-eqz v0, :cond_1

    invoke-interface {v3, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_0

    :cond_1
    move v0, v5

    .line 7118
    :goto_0
    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    const/16 v5, 0xc8

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 7119
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v1, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 7122
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->progressForToday(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v4, v0}, Lcom/dualcore/teracookie/Automation;->recordStageProgress(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 7123
    invoke-static {p0, v4}, Lcom/dualcore/teracookie/Automation;->calibrateCountToStages(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static creditGoldEarnedWhileAway(Lcom/dualcore/teracookie/RewardAccessibilityService;J)V
    .locals 11

    .line 9726
    sget-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCatchupDone:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 9729
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCatchupDone:Z

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_1

    return-void

    .line 9733
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->storedGold(Landroid/content/Context;)J

    move-result-wide v2

    cmp-long v0, v2, v0

    if-gtz v0, :cond_2

    return-void

    :cond_2
    sub-long v0, p1, v2

    const-wide/16 v4, 0x2

    cmp-long v4, v0, v4

    .line 9743
    const-string v5, "}"

    const-string v6, ",\"gain\":"

    const-string v7, ",\"goldNow\":"

    const-string v8, "TBHelper"

    if-ltz v4, :cond_4

    const-wide/16 v9, 0x14

    cmp-long v4, v0, v9

    if-lez v4, :cond_3

    goto :goto_0

    .line 9755
    :cond_3
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->countRound(Landroid/content/Context;)V

    .line 9756
    invoke-static {p0, p1, p2}, Lcom/dualcore/teracookie/Automation;->storeGold(Landroid/content/Context;J)V

    .line 9757
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v4, "event round_credited_after_restart {\"goldBefore\":"

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v8, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 9748
    :cond_4
    :goto_0
    invoke-static {p0, p1, p2}, Lcom/dualcore/teracookie/Automation;->storeGold(Landroid/content/Context;J)V

    .line 9749
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v4, "event round_credit_skipped {\"goldBefore\":"

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v8, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static currentAdElapsedMs()J
    .locals 6

    .line 3930
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    const-wide/16 v0, -0x1

    goto :goto_0

    .line 3931
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    :goto_0
    return-wide v0
.end method

.method static currentAttemptNumber()I
    .locals 2

    const/4 v0, 0x1

    .line 3095
    sget v1, Lcom/dualcore/teracookie/Automation;->adsThisRound:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private static currentBadgeService()Ljava/lang/Object;
    .locals 1

    .line 3057
    sget-object v0, Lcom/dualcore/teracookie/Automation;->lastService:Ljava/lang/Object;

    return-object v0
.end method

.method private static currentNodes()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "La/A;",
            ">;"
        }
    .end annotation

    .line 5903
    sget-object v0, Lcom/dualcore/teracookie/Automation;->activeService:Lcom/dualcore/teracookie/ServiceHandle;

    invoke-virtual {v0}, Lcom/dualcore/teracookie/ServiceHandle;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 5908
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    return-object v1
.end method

.method private static cycleCount(Landroid/content/Context;)I
    .locals 4

    const/4 v0, 0x0

    .line 10120
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 10123
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v1

    const-string v2, "account_cycle_day"

    const-string v3, ""

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    .line 10126
    :cond_0
    const-string v1, "account_cycle_count"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return v0
.end method

.method private static cycleRunPending(Landroid/content/Context;)Z
    .locals 10

    .line 771
    const-string v0, "account_cycle_booked_at"

    const-string v1, "account_cycle_pending"

    .line 0
    const-string v2, "event cycle_pending_cleared {\"ageMs\":"

    const/4 v3, 0x0

    .line 771
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 772
    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 v4, 0x0

    .line 775
    invoke-interface {p0, v0, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 776
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, v6

    cmp-long v6, v6, v4

    if-lez v6, :cond_1

    cmp-long v4, v8, v4

    if-ltz v4, :cond_1

    const-wide/32 v4, 0x927c0

    cmp-long v4, v8, v4

    if-lez v4, :cond_1

    .line 779
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 780
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 781
    const-string p0, "TBHelper"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return v3

    :cond_1
    const/4 p0, 0x1

    return p0

    :catch_0
    :cond_2
    :goto_0
    return v3
.end method

.method public static declared-synchronized dailyGoalsMet(Landroid/content/Context;)Z
    .locals 7

    const-class v0, Lcom/dualcore/teracookie/Automation;

    monitor-enter v0

    .line 6715
    :try_start_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->rememberedAccount(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 6716
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->isMultiAccountEnabled(Landroid/content/Context;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_2

    .line 6717
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->allowanceDoneToday(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v1, 0xc8

    if-lt p0, v1, :cond_1

    :cond_0
    const/4 v3, 0x1

    :cond_1
    monitor-exit v0

    return v3

    .line 6719
    :cond_2
    :try_start_1
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/dualcore/teracookie/Automation;->pickerDay:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    sget-object v2, Lcom/dualcore/teracookie/Automation;->pickerRoster:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3

    goto/16 :goto_2

    .line 6720
    :cond_3
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 6721
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 6722
    invoke-static {p0, v5}, Lcom/dualcore/teracookie/Automation;->accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 6723
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v5, :cond_4

    :cond_5
    monitor-exit v0

    return v3

    .line 6725
    :cond_6
    :try_start_2
    invoke-interface {v4, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v1, :cond_7

    monitor-exit v0

    return v3

    .line 6726
    :cond_7
    :try_start_3
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->knownAccounts(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    move v5, v3

    :goto_0
    if-ge v5, v2, :cond_9

    aget-object v6, v1, v5

    .line 6727
    invoke-interface {v4, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v6, :cond_8

    monitor-exit v0

    return v3

    :cond_8
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 6729
    :cond_9
    :try_start_4
    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 6731
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    add-int/lit8 v6, v3, 0x1

    invoke-static {p0, v5}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v5

    aput v5, v1, v3

    move v3, v6

    goto :goto_1

    .line 6732
    :cond_a
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object p0

    sget-object v2, Lcom/dualcore/teracookie/Automation;->pickerDay:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    sget-object v2, Lcom/dualcore/teracookie/Automation;->pickerRoster:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v3

    invoke-static {p0, v2, v3, v1}, Lcom/dualcore/teracookie/Automation;->completeRoster(ZII[I)Z

    move-result p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit v0

    return p0

    .line 6719
    :cond_b
    :goto_2
    monitor-exit v0

    return v3

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static dailyRewardUsedUp(Ljava/util/List;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_c

    .line 441
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    .line 447
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v1, v0

    move v2, v1

    move v3, v2

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_9

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/A;

    if-eqz v4, :cond_1

    .line 448
    iget-boolean v6, v4, La/A;->h:Z

    if-nez v6, :cond_2

    goto :goto_0

    .line 451
    :cond_2
    iget-object v6, v4, La/A;->d:Ljava/lang/String;

    invoke-static {v6}, Lcom/dualcore/teracookie/Automation;->isClaimedLabel(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_3

    iget-object v6, v4, La/A;->e:Ljava/lang/String;

    invoke-static {v6}, Lcom/dualcore/teracookie/Automation;->isClaimedLabel(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    :cond_3
    add-int/lit8 v3, v3, 0x1

    .line 454
    :cond_4
    iget-object v6, v4, La/A;->c:Ljava/lang/String;

    if-eqz v6, :cond_6

    iget-object v6, v4, La/A;->c:Ljava/lang/String;

    const-string v7, "watch_process"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5

    iget-object v6, v4, La/A;->c:Ljava/lang/String;

    const-string v7, "/watch"

    .line 455
    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_5

    iget-object v6, v4, La/A;->c:Ljava/lang/String;

    const-string v7, ":id/watch"

    .line 456
    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    :cond_5
    move v1, v5

    .line 459
    :cond_6
    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v4

    .line 460
    const-string v6, "\uc601\uc0c1 \uc2dc\uccad"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_7

    const-string v6, "\uc601\uc0c1\uc2dc\uccad"

    .line 461
    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_8

    :cond_7
    move v1, v5

    :cond_8
    if-nez v2, :cond_1

    .line 464
    sget-object v6, Lcom/dualcore/teracookie/Automation;->PROGRESS:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_1

    move v2, v5

    goto :goto_0

    :cond_9
    if-eqz v1, :cond_a

    return v0

    :cond_a
    if-nez v2, :cond_b

    return v0

    :cond_b
    const/4 p0, 0x3

    if-lt v3, p0, :cond_c

    move v0, v5

    :cond_c
    :goto_1
    return v0
.end method

.method private static dayKeyAt(J)Ljava/lang/String;
    .locals 1

    .line 6814
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 6815
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 p0, 0xb

    const/4 p1, -0x1

    .line 6816
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->add(II)V

    .line 6817
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "-"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x6

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static deviceScreenHeight(Landroid/content/Context;)I
    .locals 2

    .line 4614
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->displaySize(Landroid/content/Context;)[I

    move-result-object v0

    const/4 v1, 0x1

    .line 4615
    aget v0, v0, v1

    if-lez v0, :cond_0

    return v0

    .line 4619
    :cond_0
    :try_start_0
    invoke-static {p0}, La/d;->b(Landroid/content/Context;)La/d;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 4620
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4627
    :catch_0
    :cond_1
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 4628
    iget v0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    if-lez v0, :cond_2

    .line 4629
    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    return p0

    :catch_1
    :cond_2
    return v1
.end method

.method private static deviceScreenWidth(Landroid/content/Context;)I
    .locals 2

    .line 4585
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->displaySize(Landroid/content/Context;)[I

    move-result-object v0

    const/4 v1, 0x0

    .line 4586
    aget v0, v0, v1

    if-lez v0, :cond_0

    return v0

    .line 4590
    :cond_0
    :try_start_0
    invoke-static {p0}, La/d;->b(Landroid/content/Context;)La/d;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 4591
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4602
    :catch_0
    :cond_1
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 4603
    iget v0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    if-lez v0, :cond_2

    .line 4604
    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    return p0

    :catch_1
    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public static dim(Landroid/content/Context;)I
    .locals 2

    .line 10885
    const-string v0, "tj_dim"

    const v1, -0x675d4c

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static dim2(Landroid/content/Context;)I
    .locals 2

    .line 10887
    const-string v0, "tj_dim2"

    const v1, -0x837865

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private static dismissAccountPicker(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    const/4 v1, 0x1

    .line 9646
    :try_start_0
    invoke-virtual {p0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    const-wide/16 v1, 0x4b0

    .line 9648
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 9650
    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 9651
    const-string v0, "picker_dismissed"

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_1

    .line 9653
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :catch_1
    :goto_1
    return-void
.end method

.method private static dismissNotRespondingDialog(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    .locals 7

    const-string v0, "event anr_dialog_host_relaunched {\"clear\":"

    .line 8221
    :try_start_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->notRespondingShowing(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 8224
    :cond_0
    sget-object v1, Lcom/dualcore/teracookie/Automation;->WAIT_LABELS:[Ljava/lang/String;

    const-string v2, "anr_dialog_waited"

    invoke-static {p0, v1, v2}, Lcom/dualcore/teracookie/Automation;->tapDialogRow(Lcom/dualcore/teracookie/RewardAccessibilityService;[Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    const-wide/16 v2, 0xbb8

    const-string v4, "TBHelper"

    if-eqz v1, :cond_1

    .line 8225
    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 8226
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->notRespondingShowing(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 8227
    const-string p0, "event anr_dialog_cleared_by_wait {}"

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 8233
    :cond_1
    sget-object v1, Lcom/dualcore/teracookie/Automation;->CLOSE_LABELS:[Ljava/lang/String;

    const-string v5, "anr_dialog_closed_app"

    invoke-static {p0, v1, v5}, Lcom/dualcore/teracookie/Automation;->tapDialogRow(Lcom/dualcore/teracookie/RewardAccessibilityService;[Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    const-wide/16 v5, 0x7d0

    if-eqz v1, :cond_2

    .line 8234
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V

    .line 8235
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 8236
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 8237
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8238
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->notRespondingShowing(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 8237
    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    const/4 v0, 0x2

    .line 8243
    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    .line 8245
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V

    .line 8246
    const-string p0, "event anr_dialog_home {}"

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 8248
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :catch_1
    :goto_0
    return-void
.end method

.method public static dismissStartupPopup(Ljava/lang/Object;)Z
    .locals 14

    .line 8075
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 8078
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 8080
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 8081
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_1

    .line 8086
    :cond_1
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->isDailyBenefitPanel(Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_2

    return v1

    .line 8089
    :cond_2
    const-string v2, ""

    .line 8090
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/A;

    if-eqz v4, :cond_3

    .line 8091
    iget-object v5, v4, La/A;->a:Ljava/lang/String;

    if-eqz v5, :cond_3

    iget-object v5, v4, La/A;->a:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    .line 8092
    iget-object v2, v4, La/A;->a:Ljava/lang/String;

    .line 8096
    :cond_4
    const-string v3, "com.dubox.drive"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 8097
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v5, 0x1

    const-wide/16 v6, 0x5dc

    const-string v8, "}"

    const-string v9, "TBHelper"

    if-eqz v4, :cond_9

    :try_start_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/A;

    if-eqz v4, :cond_5

    .line 8098
    iget-boolean v10, v4, La/A;->h:Z

    if-eqz v10, :cond_5

    iget-object v10, v4, La/A;->c:Ljava/lang/String;

    if-nez v10, :cond_6

    goto :goto_0

    .line 8101
    :cond_6
    iget-object v10, v4, La/A;->c:Ljava/lang/String;

    .line 8103
    const-string v11, "/tv_back"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 8104
    invoke-virtual {v4}, La/A;->a()I

    move-result v11

    invoke-virtual {v4}, La/A;->b()I

    move-result v12

    invoke-virtual {p0, v11, v12}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v11

    .line 8105
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "event startup_popup_dismissed {\"id\":\"tv_back\",\"accepted\":"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v12}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v11, :cond_7

    .line 8109
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    return v5

    .line 8119
    :cond_7
    const-string v11, "/ivClose"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_8

    .line 8120
    invoke-virtual {v4}, La/A;->a()I

    move-result v11

    invoke-virtual {v4}, La/A;->b()I

    move-result v12

    invoke-virtual {p0, v11, v12}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v11

    .line 8121
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "event startup_popup_dismissed {\"id\":\"ivClose\",\"accepted\":"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v12}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v11, :cond_8

    .line 8125
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    return v5

    :cond_8
    if-eqz v2, :cond_5

    .line 8129
    const-string v11, "/left_button"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_5

    .line 8130
    invoke-virtual {v4}, La/A;->a()I

    move-result v10

    invoke-virtual {v4}, La/A;->b()I

    move-result v4

    invoke-virtual {p0, v10, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v4

    .line 8131
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "event startup_popup_dismissed {\"id\":\"left_button\",\"accepted\":"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v4, :cond_5

    .line 8135
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    return v5

    .line 8147
    :cond_9
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->isPromoDialogShowing(Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 8148
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v2

    .line 8149
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result v3

    .line 8148
    invoke-static {v0, v2, v3}, Lcom/dualcore/teracookie/Automation;->findPromoDialogClose(Ljava/util/List;II)La/A;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 8151
    invoke-virtual {v0}, La/A;->a()I

    move-result v2

    invoke-virtual {v0}, La/A;->b()I

    move-result v3

    invoke-virtual {p0, v2, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result p0

    .line 8152
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "event startup_popup_dismissed {\"id\":\"promo_close\",\"accepted\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ",\"x\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 8154
    invoke-virtual {v0}, La/A;->a()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",\"y\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, La/A;->b()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 8152
    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_a

    .line 8156
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    return v5

    :catch_0
    :cond_a
    :goto_1
    return v1

    .line 8163
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v1
.end method

.method private static displaySize(Landroid/content/Context;)[I
    .locals 4

    const/4 v0, 0x0

    .line 4654
    :try_start_0
    const-string v1, "window"

    .line 4655
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    if-eqz p0, :cond_2

    .line 4657
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    .line 4658
    invoke-interface {p0}, Landroid/view/WindowManager;->getMaximumWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 4660
    invoke-virtual {v1}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 4661
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    if-lez v2, :cond_0

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-lez v2, :cond_0

    .line 4662
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    .line 4663
    :try_start_1
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v0
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    move v1, v0

    move v0, v2

    goto :goto_0

    :catch_0
    move v1, v0

    move v0, v2

    goto :goto_1

    :cond_0
    move v1, v0

    :goto_0
    if-lez v0, :cond_1

    if-gtz v1, :cond_3

    .line 4668
    :cond_1
    :try_start_2
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 4669
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 4671
    invoke-virtual {p0, v2}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 4672
    iget p0, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    if-lez p0, :cond_3

    iget p0, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    if-lez p0, :cond_3

    .line 4673
    iget v0, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 4674
    iget p0, v2, Landroid/util/DisplayMetrics;->heightPixels:I
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :cond_2
    move p0, v0

    goto :goto_2

    :catch_1
    move v1, v0

    :catch_2
    :cond_3
    :goto_1
    move p0, v1

    :goto_2
    if-lez v0, :cond_4

    if-lez p0, :cond_4

    if-le v0, p0, :cond_4

    goto :goto_3

    :cond_4
    move v3, v0

    move v0, p0

    move p0, v3

    .line 4687
    :goto_3
    filled-new-array {p0, v0}, [I

    move-result-object p0

    return-object p0
.end method

.method private static dp(Lcom/dualcore/teracookie/MainActivity;I)I
    .locals 1

    int-to-float p1, p1

    .line 11353
    invoke-virtual {p0}, Lcom/dualcore/teracookie/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    .line 11351
    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static emailAccountSpent(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 4

    .line 9538
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 9539
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->accountDoneToday(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x3a

    .line 9545
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_1

    invoke-static {p0, v0, p1}, Lcom/dualcore/teracookie/Automation;->isStorageSharedWithOtherEmail(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 9546
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "email_of_"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 9547
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p1, p0}, Lcom/dualcore/teracookie/Automation;->emailMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    return v2

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_0
    return v2
.end method

.method static emailMatches(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 10002
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 10003
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 10004
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_3

    .line 10007
    :cond_1
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    const/16 v1, 0x2a

    .line 10010
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-ltz v3, :cond_3

    move v3, v2

    goto :goto_0

    :cond_3
    move v3, v0

    .line 10011
    :goto_0
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_4

    move v1, v2

    goto :goto_1

    :cond_4
    move v1, v0

    :goto_1
    if-nez v3, :cond_6

    if-nez v1, :cond_6

    .line 10015
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->localPart(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 10016
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->localPart(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 10017
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    move v0, v2

    :cond_5
    return v0

    :cond_6
    if-eqz v1, :cond_7

    .line 10020
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->wildcardMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    goto :goto_2

    :cond_7
    invoke-static {p1, p0}, Lcom/dualcore/teracookie/Automation;->wildcardMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    :goto_2
    return p0

    :cond_8
    :goto_3
    return v0
.end method

.method private static emailTried(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    .line 9927
    sget-object v0, Lcom/dualcore/teracookie/Automation;->emailsTriedThisRun:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 9933
    :cond_0
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 9934
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->accountDoneToday(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 9951
    :cond_1
    const-string v0, "account_id"

    const-string v1, ""

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, p0}, Lcom/dualcore/teracookie/Automation;->sameAccountEmail(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static emptyTreeRetryMs()J
    .locals 2

    const-wide/16 v0, 0x9c4

    return-wide v0
.end method

.method private static ensureAccountName(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V
    .locals 11

    const-string v0, "event account_name_read {\"account\":\""

    const-string v1, "event account_name_not_found {\"account\":\""

    const-string v2, "event account_identity_skipped {\"account\":\""

    if-eqz p1, :cond_6

    .line 11661
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_6

    .line 11664
    :cond_0
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->storedAccountName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    .line 11665
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->storedAccountEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v3, :cond_1

    if-nez v4, :cond_1

    return-void

    :cond_1
    const-wide/16 v5, 0x7d0

    .line 11670
    :try_start_0
    const-string v7, "iv_avatar"

    const-string v8, "switch_account"

    const/4 v9, 0x3

    invoke-static {p0, v7, v8, v9}, Lcom/dualcore/teracookie/Automation;->tapUntil(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v7
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v8, "TBHelper"

    if-nez v7, :cond_2

    .line 11671
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"reason\":\"switch_account_row_not_reached\",\"needName\":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ",\"needEmail\":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v8, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 11698
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 11700
    :try_start_2
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    .line 11702
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :goto_0
    return-void

    :cond_2
    const-wide/16 v9, 0x320

    .line 11676
    :try_start_3
    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V

    if-eqz v3, :cond_4

    .line 11678
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->nameAboveSwitchAccount(Lcom/dualcore/teracookie/RewardAccessibilityService;)Ljava/lang/String;

    move-result-object v2

    .line 11679
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-string v7, "\"}"

    if-nez v3, :cond_3

    .line 11680
    :try_start_4
    invoke-static {p0, p1, v2}, Lcom/dualcore/teracookie/Automation;->rememberAccountName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 11681
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\",\"name\":\""

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 11684
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_1
    if-eqz v4, :cond_5

    .line 11689
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->readAndRememberEmail(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 11698
    :cond_5
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_4

    :catch_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 11700
    :goto_2
    :try_start_5
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_3

    .line 11702
    :catch_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    goto :goto_3

    .line 11692
    :catch_3
    :try_start_6
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 11698
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    goto :goto_2

    :goto_3
    return-void

    :goto_4
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 11700
    :try_start_7
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_7
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_7} :catch_4

    goto :goto_5

    .line 11702
    :catch_4
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 11704
    :goto_5
    throw p1

    :cond_6
    :goto_6
    return-void
.end method

.method public static enterBenefitAttemptsExhausted()Z
    .locals 2

    .line 185
    sget v0, Lcom/dualcore/teracookie/Automation;->consecutiveEntryFailures:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static enterBenefitFromGoldCentre(Ljava/lang/Object;)Z
    .locals 6

    const-string v0, "event gold_centre_video_entry_tapped {\"dispatchAccepted\":"

    .line 6364
    sget-boolean v1, Lcom/dualcore/teracookie/Automation;->goldCentreTried:Z

    const/4 v2, 0x0

    if-nez v1, :cond_4

    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v1, :cond_0

    goto :goto_0

    .line 6367
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 6368
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->isGoldCentreCheckIn(Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    :cond_1
    const/4 v1, 0x1

    .line 6371
    sput-boolean v1, Lcom/dualcore/teracookie/Automation;->goldCentreTried:Z

    .line 6372
    const-string v1, "event gold_centre_recovery_start {}"

    const-string v3, "TBHelper"

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6374
    :try_start_0
    const-string v1, "\uc218\ub839"

    invoke-static {p0, v1, v2}, Lcom/dualcore/teracookie/Automation;->tapLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 6375
    const-string v1, "event gold_centre_checkin_claimed {}"

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v4, 0x9c4

    .line 6376
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 6377
    const-string v1, "\uc54c\uaca0\uc2b5\ub2c8\ub2e4"

    invoke-static {p0, v1, v2}, Lcom/dualcore/teracookie/Automation;->tapLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 6378
    const-string v1, "event gold_centre_dialog_dismissed {}"

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v4, 0x5dc

    .line 6379
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 6383
    :cond_2
    const-string v1, "\uc601\uc0c1 \uc2dc\uccad"

    const/16 v4, -0x50

    invoke-static {p0, v1, v4}, Lcom/dualcore/teracookie/Automation;->tapLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;I)Z

    move-result p0

    .line 6384
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_3

    const-wide/16 v0, 0xbb8

    .line 6387
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    return p0

    :catch_0
    return v2

    .line 6391
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :cond_4
    :goto_0
    return v2
.end method

.method public static escapeHostedStorePage(Ljava/lang/Object;)Z
    .locals 9

    const-string v0, "event hosted_store_page_escape {\"backDispatched\":"

    .line 3695
    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 3698
    :cond_0
    sget-wide v3, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    invoke-static {v3, v4}, Lcom/dualcore/teracookie/Automation;->mayCloseNow(J)Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    .line 3701
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 3702
    sget-wide v5, Lcom/dualcore/teracookie/Automation;->lastHostedStoreEscapeAt:J

    sub-long v5, v3, v5

    const-wide/16 v7, 0xfa0

    cmp-long v1, v5, v7

    if-gez v1, :cond_2

    return v2

    .line 3705
    :cond_2
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 3707
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    .line 3712
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->isHostedStorePage(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    .line 3713
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->isStorePageInsideHost(Ljava/util/List;)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_0

    :cond_3
    return v2

    .line 3717
    :cond_4
    :goto_0
    sput-wide v3, Lcom/dualcore/teracookie/Automation;->lastHostedStoreEscapeAt:J

    const/4 v3, 0x1

    .line 3718
    invoke-virtual {p0, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    move-result p0

    .line 3720
    const-string v3, "TBHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ",\"nodes\":"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v1, :cond_5

    move v0, v2

    goto :goto_1

    .line 3722
    :cond_5
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    :goto_1
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3720
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_6

    const-wide/16 v0, 0x0

    .line 3726
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->storeKilledAtMs:J

    const-wide/16 v0, 0x4b0

    .line 3727
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_6
    return p0

    :catch_0
    return v2

    .line 3731
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v2
.end method

.method public static escapeUntaggedAdSurface(Ljava/lang/Object;)Z
    .locals 5

    const-string v0, "event untagged_surface_back {\"dispatchAccepted\":"

    .line 8807
    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 8811
    :cond_0
    sget-wide v3, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    invoke-static {v3, v4}, Lcom/dualcore/teracookie/Automation;->mayCloseNow(J)Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    .line 8814
    :cond_1
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 8816
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    .line 8817
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->isUntaggedSurface(Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    const/4 v1, 0x1

    .line 8820
    invoke-virtual {p0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    move-result p0

    .line 8822
    const-string v1, "TBHelper"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_3

    const-wide/16 v0, 0x4b0

    .line 8825
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    return p0

    :catch_0
    return v2

    .line 8829
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v2
.end method

.method public static escapeWebViewOnlySurface(Ljava/lang/Object;)Z
    .locals 16

    move-object/from16 v0, p0

    .line 9156
    instance-of v1, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 9159
    :cond_0
    sget-wide v3, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    invoke-static {v3, v4}, Lcom/dualcore/teracookie/Automation;->mayCloseNow(J)Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    .line 9165
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 9166
    sget-wide v5, Lcom/dualcore/teracookie/Automation;->lastInertEscapeAt:J

    sub-long v5, v3, v5

    const-wide/16 v7, 0x3a98

    cmp-long v1, v5, v7

    if-gez v1, :cond_2

    return v2

    .line 9169
    :cond_2
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 9171
    :try_start_0
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    .line 9172
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v5

    .line 9173
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result v6

    .line 9174
    invoke-static {v1, v5, v6}, Lcom/dualcore/teracookie/Automation;->inertSurfaceKind(Ljava/util/List;II)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_3

    return v2

    .line 9178
    :cond_3
    sput-wide v3, Lcom/dualcore/teracookie/Automation;->lastInertEscapeAt:J

    .line 9182
    const-string v3, "corner_x"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_6

    const-string v4, "\",\"afterTapStillThere\":true}"

    const-string v8, ",\"dispatchAccepted\":"

    const-string v9, ",\"y\":"

    const-string v10, "\",\"x\":"

    const-string v2, "}"

    const-string v11, "TBHelper"

    const-string v13, "event webview_only_surface_home {\"kind\":\""

    const-string v12, "event webview_only_surface_back {\"kind\":\""

    if-eqz v3, :cond_5

    mul-int/lit8 v1, v5, 0x47

    .line 9187
    :try_start_1
    div-int/lit16 v1, v1, 0x3e8

    mul-int/lit8 v3, v6, 0x49

    .line 9188
    div-int/lit16 v3, v3, 0x3e8

    .line 9189
    invoke-virtual {v0, v1, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v14

    .line 9190
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v1, 0x4b0

    .line 9193
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 9194
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    invoke-static {v1, v5, v6}, Lcom/dualcore/teracookie/Automation;->inertSurfaceKind(Ljava/util/List;II)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_4

    const/4 v1, 0x1

    return v1

    :cond_4
    const/4 v1, 0x2

    .line 9197
    invoke-virtual {v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    .line 9199
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v1, 0x320

    .line 9201
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 9207
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->relaunchHostAfterHome(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    return v0

    .line 9209
    :cond_5
    const-string v3, "top_right_x"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 9213
    invoke-static {v1, v5, v6}, Lcom/dualcore/teracookie/Automation;->topRightCloseCentre(Ljava/util/List;II)[I

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_4

    if-nez v1, :cond_6

    const/4 v3, 0x0

    return v3

    :cond_6
    const/4 v3, 0x0

    .line 9217
    :try_start_2
    aget v14, v1, v3
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_2

    const/4 v3, 0x1

    :try_start_3
    aget v15, v1, v3

    invoke-virtual {v0, v14, v15}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v3

    .line 9218
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_4

    const/4 v10, 0x0

    :try_start_4
    aget v12, v1, v10
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    :try_start_5
    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x1

    aget v1, v1, v9

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v1, 0x4b0

    .line 9222
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 9223
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    invoke-static {v1, v5, v6}, Lcom/dualcore/teracookie/Automation;->inertSurfaceKind(Ljava/util/List;II)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_7

    const/4 v1, 0x1

    return v1

    :cond_7
    const/4 v1, 0x2

    .line 9226
    invoke-virtual {v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    .line 9228
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v1, 0x320

    .line 9230
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 9231
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->relaunchHostAfterHome(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    return v0

    :catch_0
    move v0, v10

    goto :goto_0

    :catch_1
    move v0, v10

    goto :goto_1

    :catch_2
    move v0, v3

    goto :goto_0

    :catch_3
    move v0, v3

    goto :goto_1

    :cond_8
    const/4 v1, 0x1

    .line 9233
    invoke-virtual {v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    move-result v3

    .line 9235
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\",\"dispatchAccepted\":"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v1, 0x4b0

    .line 9237
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 9243
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    invoke-static {v1, v5, v6}, Lcom/dualcore/teracookie/Automation;->inertSurfaceKind(Ljava/util/List;II)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_9

    const/4 v1, 0x1

    return v1

    :cond_9
    const/4 v1, 0x2

    .line 9246
    invoke-virtual {v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    .line 9248
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\",\"afterBackStillThere\":true}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v1, 0x320

    .line 9250
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 9252
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->relaunchHostAfterHome(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_4

    return v0

    :catch_4
    const/4 v0, 0x0

    goto :goto_0

    :catch_5
    const/4 v0, 0x0

    goto :goto_1

    :catch_6
    move v0, v2

    :goto_0
    return v0

    :catch_7
    move v0, v2

    .line 9254
    :goto_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    return v0
.end method

.method public static escapeWrongTeraPage(Ljava/lang/Object;)Z
    .locals 8

    .line 1475
    const-string v0, "SafeBox"

    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 1480
    :cond_0
    sget-boolean v1, Lcom/dualcore/teracookie/Automation;->wrongPageEscaped:Z

    if-eqz v1, :cond_1

    return v2

    .line 1483
    :cond_1
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 1485
    :try_start_0
    iget-object v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    if-nez v1, :cond_2

    const-string v1, ""

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    .line 1486
    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_4

    const-string v3, "safebox"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    :cond_3
    move v3, v2

    goto :goto_2

    :cond_4
    :goto_1
    move v3, v4

    :goto_2
    if-nez v3, :cond_7

    .line 1488
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v5

    if-eqz v5, :cond_7

    .line 1490
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La/A;

    .line 1491
    invoke-static {v6}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v6

    .line 1492
    const-string v7, "\ube44\ubc00\uacf5\uac04"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    const-string v7, "\ucf54\ud37c \uc5f4\uae30"

    .line 1493
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    :cond_6
    move v3, v4

    :cond_7
    if-nez v3, :cond_8

    return v2

    .line 1503
    :cond_8
    sput-boolean v4, Lcom/dualcore/teracookie/Automation;->wrongPageEscaped:Z

    .line 1504
    const-string v0, "TBHelper"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "event wrong_page_escaped {\"class\":\""

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\"}"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1508
    invoke-virtual {p0, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    const-wide/16 v0, 0x4b0

    .line 1510
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 1511
    invoke-virtual {p0, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    .line 1513
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 1514
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    const-wide/16 v0, 0x7d0

    .line 1515
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return v4

    :catch_0
    return v2

    .line 1518
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v2
.end method

.method private static declared-synchronized eventSnapshot(Landroid/content/Context;)Lcom/dualcore/teracookie/Automation$EventSnapshot;
    .locals 13

    const-class v0, Lcom/dualcore/teracookie/Automation;

    monitor-enter v0

    const/4 v1, 0x0

    .line 10597
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "events"

    const-string v3, "[]"

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 10598
    sget-object v2, Lcom/dualcore/teracookie/Automation;->eventSnapshotCache:Lcom/dualcore/teracookie/Automation$EventSnapshot;

    if-eqz v2, :cond_0

    .line 10599
    iget-object v3, v2, Lcom/dualcore/teracookie/Automation$EventSnapshot;->raw:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_0

    .line 10600
    monitor-exit v0

    return-object v2

    .line 10602
    :cond_0
    :try_start_1
    const-string v2, ""

    .line 10603
    const-string v3, ""

    .line 10606
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 10607
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/4 v6, 0x1

    sub-int/2addr v5, v6

    move v7, v1

    move v8, v7

    :goto_0
    if-ltz v5, :cond_8

    .line 10608
    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_1

    goto/16 :goto_1

    .line 10612
    :cond_1
    const-string v10, "details"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_2

    goto :goto_1

    :cond_2
    if-nez v7, :cond_3

    .line 10616
    const-string v10, "round"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 10617
    const-string v7, "round"

    invoke-virtual {v9, v7, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    move v8, v7

    move v7, v6

    .line 10620
    :cond_3
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    const/16 v11, 0x2f

    if-eqz v10, :cond_4

    .line 10621
    const-string v10, "gold"

    const-string v12, ""

    invoke-virtual {v9, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 10622
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_4

    invoke-virtual {v10, v11}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    if-gez v12, :cond_4

    move-object v2, v10

    .line 10626
    :cond_4
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_6

    .line 10627
    const-string v10, "progress_after"

    const-string v12, ""

    invoke-virtual {v9, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 10628
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_5

    .line 10629
    const-string v10, "progress"

    const-string v12, ""

    invoke-virtual {v9, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 10631
    :cond_5
    invoke-virtual {v10, v11}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    if-lez v9, :cond_6

    move-object v3, v10

    :cond_6
    if-eqz v7, :cond_7

    .line 10635
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_7

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_7

    goto :goto_2

    :cond_7
    :goto_1
    add-int/lit8 v5, v5, -0x1

    goto :goto_0

    .line 10639
    :cond_8
    :goto_2
    new-instance v4, Lcom/dualcore/teracookie/Automation$EventSnapshot;

    invoke-direct {v4, p0, v2, v3, v8}, Lcom/dualcore/teracookie/Automation$EventSnapshot;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 10640
    sput-object v4, Lcom/dualcore/teracookie/Automation;->eventSnapshotCache:Lcom/dualcore/teracookie/Automation$EventSnapshot;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 10641
    monitor-exit v0

    return-object v4

    :catchall_0
    move-exception p0

    goto :goto_3

    .line 10643
    :catch_0
    :try_start_2
    new-instance p0, Lcom/dualcore/teracookie/Automation$EventSnapshot;

    const-string v2, ""

    const-string v3, ""

    const-string v4, ""

    invoke-direct {p0, v2, v3, v4, v1}, Lcom/dualcore/teracookie/Automation$EventSnapshot;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object p0

    :goto_3
    monitor-exit v0

    throw p0
.end method

.method private static fillAccountBarIn(Landroid/view/View;IIZLcom/dualcore/teracookie/MainActivity;)V
    .locals 2

    .line 11379
    :try_start_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    .line 11382
    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    .line 11383
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 11386
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-gtz p2, :cond_2

    const/16 p1, 0x8

    .line 11388
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->setVisibility(I)V

    return-void

    .line 11391
    :cond_2
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    if-eqz p3, :cond_3

    .line 11392
    invoke-static {p4}, Lcom/dualcore/teracookie/Automation;->accent(Landroid/content/Context;)I

    move-result p3

    goto :goto_0

    :cond_3
    invoke-static {p4}, Lcom/dualcore/teracookie/Automation;->dim2(Landroid/content/Context;)I

    move-result p3

    :goto_0
    invoke-virtual {v1, p3}, Landroid/view/View;->setBackgroundColor(I)V

    int-to-float p1, p1

    int-to-float p2, p2

    div-float/2addr p1, p2

    const/4 p2, 0x0

    .line 11393
    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 11394
    new-instance p2, Lcom/dualcore/teracookie/Automation$16;

    invoke-direct {p2, p0, v1, p1}, Lcom/dualcore/teracookie/Automation$16;-><init>(Landroid/view/ViewGroup;Landroid/view/View;F)V

    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static fillAccounts(Lcom/dualcore/teracookie/MainActivity;)V
    .locals 19

    move-object/from16 v0, p0

    .line 11212
    const-string v1, "accountsRows"

    invoke-virtual {v0, v1}, Lcom/dualcore/teracookie/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 11213
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-nez v2, :cond_0

    return-void

    .line 11216
    :cond_0
    check-cast v1, Landroid/view/ViewGroup;

    .line 11217
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->knownAccounts(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v2

    .line 11219
    const-string v3, "accountInfo"

    invoke-static {v0, v3}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_3

    .line 11220
    array-length v5, v2

    if-eqz v5, :cond_2

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "\u2014"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    :cond_1
    move v5, v4

    goto :goto_1

    :cond_2
    :goto_0
    const/16 v5, 0x8

    :goto_1
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 11222
    :cond_3
    array-length v3, v2

    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->accountRowChildCount(I)I

    move-result v3

    .line 11223
    :goto_2
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    if-le v5, v3, :cond_4

    .line 11224
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->removeViewAt(I)V

    goto :goto_2

    .line 11226
    :cond_4
    :goto_3
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    if-ge v5, v3, :cond_6

    .line 11227
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    invoke-static {v0, v1, v5}, Lcom/dualcore/teracookie/Automation;->buildAccountRowChild(Lcom/dualcore/teracookie/MainActivity;Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_5

    goto :goto_4

    .line 11231
    :cond_5
    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_3

    .line 11233
    :cond_6
    :goto_4
    array-length v3, v2

    const-string v5, "glassCard"

    const-string v6, "person"

    const-string v7, "drawable"

    if-nez v3, :cond_8

    .line 11234
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->asText(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_7

    const/4 v2, 0x0

    .line 11236
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 11237
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setClickable(Z)V

    .line 11239
    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v6, v7, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 11238
    invoke-virtual {v1, v2, v4, v4, v4}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 11240
    const-string v2, "\uccab \uc2dc\uccad \ud6c4 \uacc4\uc815\ubcc4 \ubcf4\uc0c1\uc744 \ubcfc \uc218 \uc788\uc5b4\uc694."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11241
    invoke-static {v1, v5}, Lcom/dualcore/teracookie/GlassSurface;->apply(Landroid/view/View;Ljava/lang/String;)V

    .line 11242
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->dim(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 11244
    :cond_7
    invoke-static {v0, v4, v4}, Lcom/dualcore/teracookie/Automation;->fillAccountsHeading(Lcom/dualcore/teracookie/MainActivity;II)V

    return-void

    .line 11247
    :cond_8
    const-string v3, "account_id"

    const-string v8, ""

    invoke-static {v0, v3, v8}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move v8, v4

    move v9, v8

    move v10, v9

    .line 11250
    :goto_5
    array-length v11, v2

    if-ge v8, v11, :cond_d

    .line 11251
    aget-object v11, v2, v8

    .line 11252
    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    .line 11253
    invoke-static {v0, v11}, Lcom/dualcore/teracookie/Automation;->accountGold(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 11254
    invoke-static {v0, v11}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v14

    .line 11255
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    .line 11256
    invoke-static {v0, v11}, Lcom/dualcore/teracookie/Automation;->accountLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11257
    const-string v4, "\n"

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " / 200"

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr v9, v14

    add-int/lit16 v10, v10, 0xc8

    .line 11260
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_9

    .line 11261
    const-string v4, "  \u00b7 Gold "

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_9
    if-eqz v12, :cond_a

    .line 11264
    const-string v4, "  \u00b7 \ud604\uc7ac"

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_a
    mul-int/lit8 v4, v8, 0x2

    .line 11266
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v13

    invoke-static {v13}, Lcom/dualcore/teracookie/Automation;->asText(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v13

    if-eqz v13, :cond_c

    .line 11268
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11269
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->text(Landroid/content/Context;)I

    move-result v15

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 11271
    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    move-object/from16 v16, v2

    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v6, v7, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 11272
    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    move-object/from16 v17, v3

    const-string v3, "detail_arrow"

    move-object/from16 v18, v5

    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v15, v3, v7, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    const/4 v5, 0x0

    .line 11270
    invoke-virtual {v13, v2, v5, v3, v5}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 11273
    new-instance v2, Lcom/dualcore/teracookie/Automation$15;

    invoke-direct {v2, v0, v11}, Lcom/dualcore/teracookie/Automation$15;-><init>(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz v12, :cond_b

    .line 11278
    const-string v2, "glassCurrent"

    goto :goto_6

    :cond_b
    move-object/from16 v2, v18

    :goto_6
    invoke-static {v13, v2}, Lcom/dualcore/teracookie/GlassSurface;->apply(Landroid/view/View;Ljava/lang/String;)V

    .line 11279
    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7

    :cond_c
    move-object/from16 v16, v2

    move-object/from16 v17, v3

    move-object/from16 v18, v5

    const/4 v5, 0x0

    :goto_7
    add-int/lit8 v4, v4, 0x1

    .line 11281
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const/16 v3, 0xc8

    invoke-static {v2, v14, v3, v12, v0}, Lcom/dualcore/teracookie/Automation;->fillAccountBarIn(Landroid/view/View;IIZLcom/dualcore/teracookie/MainActivity;)V

    add-int/lit8 v8, v8, 0x1

    move v4, v5

    move-object/from16 v2, v16

    move-object/from16 v3, v17

    move-object/from16 v5, v18

    goto/16 :goto_5

    .line 11283
    :cond_d
    invoke-static {v0, v9, v10}, Lcom/dualcore/teracookie/Automation;->fillAccountsHeading(Lcom/dualcore/teracookie/MainActivity;II)V

    return-void
.end method

.method private static fillAccountsHeading(Lcom/dualcore/teracookie/MainActivity;II)V
    .locals 2

    .line 11427
    const-string v0, "accountsHeading"

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-lez p2, :cond_1

    .line 11433
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\uacc4\uc815\ubcc4 \uc9c4\ud589  \u00b7  \uc624\ub298 \uc804\uccb4 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " / "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 11434
    :cond_1
    const-string p1, "\uacc4\uc815\ubcc4 \uc9c4\ud589"

    .line 11432
    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static fillPill(Lcom/dualcore/teracookie/MainActivity;)V
    .locals 4

    .line 11071
    const-string v0, "runStatePill"

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 11075
    :cond_0
    const-string v1, "last_status"

    const-string v2, ""

    invoke-static {p0, v1, v2}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 11076
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->lastRound(Landroid/content/Context;)I

    move-result v2

    .line 11081
    const-string v3, "WATCHING"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 11082
    const-string v3, "\uc2dc\uce6d \uc911"

    goto :goto_0

    .line 11083
    :cond_1
    const-string v3, "OPENING"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 11084
    const-string v3, "\uad11\uace0 \uc5ec\ub294 \uc911"

    goto :goto_0

    .line 11085
    :cond_2
    const-string v3, "READING"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 11086
    const-string v3, "\uc9c4\ud589 \uc77d\ub294 \uc911"

    goto :goto_0

    .line 11087
    :cond_3
    const-string v3, "RETURNING"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 11088
    const-string v3, "\ub3cc\uc544\uc624\ub294 \uc911"

    goto :goto_0

    .line 11089
    :cond_4
    const-string v3, "STARTING"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 11090
    const-string v3, "\uc2dc\uc791 \uc911"

    goto :goto_0

    :cond_5
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_7

    if-lez v2, :cond_6

    .line 11093
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "  \u00b7  "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\ud68c\ucc28"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_6
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11094
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->accent(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    .line 11097
    :cond_7
    const-string v2, "COMPLETED"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 11098
    const-string v1, "\uc624\ub298 \ubaa9\ud45c \uc644\ub8cc"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11099
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->ok(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    .line 11102
    :cond_8
    const-string v1, "\ub300\uae30 \uc911"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11103
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->dim(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private static fillRing(Lcom/dualcore/teracookie/MainActivity;)V
    .locals 11

    .line 10985
    const-string v0, "ringGauge"

    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 10986
    instance-of v1, v0, Lcom/dualcore/teracookie/RewardWaveView;

    if-nez v1, :cond_0

    return-void

    .line 10989
    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->knownAccounts(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v1

    .line 10990
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->isMultiAccountEnabled(Landroid/content/Context;)Z

    move-result v2

    const/16 v3, 0xc8

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    array-length v2, v1

    if-le v2, v5, :cond_3

    .line 10996
    array-length v2, v1

    mul-int/2addr v2, v3

    .line 10998
    array-length v6, v1

    move v7, v4

    move v8, v7

    :goto_0
    if-ge v7, v6, :cond_2

    aget-object v9, v1, v7

    .line 10999
    invoke-static {p0, v9}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v10

    add-int/2addr v8, v10

    .line 11001
    invoke-static {p0, v9}, Lcom/dualcore/teracookie/Automation;->accountDoneToday(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_1

    if-ge v10, v3, :cond_1

    move v5, v4

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_2
    move v3, v2

    goto :goto_2

    .line 11010
    :cond_3
    const-string v1, "account_id"

    const-string v2, ""

    invoke-static {p0, v1, v2}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v6

    if-nez v6, :cond_4

    .line 11017
    sget-object v7, Lcom/dualcore/teracookie/Automation;->PROGRESS:Ljava/util/regex/Pattern;

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->progressForToday(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 11018
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->find()Z

    move-result v8

    if-eqz v8, :cond_4

    .line 11020
    :try_start_0
    invoke-virtual {v7, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_4
    move v4, v6

    .line 11026
    :catch_0
    :goto_1
    invoke-static {p0, v1, v2}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->accountDoneToday(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    move v8, v4

    :goto_2
    if-le v8, v3, :cond_5

    move v8, v3

    .line 11031
    :cond_5
    invoke-static {p0, v8, v3, v5}, Lcom/dualcore/teracookie/Automation;->fillRingLabels(Lcom/dualcore/teracookie/MainActivity;IIZ)V

    .line 11032
    check-cast v0, Lcom/dualcore/teracookie/RewardWaveView;

    const-string v1, "rewardProgressCurrent"

    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v0, v8, v3, p0}, Lcom/dualcore/teracookie/RewardWaveView;->setProgress(IILandroid/widget/TextView;)V

    return-void
.end method

.method private static fillRingLabels(Lcom/dualcore/teracookie/MainActivity;IIZ)V
    .locals 6

    .line 11042
    const-string v0, "rewardProgressCurrent"

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 11043
    const-string v1, "rewardProgressTotal"

    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 11044
    const-string v2, "rewardProgressRemaining"

    invoke-static {p0, v2}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    if-eqz v0, :cond_0

    .line 11046
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    if-eqz v1, :cond_3

    .line 11049
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11050
    const-string v0, "goalPercent"

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_3

    if-lez p2, :cond_1

    mul-int/lit16 v1, p1, 0x3e8

    .line 11052
    div-int/2addr v1, p2

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 11053
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit8 v4, v1, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    rem-int/lit8 v1, v1, 0xa

    if-nez v1, :cond_2

    const-string v1, ""

    goto :goto_1

    :cond_2
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "."

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "%"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    if-nez v2, :cond_4

    return-void

    :cond_4
    sub-int/2addr p2, p1

    if-nez p3, :cond_6

    if-gtz p2, :cond_5

    goto :goto_2

    .line 11064
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "\uc624\ub298 \ubaa9\ud45c\uae4c\uc9c0 "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "\ud68c"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11065
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->text(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_3

    .line 11061
    :cond_6
    :goto_2
    const-string p1, "\uc624\ub298 \ubcf4\uc0c1 \uc644\ub8cc"

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11062
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->ok(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_3
    return-void
.end method

.method private static fillTimeline(Lcom/dualcore/teracookie/MainActivity;)V
    .locals 21

    move-object/from16 v0, p0

    .line 11114
    const-string v1, "timeline1"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 11115
    const-string v2, "timeline2"

    invoke-static {v0, v2}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 11116
    const-string v3, "timeline3"

    invoke-static {v0, v3}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    if-nez v1, :cond_0

    return-void

    .line 11122
    :cond_0
    invoke-virtual {v1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v4, v4, Landroid/view/View;

    if-eqz v4, :cond_1

    .line 11123
    invoke-virtual {v1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_f

    .line 11124
    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-eqz v4, :cond_2

    goto/16 :goto_9

    :cond_2
    const/4 v4, 0x3

    .line 11132
    new-array v5, v4, [I

    .line 11133
    new-array v6, v4, [Z

    .line 11134
    new-array v7, v4, [J

    const/4 v8, 0x0

    .line 11139
    :try_start_0
    new-instance v11, Lorg/json/JSONArray;

    const-string v12, "events"

    const-string v13, "[]"

    invoke-static {v0, v12, v13}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 11140
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v12
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v12, v12, -0x1

    const v13, 0x7fffffff

    move v14, v8

    :goto_1
    if-ltz v12, :cond_8

    if-ge v14, v4, :cond_8

    .line 11141
    :try_start_1
    invoke-virtual {v11, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    if-nez v15, :cond_4

    :cond_3
    :goto_2
    move-object/from16 v18, v11

    goto :goto_3

    .line 11145
    :cond_4
    const-string v4, "type"

    const-string v9, ""

    invoke-virtual {v15, v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 11146
    const-string v9, "round_complete"

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    .line 11147
    const-string v10, "round_failed"

    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v9, :cond_5

    if-nez v4, :cond_5

    goto :goto_2

    .line 11151
    :cond_5
    const-string v4, "details"

    invoke-virtual {v15, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_6

    goto :goto_2

    .line 11155
    :cond_6
    const-string v10, "round"

    invoke-virtual {v4, v10, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-lez v4, :cond_3

    if-lt v4, v13, :cond_7

    goto :goto_2

    .line 11160
    :cond_7
    aput v4, v5, v14

    .line 11161
    aput-boolean v9, v6, v14

    .line 11162
    const-string v9, "timestampMs"

    move-object/from16 v18, v11

    const-wide/16 v10, 0x0

    invoke-virtual {v15, v9, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v19

    aput-wide v19, v7, v14
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    add-int/lit8 v14, v14, 0x1

    move v13, v4

    :goto_3
    add-int/lit8 v12, v12, -0x1

    move-object/from16 v11, v18

    const/4 v4, 0x3

    goto :goto_1

    :catch_0
    move v14, v8

    :catch_1
    :cond_8
    if-nez v14, :cond_9

    .line 11169
    const-string v4, "\uc544\uc9c1 \uc2e4\ud589 \uae30\ub85d\uc774 \uc5c6\uc2b5\ub2c8\ub2e4"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11170
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->dim(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 11171
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->hide(Landroid/widget/TextView;)V

    .line 11172
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->hide(Landroid/widget/TextView;)V

    return-void

    .line 11177
    :cond_9
    filled-new-array {v1, v2, v3}, [Landroid/widget/TextView;

    move-result-object v1

    add-int/lit8 v2, v14, -0x1

    :goto_4
    if-ltz v2, :cond_e

    .line 11180
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 11181
    aget v4, v5, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    aget-boolean v4, v6, v2

    if-eqz v4, :cond_a

    .line 11182
    const-string v4, "\ud68c\ucc28 \uc644\ub8cc"

    goto :goto_5

    .line 11183
    :cond_a
    const-string v4, "\ud68c\ucc28 \uc2e4\ud328"

    .line 11181
    :goto_5
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v2, 0x1

    if-ge v4, v14, :cond_b

    .line 11187
    aget-wide v9, v7, v2

    const-wide/16 v11, 0x0

    cmp-long v13, v9, v11

    if-lez v13, :cond_c

    aget-wide v16, v7, v4

    cmp-long v4, v16, v11

    if-lez v4, :cond_c

    sub-long v9, v9, v16

    const-wide/16 v16, 0x3e8

    .line 11188
    div-long v9, v9, v16

    cmp-long v4, v9, v11

    if-lez v4, :cond_c

    const-wide/16 v16, 0x258

    cmp-long v4, v9, v16

    if-gez v4, :cond_c

    .line 11190
    const-string v4, "  \u00b7  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "\ucd08"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6

    :cond_b
    const-wide/16 v11, 0x0

    .line 11193
    :cond_c
    :goto_6
    aget-object v4, v1, v8

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    if-nez v2, :cond_d

    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->text(Landroid/content/Context;)I

    move-result v9

    goto :goto_7

    :cond_d
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->dim(Landroid/content/Context;)I

    move-result v9

    :goto_7
    invoke-static {v4, v3, v9}, Lcom/dualcore/teracookie/Automation;->show(Landroid/widget/TextView;Ljava/lang/String;I)V

    add-int/lit8 v8, v8, 0x1

    add-int/lit8 v2, v2, -0x1

    goto :goto_4

    :cond_e
    const/4 v0, 0x3

    :goto_8
    if-ge v8, v0, :cond_f

    .line 11197
    aget-object v2, v1, v8

    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->hide(Landroid/widget/TextView;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_8

    :cond_f
    :goto_9
    return-void
.end method

.method private static finalStageCredit(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    .line 7334
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountDoneToday(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 7338
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->stageLedgerKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stageTopOneShort(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return v1
.end method

.method private static findAnonymousTopRightClose(Ljava/util/List;Landroid/content/Context;)La/A;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;",
            "Landroid/content/Context;",
            ")",
            "La/A;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_f

    .line 4002
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_4

    .line 4005
    :cond_0
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v1

    .line 4006
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result p1

    mul-int/lit8 v2, v1, 0x50

    .line 4007
    div-int/lit8 v2, v2, 0x64

    mul-int/lit8 v3, p1, 0x14

    .line 4008
    div-int/lit8 v3, v3, 0x64

    .line 4016
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La/A;

    if-eqz v5, :cond_1

    .line 4017
    iget-boolean v8, v5, La/A;->h:Z

    if-eqz v8, :cond_1

    iget-object v8, v5, La/A;->c:Ljava/lang/String;

    if-eqz v8, :cond_1

    iget-object v5, v5, La/A;->c:Ljava/lang/String;

    const-string v8, "interactive-html-stage"

    .line 4018
    invoke-virtual {v5, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    move v4, v6

    goto :goto_0

    :cond_2
    move v4, v7

    .line 4032
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, La/A;

    if-eqz v8, :cond_3

    .line 4033
    iget-boolean v8, v8, La/A;->h:Z

    if-eqz v8, :cond_3

    goto :goto_1

    :cond_4
    move v6, v7

    .line 4038
    :goto_1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const v5, 0x7fffffff

    :cond_5
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La/A;

    if-nez v7, :cond_6

    goto :goto_2

    :cond_6
    if-eqz v6, :cond_7

    .line 4046
    iget-boolean v8, v7, La/A;->h:Z

    if-nez v8, :cond_7

    goto :goto_2

    :cond_7
    if-nez v6, :cond_8

    .line 4049
    iget-boolean v8, v7, La/A;->g:Z

    if-eqz v8, :cond_5

    iget-boolean v8, v7, La/A;->f:Z

    if-nez v8, :cond_8

    goto :goto_2

    .line 4052
    :cond_8
    iget-boolean v8, v7, La/A;->f:Z

    if-nez v8, :cond_9

    if-nez v4, :cond_9

    goto :goto_2

    .line 4055
    :cond_9
    iget-object v8, v7, La/A;->c:Ljava/lang/String;

    if-nez v8, :cond_a

    const-string v8, ""

    goto :goto_3

    :cond_a
    iget-object v8, v7, La/A;->c:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 4060
    :goto_3
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_b

    const-string v9, "close"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_b

    goto :goto_2

    .line 4063
    :cond_b
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_c

    goto :goto_2

    .line 4066
    :cond_c
    iget v8, v7, La/A;->k:I

    iget v9, v7, La/A;->i:I

    sub-int/2addr v8, v9

    .line 4067
    iget v9, v7, La/A;->l:I

    iget v10, v7, La/A;->j:I

    sub-int/2addr v9, v10

    const/16 v10, 0x14

    if-lt v8, v10, :cond_5

    if-lt v9, v10, :cond_5

    .line 4068
    div-int/lit8 v10, v1, 0x5

    if-gt v8, v10, :cond_5

    div-int/lit8 v10, p1, 0xa

    if-le v9, v10, :cond_d

    goto :goto_2

    .line 4071
    :cond_d
    invoke-virtual {v7}, La/A;->a()I

    move-result v10

    .line 4072
    invoke-virtual {v7}, La/A;->b()I

    move-result v11

    if-lt v10, v2, :cond_5

    if-gt v11, v3, :cond_5

    if-lez v10, :cond_5

    if-gtz v11, :cond_e

    goto :goto_2

    :cond_e
    mul-int/2addr v8, v9

    if-ge v8, v5, :cond_5

    move-object v0, v7

    move v5, v8

    goto/16 :goto_2

    :cond_f
    :goto_4
    return-object v0
.end method

.method private static findForceStopButton(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/A;
    .locals 5

    .line 5337
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->settingsNodes(Lcom/dualcore/teracookie/RewardAccessibilityService;)Ljava/util/List;

    move-result-object p0

    .line 5338
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_0

    .line 5339
    iget-boolean v2, v1, La/A;->h:Z

    if-eqz v2, :cond_0

    invoke-virtual {v1}, La/A;->a()I

    move-result v2

    if-lez v2, :cond_0

    invoke-virtual {v1}, La/A;->b()I

    move-result v2

    if-gtz v2, :cond_1

    goto :goto_0

    .line 5342
    :cond_1
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/dualcore/teracookie/Automation;->isForceStopButton(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .line 5348
    :cond_2
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_3

    .line 5349
    iget-boolean v3, v1, La/A;->h:Z

    if-nez v3, :cond_4

    goto :goto_1

    .line 5352
    :cond_4
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    .line 5353
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->isForbiddenAppInfoLabel(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_1

    .line 5356
    :cond_5
    sget-object v4, Lcom/dualcore/teracookie/Automation;->FORCE_STOP_LABELS:[Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/dualcore/teracookie/Automation;->matchesDialogRow(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_2

    :cond_6
    move-object v1, v2

    :goto_2
    if-nez v1, :cond_7

    return-object v2

    .line 5364
    :cond_7
    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->smallestClickableContainer(Ljava/util/List;La/A;)La/A;

    move-result-object p0

    if-eqz p0, :cond_8

    move-object v1, p0

    :cond_8
    return-object v1
.end method

.method private static findForceStopConfirm(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/A;
    .locals 8

    .line 5406
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->settingsNodes(Lcom/dualcore/teracookie/RewardAccessibilityService;)Ljava/util/List;

    move-result-object p0

    .line 5408
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_0

    .line 5409
    iget-object v4, v1, La/A;->c:Ljava/lang/String;

    if-nez v4, :cond_1

    goto :goto_0

    .line 5412
    :cond_1
    iget-object v4, v1, La/A;->c:Ljava/lang/String;

    const-string v5, "/alertTitle"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 5413
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v1

    sget-object v4, Lcom/dualcore/teracookie/Automation;->FORCE_STOP_LABELS:[Ljava/lang/String;

    invoke-static {v1, v4}, Lcom/dualcore/teracookie/Automation;->matchesDialogRow(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v0, v2

    goto :goto_1

    :cond_2
    move v0, v3

    :goto_1
    if-nez v0, :cond_a

    .line 5423
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/A;

    if-eqz v4, :cond_3

    .line 5424
    iget-boolean v5, v4, La/A;->h:Z

    if-nez v5, :cond_4

    goto :goto_2

    .line 5427
    :cond_4
    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v4

    .line 5428
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 5429
    const-string v6, "\uac15\uc81c"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    const-string v7, "?"

    if-eqz v6, :cond_7

    const-string v6, "\uc885\ub8cc"

    .line 5430
    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5

    const-string v6, "\uc911\uc9c0"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 5431
    :cond_5
    invoke-virtual {v4, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "\uae4c"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "\uc624\ub958"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_7

    :cond_6
    move v4, v2

    goto :goto_3

    :cond_7
    move v4, v3

    .line 5432
    :goto_3
    const-string v6, "force stop"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 5433
    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_8

    const-string v6, "misbehave"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_9

    :cond_8
    move v5, v2

    goto :goto_4

    :cond_9
    move v5, v3

    :goto_4
    if-nez v4, :cond_b

    if-eqz v5, :cond_3

    goto :goto_5

    :cond_a
    move v2, v0

    :cond_b
    :goto_5
    const/4 v0, 0x0

    if-nez v2, :cond_c

    return-object v0

    .line 5443
    :cond_c
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_d
    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-eqz v2, :cond_d

    .line 5444
    iget-boolean v3, v2, La/A;->h:Z

    if-eqz v3, :cond_d

    invoke-virtual {v2}, La/A;->a()I

    move-result v3

    if-lez v3, :cond_d

    invoke-virtual {v2}, La/A;->b()I

    move-result v3

    if-gtz v3, :cond_e

    goto :goto_6

    .line 5447
    :cond_e
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    .line 5450
    iget-object v4, v2, La/A;->c:Ljava/lang/String;

    if-eqz v4, :cond_f

    iget-object v4, v2, La/A;->c:Ljava/lang/String;

    const-string v5, "/button1"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_f

    .line 5451
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->isForbiddenAppInfoLabel(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_f

    sget-object v4, Lcom/dualcore/teracookie/Automation;->CONFIRM_LABELS:[Ljava/lang/String;

    .line 5452
    invoke-static {v3, v4}, Lcom/dualcore/teracookie/Automation;->matchesDialogRow(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_f

    return-object v2

    .line 5457
    :cond_f
    sget-object v4, Lcom/dualcore/teracookie/Automation;->CONFIRM_LABELS:[Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/dualcore/teracookie/Automation;->matchesDialogRow(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 5458
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->isForbiddenAppInfoLabel(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_d

    .line 5459
    invoke-static {p0, v2}, Lcom/dualcore/teracookie/Automation;->smallestClickableContainer(Ljava/util/List;La/A;)La/A;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 5460
    invoke-static {p0, v2}, Lcom/dualcore/teracookie/Automation;->smallestClickableContainer(Ljava/util/List;La/A;)La/A;

    move-result-object v2

    :cond_10
    return-object v2

    :cond_11
    return-object v0
.end method

.method private static findLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)La/A;
    .locals 3

    .line 8681
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 8685
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_1

    .line 8686
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_2

    goto :goto_0

    .line 8689
    :cond_2
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, La/A;->a()I

    move-result v2

    if-lez v2, :cond_1

    invoke-virtual {v1}, La/A;->b()I

    move-result v2

    if-lez v2, :cond_1

    return-object v1

    :cond_3
    return-object v0
.end method

.method public static findPangleCloseNode(Ljava/util/List;)La/A;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)",
            "La/A;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 4549
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_1

    .line 4550
    iget-boolean v2, v1, La/A;->h:Z

    if-eqz v2, :cond_1

    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    if-nez v2, :cond_2

    goto :goto_0

    .line 4553
    :cond_2
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    const-string v3, "tt_video_ad_close_layout"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    .line 4558
    :cond_3
    iget-boolean v2, v1, La/A;->f:Z

    if-eqz v2, :cond_4

    return-object v1

    :cond_4
    if-nez v0, :cond_1

    .line 4561
    invoke-virtual {v1}, La/A;->a()I

    move-result v2

    if-lez v2, :cond_1

    invoke-virtual {v1}, La/A;->b()I

    move-result v2

    if-lez v2, :cond_1

    move-object v0, v1

    goto :goto_0

    :cond_5
    return-object v0
.end method

.method static findPromoDialogClose(Ljava/util/List;II)La/A;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;II)",
            "La/A;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    if-lez p1, :cond_8

    if-gtz p2, :cond_0

    goto/16 :goto_2

    :cond_0
    mul-int/lit8 v1, p1, 0x6e

    .line 8022
    div-int/lit16 v1, v1, 0x3e8

    const/16 v2, 0x28

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 8025
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const v2, 0x7fffffff

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_1

    .line 8026
    iget-boolean v4, v3, La/A;->h:Z

    if-nez v4, :cond_2

    goto :goto_0

    .line 8029
    :cond_2
    iget-object v4, v3, La/A;->b:Ljava/lang/String;

    if-nez v4, :cond_3

    const-string v4, ""

    goto :goto_1

    :cond_3
    iget-object v4, v3, La/A;->b:Ljava/lang/String;

    .line 8030
    :goto_1
    const-string v5, "Image"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_4

    const-string v5, "View"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_0

    .line 8033
    :cond_4
    iget v4, v3, La/A;->k:I

    iget v5, v3, La/A;->i:I

    sub-int/2addr v4, v5

    .line 8034
    iget v5, v3, La/A;->l:I

    iget v6, v3, La/A;->j:I

    sub-int/2addr v5, v6

    if-lez v4, :cond_1

    if-lez v5, :cond_1

    if-gt v4, v1, :cond_1

    if-le v5, v1, :cond_5

    goto :goto_0

    .line 8038
    :cond_5
    invoke-virtual {v3}, La/A;->a()I

    move-result v6

    .line 8039
    invoke-virtual {v3}, La/A;->b()I

    move-result v7

    .line 8041
    div-int/lit8 v8, p1, 0x2

    sub-int/2addr v6, v8

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    mul-int/lit8 v8, p1, 0x8

    div-int/lit8 v8, v8, 0x64

    if-le v6, v8, :cond_6

    goto :goto_0

    :cond_6
    mul-int/lit8 v6, p2, 0x37

    .line 8044
    div-int/lit8 v6, v6, 0x64

    if-lt v7, v6, :cond_1

    mul-int/lit8 v6, p2, 0x55

    div-int/lit8 v6, v6, 0x64

    if-le v7, v6, :cond_7

    goto :goto_0

    :cond_7
    mul-int/2addr v4, v5

    if-ge v4, v2, :cond_1

    move-object v0, v3

    move v2, v4

    goto :goto_0

    :cond_8
    :goto_2
    return-object v0
.end method

.method private static findResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)La/A;
    .locals 5

    .line 8698
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 8702
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_1

    .line 8703
    iget-boolean v2, v1, La/A;->h:Z

    if-eqz v2, :cond_1

    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    if-nez v2, :cond_2

    goto :goto_0

    .line 8706
    :cond_2
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, La/A;->a()I

    move-result v2

    if-lez v2, :cond_1

    invoke-virtual {v1}, La/A;->b()I

    move-result v2

    if-lez v2, :cond_1

    return-object v1

    :cond_3
    return-object v0
.end method

.method public static findStalledTopLeftControl(Ljava/util/List;II)La/A;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;II)",
            "La/A;"
        }
    .end annotation

    .line 2030
    const-string v0, ""

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    if-eqz p0, :cond_f

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_f

    if-lez p1, :cond_f

    if-gtz p2, :cond_0

    goto/16 :goto_2

    .line 2035
    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->hasVerifiedMBridgePlayableSkip(Ljava/util/List;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 2038
    sput-object v0, Lcom/dualcore/teracookie/Automation;->stallSignature:Ljava/lang/String;

    .line 2039
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->stallSince:J

    return-object v3

    .line 2046
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->hasRewardCountdown(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-object v3

    .line 2049
    :cond_2
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->layoutSignature(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    .line 2050
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 2051
    sget-object v6, Lcom/dualcore/teracookie/Automation;->stallSignature:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    .line 2052
    sput-object v0, Lcom/dualcore/teracookie/Automation;->stallSignature:Ljava/lang/String;

    .line 2053
    sput-wide v4, Lcom/dualcore/teracookie/Automation;->stallSince:J

    return-object v3

    .line 2056
    :cond_3
    sget-wide v6, Lcom/dualcore/teracookie/Automation;->stallSince:J

    cmp-long v0, v6, v1

    if-nez v0, :cond_4

    .line 2057
    sput-wide v4, Lcom/dualcore/teracookie/Automation;->stallSince:J

    return-object v3

    :cond_4
    sub-long v0, v4, v6

    const-wide/16 v6, 0x2710

    cmp-long v0, v0, v6

    if-ltz v0, :cond_e

    .line 2060
    sget v0, Lcom/dualcore/teracookie/Automation;->stallTaps:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_5

    goto/16 :goto_1

    :cond_5
    mul-int/lit8 v0, p1, 0x1e

    .line 2063
    div-int/lit8 v0, v0, 0x64

    mul-int/lit8 v2, p2, 0x14

    .line 2064
    div-int/lit8 v2, v2, 0x64

    .line 2067
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v7, 0x0

    :cond_6
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, La/A;

    if-eqz v8, :cond_6

    .line 2068
    iget-boolean v9, v8, La/A;->h:Z

    if-eqz v9, :cond_6

    iget-boolean v9, v8, La/A;->g:Z

    if-nez v9, :cond_7

    goto :goto_0

    .line 2071
    :cond_7
    iget v9, v8, La/A;->k:I

    iget v10, v8, La/A;->i:I

    sub-int/2addr v9, v10

    .line 2072
    iget v10, v8, La/A;->l:I

    iget v11, v8, La/A;->j:I

    sub-int/2addr v10, v11

    const/16 v11, 0x8

    if-le v9, v11, :cond_6

    if-gt v10, v11, :cond_8

    goto :goto_0

    .line 2077
    :cond_8
    div-int/lit8 v12, p1, 0x4

    if-gt v9, v12, :cond_6

    div-int/lit8 v9, p2, 0x8

    if-le v10, v9, :cond_9

    goto :goto_0

    .line 2080
    :cond_9
    invoke-virtual {v8}, La/A;->a()I

    move-result v9

    if-lez v9, :cond_6

    invoke-virtual {v8}, La/A;->b()I

    move-result v9

    if-lez v9, :cond_6

    invoke-virtual {v8}, La/A;->a()I

    move-result v9

    if-gt v9, v0, :cond_6

    invoke-virtual {v8}, La/A;->b()I

    move-result v9

    if-le v9, v2, :cond_a

    goto :goto_0

    .line 2086
    :cond_a
    invoke-virtual {v8}, La/A;->d()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, La/m;->ak(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_6

    invoke-static {p0, v8}, Lcom/dualcore/teracookie/Automation;->containsStoreLabel(Ljava/util/List;La/A;)Z

    move-result v9

    if-eqz v9, :cond_b

    goto :goto_0

    :cond_b
    if-eqz v3, :cond_c

    if-ge v10, v7, :cond_6

    :cond_c
    move-object v3, v8

    move v7, v10

    goto :goto_0

    :cond_d
    if-eqz v3, :cond_e

    .line 2095
    sget p0, Lcom/dualcore/teracookie/Automation;->stallTaps:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcom/dualcore/teracookie/Automation;->stallTaps:I

    .line 2096
    sput-wide v4, Lcom/dualcore/teracookie/Automation;->stallSince:J

    :cond_e
    :goto_1
    return-object v3

    .line 2031
    :cond_f
    :goto_2
    sput-object v0, Lcom/dualcore/teracookie/Automation;->stallSignature:Ljava/lang/String;

    .line 2032
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->stallSince:J

    return-object v3
.end method

.method public static findTopLeftMediaAdvance(Ljava/util/List;II)La/A;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;II)",
            "La/A;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_d

    .line 1201
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d

    if-lez p1, :cond_d

    if-gtz p2, :cond_0

    goto/16 :goto_2

    .line 1204
    :cond_0
    sget v1, Lcom/dualcore/teracookie/Automation;->mediaAdvanceTaps:I

    const/4 v2, 0x1

    if-lt v1, v2, :cond_1

    return-object v0

    .line 1211
    :cond_1
    sget-wide v3, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    invoke-static {v3, v4}, Lcom/dualcore/teracookie/Automation;->mayCloseNow(J)Z

    move-result v1

    if-nez v1, :cond_2

    return-object v0

    :cond_2
    mul-int/lit8 v1, p1, 0x5

    .line 1220
    div-int/lit8 v1, v1, 0x64

    mul-int/lit8 p1, p1, 0xb

    .line 1221
    div-int/lit8 p1, p1, 0x64

    mul-int/lit8 v3, p2, 0x4d

    .line 1222
    div-int/lit16 v3, v3, 0x3e8

    mul-int/lit8 p2, p2, 0x9

    .line 1223
    div-int/lit8 p2, p2, 0x64

    .line 1226
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    :cond_3
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La/A;

    if-eqz v6, :cond_3

    .line 1233
    iget-boolean v7, v6, La/A;->h:Z

    if-eqz v7, :cond_3

    iget-boolean v7, v6, La/A;->g:Z

    if-nez v7, :cond_4

    goto :goto_0

    .line 1236
    :cond_4
    iget v7, v6, La/A;->k:I

    iget v8, v6, La/A;->i:I

    sub-int/2addr v7, v8

    .line 1237
    iget v8, v6, La/A;->l:I

    iget v9, v6, La/A;->j:I

    sub-int/2addr v8, v9

    const/16 v9, 0x8

    if-le v7, v9, :cond_3

    if-gt v8, v9, :cond_5

    goto :goto_0

    :cond_5
    const/16 v9, 0x3c

    if-gt v7, v9, :cond_3

    if-le v8, v9, :cond_6

    goto :goto_0

    .line 1245
    :cond_6
    invoke-virtual {v6}, La/A;->a()I

    move-result v9

    .line 1246
    invoke-virtual {v6}, La/A;->b()I

    move-result v10

    if-lez v9, :cond_3

    if-lez v10, :cond_3

    if-lt v9, v1, :cond_3

    if-gt v9, p1, :cond_3

    if-lt v10, v3, :cond_3

    if-le v10, p2, :cond_7

    goto :goto_0

    .line 1251
    :cond_7
    invoke-virtual {v6}, La/A;->e()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_8

    invoke-virtual {v6}, La/A;->e()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    goto :goto_1

    :cond_8
    const-string v9, ""

    .line 1252
    :goto_1
    const-string v10, "close"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_3

    const-string v10, "skip"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_3

    const-string v10, "dismiss"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_3

    const-string v10, "exit"

    .line 1253
    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_3

    const-string v10, "left_button"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_9

    goto :goto_0

    .line 1259
    :cond_9
    invoke-virtual {v6}, La/A;->d()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, La/m;->ak(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_3

    invoke-static {p0, v6}, Lcom/dualcore/teracookie/Automation;->containsStoreLabel(Ljava/util/List;La/A;)Z

    move-result v9

    if-eqz v9, :cond_a

    goto/16 :goto_0

    :cond_a
    mul-int/2addr v7, v8

    if-eqz v0, :cond_b

    if-ge v7, v5, :cond_3

    :cond_b
    move-object v0, v6

    move v5, v7

    goto/16 :goto_0

    :cond_c
    if-eqz v0, :cond_d

    .line 1269
    sget p0, Lcom/dualcore/teracookie/Automation;->mediaAdvanceTaps:I

    add-int/2addr p0, v2

    sput p0, Lcom/dualcore/teracookie/Automation;->mediaAdvanceTaps:I

    :cond_d
    :goto_2
    return-object v0
.end method

.method public static findTopLeftStoreBadge(Ljava/util/List;II)La/A;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;II)",
            "La/A;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    .line 952
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    if-lez p1, :cond_8

    if-gtz p2, :cond_0

    goto/16 :goto_1

    :cond_0
    mul-int/lit8 v1, p1, 0x2d

    .line 955
    div-int/lit8 v1, v1, 0x64

    mul-int/lit8 v2, p2, 0x16

    .line 956
    div-int/lit8 v2, v2, 0x64

    .line 958
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_1

    .line 959
    iget-boolean v4, v3, La/A;->h:Z

    if-eqz v4, :cond_1

    iget-boolean v4, v3, La/A;->g:Z

    if-nez v4, :cond_2

    goto :goto_0

    .line 962
    :cond_2
    invoke-virtual {v3}, La/A;->a()I

    move-result v4

    .line 963
    invoke-virtual {v3}, La/A;->b()I

    move-result v5

    if-lez v4, :cond_1

    if-lez v5, :cond_1

    if-gt v4, v1, :cond_1

    if-le v5, v2, :cond_3

    goto :goto_0

    .line 967
    :cond_3
    invoke-virtual {v3}, La/A;->f()I

    move-result v4

    if-lez v4, :cond_1

    invoke-virtual {v3}, La/A;->c()I

    move-result v4

    if-gtz v4, :cond_4

    goto :goto_0

    .line 972
    :cond_4
    invoke-virtual {v3}, La/A;->f()I

    move-result v4

    div-int/lit8 v5, p1, 0x2

    if-gt v4, v5, :cond_1

    invoke-virtual {v3}, La/A;->c()I

    move-result v4

    div-int/lit8 v5, p2, 0x5

    if-le v4, v5, :cond_5

    goto :goto_0

    .line 975
    :cond_5
    invoke-virtual {v3}, La/A;->d()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, La/m;->ak(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6

    goto :goto_0

    :cond_6
    if-eqz v0, :cond_7

    .line 978
    invoke-virtual {v3}, La/A;->c()I

    move-result v4

    invoke-virtual {v0}, La/A;->c()I

    move-result v5

    if-ge v4, v5, :cond_1

    :cond_7
    move-object v0, v3

    goto :goto_0

    :cond_8
    :goto_1
    return-object v0
.end method

.method public static findTopRightAdvance(Ljava/util/List;II)La/A;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;II)",
            "La/A;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_11

    .line 1015
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_11

    if-lez p1, :cond_11

    if-gtz p2, :cond_0

    goto/16 :goto_5

    .line 1018
    :cond_0
    sget-wide v1, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    invoke-static {v1, v2}, Lcom/dualcore/teracookie/Automation;->mayCloseNow(J)Z

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    .line 1021
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->hasPangleContainer(Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_2

    return-object v0

    :cond_2
    mul-int/lit8 v1, p1, 0xc

    .line 1024
    div-int/lit8 v1, v1, 0x64

    sub-int v1, p1, v1

    mul-int/lit8 v2, p2, 0xf

    .line 1025
    div-int/lit8 v2, v2, 0x64

    .line 1028
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, -0x1

    :cond_3
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v6, ""

    if-eqz v5, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La/A;

    if-eqz v5, :cond_3

    .line 1029
    iget-boolean v7, v5, La/A;->h:Z

    if-nez v7, :cond_4

    goto :goto_0

    .line 1032
    :cond_4
    iget-object v7, v5, La/A;->c:Ljava/lang/String;

    if-nez v7, :cond_5

    goto :goto_1

    :cond_5
    iget-object v6, v5, La/A;->c:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 1033
    :goto_1
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_6

    goto :goto_0

    .line 1036
    :cond_6
    invoke-static {v5}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_7

    goto :goto_0

    .line 1039
    :cond_7
    iget v6, v5, La/A;->k:I

    iget v7, v5, La/A;->i:I

    sub-int/2addr v6, v7

    .line 1040
    iget v7, v5, La/A;->l:I

    iget v8, v5, La/A;->j:I

    sub-int/2addr v7, v8

    mul-int/lit8 v8, p1, 0x32

    .line 1045
    div-int/lit16 v8, v8, 0x3e8

    const/16 v9, 0xa

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    if-lt v6, v8, :cond_3

    if-lt v7, v8, :cond_3

    .line 1046
    div-int/lit8 v8, p1, 0x4

    if-gt v6, v8, :cond_3

    mul-int/lit8 v8, p2, 0x5a

    div-int/lit16 v8, v8, 0x3e8

    if-le v7, v8, :cond_8

    goto :goto_0

    .line 1050
    :cond_8
    invoke-virtual {v5}, La/A;->a()I

    move-result v8

    .line 1051
    invoke-virtual {v5}, La/A;->b()I

    move-result v9

    if-lt v8, v1, :cond_3

    if-gt v9, v2, :cond_3

    if-lez v8, :cond_3

    if-gtz v9, :cond_9

    goto :goto_0

    :cond_9
    mul-int/2addr v6, v7

    if-le v6, v4, :cond_3

    move-object v0, v5

    move v4, v6

    goto :goto_0

    :cond_a
    if-nez v0, :cond_11

    .line 1066
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->pangleDiagnosticDue()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 1068
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1069
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p2, 0x0

    :cond_b
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_10

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_b

    .line 1070
    iget-boolean v4, v3, La/A;->h:Z

    if-nez v4, :cond_c

    goto :goto_2

    .line 1073
    :cond_c
    iget v4, v3, La/A;->k:I

    iget v5, v3, La/A;->i:I

    sub-int/2addr v4, v5

    .line 1074
    iget v5, v3, La/A;->l:I

    iget v7, v3, La/A;->j:I

    sub-int/2addr v5, v7

    .line 1075
    invoke-virtual {v3}, La/A;->a()I

    move-result v7

    .line 1076
    invoke-virtual {v3}, La/A;->b()I

    move-result v8

    if-lt v7, v1, :cond_b

    if-gt v8, v2, :cond_b

    const/16 v9, 0x14

    if-lt v4, v9, :cond_b

    if-ge v5, v9, :cond_d

    goto :goto_2

    :cond_d
    add-int/lit8 p2, p2, 0x1

    .line 1081
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    const/16 v10, 0xdc

    if-ge v9, v10, :cond_b

    .line 1082
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-nez v9, :cond_e

    move-object v9, v6

    goto :goto_3

    :cond_e
    const-string v9, ";"

    :goto_3
    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1083
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "x"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "@"

    .line 1084
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " id="

    .line 1085
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v3, La/A;->c:Ljava/lang/String;

    if-nez v4, :cond_f

    move-object v3, v6

    goto :goto_4

    :cond_f
    iget-object v3, v3, La/A;->c:Ljava/lang/String;

    :goto_4
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 1088
    :cond_10
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "event advance_scan_miss {\"topRight\":"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ",\"gate\":"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v1, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    .line 1090
    invoke-static {v1, v2}, Lcom/dualcore/teracookie/Automation;->mayCloseNow(J)Z

    move-result p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, ",\"budget\":"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1091
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->advancePageBudgetLeft()Z

    move-result p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, ",\"nodes\":\""

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "\"}"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1088
    const-string p1, "TBHelper"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_11
    :goto_5
    return-object v0
.end method

.method public static findTopRightClose(Ljava/util/List;II)La/A;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;II)",
            "La/A;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    if-lez p1, :cond_5

    if-gtz p2, :cond_0

    goto :goto_1

    .line 1409
    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->findPangleCloseNode(Ljava/util/List;)La/A;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    mul-int/lit8 v1, p1, 0x4b

    .line 1415
    div-int/lit8 v1, v1, 0x64

    mul-int/lit8 v2, p2, 0x19

    .line 1416
    div-int/lit8 v2, v2, 0x64

    .line 1417
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const v3, 0x7fffffff

    :cond_2
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/A;

    if-eqz v4, :cond_2

    .line 1418
    iget-boolean v5, v4, La/A;->h:Z

    if-nez v5, :cond_3

    goto :goto_0

    .line 1421
    :cond_3
    iget v5, v4, La/A;->i:I

    iget v6, v4, La/A;->k:I

    add-int/2addr v5, v6

    div-int/lit8 v5, v5, 0x2

    .line 1422
    iget v6, v4, La/A;->j:I

    iget v7, v4, La/A;->l:I

    add-int/2addr v6, v7

    div-int/lit8 v6, v6, 0x2

    .line 1423
    iget v7, v4, La/A;->k:I

    iget v8, v4, La/A;->i:I

    sub-int/2addr v7, v8

    .line 1424
    iget v8, v4, La/A;->l:I

    iget v9, v4, La/A;->j:I

    sub-int/2addr v8, v9

    mul-int/lit8 v9, p1, 0x23

    .line 1428
    div-int/lit16 v9, v9, 0x3e8

    const/16 v10, 0xa

    invoke-static {v10, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    if-lt v5, v1, :cond_2

    if-gt v6, v2, :cond_2

    if-lt v7, v9, :cond_2

    if-lt v8, v9, :cond_2

    .line 1429
    div-int/lit8 v5, p1, 0x2

    if-gt v7, v5, :cond_2

    div-int/lit8 v5, p2, 0x5

    if-le v8, v5, :cond_4

    goto :goto_0

    :cond_4
    mul-int/2addr v7, v8

    if-ge v7, v3, :cond_2

    move-object v0, v4

    move v3, v7

    goto :goto_0

    :cond_5
    :goto_1
    return-object v0
.end method

.method public static forceStopHost(Ljava/lang/Object;)Z
    .locals 14

    .line 5070
    const-string v0, "}"

    const-string v1, "host_force_stop_failed"

    .line 0
    const-string v2, "event host_force_stop_relaunched {\"ready\":"

    const-string v3, "event host_force_stopped {\"stopped\":"

    const-string v4, "event host_force_stop_tapped {\"x\":"

    .line 5070
    instance-of v5, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v6, 0x0

    if-nez v5, :cond_0

    return v6

    .line 5073
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 5075
    :try_start_0
    new-instance v5, Landroid/content/Intent;

    const-string v7, "android.settings.APPLICATION_DETAILS_SETTINGS"

    const-string v8, "package:com.dubox.drive"

    .line 5076
    invoke-static {v8}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    invoke-direct {v5, v7, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v7, 0x10000000

    .line 5077
    invoke-virtual {v5, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const v7, 0x8000

    .line 5078
    invoke-virtual {v5, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 5079
    invoke-virtual {p0, v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->startActivity(Landroid/content/Intent;)V

    const-wide/16 v7, 0x3a98

    .line 5080
    invoke-static {p0, v7, v8}, Lcom/dualcore/teracookie/Automation;->awaitSettingsOpen(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z

    move-result v5

    if-nez v5, :cond_1

    .line 5081
    const-string p0, "app info did not open"

    invoke-static {v1, p0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    return v6

    .line 5088
    :cond_1
    new-instance v5, Lcom/dualcore/teracookie/Automation$9;

    invoke-direct {v5, p0}, Lcom/dualcore/teracookie/Automation$9;-><init>(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-wide/16 v7, 0x96

    const-wide/16 v9, 0x5dc

    invoke-static {v9, v10, v7, v8, v5}, Lcom/dualcore/teracookie/Automation;->awaitCondition(JJLcom/dualcore/teracookie/Automation$Condition;)Z

    .line 5094
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->findForceStopButton(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/A;

    move-result-object v5

    if-nez v5, :cond_2

    .line 5096
    const-string v0, "force stop button not found"

    invoke-static {v1, v0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 5097
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveSettings(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    return v6

    .line 5101
    :cond_2
    iget-boolean v9, v5, La/A;->g:Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v10, 0x1

    const-string v11, "TBHelper"

    if-nez v9, :cond_3

    .line 5102
    :try_start_1
    const-string v0, "event host_force_stop_not_needed {}"

    invoke-static {v11, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5103
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveSettings(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    return v10

    .line 5106
    :cond_3
    invoke-static {p0, v5}, Lcom/dualcore/teracookie/Automation;->tapNodeOrBlind(Lcom/dualcore/teracookie/RewardAccessibilityService;La/A;)Z

    .line 5107
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 5108
    invoke-virtual {v5}, La/A;->a()I

    move-result v4

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",\"y\":"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, La/A;->b()I

    move-result v4

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 5107
    invoke-static {v11, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5112
    new-instance v4, Lcom/dualcore/teracookie/Automation$10;

    invoke-direct {v4, p0}, Lcom/dualcore/teracookie/Automation$10;-><init>(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-wide/16 v12, 0xfa0

    invoke-static {v12, v13, v7, v8, v4}, Lcom/dualcore/teracookie/Automation;->awaitCondition(JJLcom/dualcore/teracookie/Automation$Condition;)Z

    .line 5118
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->findForceStopConfirm(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/A;

    move-result-object v4

    if-nez v4, :cond_4

    .line 5120
    const-string v0, "confirm button not found"

    invoke-static {v1, v0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 5121
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveSettings(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    return v6

    .line 5124
    :cond_4
    invoke-static {p0, v4}, Lcom/dualcore/teracookie/Automation;->tapNodeOrBlind(Lcom/dualcore/teracookie/RewardAccessibilityService;La/A;)Z

    .line 5127
    new-instance v4, Lcom/dualcore/teracookie/Automation$11;

    invoke-direct {v4, p0}, Lcom/dualcore/teracookie/Automation$11;-><init>(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-wide/16 v12, 0x9c4

    invoke-static {v12, v13, v7, v8, v4}, Lcom/dualcore/teracookie/Automation;->awaitCondition(JJLcom/dualcore/teracookie/Automation$Condition;)Z

    .line 5135
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->findForceStopButton(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/A;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 5136
    iget-boolean v4, v4, La/A;->g:Z

    if-nez v4, :cond_5

    move v4, v10

    goto :goto_0

    :cond_5
    move v4, v6

    .line 5137
    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v11, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5139
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveSettings(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    .line 5140
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 5141
    invoke-static {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->s(Landroid/content/Context;)Z

    .line 5146
    :cond_6
    new-instance v3, Lcom/dualcore/teracookie/Automation$12;

    invoke-direct {v3, p0}, Lcom/dualcore/teracookie/Automation$12;-><init>(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-wide/16 v12, 0x4b0

    invoke-static {v12, v13, v7, v8, v3}, Lcom/dualcore/teracookie/Automation;->awaitCondition(JJLcom/dualcore/teracookie/Automation$Condition;)Z

    const-wide/16 v7, 0x61a8

    .line 5151
    invoke-static {p0, v7, v8}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z

    move-result p0

    .line 5152
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz v4, :cond_7

    if-eqz p0, :cond_7

    move v6, v10

    :cond_7
    return v6

    .line 5159
    :catch_0
    const-string p0, "exception"

    invoke-static {v1, p0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    return v6

    .line 5156
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v6
.end method

.method public static forceStopPackage(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 10

    const-string v0, "event store_force_stopped {\"stopped\":"

    const-string v1, "package:"

    .line 5000
    instance-of v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v3, 0x0

    if-eqz v2, :cond_7

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_1

    .line 5003
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 5005
    :try_start_0
    new-instance v2, Landroid/content/Intent;

    const-string v4, "android.settings.APPLICATION_DETAILS_SETTINGS"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 5006
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v2, v4, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v1, 0x10000000

    .line 5007
    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const v1, 0x8000

    .line 5008
    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 5009
    invoke-virtual {p0, v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->startActivity(Landroid/content/Intent;)V

    const-wide/16 v1, 0x2ee0

    .line 5010
    invoke-static {p0, v1, v2}, Lcom/dualcore/teracookie/Automation;->awaitSettingsOpen(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "store_force_stop_failed"

    if-nez v1, :cond_1

    .line 5011
    :try_start_1
    const-string p0, "app info did not open"

    invoke-static {v2, p0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    .line 5017
    :cond_1
    new-instance v1, Lcom/dualcore/teracookie/Automation$6;

    invoke-direct {v1, p0}, Lcom/dualcore/teracookie/Automation$6;-><init>(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-wide/16 v4, 0x4b0

    const-wide/16 v6, 0x96

    invoke-static {v4, v5, v6, v7, v1}, Lcom/dualcore/teracookie/Automation;->awaitCondition(JJLcom/dualcore/teracookie/Automation$Condition;)Z

    .line 5022
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->findForceStopButton(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/A;

    move-result-object v1

    if-nez v1, :cond_2

    .line 5024
    const-string p1, "force stop button not found"

    invoke-static {v2, p1}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 5025
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveSettings(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    return v3

    .line 5028
    :cond_2
    iget-boolean v2, v1, La/A;->g:Z
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v8, 0x1

    const-string v9, "TBHelper"

    if-nez v2, :cond_3

    .line 5029
    :try_start_2
    const-string p1, "event store_force_stop_not_needed {}"

    invoke-static {v9, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5030
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveSettings(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    return v8

    .line 5033
    :cond_3
    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->tapNodeOrBlind(Lcom/dualcore/teracookie/RewardAccessibilityService;La/A;)Z

    .line 5034
    new-instance v1, Lcom/dualcore/teracookie/Automation$7;

    invoke-direct {v1, p0}, Lcom/dualcore/teracookie/Automation$7;-><init>(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    invoke-static {v4, v5, v6, v7, v1}, Lcom/dualcore/teracookie/Automation;->awaitCondition(JJLcom/dualcore/teracookie/Automation$Condition;)Z

    .line 5039
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->findForceStopConfirm(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/A;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 5041
    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->tapNodeOrBlind(Lcom/dualcore/teracookie/RewardAccessibilityService;La/A;)Z

    .line 5042
    new-instance v1, Lcom/dualcore/teracookie/Automation$8;

    invoke-direct {v1, p0}, Lcom/dualcore/teracookie/Automation$8;-><init>(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-wide/16 v4, 0x5dc

    invoke-static {v4, v5, v6, v7, v1}, Lcom/dualcore/teracookie/Automation;->awaitCondition(JJLcom/dualcore/teracookie/Automation$Condition;)Z

    .line 5049
    :cond_4
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->findForceStopButton(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/A;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 5050
    iget-boolean v1, v1, La/A;->g:Z

    if-nez v1, :cond_5

    goto :goto_0

    :cond_5
    move v8, v3

    .line 5051
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ",\"package\":\""

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\"}"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v8, :cond_6

    .line 5054
    const-string v0, "com.android.vending"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 5057
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->noteStoreForceStopped()V

    .line 5059
    :cond_6
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveSettings(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    return v8

    :catch_0
    return v3

    .line 5062
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :cond_7
    :goto_1
    return v3
.end method

.method public static forceStopPlayStore(Ljava/lang/Object;)Z
    .locals 1

    .line 4985
    const-string v0, "com.android.vending"

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->forceStopPackage(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static fullEmailFor(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 7515
    :try_start_0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 7516
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 7517
    const-string v1, "storage_of_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/16 v1, 0xb

    .line 7520
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 7521
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->maskEmail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    return-object v0

    .line 7528
    :catch_0
    :cond_2
    const-string p0, ""

    return-object p0
.end method

.method public static glass(Landroid/content/Context;)I
    .locals 2

    .line 10899
    const-string v0, "tj_panel"

    const v1, 0x73ffffff

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private static goldFromNodes(Ljava/util/List;)J
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)J"
        }
    .end annotation

    const-wide/16 v0, 0x0

    if-nez p0, :cond_0

    return-wide v0

    .line 7044
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-eqz v2, :cond_1

    .line 7045
    iget-boolean v3, v2, La/A;->h:Z

    if-eqz v3, :cond_1

    const-string v3, "com.dubox.drive"

    iget-object v4, v2, La/A;->a:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    .line 7048
    :cond_2
    const-string v3, "my_gold_num"

    invoke-virtual {v2, v3}, La/A;->g(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_0

    .line 7051
    :cond_3
    sget-object v3, Lcom/dualcore/teracookie/Automation;->GOLD_NUM:Ljava/util/regex/Pattern;

    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 7052
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 p0, 0x1

    .line 7054
    :try_start_0
    invoke-virtual {v2, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    const-string v2, ","

    const-string v3, ""

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_4
    return-wide v0
.end method

.method private static goldKey(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 6865
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->rememberedAccount(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 6866
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "gold_seen"

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "gold_seen_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method static hasCornerCloseIcon(Ljava/util/List;II)Z
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;II)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    .line 9062
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    if-lez p1, :cond_8

    if-gtz p2, :cond_0

    goto/16 :goto_2

    .line 9067
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v1, v0

    move v2, v1

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_1

    .line 9068
    iget-boolean v5, v3, La/A;->h:Z

    if-nez v5, :cond_2

    goto :goto_0

    .line 9071
    :cond_2
    iget v5, v3, La/A;->k:I

    iget v6, v3, La/A;->i:I

    sub-int/2addr v5, v6

    .line 9072
    iget v6, v3, La/A;->l:I

    iget v7, v3, La/A;->j:I

    sub-int/2addr v6, v7

    if-lez v5, :cond_1

    if-gtz v6, :cond_3

    goto :goto_0

    .line 9076
    :cond_3
    iget v7, v3, La/A;->i:I

    iget v8, v3, La/A;->k:I

    add-int/2addr v7, v8

    div-int/lit8 v7, v7, 0x2

    .line 9077
    iget v8, v3, La/A;->j:I

    iget v9, v3, La/A;->l:I

    add-int/2addr v8, v9

    div-int/lit8 v8, v8, 0x2

    mul-int/lit8 v9, p1, 0x13

    .line 9079
    div-int/lit8 v9, v9, 0x64

    if-gt v7, v9, :cond_1

    mul-int/lit8 v7, p2, 0xb

    div-int/lit8 v7, v7, 0x64

    if-le v8, v7, :cond_4

    goto :goto_0

    .line 9082
    :cond_4
    iget-object v7, v3, La/A;->b:Ljava/lang/String;

    if-nez v7, :cond_5

    const-string v3, ""

    goto :goto_1

    :cond_5
    iget-object v3, v3, La/A;->b:Ljava/lang/String;

    .line 9084
    :goto_1
    const-string v7, "Image"

    invoke-virtual {v3, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    const/16 v9, 0x3c

    if-eqz v7, :cond_6

    if-gt v5, v9, :cond_6

    if-gt v6, v9, :cond_6

    mul-int/lit8 v7, p2, 0x3a

    div-int/lit16 v7, v7, 0x3e8

    if-lt v8, v7, :cond_6

    move v1, v4

    goto :goto_0

    .line 9088
    :cond_6
    const-string v7, "View"

    invoke-virtual {v3, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    if-lt v5, v9, :cond_1

    const/16 v3, 0xa0

    if-gt v5, v3, :cond_1

    const/16 v3, 0x5a

    if-lt v6, v3, :cond_1

    const/16 v3, 0xc8

    if-gt v6, v3, :cond_1

    move v2, v4

    goto :goto_0

    :cond_7
    if-eqz v1, :cond_8

    if-eqz v2, :cond_8

    move v0, v4

    :cond_8
    :goto_2
    return v0
.end method

.method private static hasEmailMapping(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    .line 10834
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 10838
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 10839
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "acct_of_"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 10840
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    :catch_0
    :cond_2
    :goto_0
    return v0
.end method

.method private static hasForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 10422
    invoke-virtual {p0, p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->readForeignWindow(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return p1

    .line 10426
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/A;

    if-eqz v0, :cond_1

    .line 10427
    iget-boolean v1, v0, La/A;->h:Z

    if-eqz v1, :cond_1

    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    return p1
.end method

.method private static hasForeignLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 8667
    invoke-virtual {p0, p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->readForeignWindow(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return p1

    .line 8671
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/A;

    if-eqz v0, :cond_1

    .line 8672
    iget-boolean v1, v0, La/A;->h:Z

    if-eqz v1, :cond_1

    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    return p1
.end method

.method private static hasLiveProgressCounterOnScreen(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 516
    :cond_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object p0

    :goto_0
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    .line 517
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    .line 520
    :cond_1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_2

    .line 521
    iget-boolean v2, v1, La/A;->h:Z

    if-eqz v2, :cond_2

    const-string v2, "com.dubox.drive"

    iget-object v3, v1, La/A;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_1

    .line 524
    :cond_3
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v1

    .line 525
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    const/16 v2, 0x2f

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_4

    goto :goto_1

    .line 528
    :cond_4
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->parseProgress(Ljava/lang/String;)[I

    move-result-object v1

    if-eqz v1, :cond_2

    const/4 v2, 0x1

    .line 529
    aget v1, v1, v2

    if-lez v1, :cond_2

    const/16 v3, 0xc8

    if-ge v1, v3, :cond_2

    return v2

    :cond_5
    :goto_2
    return v0
.end method

.method public static hasPangleContainer(Ljava/util/List;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1446
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_1

    .line 1447
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    if-nez v2, :cond_2

    goto :goto_0

    .line 1450
    :cond_2
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    const-string v3, "tt_video_reward_container"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    const-string v3, "tt_full_reward_video_loading"

    .line 1451
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v1, v1, La/A;->c:Ljava/lang/String;

    const-string v2, "tt_video_ad_close_layout"

    .line 1452
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1456
    :cond_3
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->markPangleAdSeen()V

    const/4 p0, 0x1

    return p0

    :cond_4
    return v0
.end method

.method static hasRewardCountdown(Ljava/util/List;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 2106
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_1

    .line 2107
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_2

    goto :goto_0

    .line 2110
    :cond_2
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 2111
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    .line 2114
    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    .line 2115
    const-string v3, "left to be rewarded"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_6

    const-string v3, "watch the entire video"

    .line 2116
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v3, "you will not be rewarded"

    .line 2117
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v3, "have been rewarded"

    .line 2118
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_1

    .line 2141
    :cond_4
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 2142
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->isNumericCountdown(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 2145
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->markRewardCountdownSeen()V

    return v4

    .line 2148
    :cond_5
    const-string v2, "\ucd08"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x6

    if-gt v1, v2, :cond_1

    .line 2149
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->markRewardCountdownSeen()V

    return v4

    .line 2124
    :cond_6
    :goto_1
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->markRewardCountdownSeen()V

    return v4

    :cond_7
    return v0
.end method

.method private static hasSettingsNode(Ljava/util/List;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    .line 5491
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/A;

    if-eqz v0, :cond_0

    .line 5492
    iget-object v0, v0, La/A;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->isSettingsPackage(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static hasTopRightCloseIcon(Ljava/util/List;II)Z
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;II)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    .line 8972
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    if-lez p1, :cond_8

    if-gtz p2, :cond_0

    goto/16 :goto_2

    .line 8977
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v1, v0

    move v2, v1

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_1

    .line 8978
    iget-boolean v5, v3, La/A;->h:Z

    if-nez v5, :cond_2

    goto :goto_0

    .line 8981
    :cond_2
    iget v5, v3, La/A;->k:I

    iget v6, v3, La/A;->i:I

    sub-int/2addr v5, v6

    .line 8982
    iget v6, v3, La/A;->l:I

    iget v7, v3, La/A;->j:I

    sub-int/2addr v6, v7

    if-lez v5, :cond_1

    if-gtz v6, :cond_3

    goto :goto_0

    .line 8986
    :cond_3
    iget v7, v3, La/A;->i:I

    iget v8, v3, La/A;->k:I

    add-int/2addr v7, v8

    div-int/lit8 v7, v7, 0x2

    .line 8987
    iget v8, v3, La/A;->j:I

    iget v9, v3, La/A;->l:I

    add-int/2addr v8, v9

    div-int/lit8 v8, v8, 0x2

    mul-int/lit8 v9, p1, 0x51

    .line 8989
    div-int/lit8 v9, v9, 0x64

    if-lt v7, v9, :cond_1

    if-gt v7, p1, :cond_1

    mul-int/lit8 v7, p2, 0xd

    div-int/lit8 v7, v7, 0x64

    if-le v8, v7, :cond_4

    goto :goto_0

    .line 8992
    :cond_4
    iget-object v7, v3, La/A;->b:Ljava/lang/String;

    if-nez v7, :cond_5

    const-string v3, ""

    goto :goto_1

    :cond_5
    iget-object v3, v3, La/A;->b:Ljava/lang/String;

    .line 8993
    :goto_1
    const-string v7, "Image"

    invoke-virtual {v3, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    const/16 v8, 0x46

    if-eqz v7, :cond_6

    if-gt v5, v8, :cond_6

    if-gt v6, v8, :cond_6

    move v1, v4

    goto :goto_0

    .line 8995
    :cond_6
    const-string v7, "View"

    invoke-virtual {v3, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    if-lt v5, v8, :cond_1

    const/16 v3, 0xc8

    if-gt v5, v3, :cond_1

    const/16 v3, 0x50

    if-lt v6, v3, :cond_1

    const/16 v3, 0xdc

    if-gt v6, v3, :cond_1

    move v2, v4

    goto :goto_0

    :cond_7
    if-eqz v1, :cond_8

    if-eqz v2, :cond_8

    move v0, v4

    :cond_8
    :goto_2
    return v0
.end method

.method public static hasVerifiedMBridgePlayableSkip(Ljava/util/List;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const-wide/16 v0, 0x0

    const/4 v2, 0x1

    if-eqz p0, :cond_2

    .line 2008
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_0

    .line 2009
    iget-boolean v4, v3, La/A;->h:Z

    if-eqz v4, :cond_0

    const-string v4, "com.dubox.drive"

    iget-object v5, v3, La/A;->a:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "m-playable-skip"

    iget-object v3, v3, La/A;->c:Ljava/lang/String;

    .line 2010
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2011
    sget-boolean p0, Lcom/dualcore/teracookie/Automation;->mbridgePlayableSkipSeenThisAd:Z

    if-nez p0, :cond_1

    .line 2012
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentAdElapsedMs()J

    move-result-wide v3

    cmp-long p0, v3, v0

    if-ltz p0, :cond_1

    .line 2014
    :try_start_0
    const-string p0, "TBHelper"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "event mbridge_skip_per_ad_guard_armed {\"ageMs\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2016
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentAdElapsedMs()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2014
    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2021
    :catch_0
    :cond_1
    sput-boolean v2, Lcom/dualcore/teracookie/Automation;->mbridgePlayableSkipSeenThisAd:Z

    return v2

    .line 2026
    :cond_2
    sget-boolean p0, Lcom/dualcore/teracookie/Automation;->mbridgePlayableSkipSeenThisAd:Z

    if-eqz p0, :cond_3

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentAdElapsedMs()J

    move-result-wide v3

    cmp-long p0, v3, v0

    if-ltz p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    :goto_0
    return v2
.end method

.method private static hhmm(J)Ljava/lang/String;
    .locals 5

    .line 7940
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 7941
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 p0, 0xb

    .line 7942
    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    const/16 p1, 0xc

    .line 7943
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    .line 7944
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "0"

    const-string v2, ""

    const/16 v3, 0xa

    new-instance v4, Ljava/lang/StringBuilder;

    if-ge p0, v3, :cond_0

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ":"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance p0, Ljava/lang/StringBuilder;

    if-ge p1, v3, :cond_1

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_1
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static hide(Landroid/widget/TextView;)V
    .locals 1

    if-eqz p0, :cond_0

    const/16 v0, 0x8

    .line 11870
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public static hideAdFamilyLabel()V
    .locals 4

    .line 2856
    sget-object v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    .line 2857
    sget-object v1, Lcom/dualcore/teracookie/Automation;->adFamilyLabelWindow:Landroid/view/WindowManager;

    const/4 v2, 0x0

    .line 2858
    sput-object v2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    .line 2859
    sput-object v2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelWindow:Landroid/view/WindowManager;

    const/4 v2, 0x0

    .line 2860
    sput-boolean v2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelRequested:Z

    .line 2861
    const-string v2, ""

    sput-object v2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    .line 2862
    sput-object v2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;

    if-eqz v0, :cond_1

    if-nez v1, :cond_0

    goto :goto_0

    .line 2867
    :cond_0
    :try_start_0
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lcom/dualcore/teracookie/Automation$4;

    invoke-direct {v3, v1, v0}, Lcom/dualcore/teracookie/Automation$4;-><init>(Landroid/view/WindowManager;Landroid/view/View;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method

.method public static hideTouchMarkerAfterDelay()V
    .locals 4

    .line 3070
    :try_start_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/dualcore/teracookie/Automation$5;

    invoke-direct {v1}, Lcom/dualcore/teracookie/Automation$5;-><init>()V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static homeMarkersVisible(Ljava/util/List;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 6315
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_1

    .line 6316
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_2

    goto :goto_0

    .line 6319
    :cond_2
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    const/4 v3, 0x1

    if-eqz v2, :cond_4

    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    const-string v4, "/llTabHome"

    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    const-string v4, "/tv_search_bar"

    .line 6320
    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    :cond_3
    return v3

    .line 6323
    :cond_4
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v1

    .line 6324
    const-string v2, "TeraBox \ub0b4"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "\uc0ac\uc6a9\ub41c \uacf5\uac04"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_5
    return v3

    :cond_6
    return v0
.end method

.method public static identifyAccount(Ljava/lang/Object;)V
    .locals 1

    .line 7367
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v0, :cond_0

    return-void

    .line 7370
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 7374
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->backfillAccountPairings(Landroid/content/Context;)V

    const/4 v0, 0x4

    .line 7375
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->readAccountId(Lcom/dualcore/teracookie/RewardAccessibilityService;I)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 7382
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    const/16 v0, 0x8

    .line 7383
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->readAccountId(Lcom/dualcore/teracookie/RewardAccessibilityService;I)Z

    move-result p0

    if-eqz p0, :cond_2

    return-void

    .line 7386
    :cond_2
    const-string p0, "TBHelper"

    const-string v0, "event account_not_identified {}"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static inertSurfaceKind(Ljava/util/List;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const/16 v0, 0x438

    const/16 v1, 0x960

    .line 8878
    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->inertSurfaceKind(Ljava/util/List;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static inertSurfaceKind(Ljava/util/List;II)Ljava/lang/String;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;II)",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_10

    .line 8883
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_6

    .line 8891
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/dualcore/teracookie/Automation;->hasCornerCloseIcon(Ljava/util/List;II)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 8892
    const-string p0, "corner_x"

    return-object p0

    .line 8897
    :cond_1
    invoke-static {p0, p1, p2}, Lcom/dualcore/teracookie/Automation;->hasTopRightCloseIcon(Ljava/util/List;II)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 8898
    const-string p0, "top_right_x"

    return-object p0

    .line 8902
    :cond_2
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, 0x0

    move v1, p1

    move-object p2, v0

    :cond_3
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "preloader"

    if-eqz v2, :cond_e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-eqz v2, :cond_3

    .line 8903
    iget-boolean v4, v2, La/A;->h:Z

    if-nez v4, :cond_4

    goto :goto_0

    .line 8906
    :cond_4
    iget-object v4, v2, La/A;->b:Ljava/lang/String;

    const-string v5, ""

    if-nez v4, :cond_5

    move-object v4, v5

    goto :goto_1

    :cond_5
    iget-object v4, v2, La/A;->b:Ljava/lang/String;

    .line 8907
    :goto_1
    iget-object v6, v2, La/A;->c:Ljava/lang/String;

    if-nez v6, :cond_6

    goto :goto_2

    :cond_6
    iget-object v5, v2, La/A;->c:Ljava/lang/String;

    .line 8909
    :goto_2
    const-string v6, "WebView"

    invoke-virtual {v4, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_7

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_7

    move v6, v7

    goto :goto_3

    :cond_7
    move v6, p1

    .line 8914
    :goto_3
    const-string v8, "mbridge_vfpv"

    invoke-virtual {v5, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    .line 8918
    const-string v9, "tt_video_reward_container"

    invoke-virtual {v5, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    .line 8924
    const-string v10, "mbridge_sound_switch"

    invoke-virtual {v5, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_9

    const-string v10, "mbridge_top_control"

    .line 8925
    invoke-virtual {v5, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_9

    const-string v10, "TextView"

    .line 8926
    invoke-virtual {v4, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_9

    const-string v10, "ImageView"

    .line 8927
    invoke-virtual {v4, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_9

    const-string v10, "Image"

    .line 8928
    invoke-virtual {v4, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    goto :goto_4

    :cond_8
    move v7, p1

    .line 8933
    :cond_9
    :goto_4
    const-string v4, "mlc_pre_loader"

    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v6, :cond_a

    if-nez p2, :cond_a

    .line 8935
    const-string p2, "webview"

    goto :goto_5

    :cond_a
    if-eqz v8, :cond_b

    if-nez p2, :cond_b

    .line 8937
    const-string p2, "mbridge"

    goto :goto_5

    :cond_b
    if-eqz v9, :cond_c

    if-nez p2, :cond_c

    .line 8939
    const-string p2, "pangle"

    goto :goto_5

    :cond_c
    if-eqz v4, :cond_d

    if-nez p2, :cond_d

    move-object p2, v3

    .line 8943
    :cond_d
    :goto_5
    iget-boolean v2, v2, La/A;->f:Z

    if-eqz v2, :cond_3

    add-int/lit8 v1, v1, 0x1

    if-nez v6, :cond_3

    if-nez v8, :cond_3

    if-nez v9, :cond_3

    if-nez v7, :cond_3

    return-object v0

    .line 8953
    :cond_e
    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f

    return-object p2

    :cond_f
    if-lez v1, :cond_10

    move-object v0, p2

    :cond_10
    :goto_6
    return-object v0
.end method

.method static isAccountSwitchChanged(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 9561
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 9564
    :cond_0
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 p1, 0x1

    if-nez p0, :cond_1

    return p1

    :cond_1
    if-eqz p2, :cond_2

    .line 9567
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_2

    if-nez p3, :cond_2

    move v0, p1

    :cond_2
    :goto_0
    return v0
.end method

.method static isAdEndCard(Ljava/util/List;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    .line 4112
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 4116
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v1, v0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-eqz v2, :cond_1

    .line 4117
    iget-object v4, v2, La/A;->c:Ljava/lang/String;

    if-nez v4, :cond_2

    goto :goto_0

    .line 4120
    :cond_2
    iget-object v2, v2, La/A;->c:Ljava/lang/String;

    .line 4121
    const-string v4, "adxBox"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "adxImage"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "adxButton"

    .line 4122
    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    :cond_3
    add-int/lit8 v1, v1, 0x1

    :cond_4
    const/16 v4, 0x2f

    .line 4126
    invoke-virtual {v2, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    add-int/2addr v4, v3

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 4127
    const-string v3, "close"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    const-string v3, "close_button"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5

    const-string v3, "skip"

    .line 4128
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5

    const-string v3, "dismiss"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_5
    return v0

    :cond_6
    const/4 p0, 0x2

    if-lt v1, p0, :cond_7

    move v0, v3

    :cond_7
    :goto_1
    return v0
.end method

.method public static isAdTooYoungToReturn()Z
    .locals 8

    .line 2252
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const-string v1, "TBHelper"

    if-gtz v0, :cond_0

    .line 2253
    const-string v0, "event ad_return_guard {\"verdict\":\"no_start_time\"}"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0

    .line 2257
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 2258
    sget-wide v4, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    sub-long v6, v2, v4

    .line 2259
    invoke-static {v4, v5, v2, v3}, Lcom/dualcore/teracookie/AdTimingPolicy;->tooYoungToReturn(JJ)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2261
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "event ad_return_guard {\"verdict\":\"young\",\"watchedMs\":"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "}"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return v0
.end method

.method public static isAliCheckinEnabled(Landroid/content/Context;)Z
    .locals 2

    const/4 v0, 0x0

    .line 10242
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "ali_checkin"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return v0
.end method

.method static isBlankWebView(Ljava/util/List;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    .line 3990
    invoke-static {p0}, Lcom/dualcore/teracookie/ScreenClassifier;->blankWebView(Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method private static isClaimedLabel(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 603
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 604
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x18

    if-le v1, v2, :cond_1

    goto :goto_0

    .line 607
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 608
    const-string v2, "claimed"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "received"

    .line 609
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "\uc218\ub839\uc644\ub8cc"

    .line 610
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "\uc218\ub839 \uc644\ub8cc"

    .line 611
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "\ubc1b\uae30 \uc644\ub8cc"

    .line 612
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "\uc644\ub8cc"

    .line 613
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    const/4 v0, 0x1

    :cond_3
    :goto_0
    return v0
.end method

.method static isCompletedByClaimedTiers(IIZI)Z
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x3

    if-lt p3, v1, :cond_2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x5

    if-ge p1, p2, :cond_1

    const/16 p2, 0xc7

    if-lt p0, p2, :cond_2

    if-lt p1, v1, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    :goto_0
    return v0
.end method

.method static isDailyBenefitPanel(Ljava/util/List;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 8184
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v1, v0

    move v2, v1

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-nez v3, :cond_2

    goto :goto_0

    .line 8188
    :cond_2
    iget-object v5, v3, La/A;->c:Ljava/lang/String;

    if-nez v5, :cond_3

    const-string v5, ""

    goto :goto_1

    :cond_3
    iget-object v5, v3, La/A;->c:Ljava/lang/String;

    .line 8189
    :goto_1
    const-string v6, "/watch"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_4

    const-string v6, "/watch_process"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    :cond_4
    move v1, v4

    .line 8192
    :cond_5
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    .line 8193
    const-string v5, "\uc77c\uc77c \ud61c\ud0dd \uc81c\uacf5"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "\uc601\uc0c1 \uc2dc\uccad ("

    .line 8194
    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_6
    move v2, v4

    goto :goto_0

    :cond_7
    if-nez v1, :cond_8

    if-eqz v2, :cond_9

    if-eqz v1, :cond_9

    :cond_8
    move v0, v4

    :cond_9
    return v0
.end method

.method public static isDeadHtmlStage(Ljava/util/List;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    .line 3759
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    .line 3764
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v1, v0

    move v2, v1

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_1

    .line 3765
    iget-boolean v5, v3, La/A;->h:Z

    if-nez v5, :cond_2

    goto :goto_0

    .line 3768
    :cond_2
    iget-object v5, v3, La/A;->c:Ljava/lang/String;

    if-nez v5, :cond_3

    const-string v5, ""

    goto :goto_1

    :cond_3
    iget-object v5, v3, La/A;->c:Ljava/lang/String;

    .line 3769
    :goto_1
    const-string v6, "interactive-html-stage"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    move v1, v4

    .line 3772
    :cond_4
    iget-boolean v5, v3, La/A;->f:Z

    if-nez v5, :cond_6

    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_5

    goto :goto_2

    .line 3776
    :cond_5
    iget v5, v3, La/A;->k:I

    iget v6, v3, La/A;->i:I

    sub-int/2addr v5, v6

    .line 3777
    iget v6, v3, La/A;->l:I

    iget v7, v3, La/A;->j:I

    sub-int/2addr v6, v7

    const/16 v7, 0x28

    if-lt v5, v7, :cond_1

    const/16 v8, 0xc8

    if-gt v5, v8, :cond_1

    if-lt v6, v7, :cond_1

    if-gt v6, v8, :cond_1

    .line 3779
    invoke-virtual {v3}, La/A;->a()I

    move-result v5

    const/16 v6, 0x320

    if-le v5, v6, :cond_1

    invoke-virtual {v3}, La/A;->b()I

    move-result v3

    const/16 v5, 0x190

    if-ge v3, v5, :cond_1

    move v2, v4

    goto :goto_0

    :cond_6
    :goto_2
    return v0

    :cond_7
    if-eqz v1, :cond_8

    if-nez v2, :cond_8

    move v0, v4

    :cond_8
    :goto_3
    return v0
.end method

.method static isForbiddenAppInfoLabel(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 5283
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 5284
    sget-object v1, Lcom/dualcore/teracookie/Automation;->FORBIDDEN_LABELS:[Ljava/lang/String;

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 5285
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method static isForceStopButton(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 5301
    const-string v1, "/button4"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 5304
    :cond_0
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->isForbiddenAppInfoLabel(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    .line 5307
    :cond_1
    sget-object p0, Lcom/dualcore/teracookie/Automation;->FORCE_STOP_LABELS:[Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/dualcore/teracookie/Automation;->matchesDialogRow(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method public static isGoldCentreCheckIn(Ljava/util/List;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    .line 6341
    invoke-static {p0}, Lcom/dualcore/teracookie/ScreenClassifier;->goldCentreCheckIn(Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method public static isGoldExchangeCatalogue(Ljava/util/List;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    .line 555
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 560
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v1, v0

    move v2, v1

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_1

    .line 561
    iget-boolean v5, v3, La/A;->h:Z

    if-nez v5, :cond_2

    goto :goto_0

    .line 564
    :cond_2
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    .line 565
    const-string v5, "\uc0c1\ud488 \uad50\ud658"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    move v1, v4

    .line 568
    :cond_3
    const-string v5, "\ub098\uc758 Gold"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_4

    const-string v5, "Gold \uc218\ub839"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_4
    move v2, v4

    goto :goto_0

    :cond_5
    if-eqz v1, :cond_6

    if-eqz v2, :cond_6

    move v0, v4

    :cond_6
    :goto_1
    return v0
.end method

.method public static isHomeLauncherPackage(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 3812
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 3813
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 3816
    :cond_1
    const-string v1, "launcher"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_d

    const-string v1, ".launcher3"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "launcher3"

    .line 3817
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_1

    .line 3821
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v3, -0x1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v1, "com.miui.home"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v3, 0x9

    goto/16 :goto_0

    :sswitch_1
    const-string v1, "com.sec.android.app.launcher"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto/16 :goto_0

    :cond_4
    const/16 v3, 0x8

    goto/16 :goto_0

    :sswitch_2
    const-string v1, "com.google.android.apps.nexuslauncher"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v3, 0x7

    goto :goto_0

    :sswitch_3
    const-string v1, "com.bbk.launcher2"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_0

    :cond_6
    const/4 v3, 0x6

    goto :goto_0

    :sswitch_4
    const-string v1, "com.oppo.launcher"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto :goto_0

    :cond_7
    const/4 v3, 0x5

    goto :goto_0

    :sswitch_5
    const-string v1, "com.transsion.XOSLauncher"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto :goto_0

    :cond_8
    const/4 v3, 0x4

    goto :goto_0

    :sswitch_6
    const-string v1, "com.android.launcher3"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    goto :goto_0

    :cond_9
    const/4 v3, 0x3

    goto :goto_0

    :sswitch_7
    const-string v1, "com.android.launcher2"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    goto :goto_0

    :cond_a
    const/4 v3, 0x2

    goto :goto_0

    :sswitch_8
    const-string v1, "com.android.launcher"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b

    goto :goto_0

    :cond_b
    move v3, v2

    goto :goto_0

    :sswitch_9
    const-string v1, "com.huawei.android.launcher"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c

    goto :goto_0

    :cond_c
    move v3, v0

    :goto_0
    packed-switch v3, :pswitch_data_0

    return v0

    :cond_d
    :goto_1
    :pswitch_0
    return v2

    nop

    :sswitch_data_0
    .sparse-switch
        -0x79130007 -> :sswitch_9
        -0x646ef2f4 -> :sswitch_8
        -0x296f6b5a -> :sswitch_7
        -0x296f6b59 -> :sswitch_6
        -0xd38dfc2 -> :sswitch_5
        0x10ff481 -> :sswitch_4
        0x10ec40e2 -> :sswitch_3
        0x185e7faa -> :sswitch_2
        0x1f29c336 -> :sswitch_1
        0x7ce26eb0 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static isHostHomeDashboard(Ljava/util/List;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_c

    .line 3492
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    :cond_0
    move v1, v0

    move v2, v1

    .line 3501
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_a

    .line 3502
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_9

    .line 3503
    iget-boolean v4, v3, La/A;->h:Z

    if-nez v4, :cond_1

    goto :goto_2

    .line 3506
    :cond_1
    iget-object v3, v3, La/A;->c:Ljava/lang/String;

    if-eqz v3, :cond_9

    .line 3507
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_2

    .line 3510
    :cond_2
    const-string v4, "bg_statusbar"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 3512
    :cond_3
    const-string v4, "search_text_foreground"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_1

    .line 3514
    :cond_4
    const-string v4, "photoDecorate"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_1

    .line 3516
    :cond_5
    const-string v4, "rb_trans_btn"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_1

    .line 3518
    :cond_6
    const-string v4, "ivPremiumDiscount"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_1

    .line 3520
    :cond_7
    const-string v4, "layout_search"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_8

    goto :goto_1

    .line 3522
    :cond_8
    const-string v4, "search_background_id"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_9

    goto :goto_1

    :cond_9
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_a
    const/4 v1, 0x2

    if-lt v2, v1, :cond_b

    const/4 v0, 0x1

    .line 3529
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "event home_probe {\"markers\":"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",\"nodes\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3530
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ",\"home\":"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 3529
    const-string v1, "TBHelper"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    :goto_3
    return v0
.end method

.method public static isHostLoadingDialog(Ljava/util/List;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    .line 4691
    invoke-static {p0}, Lcom/dualcore/teracookie/ScreenClassifier;->hostLoadingDialog(Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method public static isHostedStorePage(Ljava/lang/Object;)Z
    .locals 5

    .line 3639
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 3642
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 3644
    const-string v0, "com.android.vending"

    iget-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 3647
    :cond_1
    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    const-string v2, ""

    if-nez v0, :cond_2

    move-object v0, v2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    .line 3648
    :goto_0
    const-string v3, "com.dubox.drive."

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    return v1

    .line 3651
    :cond_3
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->storeWasJustKilled()Z

    move-result v1

    .line 3659
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "event hosted_store_probe {\"foreground\":\""

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3660
    iget-object v4, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    if-nez v4, :cond_4

    goto :goto_1

    :cond_4
    iget-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    :goto_1
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\",\"window\":\""

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\",\"storeKilledRecently\":"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 3659
    const-string v0, "TBHelper"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public static isManualCheckPromoLabel(Ljava/lang/String;)Z
    .locals 1

    .line 2485
    const-string v0, "\ucde8\uc18c"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isMultiAccountEnabled(Landroid/content/Context;)Z
    .locals 2

    const/4 v0, 0x0

    .line 6477
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "multi_account"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return v0
.end method

.method static isNotRespondingText(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 8295
    :cond_0
    const-string v1, "\uc751\ub2f5\ud558\uc9c0 \uc54a\uc74c"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "isn\'t responding"

    .line 8296
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "keeps stopping"

    .line 8297
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method static isNumericCountdown(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 2161
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2162
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x6

    if-gt v1, v2, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 2165
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v2, v1, -0x1

    .line 2166
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x73

    if-eq v2, v3, :cond_2

    const/16 v3, 0x53

    if-eq v2, v3, :cond_2

    const v3, 0xcd08

    if-ne v2, v3, :cond_3

    :cond_2
    add-int/lit8 v1, v1, -0x1

    :cond_3
    if-lez v1, :cond_7

    const/4 v2, 0x4

    if-le v1, v2, :cond_4

    goto :goto_1

    :cond_4
    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_6

    .line 2174
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    move-result v3

    if-nez v3, :cond_5

    return v0

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_6
    const/4 p0, 0x1

    return p0

    :cond_7
    :goto_1
    return v0
.end method

.method public static isOwnWindowOnly(Ljava/util/List;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    .line 5827
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 5831
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v1, v0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-eqz v2, :cond_1

    .line 5832
    iget-boolean v3, v2, La/A;->h:Z

    if-eqz v3, :cond_1

    iget-object v3, v2, La/A;->a:Ljava/lang/String;

    if-nez v3, :cond_2

    goto :goto_0

    .line 5835
    :cond_2
    const-string v1, "com.dualcore.teracookie"

    iget-object v2, v2, La/A;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x1

    goto :goto_0

    :cond_3
    return v0

    :cond_4
    if-eqz v1, :cond_6

    .line 5846
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 5847
    sget-wide v4, Lcom/dualcore/teracookie/Automation;->lastOwnWindowLogAt:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0xbb8

    cmp-long p0, v4, v6

    if-ltz p0, :cond_5

    .line 5848
    sput-wide v2, Lcom/dualcore/teracookie/Automation;->lastOwnWindowLogAt:J

    .line 5850
    :try_start_0
    const-string p0, "TBHelper"

    const-string v0, "event own_window_ignored {}"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_5
    const-wide/16 v2, 0x1770

    .line 5866
    invoke-static {v2, v3}, Lcom/dualcore/teracookie/Automation;->waitForForeignWindow(J)V

    :cond_6
    return v1

    :cond_7
    :goto_1
    return v0
.end method

.method public static isPangleAdRecent()Z
    .locals 4

    .line 1396
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->pangleAdSeenAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 1397
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/dualcore/teracookie/Automation;->pangleAdSeenAt:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x493e0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isPangleLoadingScreen(Ljava/util/List;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    .line 3454
    invoke-static {p0}, Lcom/dualcore/teracookie/ScreenClassifier;->pangleLoading(Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method static isPromoDialogShowing(Ljava/util/List;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    .line 7985
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 7988
    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->homeMarkersVisible(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 7992
    :cond_1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_2

    .line 7993
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_3

    goto :goto_0

    .line 7996
    :cond_3
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v1

    .line 7997
    const-string v2, "\uc9c0\uae08 \ubcf4\uae30"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "\ud655\uc778"

    .line 7998
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "\uc9c0\uae08 \uc5f4\uae30"

    .line 7999
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_4
    const/4 v0, 0x1

    :cond_5
    :goto_1
    return v0
.end method

.method public static isRewardConfirmedScreen(Ljava/util/List;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    .line 8790
    invoke-static {p0}, Lcom/dualcore/teracookie/ScreenClassifier;->rewardConfirmed(Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method static isSettingsPackage(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 5177
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 5180
    :cond_0
    sget-object v1, Lcom/dualcore/teracookie/Automation;->SETTINGS_PACKAGES:[Ljava/lang/String;

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 5181
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v0
.end method

.method private static isSideMenuChrome(Ljava/lang/String;)Z
    .locals 6

    .line 11837
    const-string v4, "\uc0c1\uc704 \uacc4\uc815"

    const-string v5, "switch account"

    const-string v0, "\uacc4\uc815 \ubc14\uafb8\uae30"

    const-string v1, "\uc800\uc7a5 \uacf5\uac04 \uad00\ub9ac"

    const-string v2, "TeraBox"

    const-string v3, "Premium"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x1

    const/4 v4, 0x6

    if-ge v2, v4, :cond_2

    .line 11841
    aget-object v4, v0, v2

    .line 11842
    invoke-virtual {p0, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v3

    .line 11847
    :cond_2
    sget-object v0, Lcom/dualcore/teracookie/Automation;->STORAGE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, ".*\\d+\\s*(MB|GB|TB).*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    move v1, v3

    :cond_4
    return v1
.end method

.method private static isStorageSharedWithOtherEmail(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 6

    .line 9587
    const-string v0, ""

    .line 0
    const-string v1, "email_at_"

    const-string v2, "email_of_"

    const/4 v3, 0x0

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    .line 9587
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto/16 :goto_0

    .line 9591
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 9592
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    .line 9593
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    invoke-static {p2, v2}, Lcom/dualcore/teracookie/Automation;->emailMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    return v4

    .line 9596
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 9597
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {p2, v0}, Lcom/dualcore/teracookie/Automation;->emailMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    return v4

    .line 9600
    :cond_2
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 9601
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 9602
    const-string v2, "acct_of_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 v0, 0x8

    .line 9603
    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 9604
    invoke-static {p2, v0}, Lcom/dualcore/teracookie/Automation;->emailMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v0, :cond_3

    return v4

    :catch_0
    :cond_4
    :goto_0
    return v3
.end method

.method public static isStorePageInsideHost(Ljava/util/List;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    .line 3610
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 3615
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v1, v0

    move v2, v1

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_1

    .line 3616
    iget-boolean v5, v3, La/A;->h:Z

    if-eqz v5, :cond_1

    iget-object v5, v3, La/A;->a:Ljava/lang/String;

    if-nez v5, :cond_2

    goto :goto_0

    .line 3619
    :cond_2
    const-string v5, "com.android.vending"

    iget-object v6, v3, La/A;->a:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    move v1, v4

    goto :goto_0

    .line 3621
    :cond_3
    const-string v5, "com.dubox.drive"

    iget-object v3, v3, La/A;->a:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v2, v4

    goto :goto_0

    :cond_4
    if-eqz v1, :cond_5

    if-eqz v2, :cond_5

    move v0, v4

    :cond_5
    :goto_1
    return v0
.end method

.method public static isStuckOnSameScreen(Ljava/lang/Object;)Z
    .locals 5

    .line 6954
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 6957
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 6959
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object p0

    .line 6960
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p0, :cond_3

    .line 6962
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-nez v2, :cond_1

    goto :goto_0

    .line 6966
    :cond_1
    iget v3, v2, La/A;->i:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v3, 0x2c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v4, v2, La/A;->j:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v4, v2, La/A;->k:I

    .line 6967
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v3, v2, La/A;->l:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 6968
    iget-object v3, v2, La/A;->c:Ljava/lang/String;

    if-nez v3, :cond_2

    const-string v2, ""

    goto :goto_1

    :cond_2
    iget-object v2, v2, La/A;->c:Ljava/lang/String;

    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x3b

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 6971
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 6972
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    return v1

    .line 6975
    :cond_4
    sget-object v0, Lcom/dualcore/teracookie/Automation;->lastStuckSignature:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_5

    .line 6976
    sget p0, Lcom/dualcore/teracookie/Automation;->stuckRepeats:I

    add-int/2addr p0, v2

    sput p0, Lcom/dualcore/teracookie/Automation;->stuckRepeats:I

    goto :goto_2

    .line 6978
    :cond_5
    sput-object p0, Lcom/dualcore/teracookie/Automation;->lastStuckSignature:Ljava/lang/String;

    .line 6979
    sput v2, Lcom/dualcore/teracookie/Automation;->stuckRepeats:I

    .line 6981
    :goto_2
    sget p0, Lcom/dualcore/teracookie/Automation;->stuckRepeats:I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x3

    if-lt p0, v0, :cond_6

    move v1, v2

    :catch_0
    :cond_6
    return v1
.end method

.method static isUntaggedSurface(Ljava/util/List;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    .line 8844
    invoke-static {p0}, Lcom/dualcore/teracookie/ScreenClassifier;->untaggedSurface(Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method public static isVungleAdRecent()Z
    .locals 4

    .line 1377
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->vungleAdSeenAt:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 1378
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/32 v0, 0x2bf20

    cmp-long v0, v2, v0

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isVungleCloseRecent()Z
    .locals 4

    .line 1387
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->vungleCloseSeenAt:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 1388
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/32 v0, 0x2bf20

    cmp-long v0, v2, v0

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static isWebViewOnlySurface(Ljava/util/List;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/16 v0, 0x438

    const/16 v1, 0x960

    .line 8860
    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->inertSurfaceKind(Ljava/util/List;II)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static isWebViewOnlySurface(Ljava/util/List;II)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;II)Z"
        }
    .end annotation

    .line 8865
    invoke-static {p0, p1, p2}, Lcom/dualcore/teracookie/Automation;->inertSurfaceKind(Ljava/util/List;II)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isZeroProgress(Ljava/lang/String;)Z
    .locals 1

    .line 73
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->parseProgress(Ljava/lang/String;)[I

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 74
    aget p0, p0, v0

    if-nez p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public static knownAccounts(Landroid/content/Context;)[Ljava/lang/String;
    .locals 14

    .line 10731
    const-string v0, "account_id"

    const-string v1, ""

    const-string v2, "account_order"

    const/4 v3, 0x0

    if-nez p0, :cond_0

    .line 10732
    new-array p0, v3, [Ljava/lang/String;

    return-object p0

    .line 10735
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 10736
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x3

    if-ge v5, v6, :cond_1

    .line 10737
    new-array p0, v3, [Ljava/lang/String;

    return-object p0

    .line 10743
    :cond_1
    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 10744
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 10746
    const-string v6, "\\|"

    invoke-virtual {v4, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v6, v4

    move v7, v3

    move v8, v7

    :goto_0
    const/4 v9, 0x1

    if-ge v7, v6, :cond_6

    aget-object v10, v4, v7

    .line 10747
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_2

    goto :goto_2

    :cond_2
    const/16 v11, 0x2f

    .line 10750
    invoke-virtual {v10, v11}, Ljava/lang/String;->indexOf(I)I

    move-result v11

    if-gez v11, :cond_5

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3

    goto :goto_1

    .line 10766
    :cond_3
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_4

    .line 10767
    invoke-static {p0, v10}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v11

    if-nez v11, :cond_4

    .line 10768
    invoke-static {p0, v10}, Lcom/dualcore/teracookie/Automation;->accountDoneToday(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_4

    .line 10769
    invoke-static {p0, v10}, Lcom/dualcore/teracookie/Automation;->stageImpliedTotal(Landroid/content/Context;Ljava/lang/String;)I

    move-result v11

    if-nez v11, :cond_4

    goto :goto_1

    .line 10773
    :cond_4
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_5
    :goto_1
    move v8, v9

    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 10778
    :cond_6
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v4

    sub-int/2addr v4, v9

    :goto_3
    if-ltz v4, :cond_d

    .line 10779
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const/16 v7, 0x3a

    .line 10780
    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-gtz v7, :cond_7

    goto :goto_4

    .line 10784
    :cond_7
    invoke-virtual {v6, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    add-int/lit8 v7, v7, 0x1

    .line 10785
    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 10786
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v11

    if-gez v11, :cond_8

    goto :goto_4

    .line 10790
    :cond_8
    invoke-static {p0, v10}, Lcom/dualcore/teracookie/Automation;->storedAccountEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 10791
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_c

    invoke-static {v7, v12}, Lcom/dualcore/teracookie/Automation;->emailMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_c

    .line 10792
    invoke-static {p0, v10}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v7

    .line 10793
    invoke-static {p0, v6}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v8

    .line 10792
    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 10794
    invoke-static {p0, v6}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v8

    if-le v7, v8, :cond_9

    .line 10795
    invoke-static {p0, v6, v7}, Lcom/dualcore/teracookie/Automation;->setAccountRounds(Landroid/content/Context;Ljava/lang/String;I)V

    .line 10797
    :cond_9
    invoke-static {p0, v10}, Lcom/dualcore/teracookie/Automation;->accountDoneToday(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 10798
    invoke-static {p0, v6}, Lcom/dualcore/teracookie/Automation;->markAccountDone(Landroid/content/Context;Ljava/lang/String;)Z

    .line 10800
    :cond_a
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    .line 10801
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    move-object v1, v6

    .line 10804
    :cond_b
    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move v8, v9

    :cond_c
    :goto_4
    add-int/lit8 v4, v4, -0x1

    goto :goto_3

    :cond_d
    if-eqz v8, :cond_10

    .line 10809
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 10810
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/16 v6, 0x7c

    if-eqz v4, :cond_e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 10811
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 10813
    :cond_e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_f

    .line 10814
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 10816
    :cond_f
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 10817
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 10819
    :cond_10
    new-array p0, v3, [Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 10821
    :catch_0
    new-array p0, v3, [Ljava/lang/String;

    return-object p0
.end method

.method public static lastBenefitsTreeWasEmpty()Z
    .locals 1

    .line 5898
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentNodes()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 5899
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private static lastRound(Landroid/content/Context;)I
    .locals 0

    .line 11884
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->eventSnapshot(Landroid/content/Context;)Lcom/dualcore/teracookie/Automation$EventSnapshot;

    move-result-object p0

    iget p0, p0, Lcom/dualcore/teracookie/Automation$EventSnapshot;->round:I

    return p0
.end method

.method public static lastWatchDurationMs()J
    .locals 4

    .line 2288
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->adStartForLoadCheck:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 2292
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    return-wide v2
.end method

.method private static latestGold(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 10649
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->eventSnapshot(Landroid/content/Context;)Lcom/dualcore/teracookie/Automation$EventSnapshot;

    move-result-object p0

    iget-object p0, p0, Lcom/dualcore/teracookie/Automation$EventSnapshot;->gold:Ljava/lang/String;

    return-object p0
.end method

.method private static latestProgress(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 10708
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->eventSnapshot(Landroid/content/Context;)Lcom/dualcore/teracookie/Automation$EventSnapshot;

    move-result-object p0

    iget-object p0, p0, Lcom/dualcore/teracookie/Automation$EventSnapshot;->progress:Ljava/lang/String;

    return-object p0
.end method

.method private static launchHostCleanTask(Landroid/content/Context;)Z
    .locals 4

    .line 5642
    const-string v0, "TBHelper"

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-string v3, "com.dubox.drive"

    .line 5643
    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    if-nez v2, :cond_0

    .line 5645
    const-string p0, "event host_clean_task_failed {\"detail\":\"no launch intent\"}"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_0
    const/high16 v3, 0x14200000

    .line 5650
    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const v3, 0x8000

    .line 5651
    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 5652
    invoke-virtual {p0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 5653
    const-string p0, "event host_relaunched_clean_task {}"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    .line 5656
    :catch_0
    const-string p0, "event host_clean_task_failed {\"detail\":\"rejected\"}"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private static launchHostForeground(Landroid/content/Context;)Z
    .locals 4

    .line 9138
    const-string v0, "TBHelper"

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-string v3, "com.dubox.drive"

    .line 9139
    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    if-nez v2, :cond_0

    .line 9141
    const-string p0, "event host_foreground_launch_failed {\"detail\":\"no launch intent\"}"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_0
    const/high16 v3, 0x10000000

    .line 9145
    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 9146
    invoke-virtual {p0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    .line 9149
    :catch_0
    const-string p0, "event host_foreground_launch_failed {\"detail\":\"rejected\"}"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private static layoutSignature(Ljava/util/List;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 2183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2184
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2185
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-nez v1, :cond_0

    goto :goto_0

    .line 2189
    :cond_0
    iget v2, v1, La/A;->i:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x2c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v3, v1, La/A;->j:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v3, v1, La/A;->k:I

    .line 2190
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v1, v1, La/A;->l:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x3b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 2192
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static learnPickerNames(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/dualcore/teracookie/RewardAccessibilityService;",
            "Ljava/util/List<",
            "La/A;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 11478
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const-string v0, ""

    :cond_1
    :goto_0
    move-object v1, v0

    :cond_2
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-eqz v2, :cond_2

    .line 11479
    iget-boolean v3, v2, La/A;->h:Z

    if-nez v3, :cond_3

    goto :goto_1

    .line 11482
    :cond_3
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 11483
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_1

    .line 11486
    :cond_4
    const-string v3, "@"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5

    .line 11487
    invoke-static {p0, v2}, Lcom/dualcore/teracookie/Automation;->accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 11488
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 11489
    invoke-static {p0, v2, v1}, Lcom/dualcore/teracookie/Automation;->rememberAccountName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 11492
    :cond_5
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x1e

    if-gt v3, v4, :cond_2

    move-object v1, v2

    goto :goto_1

    :cond_6
    return-void
.end method

.method private static leaveAli(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    const/4 v1, 0x1

    .line 10376
    :try_start_0
    invoke-virtual {p0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    const-wide/16 v1, 0x4b0

    .line 10378
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 10381
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :catch_1
    :cond_0
    return-void
.end method

.method private static leaveSettings(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 5502
    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    const-wide/16 v0, 0x4b0

    .line 5504
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    return-void
.end method

.method public static line(Landroid/content/Context;)I
    .locals 2

    .line 10881
    const-string v0, "tj_line"

    const v1, -0xcfc6b5

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static loadFailureThresholdMs()J
    .locals 2

    const-wide/16 v0, 0x1388

    return-wide v0
.end method

.method public static loadRetryAllowedThisRound()Z
    .locals 3

    .line 2347
    sget-object v0, Lcom/dualcore/teracookie/Automation;->loadRetryCountThisRound:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_0

    const/4 v0, 0x0

    return v0

    .line 2350
    :cond_0
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    const/4 v0, 0x1

    return v0
.end method

.method public static loadRetryCount()I
    .locals 1

    .line 2376
    sget-object v0, Lcom/dualcore/teracookie/Automation;->loadRetries:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method private static localPart(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x40

    .line 10025
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_0

    const/4 v1, 0x0

    .line 10026
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static log(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 8749
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "event "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " {\"detail\":\""

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\"}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TBHelper"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static logAdLoadFailedRetry(J)V
    .locals 3

    const-string v0, "event ad_load_failed_retrying {\"watchedMs\":"

    .line 3133
    :try_start_0
    const-string v1, "TBHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static logEarlyCloseProbe(JZ)V
    .locals 2

    .line 5983
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "event ad_early_close_probe {\"elapsedMs\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, ",\"closeFound\":"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TBHelper"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static logSpentSnapshot(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V
    .locals 7

    .line 7864
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    .line 7865
    const-string v1, ""

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    .line 7869
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    .line 7870
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/A;

    if-eqz v4, :cond_0

    .line 7871
    iget-boolean v5, v4, La/A;->h:Z

    if-eqz v5, :cond_0

    const-string v5, "com.dubox.drive"

    iget-object v6, v4, La/A;->a:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    .line 7874
    :cond_1
    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v5

    .line 7875
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_0

    .line 7878
    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 7879
    sget-object v6, Lcom/dualcore/teracookie/Automation;->PROGRESS:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 7880
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 7881
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "/"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 7884
    :cond_3
    iget-object v5, v4, La/A;->d:Ljava/lang/String;

    invoke-static {v5}, Lcom/dualcore/teracookie/Automation;->isClaimedLabel(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_4

    iget-object v4, v4, La/A;->e:Ljava/lang/String;

    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->isClaimedLabel(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    move v3, v2

    .line 7889
    :cond_6
    const-string v0, "TBHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "event account_spent_snapshot {\"account\":\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\",\"progress\":\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\",\"claimed\":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ",\"nodes\":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",\"counted\":"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7892
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "}"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 7889
    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7893
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "spent "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " prog "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7894
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_7

    const-string v1, "?"

    :cond_7
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " claimed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " counted "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7895
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 7893
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->auditAppend(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V
    .locals 6

    .line 8721
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 8723
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 8726
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_0

    .line 8727
    iget-boolean v4, v3, La/A;->h:Z

    if-eqz v4, :cond_0

    const/4 v4, 0x6

    if-lt v2, v4, :cond_1

    goto :goto_0

    .line 8730
    :cond_1
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    .line 8731
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x28

    if-le v4, v5, :cond_2

    goto :goto_0

    .line 8734
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_3

    .line 8735
    const-string v4, " | "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 8737
    :cond_3
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 8744
    :catch_0
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "event account_switch_step {\"detail\":\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"pkg\":\""

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\",\"labels\":\""

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "\"}"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TBHelper"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static markAccountDone(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 8

    .line 6572
    const-string v0, "accounts_done_day"

    const-string v1, ""

    .line 0
    const-string v2, "|"

    const/4 v3, 0x0

    if-eqz p1, :cond_5

    .line 6572
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    .line 6576
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 6577
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v5

    .line 6578
    invoke-interface {v4, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, "accounts_done_today"

    if-nez v6, :cond_1

    .line 6579
    :try_start_1
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6, v0, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 6580
    invoke-interface {v0, v7, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6582
    :cond_1
    invoke-interface {v4, v7, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 6583
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v3

    .line 6586
    :cond_2
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 6587
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    move-object v0, v2

    :cond_3
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6586
    invoke-interface {v1, v7, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 6587
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6591
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0xc7

    if-ne v0, v1, :cond_4

    const/16 v0, 0xc8

    .line 6592
    invoke-static {p0, p1, v0}, Lcom/dualcore/teracookie/Automation;->setAccountRounds(Landroid/content/Context;Ljava/lang/String;I)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    :cond_4
    const/4 p0, 0x1

    return p0

    :catch_0
    :cond_5
    :goto_0
    return v3
.end method

.method public static markAdStarted()V
    .locals 6

    .line 3939
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->watchRequestedAtMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 3941
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    invoke-static {v4, v5}, Lcom/dualcore/teracookie/Automation;->noteAdStartLatency(J)V

    .line 3942
    sput-wide v2, Lcom/dualcore/teracookie/Automation;->watchRequestedAtMs:J

    .line 3944
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    .line 3945
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->adStartForLoadCheck:J

    .line 3951
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->badgeAdStartMs:J

    const/4 v0, 0x0

    .line 3952
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->mbridgePlayableSkipSeenThisAd:Z

    return-void
.end method

.method private static markAliDone(Landroid/content/Context;)V
    .locals 2

    .line 10266
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "ali_done_day"

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static markAllAccountsSpent(Landroid/content/Context;)V
    .locals 5

    const-string v0, "event all_accounts_spent {\"roundsToday\":"

    .line 6672
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->roundsToday(Landroid/content/Context;)I

    move-result v1

    .line 6673
    const-string v2, "TBHelper"

    if-gtz v1, :cond_0

    .line 6674
    const-string p0, "event all_accounts_spent_not_recorded {\"reason\":\"no rounds yet today\"}"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 6679
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v3, "all_accounts_spent_day"

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6680
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static markDailyRewardComplete(Ljava/lang/Object;)V
    .locals 3

    .line 5670
    instance-of v0, p0, Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    .line 5674
    :cond_0
    :try_start_0
    check-cast p0, Landroid/content/Context;

    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 5675
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "reward_progress"

    const-string v1, "200/200"

    .line 5676
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "reward_progress_at"

    .line 5677
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "allowance_done_day"

    .line 5678
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 5679
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static markEmailTried(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 10115
    sget-object p0, Lcom/dualcore/teracookie/Automation;->emailsTriedThisRun:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static markPangleAdSeen()V
    .locals 2

    .line 1392
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/dualcore/teracookie/Automation;->pangleAdSeenAt:J

    return-void
.end method

.method public static markRewardCountdownSeen()V
    .locals 2

    .line 4730
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/dualcore/teracookie/Automation;->countdownSeenAt:J

    return-void
.end method

.method public static markVungleAdSeen()V
    .locals 2

    .line 1372
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/dualcore/teracookie/Automation;->vungleAdSeenAt:J

    return-void
.end method

.method public static markVungleCloseSeen()V
    .locals 2

    .line 1383
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/dualcore/teracookie/Automation;->vungleCloseSeenAt:J

    return-void
.end method

.method static maskEmail(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 7619
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 7622
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x40

    .line 7623
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :cond_7

    const/16 v2, 0x2a

    .line 7624
    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_1

    goto/16 :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 7627
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 7628
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 7629
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v4, 0x1

    if-ge v1, v4, :cond_2

    return-object v0

    :cond_2
    const/16 v0, 0x8

    if-lt v1, v0, :cond_3

    .line 7634
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v4, v1, -0x7

    invoke-virtual {v3, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "****"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, -0x3

    invoke-virtual {v3, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    const/4 v0, 0x5

    .line 7636
    const-string v5, "***"

    if-lt v1, v0, :cond_4

    .line 7637
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x2

    invoke-virtual {v3, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-int/2addr v1, v4

    invoke-virtual {v3, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    const/4 v0, 0x4

    if-ne v1, v0, :cond_5

    .line 7640
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-int/2addr v1, v4

    invoke-virtual {v3, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    if-ne v1, v4, :cond_6

    .line 7645
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 7647
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    :goto_0
    return-object v0
.end method

.method static matchesDialogRow(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 8310
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 8311
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x14

    if-le v1, v2, :cond_1

    goto :goto_1

    .line 8314
    :cond_1
    array-length v1, p1

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p1, v2

    .line 8315
    invoke-virtual {p0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return v0
.end method

.method public static mayCloseNow(J)Z
    .locals 2

    .line 3153
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Lcom/dualcore/teracookie/AdTimingPolicy;->closeAllowed(JJ)Z

    move-result p0

    return p0
.end method

.method public static mayStartScheduledRun(Landroid/content/Context;)Z
    .locals 4

    .line 10180
    const-string v0, "account_cycle_pending"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    .line 10184
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-nez p0, :cond_1

    return v1

    .line 10192
    :cond_1
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 10194
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 10196
    :cond_2
    const-string v0, "schedule_enabled"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_3

    return v0

    :cond_3
    if-eqz v2, :cond_4

    .line 10200
    const-string p0, "TBHelper"

    const-string v2, "event account_cycle_run_allowed {}"

    invoke-static {p0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    :cond_4
    return v1
.end method

.method private static maybeRestartHostForMemory(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    .locals 6

    .line 5528
    const-string v0, "rounds_since_host_restart"

    .line 0
    const-string v1, "event host_periodic_reset {\"rounds\":"

    .line 5528
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    :cond_0
    const/4 v3, 0x0

    .line 5532
    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    const/16 v5, 0x32

    if-ge v4, v5, :cond_1

    .line 5534
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    .line 5537
    :cond_1
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5538
    const-string v0, "TBHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",\"reason\":\"round_count_threshold\",\"memoryMeasured\":false}"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5544
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->forceStopHost(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 5545
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->resetHostTask(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    return-void
.end method

.method private static mergeStageLedgers(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 9914
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/StageLedger;->merge(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static migrateAccount(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 9799
    const-string v3, "account_order"

    const-string v4, "accounts_done_today"

    const-string v5, "_"

    const-string v6, ""

    const-string v7, "|"

    .line 0
    const-string v8, "stages_"

    const-string v9, "email_of_"

    const-string v10, "name_of_"

    const-string v11, "prog_"

    const-string v12, "gold_"

    const-string v13, "gold_seen_"

    const-string v14, "rounds_day_"

    if-eqz v0, :cond_e

    if-eqz v1, :cond_e

    if-eqz v2, :cond_e

    .line 9800
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_e

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_e

    invoke-virtual/range {p1 .. p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_0

    goto/16 :goto_5

    .line 9804
    :cond_0
    :try_start_0
    invoke-static/range {p0 .. p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v15

    if-nez v15, :cond_1

    return-void

    .line 9808
    :cond_1
    invoke-interface {v15}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    move-object/from16 v16, v3

    .line 9809
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v17, v7

    .line 9812
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v15, v7, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v18, v4

    const-string v4, "rounds_"

    if-eqz v7, :cond_2

    .line 9813
    :try_start_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v20, v5

    const/4 v5, 0x0

    invoke-interface {v15, v7, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    move v5, v7

    goto :goto_0

    :cond_2
    move-object/from16 v20, v5

    const/4 v5, 0x0

    .line 9814
    :goto_0
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v15, v7, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 9815
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v21, v6

    const/4 v6, 0x0

    invoke-interface {v15, v7, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    goto :goto_1

    :cond_3
    move-object/from16 v21, v6

    const/4 v6, 0x0

    :goto_1
    if-lez v5, :cond_4

    .line 9817
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    move-object/from16 v19, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v22, v8

    const/16 v8, 0xc8

    add-int/2addr v5, v6

    .line 9819
    invoke-static {v8, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 9818
    invoke-interface {v7, v3, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    :cond_4
    move-object/from16 v19, v3

    move-object/from16 v22, v8

    .line 9821
    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 9823
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    invoke-interface {v15, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 9824
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v15, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long v3, v6, v3

    if-lez v3, :cond_5

    .line 9826
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 9828
    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 9829
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v15, v3, v4}, Lcom/dualcore/teracookie/Automation;->moveStringIfEmpty(Landroid/content/SharedPreferences$Editor;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V

    .line 9830
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v15, v3, v4}, Lcom/dualcore/teracookie/Automation;->moveStringIfEmpty(Landroid/content/SharedPreferences$Editor;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V

    .line 9831
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v15, v3, v4}, Lcom/dualcore/teracookie/Automation;->moveStringIfEmpty(Landroid/content/SharedPreferences$Editor;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V

    .line 9832
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v15, v3, v4}, Lcom/dualcore/teracookie/Automation;->moveStringIfEmpty(Landroid/content/SharedPreferences$Editor;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V

    .line 9834
    new-instance v3, Ljava/lang/StringBuilder;

    move-object/from16 v4, v22

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, v20

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v6, v19

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v7, v21

    .line 9835
    invoke-interface {v15, v3, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 9836
    invoke-interface {v15, v8, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 9834
    invoke-static {v3, v8}, Lcom/dualcore/teracookie/Automation;->mergeStageLedgers(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 9837
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_6

    .line 9838
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 9842
    :cond_6
    invoke-interface {v15}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v3

    .line 9843
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_7
    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 9844
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 9845
    invoke-interface {v0, v8}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    .line 9850
    :cond_8
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_9
    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 9851
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_9

    .line 9852
    const-string v6, "acct_of_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 9853
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 9854
    invoke-interface {v0, v5, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_4

    :cond_a
    move-object/from16 v3, v18

    .line 9857
    invoke-interface {v15, v3, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 9858
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v6, v17

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 9859
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 9860
    invoke-virtual {v4, v5, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->pipeList(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 9859
    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_b
    move-object/from16 v3, v16

    .line 9862
    invoke-interface {v15, v3, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 9863
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 9864
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 9868
    :cond_c
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_d

    .line 9869
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 9871
    :cond_d
    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->pipeList(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 9872
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 9873
    const-string v0, "TBHelper"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "event account_id_migrated {\"from\":\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\",\"to\":\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\"}"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 9875
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "migrate "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lcom/dualcore/teracookie/Automation;->auditAppend(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_e
    :goto_5
    return-void
.end method

.method private static moveStringIfEmpty(Landroid/content/SharedPreferences$Editor;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 9883
    const-string v0, ""

    invoke-interface {p1, p3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 9884
    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz v1, :cond_0

    .line 9885
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    if-eqz p1, :cond_1

    .line 9886
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 9887
    invoke-interface {p0, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 9889
    :cond_1
    invoke-interface {p0, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method private static nameAboveSwitchAccount(Lcom/dualcore/teracookie/RewardAccessibilityService;)Ljava/lang/String;
    .locals 7

    .line 11794
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object p0

    .line 11796
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 11799
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-eqz v2, :cond_1

    .line 11800
    iget-object v3, v2, La/A;->c:Ljava/lang/String;

    if-eqz v3, :cond_1

    iget-object v3, v2, La/A;->c:Ljava/lang/String;

    const-string v4, "/switch_account"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_3

    return-object v0

    .line 11808
    :cond_3
    invoke-virtual {v2}, La/A;->b()I

    move-result v1

    .line 11811
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v2, -0x1

    :cond_4
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_4

    .line 11812
    iget-boolean v4, v3, La/A;->h:Z

    if-nez v4, :cond_5

    goto :goto_1

    .line 11815
    :cond_5
    invoke-virtual {v3}, La/A;->b()I

    move-result v4

    if-lez v4, :cond_4

    if-ge v4, v1, :cond_4

    sub-int v5, v1, v4

    const/16 v6, 0xdc

    if-le v5, v6, :cond_6

    goto :goto_1

    .line 11820
    :cond_6
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 11821
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x14

    if-gt v5, v6, :cond_4

    const/16 v5, 0x2f

    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-ltz v5, :cond_7

    goto :goto_1

    .line 11824
    :cond_7
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->isSideMenuChrome(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_8

    goto :goto_1

    :cond_8
    if-le v4, v2, :cond_4

    move-object v0, v3

    move v2, v4

    goto :goto_1

    :cond_9
    return-object v0
.end method

.method private static notRespondingShowing(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z
    .locals 2

    .line 8270
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 8274
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-nez v1, :cond_2

    goto :goto_0

    .line 8278
    :cond_2
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->isNotRespondingText(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_3
    return v0
.end method

.method public static noteAdCloseDispatched()V
    .locals 1

    .line 2929
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentBadgeService()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2931
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->noteAdCloseDispatched(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static noteAdCloseDispatched(Ljava/lang/Object;)V
    .locals 7

    const-string v0, "event ad_verdict_decided {\"round\":"

    .line 2893
    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v1, :cond_0

    return-void

    .line 2896
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 2897
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->rememberService(Ljava/lang/Object;)V

    .line 2898
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentAdElapsedMs()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gez v5, :cond_1

    .line 2902
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->badgeElapsedMs()J

    move-result-wide v1

    :cond_1
    cmp-long v3, v1, v3

    if-gez v3, :cond_2

    return-void

    .line 2907
    :cond_2
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentAttemptNumber()I

    move-result v3

    .line 2908
    sget-boolean v4, Lcom/dualcore/teracookie/Automation;->usedFallbackCloseLastAd:Z

    invoke-static {v3, v1, v2, v4}, Lcom/dualcore/teracookie/Automation;->adVerdictForWatch(IJZ)I

    move-result v4

    .line 2910
    :try_start_0
    const-string v5, "TBHelper"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2911
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->lastRound(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ",\"attempt\":"

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ",\"watchedMs\":"

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, ",\"verdict\":\""

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2914
    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->adVerdictLabel(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\"}"

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2910
    invoke-static {v5, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static noteAdStartLatency(J)V
    .locals 2

    const-wide/16 v0, 0x1770

    cmp-long p0, p0, v0

    if-lez p0, :cond_0

    .line 3252
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    const-wide/32 v0, 0x927c0

    add-long/2addr p0, v0

    sput-wide p0, Lcom/dualcore/teracookie/Automation;->slowStartUntilMs:J

    :cond_0
    return-void
.end method

.method public static noteAdStarting()V
    .locals 1

    .line 3018
    sget v0, Lcom/dualcore/teracookie/Automation;->adsThisRound:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/dualcore/teracookie/Automation;->adsThisRound:I

    const/4 v0, 0x0

    .line 3022
    sput v0, Lcom/dualcore/teracookie/Automation;->consecutiveEntryFailures:I

    .line 3023
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->usedFallbackCloseLastAd:Z

    .line 3025
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->hideAdFamilyLabel()V

    return-void
.end method

.method public static noteAdWatchFailed(Ljava/lang/Object;)V
    .locals 3

    const-string v0, "event ad_verdict_decided {\"round\":"

    .line 2941
    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v1, :cond_0

    return-void

    .line 2944
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 2945
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->rememberService(Ljava/lang/Object;)V

    .line 2947
    :try_start_0
    const-string v1, "TBHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2948
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->lastRound(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ",\"attempt\":"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p0, Lcom/dualcore/teracookie/Automation;->adsThisRound:I

    const/4 v0, 0x1

    .line 2949
    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ",\"verdict\":\"fail\"}"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2947
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static noteAdvancePageTap()V
    .locals 2

    .line 1116
    sget v0, Lcom/dualcore/teracookie/Automation;->advancePageTaps:I

    const/16 v1, 0x3e8

    if-ge v0, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 1117
    sput v0, Lcom/dualcore/teracookie/Automation;->advancePageTaps:I

    :cond_0
    return-void
.end method

.method public static noteBenefitEntryFailure()V
    .locals 1

    .line 209
    sget v0, Lcom/dualcore/teracookie/Automation;->adsThisRound:I

    if-lez v0, :cond_0

    return-void

    .line 212
    :cond_0
    sget v0, Lcom/dualcore/teracookie/Automation;->consecutiveEntryFailures:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/dualcore/teracookie/Automation;->consecutiveEntryFailures:I

    return-void
.end method

.method public static noteFallbackCloseUsed()V
    .locals 1

    const/4 v0, 0x1

    .line 3091
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->usedFallbackCloseLastAd:Z

    return-void
.end method

.method public static noteGoldExchangeCatalogueSeen()Z
    .locals 3

    .line 591
    sget-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCatalogueSeenThisRound:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    .line 594
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCatalogueSeenThisRound:Z

    .line 595
    const-string v1, "TBHelper"

    const-string v2, "event benefits_page_absent_gold_catalogue {}"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public static notePromoBannerOnly()V
    .locals 2

    .line 2997
    :try_start_0
    const-string v0, "TBHelper"

    const-string v1, "event promo_second_popup {}"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static notePromoDismissedThisAttempt()V
    .locals 1

    .line 2425
    sget-object v0, Lcom/dualcore/teracookie/Automation;->promoCountThisAttempt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    return-void
.end method

.method public static noteStoreForceStopped()V
    .locals 2

    .line 3673
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/dualcore/teracookie/Automation;->storeKilledAtMs:J

    return-void
.end method

.method public static noteWatchRequested()V
    .locals 2

    .line 3261
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/dualcore/teracookie/Automation;->watchRequestedAtMs:J

    return-void
.end method

.method public static ok(Landroid/content/Context;)I
    .locals 2

    .line 10893
    const-string v0, "tj_ok"

    const v1, -0x821c3d

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static onAccent(Landroid/content/Context;)I
    .locals 2

    .line 10891
    const-string v0, "tj_on_accent"

    const v1, -0xe8ede1

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static onDailyRewardDone(Ljava/lang/Object;)Z
    .locals 6

    .line 7679
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 7682
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 7683
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->isMultiAccountEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 7686
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->cycleCount(Landroid/content/Context;)I

    move-result v0

    const/16 v2, 0xc

    .line 7687
    const-string v3, "TBHelper"

    if-lt v0, v2, :cond_3

    .line 7691
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->roundsToday(Landroid/content/Context;)I

    move-result v2

    .line 7692
    const-string v4, "}"

    if-gtz v2, :cond_2

    .line 7693
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->resetCycleCount(Landroid/content/Context;)V

    .line 7695
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "event account_cycle_limit_recovered {\"roundsToday\":"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v1

    goto :goto_0

    .line 7699
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "event account_cycle_limit {\"cycles\":"

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 7707
    :cond_3
    :goto_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->allAccountsSpentToday(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 7708
    const-string p0, "event account_cycle_all_spent {}"

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 7714
    :cond_4
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->accountIdFromNodes(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    .line 7715
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 7716
    const-string v1, "account_id"

    const-string v2, ""

    invoke-static {p0, v1, v2}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 7717
    :cond_5
    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->resolveAccountKey(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 7720
    :goto_1
    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->markAccountDone(Landroid/content/Context;Ljava/lang/String;)Z

    .line 7723
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->progressForToday(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/dualcore/teracookie/Automation;->recordStageProgress(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 7724
    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->calibrateCountToStages(Landroid/content/Context;Ljava/lang/String;)V

    .line 7726
    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->logSpentSnapshot(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    .line 7727
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "event account_cycle_begin {\"cycles\":"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",\"account\":\""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\"}"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7731
    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->performAccountSwitch(Lcom/dualcore/teracookie/RewardAccessibilityService;ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static onRunEndedWithoutRewards(Ljava/lang/Object;Ljava/lang/String;I)Z
    .locals 21

    move-object/from16 v0, p0

    move/from16 v7, p2

    .line 255
    const-string v8, "\"}"

    const-string v9, "TBHelper"

    .line 0
    const-string v10, "event account_not_written_off {\"reason\":\""

    const-string v11, "event account_handover_skipped {\"reason\":\""

    const-string v12, "event account_handover {\"reason\":\""

    const-string v1, "event account_progress_unavailable {\"account\":\""

    const-string v2, "event account_completed_from_claimed_tiers {\"account\":\""

    const-string v3, "event account_cycle_limit_recovered {\"roundsToday\":"

    const-string v4, "event account_cycle_limit {\"cycles\":"

    .line 255
    instance-of v5, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v13, 0x0

    if-nez v5, :cond_0

    return v13

    .line 258
    :cond_0
    move-object v14, v0

    check-cast v14, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 260
    :try_start_0
    invoke-static {v14}, Lcom/dualcore/teracookie/Automation;->isMultiAccountEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    return v13

    .line 263
    :cond_1
    invoke-static {v14}, Lcom/dualcore/teracookie/Automation;->cycleCount(Landroid/content/Context;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v5, 0xc

    .line 264
    const-string v15, "}"

    if-lt v0, v5, :cond_3

    .line 269
    :try_start_1
    invoke-static {v14}, Lcom/dualcore/teracookie/Automation;->roundsToday(Landroid/content/Context;)I

    move-result v5

    if-gtz v5, :cond_2

    .line 271
    invoke-static {v14}, Lcom/dualcore/teracookie/Automation;->resetCycleCount(Landroid/content/Context;)V

    .line 273
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move v6, v13

    goto :goto_0

    .line 277
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v13

    :cond_3
    move v6, v0

    .line 282
    :goto_0
    invoke-virtual {v14}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->accountIdFromNodes(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    .line 283
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 284
    const-string v0, "account_id"

    const-string v3, ""

    invoke-static {v14, v0, v3}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 285
    :cond_4
    invoke-static {v14, v0}, Lcom/dualcore/teracookie/Automation;->resolveAccountKey(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object v5, v0

    if-eqz p1, :cond_6

    .line 289
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    move-object/from16 v0, p1

    goto :goto_3

    .line 290
    :cond_6
    :goto_2
    invoke-static {v14}, Lcom/dualcore/teracookie/Automation;->progressForToday(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 292
    :goto_3
    invoke-static {v13, v0, v13}, Lcom/dualcore/teracookie/Automation;->spentReason(ZLjava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 302
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->benefitEntryFailures()I

    move-result v3

    const/4 v4, 0x3

    const/16 v16, 0x1

    if-lt v3, v4, :cond_7

    move/from16 v3, v16

    goto :goto_4

    :cond_7
    move v3, v13

    .line 303
    :goto_4
    invoke-static {v14, v5}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    .line 304
    invoke-static {v14}, Lcom/dualcore/teracookie/Automation;->countClaimedTiersOnScreen(Lcom/dualcore/teracookie/RewardAccessibilityService;)I

    move-result v13

    move-object/from16 p0, v0

    .line 305
    invoke-static {v14}, Lcom/dualcore/teracookie/Automation;->hasLiveProgressCounterOnScreen(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    move-object/from16 v17, v10

    .line 307
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->benefitEntryFailures()I

    move-result v10

    .line 306
    invoke-static {v4, v13, v0, v10}, Lcom/dualcore/teracookie/Automation;->isCompletedByClaimedTiers(IIZI)Z

    move-result v10
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    move-object/from16 v18, v8

    const-string v8, "claimed_tiers"

    move-object/from16 p1, v8

    const/16 v8, 0xc8

    if-eqz v10, :cond_8

    .line 314
    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\",\"counted\":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",\"claimed\":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v10, p1

    goto :goto_5

    :cond_8
    if-eqz v3, :cond_9

    if-lt v4, v8, :cond_9

    if-nez v0, :cond_9

    .line 321
    const-string v0, "daily_reward_done"

    move-object v10, v0

    :goto_5
    const/4 v13, 0x0

    goto :goto_6

    :cond_9
    move-object/from16 v10, p0

    move v13, v3

    :goto_6
    if-eqz v13, :cond_a

    .line 329
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\",\"entryFailures\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 331
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->benefitEntryFailures()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",\"reason\":\"benefits page withheld\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 329
    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 335
    invoke-static {v14}, Lcom/dualcore/teracookie/Automation;->showProgressUnavailable(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    .line 338
    :cond_a
    invoke-static {v14}, Lcom/dualcore/teracookie/Automation;->allAccountsSpentToday(Landroid/content/Context;)Z

    move-result v4

    .line 339
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->benefitEntryFailures()I

    move-result v19

    const/4 v1, 0x1

    const/16 v3, 0xc

    move-object v0, v10

    move v2, v6

    move-object v8, v5

    move/from16 v5, p2

    move-object/from16 v20, v14

    move v14, v6

    move/from16 v6, v19

    .line 337
    invoke-static/range {v0 .. v6}, Lcom/dualcore/teracookie/Automation;->shouldSwitchAccountOnEnd(Ljava/lang/String;ZIIZII)Z

    move-result v0
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    const-string v1, ",\"cycles\":"

    const-string v2, ",\"entryFailures\":"

    const-string v3, "\",\"failures\":"

    if-nez v0, :cond_b

    .line 340
    :try_start_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 343
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->benefitEntryFailures()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 340
    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0

    .line 347
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 350
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->benefitEntryFailures()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",\"account\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 347
    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v13, :cond_c

    .line 384
    const-string v0, "not_spent"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_7

    :cond_c
    const/16 v16, 0x0

    :goto_7
    if-eqz v16, :cond_d

    move-object/from16 v0, v20

    .line 386
    invoke-static {v0, v8}, Lcom/dualcore/teracookie/Automation;->markAccountDone(Landroid/content/Context;Ljava/lang/String;)Z

    goto :goto_8

    :cond_d
    move-object/from16 v0, v20

    .line 388
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v3, v17

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\",\"account\":\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v9, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    :goto_8
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->progressForToday(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v8, v1}, Lcom/dualcore/teracookie/Automation;->recordStageProgress(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 393
    invoke-static {v0, v8}, Lcom/dualcore/teracookie/Automation;->calibrateCountToStages(Landroid/content/Context;Ljava/lang/String;)V

    if-eqz v16, :cond_e

    move-object/from16 v1, p1

    .line 394
    invoke-virtual {v1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 395
    invoke-static {v0, v8}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0xc8

    if-ge v1, v2, :cond_e

    .line 396
    invoke-static {v0, v8, v2}, Lcom/dualcore/teracookie/Automation;->setAccountRounds(Landroid/content/Context;Ljava/lang/String;I)V

    .line 398
    :cond_e
    invoke-static {v0, v8}, Lcom/dualcore/teracookie/Automation;->logSpentSnapshot(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    .line 399
    invoke-static {v0, v14, v8}, Lcom/dualcore/teracookie/Automation;->performAccountSwitch(Lcom/dualcore/teracookie/RewardAccessibilityService;ILjava/lang/String;)Z

    move-result v0
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0

    return v0

    .line 401
    :catch_0
    const-string v0, "event account_handover_failed {}"

    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0
.end method

.method public static onRunFinished(Landroid/content/Context;I)Z
    .locals 4

    .line 688
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->dailyGoalsMet(Landroid/content/Context;)Z

    move-result v0

    const-string v1, "TBHelper"

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 689
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->clearRetries(Landroid/content/Context;)V

    .line 691
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/dualcore/teracookie/MainActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v0, 0x34000000

    .line 692
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 695
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 696
    const-string p0, "event daily_complete_return_home {}"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 698
    const-string p1, "daily_complete_return_failed"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return v2

    :cond_0
    if-lez p1, :cond_1

    .line 702
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->clearRetries(Landroid/content/Context;)V

    .line 706
    :cond_1
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->bookOwedRounds(Landroid/content/Context;I)Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    return v3

    .line 719
    :cond_2
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->cycleRunPending(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 720
    const-string p0, "event retry_skipped_for_cycle_run {}"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 735
    :cond_3
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->rememberedAccount(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_4

    return v2

    .line 739
    :cond_4
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->allAccountsSpentToday(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 740
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->allowanceDoneToday(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 741
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->bookOwedRounds(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_5

    return v3

    :cond_5
    if-lez p1, :cond_6

    return v2

    .line 748
    :cond_6
    invoke-static {p0, v2}, Lcom/dualcore/teracookie/Automation;->scheduleRetry(Landroid/content/Context;I)Z

    move-result p0

    return p0
.end method

.method public static openBenefitFromGiftCard(Ljava/lang/Object;)Z
    .locals 30

    move-object/from16 v0, p0

    .line 1713
    instance-of v1, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 1716
    :cond_0
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 1717
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->rememberService(Ljava/lang/Object;)V

    .line 1718
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x2710

    add-long/2addr v5, v3

    .line 1725
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v1

    .line 1726
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result v7

    const-wide/16 v8, 0x0

    move v10, v2

    .line 1727
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    cmp-long v11, v11, v5

    const-string v12, "}"

    const-string v13, "TBHelper"

    if-gez v11, :cond_28

    .line 1728
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v11

    if-eqz v11, :cond_27

    .line 1729
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_1

    goto/16 :goto_16

    .line 1733
    :cond_1
    const-string v14, "watch_process"

    const-string v15, ":id/watch"

    const-string v2, "/watch"

    move-wide/from16 v17, v5

    const-string v5, ",\"dispatchAccepted\":"

    const-string v6, "com.dubox.drive"

    const-string v19, ""

    move-wide/from16 v20, v3

    const-string v3, "\uc601\uc0c1 \uc2dc\uccad"

    const-string v4, ",\"centerY\":"

    move-wide/from16 v22, v8

    if-nez v10, :cond_13

    .line 1735
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_2
    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v24

    if-eqz v24, :cond_7

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v8, v24

    check-cast v8, La/A;

    if-eqz v8, :cond_2

    move-object/from16 v24, v9

    .line 1736
    iget-boolean v9, v8, La/A;->h:Z

    if-eqz v9, :cond_6

    iget-object v9, v8, La/A;->a:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3

    goto :goto_2

    .line 1739
    :cond_3
    invoke-static {v8}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    move/from16 v25, v10

    .line 1740
    const-string v10, "\uae30\ud504\ud2b8\uce74\ub4dc"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4

    const-string v10, "gift card"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 1741
    :cond_4
    invoke-virtual {v8}, La/A;->a()I

    move-result v9

    .line 1742
    invoke-virtual {v8}, La/A;->b()I

    move-result v10

    if-lez v9, :cond_5

    mul-int/lit8 v26, v1, 0x28

    move-object/from16 v27, v8

    .line 1748
    div-int/lit8 v8, v26, 0x64

    if-ge v9, v8, :cond_5

    mul-int/lit8 v8, v7, 0x41

    div-int/lit8 v8, v8, 0x64

    if-le v10, v8, :cond_5

    move-object/from16 v8, v27

    goto :goto_3

    :cond_5
    move-object/from16 v9, v24

    move/from16 v10, v25

    goto :goto_1

    :cond_6
    :goto_2
    move-object/from16 v9, v24

    goto :goto_1

    :cond_7
    move/from16 v25, v10

    const/4 v8, 0x0

    :goto_3
    if-nez v8, :cond_8

    const/4 v9, 0x0

    goto :goto_4

    .line 1755
    :cond_8
    invoke-virtual {v8}, La/A;->a()I

    move-result v9

    :goto_4
    if-nez v8, :cond_9

    const/4 v10, 0x0

    goto :goto_5

    .line 1756
    :cond_9
    invoke-virtual {v8}, La/A;->b()I

    move-result v10

    :goto_5
    if-lez v9, :cond_12

    if-gtz v10, :cond_a

    goto/16 :goto_9

    .line 1768
    :cond_a
    invoke-static {v0, v8}, Lcom/dualcore/teracookie/Automation;->tapNodeOrBlind(Lcom/dualcore/teracookie/RewardAccessibilityService;La/A;)Z

    move-result v8

    .line 1769
    new-instance v11, Ljava/lang/StringBuilder;

    move/from16 v24, v1

    const-string v1, "event gift_card_entry_tapped {\"centerX\":"

    invoke-direct {v11, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v13, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v8, :cond_b

    const/4 v1, 0x0

    return v1

    .line 1777
    :cond_b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 1781
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v10, 0xbb8

    add-long/2addr v4, v10

    .line 1782
    :cond_c
    :goto_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    cmp-long v1, v10, v4

    if-gez v1, :cond_11

    const-wide/16 v10, 0xfa

    .line 1783
    invoke-static {v10, v11}, Lcom/dualcore/teracookie/Automation;->sleepBriefly(J)V

    .line 1784
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_d

    goto :goto_6

    .line 1789
    :cond_d
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_e
    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, La/A;

    if-eqz v10, :cond_e

    .line 1790
    iget-boolean v11, v10, La/A;->h:Z

    if-eqz v11, :cond_e

    iget-object v11, v10, La/A;->a:Ljava/lang/String;

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_f

    goto :goto_7

    .line 1793
    :cond_f
    iget-object v11, v10, La/A;->c:Ljava/lang/String;

    if-nez v11, :cond_10

    move-object/from16 v11, v19

    goto :goto_8

    :cond_10
    iget-object v11, v10, La/A;->c:Ljava/lang/String;

    .line 1794
    :goto_8
    invoke-static {v10}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 1795
    invoke-virtual {v11, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_11

    invoke-virtual {v11, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_11

    .line 1796
    invoke-virtual {v11, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_11

    .line 1797
    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_11

    .line 1798
    invoke-virtual {v10, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_e

    :cond_11
    move-wide/from16 v5, v17

    move-wide/from16 v3, v20

    move/from16 v1, v24

    const/4 v2, 0x0

    const/4 v10, 0x1

    goto/16 :goto_0

    :cond_12
    :goto_9
    move/from16 v24, v1

    goto :goto_a

    :cond_13
    move/from16 v24, v1

    move/from16 v25, v10

    .line 1827
    :goto_a
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_20

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, La/A;

    move-object/from16 p0, v1

    if-eqz v11, :cond_1e

    .line 1828
    iget-boolean v1, v11, La/A;->h:Z

    if-eqz v1, :cond_1e

    iget-object v1, v11, La/A;->a:Ljava/lang/String;

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    goto/16 :goto_13

    .line 1831
    :cond_14
    iget-object v1, v11, La/A;->c:Ljava/lang/String;

    if-nez v1, :cond_15

    move-object/from16 v1, v19

    goto :goto_c

    :cond_15
    iget-object v1, v11, La/A;->c:Ljava/lang/String;

    .line 1832
    :goto_c
    invoke-static {v11}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v26

    move-object/from16 v27, v6

    invoke-virtual/range {v26 .. v26}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v26, v5

    .line 1833
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 1834
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v28

    move-object/from16 v29, v13

    const-string v13, "watch video"

    if-nez v28, :cond_17

    .line 1835
    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v28

    if-eqz v28, :cond_16

    goto :goto_d

    :cond_16
    const/16 v28, 0x0

    goto :goto_e

    :cond_17
    :goto_d
    const/16 v28, 0x1

    :goto_e
    if-nez v28, :cond_19

    .line 1836
    invoke-virtual {v6, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_19

    .line 1837
    invoke-virtual {v5, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_18

    goto :goto_f

    :cond_18
    const/4 v5, 0x0

    goto :goto_10

    :cond_19
    :goto_f
    const/4 v5, 0x1

    .line 1838
    :goto_10
    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1b

    invoke-virtual {v1, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1b

    .line 1839
    invoke-virtual {v1, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1a

    goto :goto_11

    :cond_1a
    if-eqz v5, :cond_1c

    if-nez v10, :cond_1c

    move-object v10, v11

    goto :goto_12

    :cond_1b
    :goto_11
    if-nez v8, :cond_1c

    move-object v8, v11

    :cond_1c
    :goto_12
    if-eqz v28, :cond_1f

    .line 1846
    invoke-virtual {v11}, La/A;->b()I

    move-result v1

    mul-int/lit8 v5, v7, 0x14

    div-int/lit8 v5, v5, 0x64

    if-lt v1, v5, :cond_1f

    .line 1847
    invoke-virtual {v11}, La/A;->b()I

    move-result v1

    mul-int/lit8 v5, v7, 0x46

    div-int/lit8 v5, v5, 0x64

    if-gt v1, v5, :cond_1f

    if-eqz v9, :cond_1d

    .line 1848
    invoke-virtual {v11}, La/A;->b()I

    move-result v1

    invoke-virtual {v9}, La/A;->b()I

    move-result v5

    if-ge v1, v5, :cond_1f

    :cond_1d
    move-object v9, v11

    goto :goto_14

    :cond_1e
    :goto_13
    move-object/from16 v26, v5

    move-object/from16 v27, v6

    move-object/from16 v29, v13

    :cond_1f
    :goto_14
    move-object/from16 v1, p0

    move-object/from16 v5, v26

    move-object/from16 v6, v27

    move-object/from16 v13, v29

    goto/16 :goto_b

    :cond_20
    move-object/from16 v26, v5

    move-object/from16 v29, v13

    if-eqz v8, :cond_22

    .line 1859
    invoke-virtual {v8}, La/A;->a()I

    move-result v1

    .line 1860
    invoke-virtual {v8}, La/A;->b()I

    move-result v2

    .line 1861
    invoke-static {v0, v8}, Lcom/dualcore/teracookie/Automation;->tapNodeOrBlind(Lcom/dualcore/teracookie/RewardAccessibilityService;La/A;)Z

    move-result v0

    .line 1862
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "event gift_card_watch_tapped {\"centerX\":"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",\"resourceId\":\""

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1866
    iget-object v1, v8, La/A;->c:Ljava/lang/String;

    if-nez v1, :cond_21

    move-object/from16 v1, v19

    goto :goto_15

    :cond_21
    iget-object v1, v8, La/A;->c:Ljava/lang/String;

    :goto_15
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\",\"dispatchAccepted\":"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, v29

    .line 1862
    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_22
    move-object/from16 v2, v29

    const-wide/16 v5, 0x5dc

    .line 1870
    const-string v1, "event gift_card_leftmost_coin_tapped {\"centerX\":"

    if-eqz v9, :cond_23

    if-eqz v25, :cond_23

    .line 1875
    invoke-virtual {v9}, La/A;->a()I

    move-result v3

    .line 1876
    invoke-virtual {v9}, La/A;->b()I

    move-result v8

    mul-int/lit8 v9, v24, 0x3f

    div-int/lit16 v9, v9, 0x3e8

    sub-int/2addr v8, v9

    const/4 v9, 0x1

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 1877
    invoke-virtual {v0, v3, v8}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v9

    .line 1878
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",\"anchoredToCaption\":true,\"dispatchAccepted\":"

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v9, :cond_23

    .line 1885
    invoke-static {v5, v6}, Lcom/dualcore/teracookie/Automation;->sleepBriefly(J)V

    const/4 v0, 0x1

    return v0

    :cond_23
    if-eqz v10, :cond_24

    if-eqz v25, :cond_24

    .line 1891
    invoke-virtual {v10}, La/A;->a()I

    move-result v1

    .line 1892
    invoke-virtual {v10}, La/A;->b()I

    move-result v3

    .line 1893
    invoke-static {v0, v10}, Lcom/dualcore/teracookie/Automation;->tapNodeOrBlind(Lcom/dualcore/teracookie/RewardAccessibilityService;La/A;)Z

    move-result v0

    .line 1894
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "event gift_card_watch_label_tapped {\"centerX\":"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v1, v26

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_24
    if-eqz v25, :cond_25

    .line 1901
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long v8, v8, v22

    const-wide/16 v10, 0x1770

    cmp-long v3, v8, v10

    if-ltz v3, :cond_25

    move/from16 v3, v24

    mul-int/lit16 v8, v3, 0x8f

    .line 1906
    div-int/lit16 v8, v8, 0x3e8

    mul-int/lit16 v9, v3, 0x37f

    .line 1907
    div-int/lit16 v9, v9, 0x3e8

    .line 1908
    invoke-virtual {v0, v8, v9}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v10

    .line 1909
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",\"anchoredToCaption\":false,\"dispatchAccepted\":"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v10, :cond_26

    .line 1915
    invoke-static {v5, v6}, Lcom/dualcore/teracookie/Automation;->sleepBriefly(J)V

    const/4 v0, 0x1

    return v0

    :cond_25
    move/from16 v3, v24

    :cond_26
    const-wide/16 v1, 0x1f4

    .line 1919
    invoke-static {v1, v2}, Lcom/dualcore/teracookie/Automation;->sleepBriefly(J)V

    goto :goto_17

    :cond_27
    :goto_16
    move-wide/from16 v20, v3

    move-wide/from16 v17, v5

    move-wide/from16 v22, v8

    move/from16 v25, v10

    move v3, v1

    const-wide/16 v1, 0x1f4

    .line 1730
    invoke-static {v1, v2}, Lcom/dualcore/teracookie/Automation;->sleepBriefly(J)V

    :goto_17
    move v1, v3

    move-wide/from16 v5, v17

    move-wide/from16 v3, v20

    move-wide/from16 v8, v22

    move/from16 v10, v25

    const/4 v2, 0x0

    goto/16 :goto_0

    :cond_28
    move-wide/from16 v20, v3

    move/from16 v25, v10

    move-object v2, v13

    .line 1921
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "event gift_card_entry_timeout {\"elapsedMs\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1923
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long v3, v3, v20

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ",\"giftTapped\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, v25

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1921
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0
.end method

.method public static openDailyBenefitPanelFromHome(Ljava/lang/Object;)Z
    .locals 8

    .line 6106
    sget-boolean v0, Lcom/dualcore/teracookie/Automation;->chestTappedThisRound:Z

    const/4 v1, 0x0

    if-nez v0, :cond_f

    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 6109
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 6111
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 6112
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_5

    .line 6115
    :cond_1
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->isDailyBenefitPanel(Ljava/util/List;)Z

    move-result v2

    if-nez v2, :cond_e

    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->benefitsPanelVisible(Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_5

    .line 6118
    :cond_2
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->homeMarkersVisible(Ljava/util/List;)Z

    move-result v2

    if-nez v2, :cond_3

    return v1

    :cond_3
    const/4 v2, 0x1

    .line 6121
    sput-boolean v2, Lcom/dualcore/teracookie/Automation;->chestTappedThisRound:Z

    .line 6129
    const-string v3, "none"

    .line 6130
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La/A;

    if-eqz v5, :cond_4

    .line 6131
    iget-object v6, v5, La/A;->c:Ljava/lang/String;

    if-nez v6, :cond_5

    goto :goto_0

    .line 6134
    :cond_5
    iget-object v6, v5, La/A;->c:Ljava/lang/String;

    .line 6135
    const-string v7, "/bonus_bag"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_6

    const-string v7, "/treasure_chest"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 6141
    :cond_6
    invoke-virtual {v5}, La/A;->a()I

    move-result v4

    .line 6142
    invoke-virtual {v5}, La/A;->b()I

    move-result v6

    if-lez v4, :cond_b

    if-gtz v6, :cond_7

    goto :goto_3

    .line 6154
    :cond_7
    iget v3, v5, La/A;->k:I

    iget v7, v5, La/A;->i:I

    sub-int/2addr v3, v7

    iget v7, v5, La/A;->l:I

    iget v5, v5, La/A;->j:I

    sub-int/2addr v7, v5

    invoke-static {v3, v7}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 6157
    invoke-static {v0, v4, v6, v2}, Lcom/dualcore/teracookie/Automation;->closeSitsNear(Ljava/util/List;III)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 6159
    div-int/lit8 v0, v2, 0x4

    sub-int v0, v4, v0

    .line 6160
    div-int/lit8 v2, v2, 0x6

    add-int/2addr v2, v6

    goto :goto_1

    :cond_8
    move v0, v4

    move v2, v6

    :goto_1
    if-lez v0, :cond_a

    if-gtz v2, :cond_9

    goto :goto_2

    :cond_9
    move v4, v0

    move v6, v2

    .line 6166
    :cond_a
    :goto_2
    invoke-virtual {p0, v4, v6}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v0

    .line 6167
    const-string v3, "resource_id"

    goto :goto_4

    :cond_b
    :goto_3
    move v0, v1

    :goto_4
    if-nez v0, :cond_c

    .line 6173
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v0

    .line 6174
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result v2

    mul-int/lit16 v0, v0, 0x35d

    .line 6175
    div-int/lit16 v0, v0, 0x3e8

    mul-int/lit16 v2, v2, 0x294

    div-int/lit16 v2, v2, 0x3e8

    invoke-virtual {p0, v0, v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v0

    .line 6177
    const-string v3, "permille"

    .line 6179
    :cond_c
    const-string v2, "TBHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "event daily_benefit_chest_tapped {\"accepted\":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ",\"how\":\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\",\"screen\":\""

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6182
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "x"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "\"}"

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 6179
    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_d

    const-wide/16 v2, 0x9c4

    .line 6184
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_d
    return v0

    :catch_0
    :cond_e
    :goto_5
    return v1

    .line 6188
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :cond_f
    :goto_6
    return v1
.end method

.method public static openGoldCentreFromHome(Ljava/lang/Object;)Z
    .locals 8

    .line 6025
    const-string v0, "TBHelper"

    .line 0
    const-string v1, "event gold_centre_menu_opened {\"dispatchAccepted\":"

    const-string v2, "event gold_centre_avatar_tapped {\"dispatchAccepted\":"

    .line 6025
    sget-boolean v3, Lcom/dualcore/teracookie/Automation;->goldMenuOpenedThisRound:Z

    const/4 v4, 0x0

    if-nez v3, :cond_8

    instance-of v3, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v3, :cond_0

    goto/16 :goto_1

    .line 6028
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 6030
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 6031
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto/16 :goto_0

    .line 6034
    :cond_1
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->benefitsPanelVisible(Ljava/util/List;)Z

    move-result v5

    if-eqz v5, :cond_2

    return v4

    .line 6037
    :cond_2
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->homeMarkersVisible(Ljava/util/List;)Z

    move-result v3

    if-nez v3, :cond_3

    return v4

    :cond_3
    const/4 v3, 0x1

    .line 6040
    sput-boolean v3, Lcom/dualcore/teracookie/Automation;->goldMenuOpenedThisRound:Z

    .line 6046
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v3

    .line 6047
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result v5

    mul-int/lit8 v6, v3, 0x4f

    .line 6048
    div-int/lit16 v6, v6, 0x3e8

    mul-int/lit8 v7, v5, 0x3e

    div-int/lit16 v7, v7, 0x3e8

    invoke-virtual {p0, v6, v7}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v6

    .line 6050
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ",\"screen\":\""

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "x"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\"}"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v6, :cond_4

    return v4

    :cond_4
    const-wide/16 v6, 0x708

    .line 6056
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    .line 6060
    const-string v2, "Gold \uc13c\ud130"

    invoke-static {p0, v2, v4}, Lcom/dualcore/teracookie/Automation;->tapLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_5

    mul-int/lit16 v3, v3, 0x11a

    .line 6065
    div-int/lit16 v3, v3, 0x3e8

    mul-int/lit16 v5, v5, 0x2cc

    div-int/lit16 v5, v5, 0x3e8

    invoke-virtual {p0, v3, v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v2

    .line 6068
    :cond_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v2, :cond_6

    const-wide/16 v0, 0xbb8

    .line 6071
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_6
    return v2

    :catch_0
    :cond_7
    :goto_0
    return v4

    .line 6075
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :cond_8
    :goto_1
    return v4
.end method

.method static owedBookingSkipReason(IZIZZZ)Ljava/lang/String;
    .locals 0

    if-gtz p0, :cond_0

    .line 927
    const-string p0, "nothing owed"

    return-object p0

    :cond_0
    if-eqz p1, :cond_1

    .line 930
    const-string p0, "account cycle pending"

    return-object p0

    :cond_1
    if-nez p3, :cond_4

    if-nez p4, :cond_4

    if-eqz p5, :cond_2

    goto :goto_0

    :cond_2
    const/16 p0, 0x28

    if-lt p2, p0, :cond_3

    .line 936
    const-string p0, "daily follow-up limit"

    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0

    .line 933
    :cond_4
    :goto_0
    const-string p0, "allowance spent"

    return-object p0
.end method

.method private static pangleDiagnosticDue()Z
    .locals 6

    .line 1101
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1102
    sget-wide v2, Lcom/dualcore/teracookie/Automation;->lastAdvanceDiagnosticAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    const/4 v0, 0x0

    return v0

    .line 1105
    :cond_0
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->lastAdvanceDiagnosticAt:J

    const/4 v0, 0x1

    return v0
.end method

.method private static parseGold(Ljava/lang/String;)J
    .locals 4

    const-wide/16 v0, 0x0

    if-eqz p0, :cond_1

    .line 10563
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 10567
    :cond_0
    :try_start_0
    const-string v2, ","

    const-string v3, ""

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-wide v0
.end method

.method static parseProgress(Ljava/lang/String;)[I
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 44
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 45
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    .line 48
    :cond_1
    sget-object v1, Lcom/dualcore/teracookie/Automation;->PROGRESS:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 49
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-nez v1, :cond_2

    return-object v0

    :cond_2
    const/4 v1, 0x1

    .line 53
    :try_start_0
    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    .line 54
    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    if-ltz v1, :cond_4

    if-lez p0, :cond_4

    if-le v1, p0, :cond_3

    goto :goto_0

    .line 58
    :cond_3
    filled-new-array {v1, p0}, [I

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_4
    :goto_0
    return-object v0
.end method

.method public static pauseBeforeBenefitsRetry()V
    .locals 2

    const-wide/16 v0, 0x4b0

    .line 5790
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 5792
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :goto_0
    return-void
.end method

.method private static performAccountSwitch(Lcom/dualcore/teracookie/RewardAccessibilityService;ILjava/lang/String;)Z
    .locals 6

    .line 7787
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->dailyGoalsMet(Landroid/content/Context;)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    return v0

    .line 7791
    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->resetHostTask(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 7792
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->forceStopHost(Ljava/lang/Object;)Z

    .line 7795
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->switchToNextAccount(Ljava/lang/Object;)Z

    move-result p2

    move v1, v0

    .line 7801
    :goto_0
    const-string v2, "}"

    const-string v3, "TBHelper"

    if-nez p2, :cond_3

    const/4 v4, 0x2

    if-ge v1, v4, :cond_3

    .line 7805
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->allAccountsSpentToday(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 7806
    const-string v1, "event account_cycle_retry_skipped {}"

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_2
    const-wide/16 v4, 0x2ee0

    .line 7813
    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 7818
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->dismissNotRespondingDialog(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    .line 7819
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v4, "event account_cycle_retry {\"attempt\":"

    invoke-direct {p2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7821
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->switchToNextAccount(Ljava/lang/Object;)Z

    move-result p2

    goto :goto_0

    .line 7815
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v0

    :cond_3
    :goto_1
    if-nez p2, :cond_4

    .line 7824
    const-string p0, "event account_cycle_no_switch {}"

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 7832
    :cond_4
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->benefitEntryFailures()I

    move-result p2

    const/4 v1, 0x3

    const/4 v4, 0x1

    if-lt p2, v1, :cond_5

    move v0, v4

    .line 7833
    :cond_5
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetBenefitEntryFailures()V

    .line 7834
    const-string p2, "event benefit_entry_failures_reset {}"

    invoke-static {v3, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7835
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->scheduleCycleRun(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_6

    if-nez v0, :cond_6

    add-int/2addr p1, v4

    .line 7848
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->setCycleCount(Landroid/content/Context;I)V

    .line 7850
    :cond_6
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "event account_cycle_run_booked {\"booked\":"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ",\"entryDriven\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p2
.end method

.method private static pipeList(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 9894
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    if-eqz p0, :cond_1

    .line 9896
    const-string v1, "\\|"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    .line 9897
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    .line 9898
    invoke-virtual {v0, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 9902
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 9903
    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/16 v2, 0x7c

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 9904
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 9906
    :cond_2
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_3

    .line 9907
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 9909
    :cond_3
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 11876
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object p2
.end method

.method static progressForToday(Landroid/content/Context;)Ljava/lang/String;
    .locals 7

    .line 6834
    const-string v0, ""

    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    .line 6838
    :cond_0
    const-string v1, "reward_progress"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 6839
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 6842
    :cond_1
    const-string v2, "reward_progress_at"

    const-wide/16 v3, 0x0

    invoke-interface {p0, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v5

    cmp-long p0, v5, v3

    if-lez p0, :cond_3

    .line 6843
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, v6}, Lcom/dualcore/teracookie/Automation;->dayKeyAt(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    return-object v1

    :catch_0
    :cond_3
    :goto_0
    return-object v0
.end method

.method public static progressUnavailableDetail()Ljava/lang/String;
    .locals 1

    .line 190
    const-string v0, "\uc9c4\ud589 \ubd88\uac00: \ud61c\ud0dd \ud398\uc774\uc9c0 \uc5c6\uc74c (\ub2e4\ub978 \uacc4\uc815\uc73c\ub85c \uc804\ud658)"

    return-object v0
.end method

.method public static promoDismissedThisAttempt(II)Z
    .locals 2

    .line 2415
    sget v0, Lcom/dualcore/teracookie/Automation;->promoRoundSeen:I

    const/4 v1, 0x0

    if-ne p0, v0, :cond_0

    sget v0, Lcom/dualcore/teracookie/Automation;->promoAttemptSeen:I

    if-eq p1, v0, :cond_1

    .line 2416
    :cond_0
    sput p0, Lcom/dualcore/teracookie/Automation;->promoRoundSeen:I

    .line 2417
    sput p1, Lcom/dualcore/teracookie/Automation;->promoAttemptSeen:I

    .line 2418
    sget-object p0, Lcom/dualcore/teracookie/Automation;->promoCountThisAttempt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 2420
    :cond_1
    sget-object p0, Lcom/dualcore/teracookie/Automation;->promoCountThisAttempt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    const/4 p1, 0x1

    if-lt p0, p1, :cond_2

    move v1, p1

    :cond_2
    return v1
.end method

.method public static promoLooksLikeRewardUi(Ljava/lang/Object;)Z
    .locals 5

    .line 2449
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 2452
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 2454
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_8

    .line 2455
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_3

    .line 2459
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/AdCountdownProbe;->fromSnapshot(Ljava/util/List;)I

    move-result v0

    const/4 v2, 0x1

    if-ltz v0, :cond_2

    return v2

    .line 2462
    :cond_2
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/A;

    if-nez v0, :cond_4

    goto :goto_0

    .line 2466
    :cond_4
    iget-object v3, v0, La/A;->c:Ljava/lang/String;

    if-nez v3, :cond_5

    const-string v3, ""

    goto :goto_1

    :cond_5
    iget-object v3, v0, La/A;->c:Ljava/lang/String;

    .line 2467
    :goto_1
    const-string v4, "/tv_get_success"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, "/tv_continue"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, "mbridge_reward"

    .line 2468
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_2

    .line 2471
    :cond_6
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v0

    .line 2472
    const-string v3, "\uc218\ub839 \uc131\uacf5"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "\uc601\uc0c1 \uacc4\uc18d \ubcf4\uae30"

    .line 2473
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "\ubcf4\uc0c1 \uc9c0\uae09"

    .line 2474
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_3

    :cond_7
    :goto_2
    return v2

    :catch_0
    :cond_8
    :goto_3
    return v1
.end method

.method private static promptText(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;IZ)Landroid/widget/TextView;
    .locals 1

    .line 11910
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 11911
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    int-to-float p2, p2

    .line 11912
    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    if-eqz p3, :cond_0

    .line 11913
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->text(Landroid/content/Context;)I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->dim(Landroid/content/Context;)I

    move-result p0

    :goto_0
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p0, 0x11

    .line 11914
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    if-eqz p3, :cond_1

    .line 11915
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_1
    return-object v0
.end method

.method private static readAccountId(Lcom/dualcore/teracookie/RewardAccessibilityService;I)Z
    .locals 9

    .line 7397
    const-string v0, "account_id"

    const-string v1, ""

    const-string v2, "account_order"

    const-string v3, "|"

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, p1, :cond_4

    .line 7398
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v6

    invoke-static {v6}, Lcom/dualcore/teracookie/Automation;->accountIdFromNodes(Ljava/util/List;)Ljava/lang/String;

    move-result-object v6

    .line 7399
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_3

    .line 7408
    invoke-static {p0, v6}, Lcom/dualcore/teracookie/Automation;->resolveAccountKey(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 7409
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 7410
    invoke-interface {v5, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 7411
    invoke-interface {v5, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 7412
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 7413
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 7414
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_0

    move-object v7, v3

    :cond_0
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 7416
    :cond_1
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 7419
    const-string v1, "reward_progress"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "reward_progress_at"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 7421
    :cond_2
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 7422
    const-string v0, "TBHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "event account_identified {\"id\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\",\"storage\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\",\"relinked\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7425
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 7422
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7429
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->ensureAccountName(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v3

    :cond_3
    const-wide/16 v6, 0x384

    .line 7432
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 7435
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :catch_1
    :cond_4
    return v4
.end method

.method private static readAndRememberEmail(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 11715
    const-string v0, "nickname"

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->tapResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "event account_email_not_found {\"account\":\""

    const-string v2, "TBHelper"

    if-nez v0, :cond_0

    .line 11716
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"reason\":\"nickname_not_tapped\"}"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 11720
    :cond_0
    const-string v0, "tv_email"

    const-wide/16 v3, 0x2710

    invoke-static {p0, v0, v3, v4}, Lcom/dualcore/teracookie/Automation;->awaitResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    move-result v0

    if-nez v0, :cond_1

    .line 11721
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"reason\":\"email_not_visible\"}"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 11725
    :cond_1
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->accountEmailFromNodes(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    .line 11726
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 11727
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"reason\":\"email_empty\"}"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 11731
    :cond_2
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 11732
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 11733
    invoke-static {p0, v1, p1}, Lcom/dualcore/teracookie/Automation;->migrateAccount(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 11735
    :cond_3
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "acct_of_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 11736
    invoke-interface {v3, v4, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "email_of_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 11737
    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "email_shown_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 11742
    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 11743
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 11747
    invoke-static {p0, p1, v0}, Lcom/dualcore/teracookie/Automation;->rememberEmailAtStorage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 11755
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v3, "event account_email_read {\"account\":\""

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\",\"email\":\""

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\",\"migratedFrom\":\""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11757
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    :cond_4
    const-string v1, ""

    :cond_5
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\"}"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 11755
    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static readPickerFully(Lcom/dualcore/teracookie/RewardAccessibilityService;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/dualcore/teracookie/RewardAccessibilityService;",
            ")",
            "Ljava/util/List<",
            "La/A;",
            ">;"
        }
    .end annotation

    .line 9325
    const-string v0, "com.google.android.gms"

    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->readForeignWindow(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 9326
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->countPickerEmails(Ljava/util/List;)I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x4

    if-ge v3, v4, :cond_2

    if-lt v2, v4, :cond_0

    goto :goto_2

    :cond_0
    const-wide/16 v4, 0x258

    .line 9332
    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 9337
    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->readForeignWindow(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 9338
    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->countPickerEmails(Ljava/util/List;)I

    move-result v5

    if-gt v5, v2, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, v4

    move v2, v5

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 9334
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :cond_2
    :goto_2
    if-lez v2, :cond_3

    .line 9346
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "event account_picker_read {\"emails\":"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TBHelper"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-object v1
.end method

.method private static recordStageProgress(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 13

    if-eqz p1, :cond_a

    .line 7180
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    if-nez p2, :cond_0

    goto/16 :goto_2

    .line 7183
    :cond_0
    sget-object v0, Lcom/dualcore/teracookie/Automation;->PROGRESS:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p2

    .line 7184
    invoke-virtual {p2}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 7190
    :try_start_0
    invoke-virtual {p2, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    .line 7191
    invoke-virtual {p2, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1

    if-lez p2, :cond_a

    const/16 v3, 0xc8

    if-ge p2, v3, :cond_a

    if-ltz v1, :cond_a

    if-le v1, p2, :cond_2

    goto/16 :goto_2

    .line 7202
    :cond_2
    :try_start_1
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-nez p0, :cond_3

    return-void

    .line 7206
    :cond_3
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->stageLedgerKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 7207
    const-string v3, ""

    invoke-interface {p0, p1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 7209
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 7210
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const/16 v6, 0x3a

    const/16 v7, 0x7c

    if-nez v5, :cond_8

    .line 7211
    const-string v5, "\\|"

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v5, v3

    const/4 v8, 0x0

    move v9, v8

    :goto_0
    if-ge v9, v5, :cond_8

    aget-object v10, v3, v9

    .line 7212
    const-string v11, ":"

    invoke-virtual {v10, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    .line 7213
    array-length v11, v10
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    if-eq v11, v2, :cond_4

    goto :goto_1

    .line 7219
    :cond_4
    :try_start_2
    aget-object v11, v10, v8

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    .line 7220
    aget-object v10, v10, v0

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1

    if-ne v11, p2, :cond_5

    if-le v10, v1, :cond_7

    move v1, v10

    goto :goto_1

    .line 7230
    :cond_5
    :try_start_3
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v12

    if-lez v12, :cond_6

    .line 7231
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 7233
    :cond_6
    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :catch_0
    :cond_7
    :goto_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 7236
    :cond_8
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_9

    .line 7237
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 7239
    :cond_9
    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 7240
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1

    :catch_1
    :cond_a
    :goto_2
    return-void
.end method

.method public static recoverTimedOutAd(Ljava/lang/Object;)Z
    .locals 3

    .line 5605
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->resetHostTask(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 5613
    invoke-static {v1, v0, v2}, Lcom/dualcore/teracookie/TimeoutRecoveryPolicy;->shouldEscalateAfterCleanHome(ZZZ)Z

    move-result v1

    const-string v2, "TBHelper"

    if-eqz v1, :cond_0

    .line 5614
    const-string v0, "event timeout_recovery_force_stop_started {\"reason\":\"home_not_confirmed\",\"expiredAd\":true}"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5617
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->forceStopHost(Ljava/lang/Object;)Z

    move-result v0

    .line 5619
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "event timeout_recovery_force_stop_result {\"homeReady\":"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",\"alreadyEscalated\":true}"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5623
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "event timeout_clean_task_recovery {\"homeReady\":"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public static registerService(Ljava/lang/Object;)V
    .locals 1

    .line 3431
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-eqz v0, :cond_0

    .line 3432
    sget-object v0, Lcom/dualcore/teracookie/Automation;->activeService:Lcom/dualcore/teracookie/ServiceHandle;

    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v0, p0}, Lcom/dualcore/teracookie/ServiceHandle;->register(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private static relaunchHostAfterHome(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z
    .locals 5

    const-string v0, "event host_relaunched_after_home {\"ready\":"

    const/4 v1, 0x0

    .line 9119
    :try_start_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostForeground(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_0

    return v1

    .line 9123
    :cond_0
    const-string v2, "com.dubox.drive"

    const-wide/16 v3, 0x2ee0

    invoke-static {p0, v2, v3, v4}, Lcom/dualcore/teracookie/Automation;->awaitPackage(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    move-result p0

    .line 9124
    const-string v2, "TBHelper"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return v1

    .line 9128
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v1
.end method

.method public static rememberAccount(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 6537
    const-string v0, "account_id"

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 6541
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 6542
    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 6543
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 6544
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 6547
    const-string p1, "reward_progress"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "reward_progress_at"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 6549
    :cond_1
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method

.method private static rememberAccountName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, "name_of_"

    if-eqz p1, :cond_1

    .line 11509
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 11513
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 11514
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 11515
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method

.method public static rememberAccountSnapshot(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 8

    .line 10665
    const-string v0, "account_order"

    .line 0
    const-string v1, "|"

    const-string v2, "prog_"

    const-string v3, "gold_"

    .line 10665
    instance-of v4, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v4, :cond_0

    return-void

    .line 10668
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 10669
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->accountIdFromNodes(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4

    .line 10670
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    return-void

    .line 10673
    :cond_1
    invoke-static {p0, v4}, Lcom/dualcore/teracookie/Automation;->resolveAccountKey(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 10675
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 10676
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 10677
    const-string v7, "account_id"

    invoke-interface {v6, v7, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    if-eqz p1, :cond_2

    .line 10678
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_2

    .line 10679
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v6, v3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 10684
    :cond_2
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->latestProgress(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 10685
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    .line 10686
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v6, p1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 10689
    :cond_3
    const-string p0, ""

    invoke-interface {v5, v0, p0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 10690
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 10691
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    move-object p0, v1

    :cond_4
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v6, v0, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 10693
    :cond_5
    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static rememberAccountSnapshotSafe(Ljava/lang/Object;)V
    .locals 2

    .line 10549
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v0, :cond_0

    return-void

    .line 10552
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 10553
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->registerService(Ljava/lang/Object;)V

    .line 10554
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->latestGold(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 10555
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->rememberAccountSnapshot(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10558
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->parseGold(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->creditGoldEarnedWhileAway(Lcom/dualcore/teracookie/RewardAccessibilityService;J)V

    return-void
.end method

.method private static rememberEmailAccount(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const-string v0, "acct_of_"

    if-eqz p1, :cond_2

    .line 9769
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 9776
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 9777
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 9780
    invoke-static {p0, v1, p1}, Lcom/dualcore/teracookie/Automation;->isStorageSharedWithOtherEmail(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 9781
    invoke-static {p0, v1, p2}, Lcom/dualcore/teracookie/Automation;->migrateAccount(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 9784
    :cond_1
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method

.method private static rememberEmailAtStorage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string v0, "storage_of_"

    const-string v1, "email_at_"

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    .line 7580
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    if-eqz p2, :cond_2

    .line 7581
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 7585
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 7586
    invoke-interface {p0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 7587
    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 7588
    invoke-static {p2}, Lcom/dualcore/teracookie/Automation;->maskEmail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 7589
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 7590
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 7592
    :cond_1
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method

.method private static declared-synchronized rememberPickerRoster(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)V"
        }
    .end annotation

    const-class v0, Lcom/dualcore/teracookie/Automation;

    monitor-enter v0

    .line 6693
    :try_start_0
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v1

    .line 6694
    sget-object v2, Lcom/dualcore/teracookie/Automation;->pickerDay:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 6695
    sget-object v2, Lcom/dualcore/teracookie/Automation;->pickerRoster:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 6696
    sput-object v1, Lcom/dualcore/teracookie/Automation;->pickerDay:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    if-nez p0, :cond_1

    .line 6698
    monitor-exit v0

    return-void

    .line 6699
    :cond_1
    :try_start_1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_2

    .line 6700
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_3

    goto :goto_0

    .line 6701
    :cond_3
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v1

    .line 6702
    const-string v2, "@"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    sget-object v2, Lcom/dualcore/teracookie/Automation;->pickerRoster:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 6704
    :cond_4
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static rememberService(Ljava/lang/Object;)V
    .locals 1

    .line 3051
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-eqz v0, :cond_0

    .line 3052
    sput-object p0, Lcom/dualcore/teracookie/Automation;->lastService:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public static rememberedAccount(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 6557
    const-string v0, ""

    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "account_id"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v0
.end method

.method private static removeAdFamilyLabel(Landroid/view/WindowManager;Landroid/view/View;ZJ)V
    .locals 1

    const-string v0, "event ad_family_label_hidden {\"adGone\":"

    .line 2834
    :try_start_0
    invoke-interface {p0, p1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2838
    :catch_0
    sget-object p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    if-ne p0, p1, :cond_0

    const/4 p0, 0x0

    .line 2839
    sput-object p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    .line 2840
    sput-object p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelWindow:Landroid/view/WindowManager;

    const/4 p0, 0x0

    .line 2841
    sput-boolean p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelRequested:Z

    .line 2842
    const-string p0, ""

    sput-object p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    .line 2843
    sput-object p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;

    .line 2846
    :cond_0
    :try_start_1
    const-string p0, "TBHelper"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, ",\"ageMs\":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, "}"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method

.method public static reportProgressUnavailable(Ljava/lang/Object;)V
    .locals 1

    .line 7761
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-eqz v0, :cond_0

    .line 7762
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->showProgressUnavailable(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    :cond_0
    return-void
.end method

.method public static resetAdPatternTracking()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 1330
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->pangleAdSeenAt:J

    .line 1331
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->vungleAdSeenAt:J

    .line 1332
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->vungleCloseSeenAt:J

    .line 1333
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->countdownSeenAt:J

    const/4 v0, 0x0

    .line 1334
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->mbridgePlayableSkipSeenThisAd:Z

    .line 1338
    invoke-static {}, Lcom/dualcore/teracookie/AdPatternTrace;->resetForNewAd()V

    .line 1339
    invoke-static {}, Lcom/dualcore/teracookie/AdCloseController;->resetVungleCloseAttempts()V

    return-void
.end method

.method public static resetAdStartFailures()V
    .locals 1

    const/4 v0, 0x0

    .line 7031
    sput v0, Lcom/dualcore/teracookie/Automation;->adStartFailures:I

    return-void
.end method

.method public static resetAdStartLatency()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 3282
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->slowStartUntilMs:J

    return-void
.end method

.method public static resetAdsThisRound()V
    .locals 1

    const/4 v0, 0x0

    .line 3039
    sput v0, Lcom/dualcore/teracookie/Automation;->adsThisRound:I

    .line 3040
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->usedFallbackCloseLastAd:Z

    return-void
.end method

.method public static resetAdvancePageTracking()V
    .locals 1

    const/4 v0, 0x0

    .line 1127
    sput v0, Lcom/dualcore/teracookie/Automation;->advancePageTaps:I

    return-void
.end method

.method public static resetBenefitEntryFailures()V
    .locals 1

    const/4 v0, 0x0

    .line 240
    sput v0, Lcom/dualcore/teracookie/Automation;->consecutiveEntryFailures:I

    return-void
.end method

.method public static resetChestTap()V
    .locals 1

    const/4 v0, 0x0

    .line 6230
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->chestTappedThisRound:Z

    return-void
.end method

.method public static resetCloseTapDedupe()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 2227
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->lastCloseTapAt:J

    const/4 v0, 0x0

    .line 2228
    sput v0, Lcom/dualcore/teracookie/Automation;->lastCloseTapX:I

    .line 2229
    sput v0, Lcom/dualcore/teracookie/Automation;->lastCloseTapY:I

    return-void
.end method

.method static resetCycleCount(Landroid/content/Context;)V
    .locals 2

    .line 10156
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "account_cycle_day"

    .line 10157
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "account_cycle_count"

    const/4 v1, 0x0

    .line 10158
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 10159
    const-string p0, "TBHelper"

    const-string v0, "event account_cycle_count_reset {}"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static resetEarlyCloseProbe()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 5952
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->lastProbeAt:J

    return-void
.end method

.method public static resetEmailsTried()V
    .locals 1

    .line 9677
    sget-object v0, Lcom/dualcore/teracookie/Automation;->emailsTriedThisRun:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method public static resetGoldCatalogueVerdict()V
    .locals 1

    const/4 v0, 0x0

    .line 577
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCatalogueSeenThisRound:Z

    return-void
.end method

.method public static resetGoldCentreRecovery()V
    .locals 1

    const/4 v0, 0x0

    .line 5993
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCentreTried:Z

    .line 5994
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldMenuOpenedThisRound:Z

    .line 5995
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCatalogueSeenThisRound:Z

    .line 5996
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->chestTappedThisRound:Z

    return-void
.end method

.method public static resetHostIfStuck(Ljava/lang/Object;)V
    .locals 2

    .line 1533
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v0, :cond_0

    return-void

    .line 1536
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 1538
    :try_start_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->isStuckOnSameScreen(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 1541
    :cond_1
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetStuckScreen()V

    const/4 v0, 0x1

    .line 1544
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->giftCardFallbackCooldown:Z

    .line 1545
    const-string v0, "TBHelper"

    const-string v1, "event stuck_screen_reset_host {}"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1548
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->resetHostTask(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1549
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->forceStopHost(Ljava/lang/Object;)Z

    :cond_2
    const-wide/16 v0, 0x9c4

    .line 1551
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 1553
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :catch_1
    :goto_0
    return-void
.end method

.method public static resetHostTask(Ljava/lang/Object;)Z
    .locals 6

    .line 5568
    const-string v0, "TBHelper"

    .line 0
    const-string v1, "event host_task_reset {\"ready\":"

    .line 5568
    instance-of v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return v3

    .line 5571
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x2

    .line 5573
    :try_start_0
    invoke-virtual {p0, v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->t(I)Z

    const-wide/16 v4, 0x4b0

    .line 5574
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 5575
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 5576
    invoke-static {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->s(Landroid/content/Context;)Z

    :cond_1
    const-wide/16 v4, 0x258

    .line 5580
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    const-wide/16 v4, 0x4e20

    .line 5583
    invoke-static {p0, v4, v5}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z

    move-result p0

    .line 5584
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 5591
    :catch_0
    const-string p0, "event host_task_reset_failed {}"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 5588
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v3
.end method

.method static resetLoadCheckForTest()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 2278
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->adStartForLoadCheck:J

    return-void
.end method

.method public static resetLoadRetryBudget()V
    .locals 2

    .line 2356
    sget-object v0, Lcom/dualcore/teracookie/Automation;->loadRetryCountThisRound:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method public static resetMediaAdvanceTracking()V
    .locals 1

    const/4 v0, 0x0

    .line 1182
    sput v0, Lcom/dualcore/teracookie/Automation;->mediaAdvanceTaps:I

    return-void
.end method

.method public static resetPromoCount()V
    .locals 2

    .line 2396
    sget-object v0, Lcom/dualcore/teracookie/Automation;->promoCount:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method public static resetRewardCountdown()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 4735
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->countdownSeenAt:J

    .line 4737
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->lastRewardCountdownSampleAt:J

    return-void
.end method

.method public static resetStallTracking()V
    .locals 2

    .line 1319
    const-string v0, ""

    sput-object v0, Lcom/dualcore/teracookie/Automation;->stallSignature:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 1320
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->stallSince:J

    const/4 v0, 0x0

    .line 1321
    sput v0, Lcom/dualcore/teracookie/Automation;->stallTaps:I

    return-void
.end method

.method public static resetStuckScreen()V
    .locals 1

    .line 6989
    const-string v0, ""

    sput-object v0, Lcom/dualcore/teracookie/Automation;->lastStuckSignature:Ljava/lang/String;

    const/4 v0, 0x0

    .line 6990
    sput v0, Lcom/dualcore/teracookie/Automation;->stuckRepeats:I

    return-void
.end method

.method public static resetWrongPageGuard()V
    .locals 1

    const/4 v0, 0x0

    .line 1565
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->wrongPageEscaped:Z

    .line 1566
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->giftCardFallbackCooldown:Z

    return-void
.end method

.method private static resolveAccountKey(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const-string v0, "event account_key_relinked {\"storage\":\""

    const-string v1, "storage_of_"

    const-string v2, "email_at_"

    .line 7462
    const-string v3, ""

    if-eqz p0, :cond_a

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto/16 :goto_3

    .line 7466
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 7467
    const-string v4, "account_id"

    invoke-interface {p0, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 7468
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    return-object v4

    .line 7471
    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2

    move-object v2, v3

    goto :goto_0

    .line 7472
    :cond_2
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 7473
    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    return-object p1

    .line 7476
    :cond_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p0, v5, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4

    .line 7477
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_6

    .line 7481
    :cond_4
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->maskEmail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 7482
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_5

    .line 7483
    invoke-static {p0, v2}, Lcom/dualcore/teracookie/Automation;->fullEmailFor(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 7485
    :cond_5
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    .line 7486
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 7487
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    move-object v5, p0

    :cond_6
    if-nez v5, :cond_7

    move-object p0, v3

    goto :goto_1

    .line 7493
    :cond_7
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_1
    if-nez v4, :cond_8

    goto :goto_2

    .line 7494
    :cond_8
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 7492
    :goto_2
    invoke-static {p1, v2, p0, v3}, Lcom/dualcore/teracookie/Automation;->resolveAccountKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 7495
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 7496
    const-string v1, "TBHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\",\"key\":\""

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\"}"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_9
    return-object p0

    :catch_0
    return-object p1

    :cond_a
    :goto_3
    if-nez p1, :cond_b

    move-object p1, v3

    :cond_b
    return-object p1
.end method

.method static resolveAccountKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_4

    .line 7543
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p1, :cond_3

    .line 7546
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_3

    .line 7549
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    .line 7550
    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    if-eqz p3, :cond_3

    .line 7556
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    return-object p2

    :cond_3
    :goto_0
    return-object p0

    .line 7544
    :cond_4
    :goto_1
    const-string p0, ""

    return-object p0
.end method

.method private static restMatches(Ljava/lang/String;Ljava/lang/String;II)Z
    .locals 4

    .line 10088
    :cond_0
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ge p2, v0, :cond_6

    .line 10089
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v3, 0x2a

    if-ne v0, v3, :cond_3

    .line 10091
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_1

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v3, :cond_1

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 10094
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lt p2, v0, :cond_2

    return v2

    .line 10097
    :cond_2
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 10098
    invoke-virtual {p0, v0, p3}, Ljava/lang/String;->indexOf(II)I

    move-result p3

    if-gez p3, :cond_0

    return v1

    .line 10104
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge p3, v2, :cond_5

    invoke-virtual {p0, p3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-eq v2, v0, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 p3, p3, 0x1

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_5
    :goto_2
    return v1

    .line 10111
    :cond_6
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-eq p3, p0, :cond_7

    const/16 p0, 0x40

    invoke-virtual {p1, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-gez p0, :cond_8

    :cond_7
    move v1, v2

    :cond_8
    return v1
.end method

.method public static restartHost(Ljava/lang/Object;)V
    .locals 2

    .line 4911
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v0, :cond_0

    return-void

    .line 4914
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 4915
    const-string v0, "TBHelper"

    const-string v1, "event benefit_entry_host_restarting {}"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x2

    .line 4917
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->t(I)Z

    const-wide/16 v0, 0x320

    .line 4918
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 4919
    const-string v0, "activity"

    .line 4920
    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    if-eqz v0, :cond_1

    .line 4922
    const-string v1, "com.dubox.drive"

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V

    :cond_1
    const-wide/16 v0, 0x1f4

    .line 4924
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 4925
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 4926
    invoke-static {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->s(Landroid/content/Context;)Z

    :cond_2
    const-wide/16 v0, 0x9c4

    .line 4928
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 4930
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :catch_1
    :goto_0
    return-void
.end method

.method public static restartIfBlankWebView(Ljava/lang/Object;)V
    .locals 7

    const-string v0, "event blank_webview_restarting {\"noClose\":"

    .line 3881
    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v1, :cond_0

    return-void

    .line 3884
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 3886
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    .line 3887
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->isBlankWebView(Ljava/util/List;)Z

    move-result v2

    .line 3890
    sget-wide v3, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_1

    .line 3891
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    sub-long/2addr v3, v5

    const-wide/32 v5, 0xafc8

    cmp-long v3, v3, v5

    if-lez v3, :cond_1

    .line 3892
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v3

    .line 3893
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result v4

    .line 3892
    invoke-static {v1, v3, v4}, Lcom/dualcore/teracookie/ScreenClassifier;->noCloseAdSurface(Ljava/util/List;II)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-nez v2, :cond_2

    if-nez v1, :cond_2

    return-void

    .line 3897
    :cond_2
    const-string v2, "TBHelper"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3899
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    const-wide/16 v0, 0x9c4

    .line 3900
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_1

    .line 3902
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :catch_1
    :goto_1
    return-void
.end method

.method public static rewardCountdownActive()Z
    .locals 4

    .line 4810
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->countdownSeenAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 4811
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/dualcore/teracookie/Automation;->countdownSeenAt:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x2bf20

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static rewardCountdownInSnapshot(Ljava/util/List;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)I"
        }
    .end annotation

    .line 4767
    invoke-static {p0}, Lcom/dualcore/teracookie/AdCountdownProbe;->fromSnapshot(Ljava/util/List;)I

    move-result p0

    if-ltz p0, :cond_0

    .line 4769
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->markRewardCountdownSeen()V

    :cond_0
    return p0
.end method

.method public static rewardCountdownOnScreen(Ljava/util/List;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    .line 4800
    invoke-static {p0}, Lcom/dualcore/teracookie/AdCountdownProbe;->fromSnapshot(Ljava/util/List;)I

    move-result p0

    if-gez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 4804
    :cond_0
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->markRewardCountdownSeen()V

    const/4 p0, 0x1

    return p0
.end method

.method public static rewardEarned(Ljava/lang/Object;Z)Z
    .locals 11

    const-string v0, "event ad_verdict_final {\"earned\":"

    .line 6885
    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v1, :cond_0

    return p1

    .line 6888
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 6889
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->registerService(Ljava/lang/Object;)V

    .line 6892
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->hideAdFamilyLabel()V

    .line 6893
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    .line 6894
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->goldFromNodes(Ljava/util/List;)J

    move-result-wide v2

    .line 6895
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->storedGold(Landroid/content/Context;)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v8, v2, v6

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-lez v8, :cond_1

    cmp-long v6, v4, v6

    if-lez v6, :cond_1

    cmp-long v6, v2, v4

    if-lez v6, :cond_1

    move v6, v9

    goto :goto_0

    :cond_1
    move v6, v10

    :goto_0
    if-lez v8, :cond_2

    .line 6898
    invoke-static {p0, v2, v3}, Lcom/dualcore/teracookie/Automation;->storeGold(Landroid/content/Context;J)V

    :cond_2
    if-nez p1, :cond_4

    if-eqz v6, :cond_3

    goto :goto_1

    :cond_3
    move v9, v10

    .line 6901
    :cond_4
    :goto_1
    invoke-static {v9}, Lcom/dualcore/teracookie/AdCloseController;->onRewardVerdict(Z)V

    .line 6907
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->isRewardConfirmedScreen(Ljava/util/List;)Z

    move-result v1

    .line 6908
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "event reward_judged {\"byProgress\":"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ",\"byGold\":"

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ",\"goldBefore\":"

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"goldNow\":"

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"earned\":"

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ",\"confirmedPanel\":"

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "TBHelper"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6917
    :try_start_0
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentAttemptNumber()I

    move-result p1

    .line 6918
    sget-boolean v2, Lcom/dualcore/teracookie/Automation;->usedFallbackCloseLastAd:Z

    invoke-static {p1, v9, v2}, Lcom/dualcore/teracookie/Automation;->adVerdictFor(IZZ)I

    move-result v2

    .line 6919
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ",\"attempts\":"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ",\"verdict\":\""

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6922
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->adVerdictLabel(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\"}"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 6919
    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    if-eqz v9, :cond_5

    .line 6927
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->countRound(Landroid/content/Context;)V

    .line 6931
    :cond_5
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->maybeRestartHostForMemory(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    .line 6932
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->rememberService(Ljava/lang/Object;)V

    return v9
.end method

.method public static roundDeadlineMs(I)J
    .locals 2

    .line 4853
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->rewardCountdownActive()Z

    move-result p0

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->isPangleAdRecent()Z

    move-result v0

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->isVungleCloseRecent()Z

    move-result v1

    .line 4852
    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/AdTimingPolicy;->roundDeadlineMs(ZZZ)J

    move-result-wide v0

    return-wide v0
.end method

.method public static roundsToday(Landroid/content/Context;)I
    .locals 5

    .line 6738
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->knownAccounts(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v4, v0, v2

    .line 6739
    invoke-static {p0, v4}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return v3
.end method

.method public static runAliCheckin(Ljava/lang/Object;)V
    .locals 12

    .line 10286
    const-string v0, "\ubc1b\uae30"

    const-string v1, "\ucf54\uc778 \ub354 \ubc1b\uae30"

    const-string v2, "com.alibaba.aliexpresshd"

    instance-of v3, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v3, :cond_0

    return-void

    .line 10289
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 10290
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->isAliCheckinEnabled(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_1

    return-void

    .line 10293
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->aliDoneToday(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_2

    return-void

    .line 10296
    :cond_2
    const-string v3, "event ali_checkin_begin {}"

    const-string v4, "TBHelper"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 10300
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_4

    :catch_0
    const/4 v3, 0x0

    .line 10304
    :goto_0
    const-string v5, "ali_checkin_failed"

    if-nez v3, :cond_3

    .line 10308
    :try_start_1
    new-instance v3, Landroid/content/Intent;

    const-string v6, "android.intent.action.MAIN"

    invoke-direct {v3, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 10309
    const-string v6, "android.intent.category.LAUNCHER"

    invoke-virtual {v3, v6}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 10310
    const-string v6, "com.aliexpress.app.FirstActivity"

    invoke-virtual {v3, v2, v6}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_3
    const v6, 0x10008000

    .line 10312
    invoke-virtual {v3, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 10313
    invoke-virtual {p0, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->startActivity(Landroid/content/Intent;)V

    const-wide/16 v6, 0x5dc

    .line 10314
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    .line 10318
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->closeAliPoplayer(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    .line 10319
    const-string v3, "\uacc4\uc815"

    const-wide/16 v8, 0x4e20

    invoke-static {p0, v2, v3, v8, v9}, Lcom/dualcore/teracookie/Automation;->tapForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v3

    if-nez v3, :cond_4

    .line 10320
    const-string v0, "account tab not found"

    invoke-static {v5, v0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 10321
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveAli(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 10368
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    return-void

    .line 10324
    :cond_4
    :try_start_2
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    .line 10325
    const-string v3, "\ucf54\uc778\ubc1b\uae30"

    const-wide/16 v6, 0x3a98

    invoke-static {p0, v2, v3, v6, v7}, Lcom/dualcore/teracookie/Automation;->tapForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v3

    if-nez v3, :cond_5

    .line 10326
    const-string v0, "coin entry not found"

    invoke-static {v5, v0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 10327
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveAli(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 10368
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    return-void

    :cond_5
    const-wide/16 v10, 0x4b0

    .line 10330
    :try_start_3
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V

    .line 10332
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->closeAliPoplayer(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    const-wide/16 v10, 0xbb8

    .line 10333
    invoke-static {p0, v2, v1, v10, v11}, Lcom/dualcore/teracookie/Automation;->awaitForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v3
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-string v10, "event ali_checkin_already_done {}"

    if-eqz v3, :cond_6

    .line 10334
    :try_start_4
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->markAliDone(Landroid/content/Context;)V

    .line 10335
    invoke-static {v4, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 10336
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveAli(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 10368
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    return-void

    .line 10339
    :cond_6
    :try_start_5
    invoke-static {p0, v2, v0, v8, v9}, Lcom/dualcore/teracookie/Automation;->awaitForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v3

    if-nez v3, :cond_8

    .line 10340
    invoke-static {p0, v2, v1}, Lcom/dualcore/teracookie/Automation;->hasForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 10341
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->markAliDone(Landroid/content/Context;)V

    .line 10342
    invoke-static {v4, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 10344
    :cond_7
    const-string v0, "claim button not found"

    invoke-static {v5, v0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 10346
    :goto_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveAli(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 10368
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    return-void

    :cond_8
    const-wide/16 v8, 0x1388

    .line 10349
    :try_start_6
    invoke-static {p0, v2, v0, v8, v9}, Lcom/dualcore/teracookie/Automation;->tapForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v0

    if-nez v0, :cond_9

    .line 10350
    const-string v0, "claim tap failed"

    invoke-static {v5, v0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 10351
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveAli(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    :try_end_6
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 10368
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    return-void

    :cond_9
    const-wide/16 v8, 0x9c4

    .line 10354
    :try_start_7
    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V

    .line 10355
    invoke-static {p0, v2, v1, v6, v7}, Lcom/dualcore/teracookie/Automation;->awaitForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 10356
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->markAliDone(Landroid/content/Context;)V

    .line 10357
    const-string v0, "event ali_checkin_done {}"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 10359
    :cond_a
    const-string v0, "done state not confirmed"

    invoke-static {v5, v0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 10361
    :goto_2
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveAli(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    :try_end_7
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_7} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_3

    .line 10365
    :catch_1
    :try_start_8
    const-string v0, "exception"

    invoke-static {v5, v0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 10366
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveAli(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    goto :goto_3

    .line 10363
    :catch_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 10368
    :goto_3
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    return-void

    :goto_4
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 10369
    throw v0
.end method

.method static sameAccountEmail(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z
    .locals 5

    .line 9963
    const-string v0, ""

    .line 0
    const-string v1, "email_shown_"

    const-string v2, "email_of_"

    const/4 v3, 0x0

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_0

    .line 9966
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 9967
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    const/16 v4, 0x40

    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-gez v4, :cond_1

    goto :goto_0

    .line 9970
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 9971
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    return v3

    .line 9975
    :cond_2
    :try_start_0
    invoke-static {p2}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    .line 9976
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 9977
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 9978
    invoke-static {p0, v2}, Lcom/dualcore/teracookie/Automation;->emailMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_3

    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->emailMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_4

    :cond_3
    const/4 p0, 0x1

    return p0

    :catch_0
    :cond_4
    :goto_0
    return v3
.end method

.method public static sampleRewardCountdownFromService()V
    .locals 6

    .line 3391
    :try_start_0
    sget-object v0, Lcom/dualcore/teracookie/Automation;->activeService:Lcom/dualcore/teracookie/ServiceHandle;

    invoke-virtual {v0}, Lcom/dualcore/teracookie/ServiceHandle;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v0, :cond_0

    return-void

    .line 3400
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 3401
    const-class v3, Lcom/dualcore/teracookie/Automation;

    monitor-enter v3
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 3402
    :try_start_1
    sget-wide v4, Lcom/dualcore/teracookie/Automation;->lastRewardCountdownSampleAt:J

    invoke-static {v1, v2, v4, v5}, Lcom/dualcore/teracookie/Automation;->shouldSampleRewardCountdown(JJ)Z

    move-result v4

    if-nez v4, :cond_1

    .line 3403
    monitor-exit v3

    return-void

    .line 3405
    :cond_1
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->lastRewardCountdownSampleAt:J

    .line 3406
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3407
    :try_start_2
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 3408
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    .line 3411
    :cond_2
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->hasRewardCountdown(Ljava/util/List;)Z
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :cond_3
    :goto_0
    return-void

    :catchall_0
    move-exception v0

    .line 3406
    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :goto_1
    return-void
.end method

.method private static scheduleCycleRun(Landroid/content/Context;)Z
    .locals 9

    const/4 v0, 0x0

    .line 10219
    :try_start_0
    const-string v1, "alarm"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AlarmManager;

    .line 10220
    invoke-static {p0, v0}, La/g;->q(Landroid/content/Context;I)Landroid/app/PendingIntent;

    move-result-object v2

    if-eqz v1, :cond_1

    if-nez v2, :cond_0

    goto :goto_0

    .line 10224
    :cond_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v3, "account_cycle_pending"

    const/4 v4, 0x1

    invoke-interface {p0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v3, "account_cycle_booked_at"

    .line 10225
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-interface {p0, v3, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 10226
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x3a98

    add-long/2addr v5, v7

    invoke-static {v1, v5, v6, v2}, Lcom/dualcore/teracookie/Automation;->setAlarm(Landroid/app/AlarmManager;JLandroid/app/PendingIntent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return v4

    :catch_0
    :cond_1
    :goto_0
    return v0
.end method

.method public static scheduleRetry(Landroid/content/Context;I)Z
    .locals 9

    .line 12034
    const-string v0, "schedule_retry_day"

    const/4 v1, 0x0

    if-eqz p0, :cond_7

    if-lez p1, :cond_0

    goto :goto_2

    .line 12039
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 12040
    const-string v2, "schedule_enabled"

    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 12046
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->allAccountsSpentToday(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 12047
    const-string p0, "TBHelper"

    const-string p1, "event schedule_retry_skipped_all_spent {}"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 12050
    :cond_2
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "schedule_retry_count"

    if-eqz v2, :cond_3

    .line 12051
    :try_start_1
    invoke-interface {p1, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    goto :goto_0

    :cond_3
    move v2, v1

    :goto_0
    const/4 v4, 0x3

    if-lt v2, v4, :cond_4

    return v1

    .line 12055
    :cond_4
    const-string v4, "alarm"

    invoke-virtual {p0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/AlarmManager;

    .line 12056
    invoke-static {p0, v1}, La/g;->q(Landroid/content/Context;I)Landroid/app/PendingIntent;

    move-result-object p0

    if-eqz v4, :cond_6

    if-nez p0, :cond_5

    goto :goto_1

    .line 12060
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/32 v7, 0x36ee80

    add-long/2addr v5, v7

    .line 12061
    invoke-static {v4, v5, v6, p0}, Lcom/dualcore/teracookie/Automation;->setAlarm(Landroid/app/AlarmManager;JLandroid/app/PendingIntent;)V

    .line 12062
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 p1, 0x1

    add-int/2addr v2, p1

    .line 12063
    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    return p1

    :catch_0
    :cond_6
    :goto_1
    return v1

    .line 12035
    :cond_7
    :goto_2
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->clearRetries(Landroid/content/Context;)V

    return v1
.end method

.method public static scheduledRounds(Landroid/content/Context;)I
    .locals 4

    const/4 v0, 0x0

    .line 635
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    if-nez v1, :cond_0

    return v0

    .line 639
    :cond_0
    const-string v2, "rounds"

    const/16 v3, 0x12c

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 640
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->rememberedAccount(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    rsub-int p0, p0, 0xc8

    if-gtz p0, :cond_1

    return v0

    .line 646
    :cond_1
    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return v0
.end method

.method private static setAccountRounds(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 3

    const-string v0, "rounds_"

    const-string v1, "rounds_day_"

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    .line 7150
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/16 v2, 0xc8

    .line 7154
    :try_start_0
    invoke-static {v2, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v2, 0x0

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 7155
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 7156
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 7157
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 7158
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method

.method public static setAlarm(Landroid/app/AlarmManager;JLandroid/app/PendingIntent;)V
    .locals 3

    if-eqz p0, :cond_2

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 12079
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_1

    invoke-virtual {p0}, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 12080
    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 12086
    :catch_0
    :cond_1
    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static setAliCheckinEnabled(Landroid/content/Context;Z)V
    .locals 1

    .line 10250
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "ali_checkin"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static setCycleCount(Landroid/content/Context;I)V
    .locals 2

    .line 10134
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "account_cycle_day"

    .line 10135
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "account_cycle_count"

    .line 10136
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static setMultiAccountEnabled(Landroid/content/Context;Z)V
    .locals 1

    .line 6485
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "multi_account"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static settingsNodes(Lcom/dualcore/teracookie/RewardAccessibilityService;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/dualcore/teracookie/RewardAccessibilityService;",
            ")",
            "Ljava/util/List<",
            "La/A;",
            ">;"
        }
    .end annotation

    .line 5468
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 5469
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->hasSettingsNode(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 5472
    :cond_0
    iget-object v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 5473
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "com.dubox.drive"

    .line 5474
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "com.dualcore.teracookie"

    .line 5475
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 5476
    invoke-virtual {p0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->readForeignWindow(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 5477
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    .line 5481
    :cond_1
    sget-object v1, Lcom/dualcore/teracookie/Automation;->SETTINGS_PACKAGES:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 5482
    invoke-virtual {p0, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->readForeignWindow(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 5483
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    return-object v4

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    if-eqz v0, :cond_4

    goto :goto_1

    .line 5487
    :cond_4
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_1
    return-object v0
.end method

.method static sharedStorageAccountId(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_3

    .line 9576
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p2, :cond_2

    if-eqz p1, :cond_2

    .line 9579
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    .line 9582
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ":"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_2
    :goto_0
    return-object p0

    .line 9577
    :cond_3
    :goto_1
    const-string p0, ""

    return-object p0
.end method

.method private static shortName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2f

    .line 11445
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_0

    const/4 v1, 0x0

    .line 11446
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public static shouldProbeEarlyClose(J)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static shouldReportProgressUnavailable(I)Z
    .locals 1

    const/4 v0, 0x3

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static shouldRestartHostForBenefits(I)Z
    .locals 1

    const/16 v0, 0xc

    if-eq p0, v0, :cond_1

    const/16 v0, 0x14

    if-ne p0, v0, :cond_0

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

.method public static shouldRetryAsLoadFailure()Z
    .locals 5

    .line 2322
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->lastWatchDurationMs()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ltz v2, :cond_0

    .line 2323
    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->wasAdLoadFailure(J)Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    .line 2325
    :goto_0
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->clearLoadCheckStart()V

    if-nez v2, :cond_1

    return v4

    .line 2329
    :cond_1
    sget-object v2, Lcom/dualcore/teracookie/Automation;->loadRetries:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 2330
    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logAdLoadFailedRetry(J)V

    return v3
.end method

.method static shouldSampleRewardCountdown(JJ)Z
    .locals 0

    .line 3421
    invoke-static {p0, p1, p2, p3}, Lcom/dualcore/teracookie/AdTimingPolicy;->shouldSampleCountdown(JJ)Z

    move-result p0

    return p0
.end method

.method public static shouldSendCloseTap(II)Z
    .locals 6

    .line 2210
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 2211
    sget-wide v2, Lcom/dualcore/teracookie/Automation;->lastCloseTapAt:J

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-eqz v4, :cond_0

    sub-long v2, v0, v2

    const-wide/16 v4, 0xbb8

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    sget v2, Lcom/dualcore/teracookie/Automation;->lastCloseTapX:I

    if-ne v2, p0, :cond_0

    sget v2, Lcom/dualcore/teracookie/Automation;->lastCloseTapY:I

    if-ne v2, p1, :cond_0

    .line 2215
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "event close_tap_suppressed {\"centerX\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ",\"centerY\":"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TBHelper"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 2219
    :cond_0
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->lastCloseTapAt:J

    .line 2220
    sput p0, Lcom/dualcore/teracookie/Automation;->lastCloseTapX:I

    .line 2221
    sput p1, Lcom/dualcore/teracookie/Automation;->lastCloseTapY:I

    const/4 p0, 0x1

    return p0
.end method

.method static shouldSwitchAccountOnEnd(Ljava/lang/String;ZIIZI)Z
    .locals 7

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    .line 116
    invoke-static/range {v0 .. v6}, Lcom/dualcore/teracookie/Automation;->shouldSwitchAccountOnEnd(Ljava/lang/String;ZIIZII)Z

    move-result p0

    return p0
.end method

.method static shouldSwitchAccountOnEnd(Ljava/lang/String;ZIIZII)Z
    .locals 0

    const/4 p5, 0x0

    if-nez p1, :cond_0

    return p5

    .line 127
    :cond_0
    const-string p1, "not_spent"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x3

    if-ge p6, p0, :cond_1

    return p5

    :cond_1
    if-nez p4, :cond_3

    if-lt p2, p3, :cond_2

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_0
    return p5
.end method

.method private static show(Landroid/widget/TextView;Ljava/lang/String;I)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_2

    .line 11859
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 11863
    :cond_1
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11864
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x0

    .line 11865
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    :cond_2
    :goto_0
    const/16 p1, 0x8

    .line 11860
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private static showAccountDetails(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)V
    .locals 6

    .line 11412
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 11413
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountGold(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 11414
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->rememberedAccount(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "\ud604\uc7ac \uacc4\uc815  \u00b7  "

    goto :goto_0

    :cond_0
    const-string v3, ""

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0xc8

    if-lt v0, v3, :cond_1

    .line 11415
    const-string v4, "\uc624\ub298 \ubcf4\uc0c1 \uc644\ub8cc"

    goto :goto_1

    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\uc624\ub298 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    rsub-int v5, v0, 0xc8

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "\ud68c \ub0a8\uc74c"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_1
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\n\n\uc624\ub298 \uc801\ub9bd    "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " / 200\ud68c\n\ub2ec\uc131\ub960    "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-int/lit8 v0, v0, 0x64

    div-int/2addr v0, v3

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "%\n\ubcf4\uc720 Gold    "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11418
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v1, "\ud655\uc778 \uc804"

    :cond_2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\ub2e4\uc74c \ucd08\uae30\ud654    \uc624\uc804 1\uc2dc"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 11420
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 11421
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "\ub2eb\uae30"

    const/4 v0, 0x0

    .line 11422
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public static showAdFamilyLabel(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    .line 2599
    const-string v0, ""

    if-nez p2, :cond_0

    move-object v5, v0

    goto :goto_0

    :cond_0
    move-object v5, p2

    :goto_0
    if-eqz p1, :cond_a

    .line 2600
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_1

    goto/16 :goto_2

    .line 2604
    :cond_1
    sget-object p2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    sget-object p2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;

    .line 2605
    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    sget-object p2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    if-nez p2, :cond_2

    sget-boolean p2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelRequested:Z

    if-eqz p2, :cond_3

    :cond_2
    return-void

    .line 2609
    :cond_3
    instance-of p2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez p2, :cond_4

    return-void

    .line 2612
    :cond_4
    move-object v3, p0

    check-cast v3, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 2613
    invoke-static {v3, p1}, Lcom/dualcore/teracookie/Automation;->adLabelScreenOn(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_5

    return-void

    .line 2616
    :cond_5
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->chipElapsedSeconds()I

    move-result p0

    invoke-static {p1, v5, p0}, Lcom/dualcore/teracookie/Automation;->adFamilyChipText(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    .line 2617
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->adFamilyColor(Ljava/lang/String;)I

    move-result v7

    .line 2622
    sget-object p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    instance-of p0, p0, Landroid/widget/TextView;

    if-eqz p0, :cond_6

    .line 2623
    sget-object p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    check-cast p0, Landroid/widget/TextView;

    .line 2625
    sput-object p1, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    .line 2626
    sput-object v5, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;

    .line 2628
    :try_start_0
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/dualcore/teracookie/Automation$1;

    invoke-direct {v0, p0, p1, v5, v7}, Lcom/dualcore/teracookie/Automation$1;-><init>(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void

    .line 2649
    :cond_6
    sget-object p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    if-eqz p0, :cond_7

    .line 2650
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->hideAdFamilyLabel()V

    .line 2652
    :cond_7
    sget-boolean p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelRequested:Z

    if-eqz p0, :cond_8

    return-void

    :cond_8
    const/4 p0, 0x1

    .line 2655
    sput-boolean p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelRequested:Z

    .line 2656
    sput-object p1, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    .line 2657
    sput-object v5, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;

    const/4 p0, 0x0

    .line 2659
    :try_start_1
    const-string p2, "window"

    .line 2660
    invoke-virtual {v3, p2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Landroid/view/WindowManager;

    if-nez v2, :cond_9

    .line 2662
    sput-boolean p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelRequested:Z

    .line 2663
    sput-object v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    .line 2664
    sput-object v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;

    return-void

    .line 2667
    :cond_9
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {p2, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v8, Lcom/dualcore/teracookie/Automation$2;

    move-object v1, v8

    move-object v4, p1

    invoke-direct/range {v1 .. v7}, Lcom/dualcore/teracookie/Automation$2;-><init>(Landroid/view/WindowManager;Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 2675
    :catch_1
    sput-boolean p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelRequested:Z

    .line 2676
    sput-object v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    .line 2677
    sput-object v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;

    :goto_1
    return-void

    .line 2601
    :cond_a
    :goto_2
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->hideAdFamilyLabel()V

    return-void
.end method

.method private static showProgressUnavailable(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    .locals 4

    .line 7768
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 7769
    const-string v1, "state"

    const-string v2, "CANCELLED"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 7770
    const-string v1, "detail"

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->progressUnavailableDetail()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 7771
    const-string v1, "progressUnavailable"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 7772
    const-string v1, "dryRun"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 7773
    const-string v1, "round"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 7774
    const-string v1, "completedRounds"

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->roundsToday(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 7775
    const-string v1, "updatedAtMs"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 7776
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "status"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static showStartPrompt(Lcom/dualcore/teracookie/MainActivity;ILandroid/content/DialogInterface$OnClickListener;)V
    .locals 13

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 11922
    :goto_0
    new-instance v3, Landroid/app/Dialog;

    invoke-direct {v3, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 11923
    invoke-virtual {v3, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 11924
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 11925
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x14

    .line 11926
    invoke-static {p0, v5}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v6

    const/16 v7, 0x1c

    .line 11927
    invoke-static {p0, v7}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v7

    invoke-virtual {v4, v6, v7, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 11928
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    sget-object v7, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v8, -0xa0c0e

    const v9, -0x71912

    const v10, -0x1e1301

    filled-new-array {v10, v8, v9}, [I

    move-result-object v8

    invoke-direct {v6, v7, v8}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 v7, 0x1e

    .line 11931
    invoke-static {p0, v7}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 11932
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v7

    const v8, -0x45000001

    invoke-virtual {v6, v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 11933
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v2, :cond_1

    .line 11934
    const-string v6, "\uc811\uadfc\uc131 \uc124\uc815\uc774 \ud544\uc694\ud574\uc694"

    goto :goto_1

    :cond_1
    const-string v6, "\uad11\uace0 \uc2dc\uccad\uc744 \uc2dc\uc791\ud560\uae4c\uc694?"

    :goto_1
    invoke-static {p0, v6, v5, v0}, Lcom/dualcore/teracookie/Automation;->promptText(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-nez v2, :cond_5

    mul-int/lit8 v5, p1, 0x2

    .line 11937
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ""

    const/16 v8, 0x3c

    if-lt v5, v8, :cond_2

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit8 v10, v5, 0x3c

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "\uc2dc\uac04"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_2
    move-object v9, v7

    :goto_2
    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11938
    rem-int/lit8 v9, v5, 0x3c

    if-nez v9, :cond_3

    goto :goto_3

    :cond_3
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    if-lt v5, v8, :cond_4

    const-string v7, " "

    :cond_4
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "\ubd84"

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_3
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 11939
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\ud68c  \u00b7  \uc57d "

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v5, 0x11

    invoke-static {p0, p1, v5, v0}, Lcom/dualcore/teracookie/Automation;->promptText(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v5, 0x10

    .line 11940
    invoke-static {p0, v5}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v5

    invoke-virtual {p1, v1, v5, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 11941
    invoke-virtual {v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_5
    if-eqz v2, :cond_6

    .line 11943
    const-string p1, "\uc811\uadfc\uc131\uc5d0\uc11c \ud14c\ub77c\ucac0\ucfe0\ub97c \ucf1c \uc8fc\uc138\uc694."

    goto :goto_4

    .line 11944
    :cond_6
    const-string p1, "\uc54c\ub9bc\uc5d0\uc11c \uc5b8\uc81c\ub4e0 \uc911\uc9c0\ud560 \uc218 \uc788\uc5b4\uc694."

    :goto_4
    const/16 v5, 0xe

    .line 11943
    invoke-static {p0, p1, v5, v1}, Lcom/dualcore/teracookie/Automation;->promptText(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v5, 0x8

    .line 11945
    invoke-static {p0, v5}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v6

    const/16 v7, 0x16

    invoke-static {p0, v7}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v7

    invoke-virtual {p1, v1, v6, v1, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 11946
    invoke-virtual {v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 11947
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 11948
    new-instance v6, Landroid/widget/Button;

    invoke-direct {v6, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 11949
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 11950
    const-string v8, "\ucde8\uc18c"

    invoke-virtual {v6, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    if-eqz v2, :cond_7

    .line 11951
    const-string v2, "\uc124\uc815 \uc5f4\uae30"

    goto :goto_5

    :cond_7
    const-string v2, "\uc2dc\uc791"

    :goto_5
    invoke-virtual {v7, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 11952
    filled-new-array {v6, v7}, [Landroid/widget/Button;

    move-result-object v2

    move v8, v1

    :goto_6
    const/4 v9, -0x2

    const/4 v10, 0x2

    if-ge v8, v10, :cond_b

    aget-object v10, v2, v8

    const/4 v11, 0x0

    .line 11953
    invoke-virtual {v10, v11}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    const/4 v12, 0x0

    .line 11954
    invoke-virtual {v10, v12}, Landroid/widget/Button;->setElevation(F)V

    .line 11955
    invoke-virtual {v10, v11}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    if-ne v10, v7, :cond_8

    .line 11956
    const-string v11, "glassDark"

    goto :goto_7

    :cond_8
    const-string v11, "glassCard"

    :goto_7
    invoke-static {v10, v11}, Lcom/dualcore/teracookie/GlassSurface;->apply(Landroid/view/View;Ljava/lang/String;)V

    if-ne v10, v7, :cond_9

    const/4 v11, -0x1

    goto :goto_8

    .line 11957
    :cond_9
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->text(Landroid/content/Context;)I

    move-result v11

    :goto_8
    invoke-virtual {v10, v11}, Landroid/widget/Button;->setTextColor(I)V

    const/high16 v11, 0x41800000    # 16.0f

    .line 11958
    invoke-virtual {v10, v0, v11}, Landroid/widget/Button;->setTextSize(IF)V

    .line 11959
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v11}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 11960
    invoke-virtual {v10, v1, v1, v1, v1}, Landroid/widget/Button;->setPadding(IIII)V

    const/16 v11, 0x36

    .line 11961
    invoke-static {p0, v11}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/widget/Button;->setMinHeight(I)V

    .line 11962
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v11, v1, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-ne v10, v7, :cond_a

    .line 11963
    invoke-static {p0, v5}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v9

    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 11964
    :cond_a
    invoke-virtual {p1, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_6

    .line 11966
    :cond_b
    new-instance v2, Lcom/dualcore/teracookie/Automation$17;

    invoke-direct {v2, v3}, Lcom/dualcore/teracookie/Automation$17;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v6, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 11969
    new-instance v2, Lcom/dualcore/teracookie/Automation$18;

    invoke-direct {v2, v3, p2}, Lcom/dualcore/teracookie/Automation$18;-><init>(Landroid/app/Dialog;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v7, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 11975
    invoke-virtual {v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 11976
    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 11977
    invoke-virtual {p1, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 11978
    invoke-virtual {v3, p1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 11979
    invoke-virtual {v3, v0}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 11980
    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 11981
    new-instance p2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p2, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, p2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const p2, 0x3ea3d70a    # 0.32f

    .line 11982
    invoke-virtual {p1, p2}, Landroid/view/Window;->setDimAmount(F)V

    const/16 p2, 0x17c

    .line 11983
    invoke-static {p0, p2}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result p2

    invoke-virtual {p0}, Lcom/dualcore/teracookie/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v1, 0x28

    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result p0

    sub-int/2addr v0, p0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-virtual {p1, p0, v9}, Landroid/view/Window;->setLayout(II)V

    .line 11984
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private static sleepBriefly(J)V
    .locals 0

    .line 1931
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1933
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :goto_0
    return-void
.end method

.method static smallestClickableContainer(Ljava/util/List;La/A;)La/A;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;",
            "La/A;",
            ")",
            "La/A;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_1

    .line 5382
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide v1, 0x7fffffffffffffffL

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_1

    .line 5383
    iget-boolean v4, v3, La/A;->h:Z

    if-eqz v4, :cond_1

    iget-boolean v4, v3, La/A;->f:Z

    if-nez v4, :cond_2

    goto :goto_0

    .line 5386
    :cond_2
    iget v4, v3, La/A;->i:I

    iget v5, p1, La/A;->i:I

    if-gt v4, v5, :cond_1

    iget v4, v3, La/A;->j:I

    iget v5, p1, La/A;->j:I

    if-gt v4, v5, :cond_1

    iget v4, v3, La/A;->k:I

    iget v5, p1, La/A;->k:I

    if-lt v4, v5, :cond_1

    iget v4, v3, La/A;->l:I

    iget v5, p1, La/A;->l:I

    if-ge v4, v5, :cond_3

    goto :goto_0

    .line 5389
    :cond_3
    iget v4, v3, La/A;->k:I

    iget v5, v3, La/A;->i:I

    sub-int/2addr v4, v5

    int-to-long v4, v4

    iget v6, v3, La/A;->l:I

    iget v7, v3, La/A;->j:I

    sub-int/2addr v6, v7

    int-to-long v6, v6

    mul-long/2addr v4, v6

    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-lez v6, :cond_1

    cmp-long v6, v4, v1

    if-gez v6, :cond_1

    move-object v0, v3

    move-wide v1, v4

    goto :goto_0

    :cond_4
    :goto_1
    return-object v0
.end method

.method public static spentReason(ZLjava/lang/String;I)Ljava/lang/String;
    .locals 0

    if-eqz p0, :cond_0

    .line 86
    const-string p0, "daily_reward_done"

    return-object p0

    :cond_0
    const/4 p0, 0x3

    if-lt p2, p0, :cond_1

    .line 89
    const-string p0, "claimed_tiers"

    return-object p0

    .line 91
    :cond_1
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->isZeroProgress(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 92
    const-string p0, "zero_progress"

    return-object p0

    .line 94
    :cond_2
    const-string p0, "not_spent"

    return-object p0
.end method

.method static stageFloorFromLedger(Ljava/lang/String;)I
    .locals 0

    .line 7276
    invoke-static {p0}, Lcom/dualcore/teracookie/StageLedger;->floor(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static stageImpliedTotal(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 7253
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 7257
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    .line 7261
    :cond_1
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->stageLedgerKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, ""

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stageFloorFromLedger(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_2
    :goto_0
    return v0
.end method

.method private static stageLedgerKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 7175
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "stages_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "_"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static stageTopOneShort(Ljava/lang/String;)Z
    .locals 0

    .line 7281
    invoke-static {p0}, Lcom/dualcore/teracookie/StageLedger;->topOneShort(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static startAdFamilyLabelLifetime(Landroid/view/WindowManager;Landroid/view/View;Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    .locals 10

    .line 2789
    new-instance v8, Landroid/os/Handler;

    .line 2790
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v8, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 2791
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    const/4 v0, -0x1

    .line 2792
    filled-new-array {v0}, [I

    move-result-object v6

    .line 2793
    new-instance v9, Lcom/dualcore/teracookie/Automation$3;

    move-object v0, v9

    move-object v1, p1

    move-object v2, p2

    move-object v5, p0

    move-object v7, v8

    invoke-direct/range {v0 .. v7}, Lcom/dualcore/teracookie/Automation$3;-><init>(Landroid/view/View;Lcom/dualcore/teracookie/RewardAccessibilityService;JLandroid/view/WindowManager;[ILandroid/os/Handler;)V

    const-wide/16 p0, 0x12c

    invoke-virtual {v8, v9, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static stopBg(Landroid/content/Context;)I
    .locals 2

    .line 10897
    const-string v0, "tj_stop_bg"

    const v1, -0xc5e0d8

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private static storeGold(Landroid/content/Context;J)V
    .locals 3

    .line 7092
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "gold_seen_day"

    .line 7093
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 7094
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->goldKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 7095
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static storeSettleMs()J
    .locals 2

    const-wide/16 v0, 0xbb8

    return-wide v0
.end method

.method public static storeWasJustKilled()Z
    .locals 4

    .line 3683
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->storeKilledAtMs:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 3684
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/16 v0, 0x4e20

    cmp-long v0, v2, v0

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static storedAccountEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 11627
    const-string v0, ""

    .line 0
    const-string v1, "email_at_"

    const-string v2, "email_of_"

    .line 11627
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 11628
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 11629
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_0
    const/16 v3, 0x3a

    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-lez v4, :cond_1

    .line 11630
    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x40

    .line 11631
    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-lez v4, :cond_1

    move-object v2, v3

    :cond_1
    if-eqz v2, :cond_2

    .line 11635
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    .line 11636
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 11641
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_3

    goto :goto_0

    .line 11642
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-object v0
.end method

.method private static storedAccountName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 11555
    const-string v0, ""

    .line 0
    const-string v1, "name_of_"

    .line 11555
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, p0

    :catch_0
    :goto_0
    return-object v0
.end method

.method private static storedGold(Landroid/content/Context;)J
    .locals 3

    const-wide/16 v0, 0x0

    .line 7080
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    if-nez v2, :cond_0

    return-wide v0

    .line 7084
    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->goldKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v2, p0, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-wide v0
.end method

.method public static styleNavigation(Lcom/dualcore/teracookie/MainActivity;I)V
    .locals 8

    .line 11893
    const-string v0, "navHistory"

    const-string v1, "navSettings"

    const-string v2, "navHome"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_c

    .line 11895
    aget-object v3, v0, v2

    invoke-static {p0, v3}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    if-nez v3, :cond_0

    goto/16 :goto_8

    :cond_0
    if-nez v2, :cond_2

    if-nez p1, :cond_1

    const/16 v4, 0x8

    goto :goto_1

    :cond_1
    move v4, v1

    .line 11897
    :goto_1
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_2
    const/4 v4, 0x1

    if-ne v2, p1, :cond_3

    move v5, v4

    goto :goto_2

    :cond_3
    move v5, v1

    .line 11898
    :goto_2
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setSelected(Z)V

    if-eqz v2, :cond_4

    if-ne v2, p1, :cond_4

    move v5, v4

    goto :goto_3

    :cond_4
    move v5, v1

    :goto_3
    if-eqz v5, :cond_5

    .line 11900
    const-string v6, "glassDark"

    goto :goto_4

    :cond_5
    const-string v6, "glassCard"

    :goto_4
    invoke-static {v3, v6}, Lcom/dualcore/teracookie/GlassSurface;->apply(Landroid/view/View;Ljava/lang/String;)V

    const/4 v6, -0x1

    if-eqz v5, :cond_6

    move v7, v6

    goto :goto_5

    :cond_6
    if-nez v2, :cond_7

    .line 11901
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->text(Landroid/content/Context;)I

    move-result v7

    goto :goto_5

    :cond_7
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->dim(Landroid/content/Context;)I

    move-result v7

    :goto_5
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 11902
    invoke-virtual {v3}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v7

    aget-object v7, v7, v4

    if-eqz v7, :cond_9

    .line 11903
    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    if-eqz v5, :cond_8

    goto :goto_6

    :cond_8
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->text(Landroid/content/Context;)I

    move-result v6

    :goto_6
    invoke-virtual {v7, v6}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 11904
    :cond_9
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    if-eqz v2, :cond_b

    if-ne v2, p1, :cond_a

    goto :goto_7

    :cond_a
    move v4, v1

    :cond_b
    :goto_7
    invoke-virtual {v3, v5, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :goto_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_c
    return-void
.end method

.method public static styleRunButton(Lcom/dualcore/teracookie/MainActivity;Landroid/widget/TextView;)V
    .locals 3

    .line 11987
    const-string v0, "runIcon"

    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 11988
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\uc911\uc9c0"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    .line 11989
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 11990
    const-string v2, "glassDark"

    invoke-static {p1, v2}, Lcom/dualcore/teracookie/GlassSurface;->apply(Landroid/view/View;Ljava/lang/String;)V

    .line 11991
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 v2, 0x0

    .line 11992
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 11993
    invoke-virtual {p0}, Lcom/dualcore/teracookie/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    if-eqz v1, :cond_0

    .line 11994
    const-string v1, "stop"

    goto :goto_0

    :cond_0
    const-string v1, "play"

    :goto_0
    const-string v2, "drawable"

    invoke-virtual {p0}, Lcom/dualcore/teracookie/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 11993
    invoke-virtual {p1, v1, v2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public static switchToNextAccount(Ljava/lang/Object;)Z
    .locals 17

    move-object/from16 v0, p0

    .line 8386
    const-string v1, "account_order"

    const-string v2, "TBHelper"

    const-string v3, "com.google.android.gms"

    const-string v4, "tv_name"

    const-string v5, "switch_account"

    const-string v6, "\uacc4\uc18d\ud558\uae30"

    const-string v7, "iv_avatar"

    const-string v8, "|"

    instance-of v9, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v10, 0x0

    if-nez v9, :cond_0

    return v10

    .line 8389
    :cond_0
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 8395
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v9

    invoke-static {v9}, Lcom/dualcore/teracookie/Automation;->accountIdFromNodes(Ljava/util/List;)Ljava/lang/String;

    move-result-object v9

    .line 8396
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    const-string v12, ""

    if-eqz v11, :cond_1

    .line 8397
    const-string v9, "account_id"

    invoke-static {v0, v9, v12}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_0

    .line 8398
    :cond_1
    invoke-static {v0, v9}, Lcom/dualcore/teracookie/Automation;->resolveAccountKey(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 8400
    :goto_0
    :try_start_0
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    move-result v11

    if-nez v11, :cond_2

    return v10

    :cond_2
    const-wide/16 v13, 0x7530

    .line 8406
    invoke-static {v0, v7, v13, v14}, Lcom/dualcore/teracookie/Automation;->awaitResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    move-result v11

    const-wide/16 v13, 0x61a8

    if-nez v11, :cond_3

    .line 8411
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->dismissNotRespondingDialog(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    .line 8412
    invoke-static {v0, v7, v13, v14}, Lcom/dualcore/teracookie/Automation;->awaitResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    move-result v11

    if-nez v11, :cond_3

    .line 8413
    const-string v1, "host_main_not_reached"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    :cond_3
    const-wide/16 v13, 0x3a98

    .line 8422
    invoke-static {v0, v13, v14}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z

    const-wide/16 v15, 0x9c4

    .line 8423
    invoke-static/range {v15 .. v16}, Ljava/lang/Thread;->sleep(J)V

    const/4 v11, 0x5

    .line 8430
    invoke-static {v0, v7, v5, v11}, Lcom/dualcore/teracookie/Automation;->tapUntil(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v7

    if-nez v7, :cond_4

    .line 8431
    const-string v1, "side_menu_not_opened"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    .line 8434
    :cond_4
    const-string v7, "ok_side_menu"

    invoke-static {v0, v7}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    .line 8436
    invoke-static {v0, v5}, Lcom/dualcore/teracookie/Automation;->tapResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 8437
    const-string v1, "switch_entry_not_found"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    :cond_5
    const-wide/16 v13, 0x4e20

    .line 8441
    invoke-static {v0, v4, v13, v14}, Lcom/dualcore/teracookie/Automation;->awaitResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    move-result v5

    if-nez v5, :cond_6

    .line 8442
    const-string v1, "login_history_not_opened"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    .line 8445
    :cond_6
    const-string v5, "ok_login_history"

    invoke-static {v0, v5}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    const-wide/16 v13, 0x5dc

    .line 8446
    invoke-static {v13, v14}, Ljava/lang/Thread;->sleep(J)V

    const-wide/16 v13, 0x3e8

    .line 8452
    invoke-static {v0, v6, v13, v14}, Lcom/dualcore/teracookie/Automation;->awaitLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    move-result v5

    move v7, v10

    :goto_1
    const/4 v11, 0x3

    if-ge v7, v11, :cond_8

    if-nez v5, :cond_8

    .line 8454
    invoke-static {v0, v4}, Lcom/dualcore/teracookie/Automation;->tapLastResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_7

    .line 8455
    const-string v1, "history_row_not_found"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    :cond_7
    const-wide/16 v13, 0x3a98

    .line 8462
    invoke-static {v0, v6, v13, v14}, Lcom/dualcore/teracookie/Automation;->awaitLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    move-result v5

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_8
    if-nez v5, :cond_9

    .line 8465
    const-string v1, "login_page_not_opened"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    .line 8468
    :cond_9
    const-string v4, "ok_login_page"

    invoke-static {v0, v4}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    const-wide/16 v4, 0x5dc

    .line 8469
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 8471
    const-string v4, "Google"

    invoke-static {v0, v4, v6}, Lcom/dualcore/teracookie/Automation;->tapLabelBlind(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_a

    .line 8472
    const-string v1, "google_button_not_found"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    :cond_a
    const-wide/16 v4, 0x61a8

    .line 8475
    invoke-static {v0, v3, v4, v5}, Lcom/dualcore/teracookie/Automation;->awaitPackage(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    move-result v6

    if-nez v6, :cond_b

    .line 8476
    const-string v1, "google_picker_not_opened"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    .line 8481
    :cond_b
    const-string v4, "@"

    const-wide/16 v5, 0x61a8

    invoke-static {v0, v3, v4, v5, v6}, Lcom/dualcore/teracookie/Automation;->awaitForeignLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v3

    if-nez v3, :cond_c

    .line 8482
    const-string v1, "google_picker_empty"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    .line 8485
    :cond_c
    const-string v3, "ok_picker_readable"

    invoke-static {v0, v3}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    const-wide/16 v3, 0x4b0

    .line 8486
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    .line 8488
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->tapUntriedEmail(Lcom/dualcore/teracookie/RewardAccessibilityService;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_d

    .line 8490
    const-string v1, "no_untried_email"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    .line 8494
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->dismissAccountPicker(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    return v10

    .line 8497
    :cond_d
    invoke-static {v0, v3}, Lcom/dualcore/teracookie/Automation;->markEmailTried(Landroid/content/Context;Ljava/lang/String;)V

    .line 8498
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "event account_switch_email {\"email\":\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\"}"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 8501
    const-string v4, "com.dubox.drive"

    const-wide/32 v5, 0xea60

    invoke-static {v0, v4, v5, v6}, Lcom/dualcore/teracookie/Automation;->awaitPackage(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    move-result v4

    if-nez v4, :cond_e

    .line 8502
    const-string v1, "host_did_not_return"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    .line 8522
    :cond_e
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->dismissNotRespondingDialog(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-wide/16 v4, 0x4650

    .line 8523
    invoke-static {v0, v4, v5}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z

    move-result v6

    if-nez v6, :cond_f

    .line 8524
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->dismissNotRespondingDialog(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    .line 8525
    invoke-static {v0, v4, v5}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z

    .line 8528
    :cond_f
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->accountIdFromNodes(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4

    .line 8529
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_10

    .line 8535
    const-string v4, "after_unreadable_relaunch"

    invoke-static {v0, v4}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    .line 8536
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 8537
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->dismissNotRespondingDialog(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-wide/16 v4, 0x61a8

    .line 8538
    invoke-static {v0, v4, v5}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z

    .line 8539
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->accountIdFromNodes(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4

    .line 8541
    :cond_10
    invoke-static {v3, v9, v0}, Lcom/dualcore/teracookie/Automation;->sameAccountEmail(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    move-result v5

    .line 8542
    invoke-static {v9, v4, v3, v5}, Lcom/dualcore/teracookie/Automation;->isAccountSwitchChanged(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_14

    .line 8546
    invoke-static {v0, v3, v4}, Lcom/dualcore/teracookie/Automation;->accountIdForEmailAndStorage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 8547
    invoke-static {v0, v3, v6}, Lcom/dualcore/teracookie/Automation;->rememberEmailAccount(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 8548
    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_11

    .line 8549
    invoke-static {v0, v4, v3}, Lcom/dualcore/teracookie/Automation;->rememberEmailAtStorage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    .line 8552
    :cond_11
    :try_start_1
    invoke-static {v0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 8553
    invoke-interface {v4, v1, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 8554
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "email_of_"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 8555
    invoke-interface {v4, v11, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "email_shown_"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 8556
    invoke-interface {v4, v11, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 8557
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_13

    .line 8558
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 8559
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_12

    move-object v7, v8

    :cond_12
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 8558
    invoke-interface {v3, v1, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 8561
    :cond_13
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2

    .line 8565
    :catch_0
    :try_start_2
    invoke-static {v0, v6}, Lcom/dualcore/teracookie/Automation;->rememberAccount(Landroid/content/Context;Ljava/lang/String;)V

    .line 8566
    sget-object v1, Lcom/dualcore/teracookie/Automation;->pickedDisplayName:Ljava/lang/String;

    invoke-static {v0, v6, v1}, Lcom/dualcore/teracookie/Automation;->rememberAccountName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    move-object v4, v6

    .line 8568
    :cond_14
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "event account_switch_result {\"before\":\""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\",\"after\":\""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\",\"changed\":"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, "}"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1

    return v5

    .line 8575
    :catch_1
    const-string v1, "exception"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    .line 8572
    :catch_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    return v10
.end method

.method public static tapBonusBag(Ljava/lang/Object;)Z
    .locals 16

    move-object/from16 v0, p0

    .line 1578
    instance-of v1, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 1581
    :cond_0
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 1582
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x2ee0

    add-long/2addr v5, v3

    move v1, v2

    .line 1585
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    cmp-long v7, v7, v5

    const-string v8, "TBHelper"

    if-gez v7, :cond_f

    .line 1586
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v7

    .line 1587
    sput-object v7, Lcom/dualcore/teracookie/Automation;->lastBonusBagNodes:Ljava/util/List;

    .line 1592
    invoke-static {v7}, Lcom/dualcore/teracookie/ScreenClassifier;->skipHomeBonusBagSearch(Ljava/util/List;)Z

    move-result v9

    const-string v10, "}"

    if-eqz v9, :cond_1

    .line 1593
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "event bonus_bag_search_shortcut {\"reason\":\"known_non_home_panel\",\"elapsedMs\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1594
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v3

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1593
    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1603
    :cond_1
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->isHostLoadingDialog(Ljava/util/List;)Z

    move-result v9

    .line 1602
    invoke-static {v7, v9}, Lcom/dualcore/teracookie/ScreenClassifier;->bonusBagStopReason(Ljava/util/List;Z)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_2

    .line 1605
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "event bonus_bag_search_shortcut {\"reason\":\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\",\"elapsedMs\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1607
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v3

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1605
    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_2
    if-eqz v7, :cond_b

    .line 1611
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_3
    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_b

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, La/A;

    if-eqz v12, :cond_3

    .line 1612
    iget-boolean v13, v12, La/A;->h:Z

    if-eqz v13, :cond_3

    iget-object v13, v12, La/A;->c:Ljava/lang/String;

    if-nez v13, :cond_4

    goto :goto_1

    .line 1615
    :cond_4
    iget-object v13, v12, La/A;->c:Ljava/lang/String;

    const-string v14, "bonus_bag"

    invoke-virtual {v13, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_5

    iget-object v13, v12, La/A;->c:Ljava/lang/String;

    const-string v14, "treasure_chest"

    .line 1616
    invoke-virtual {v13, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_5

    goto :goto_1

    .line 1619
    :cond_5
    invoke-virtual {v12}, La/A;->a()I

    move-result v13

    .line 1620
    invoke-virtual {v12}, La/A;->b()I

    move-result v14

    if-lez v13, :cond_3

    if-gtz v14, :cond_6

    goto :goto_1

    .line 1632
    :cond_6
    iget v15, v12, La/A;->k:I

    iget v2, v12, La/A;->i:I

    sub-int/2addr v15, v2

    iget v2, v12, La/A;->l:I

    iget v9, v12, La/A;->j:I

    sub-int/2addr v2, v9

    invoke-static {v15, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v9, 0x1

    invoke-static {v9, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 1635
    invoke-static {v7, v13, v14, v2}, Lcom/dualcore/teracookie/Automation;->closeSitsNear(Ljava/util/List;III)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 1636
    div-int/lit8 v9, v2, 0x4

    sub-int v9, v13, v9

    .line 1637
    div-int/lit8 v2, v2, 0x6

    add-int/2addr v2, v14

    goto :goto_2

    :cond_7
    move v9, v13

    move v2, v14

    :goto_2
    if-lez v9, :cond_9

    if-gtz v2, :cond_8

    goto :goto_3

    :cond_8
    move v14, v2

    move v13, v9

    .line 1643
    :cond_9
    :goto_3
    const-string v2, "com.dubox.drive"

    invoke-virtual {v0, v13, v14, v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 1644
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "event bonus_bag_tapped {\"resourceId\":\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v12, La/A;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\",\"x\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",\"y\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, 0x9c4

    .line 1648
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_4
    const/4 v0, 0x1

    goto :goto_5

    .line 1650
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    goto :goto_4

    :goto_5
    return v0

    :cond_a
    const/4 v2, 0x0

    goto/16 :goto_1

    .line 1663
    :cond_b
    sget-boolean v2, Lcom/dualcore/teracookie/Automation;->giftCardFallbackCooldown:Z

    if-nez v2, :cond_c

    .line 1664
    invoke-static {v7}, Lcom/dualcore/teracookie/ScreenClassifier;->safeGiftCardFallbackVisible(Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_c

    const/4 v2, 0x1

    goto :goto_6

    :cond_c
    const/4 v2, 0x0

    :goto_6
    if-eqz v2, :cond_e

    const/4 v7, 0x1

    add-int/2addr v1, v7

    .line 1668
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sub-long/2addr v11, v3

    sget-boolean v7, Lcom/dualcore/teracookie/Automation;->giftCardFallbackCooldown:Z

    .line 1667
    invoke-static {v11, v12, v1, v2, v7}, Lcom/dualcore/teracookie/ScreenClassifier;->giftCardFallbackReady(JIZZ)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 1670
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "event bonus_bag_alternative_ready {\"elapsedMs\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1672
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1670
    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    return v2

    :cond_d
    const/4 v2, 0x0

    goto :goto_7

    :cond_e
    const/4 v2, 0x0

    move v1, v2

    :goto_7
    const-wide/16 v7, 0x1f4

    .line 1679
    :try_start_1
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_0

    .line 1681
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    return v2

    .line 1688
    :cond_f
    sget-object v0, Lcom/dualcore/teracookie/Automation;->lastBonusBagNodes:Ljava/util/List;

    const-string v1, "event bonus_bag_search_timeout {\"elapsedMs\":"

    if-eqz v0, :cond_10

    .line 1689
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1690
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ",\"shape\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/dualcore/teracookie/Automation;->lastBonusBagNodes:Ljava/util/List;

    .line 1691
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->bonusBagShape(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1689
    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8

    .line 1693
    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1694
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ",\"shape\":\"no_nodes\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1693
    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_8
    const/4 v0, 0x0

    return v0
.end method

.method private static tapDialogRow(Lcom/dualcore/teracookie/RewardAccessibilityService;[Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 8333
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 8337
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-nez v2, :cond_2

    goto :goto_0

    .line 8341
    :cond_2
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 8342
    invoke-static {v3, p1}, Lcom/dualcore/teracookie/Automation;->matchesDialogRow(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_0

    .line 8345
    :cond_3
    invoke-virtual {v2}, La/A;->a()I

    move-result v4

    if-lez v4, :cond_1

    invoke-virtual {v2}, La/A;->b()I

    move-result v4

    if-gtz v4, :cond_4

    goto :goto_0

    .line 8348
    :cond_4
    invoke-virtual {v2}, La/A;->a()I

    move-result p1

    invoke-virtual {v2}, La/A;->b()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    .line 8349
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "event "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " {\"label\":\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"x\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 8350
    invoke-virtual {v2}, La/A;->a()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ",\"y\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, La/A;->b()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 8349
    const-string p1, "TBHelper"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    :cond_5
    return v1
.end method

.method private static tapForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;J)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 10457
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p3

    .line 10458
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p3

    cmp-long p3, p3, v0

    if-gez p3, :cond_5

    .line 10459
    invoke-virtual {p0, p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->readForeignWindow(Ljava/lang/String;)Ljava/util/List;

    move-result-object p3

    if-eqz p3, :cond_4

    .line 10461
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_0
    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_4

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, La/A;

    if-eqz p4, :cond_0

    .line 10462
    iget-boolean v2, p4, La/A;->h:Z

    if-nez v2, :cond_1

    goto :goto_1

    .line 10465
    :cond_1
    invoke-static {p4}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    .line 10468
    :cond_2
    invoke-virtual {p4}, La/A;->a()I

    move-result v2

    if-lez v2, :cond_0

    invoke-virtual {p4}, La/A;->b()I

    move-result v2

    if-gtz v2, :cond_3

    goto :goto_1

    .line 10471
    :cond_3
    invoke-virtual {p4}, La/A;->a()I

    move-result v2

    invoke-virtual {p4}, La/A;->b()I

    move-result p4

    invoke-virtual {p0, v2, p4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result p4

    if-eqz p4, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_4
    const-wide/16 p3, 0x320

    .line 10476
    invoke-static {p3, p4}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    :cond_5
    const/4 p0, 0x0

    return p0
.end method

.method public static tapKnownCloseControl(Ljava/lang/Object;)Z
    .locals 20

    move-object/from16 v0, p0

    .line 4160
    const-string v1, "close"

    .line 0
    const-string v2, "event ad_end_card_closed {\"x\":"

    const-string v3, "event ad_end_card_waiting {\"watchedMs\":"

    const-string v4, "event close_refused_countdown {\"remainingSeconds\":"

    .line 4160
    instance-of v5, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v6, 0x0

    if-nez v5, :cond_0

    return v6

    .line 4163
    :cond_0
    move-object v5, v0

    check-cast v5, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 4164
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->rememberService(Ljava/lang/Object;)V

    .line 4170
    :try_start_0
    invoke-virtual {v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    const-wide/16 v7, 0x12c

    .line 4171
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V

    .line 4172
    invoke-virtual {v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_2

    .line 4173
    const-string v7, "TBHelper"

    if-eqz v0, :cond_34

    :try_start_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_1

    goto/16 :goto_19

    .line 4189
    :cond_1
    invoke-static {v0}, Lcom/dualcore/teracookie/AdCountdownProbe;->fromSnapshot(Ljava/util/List;)I

    move-result v8
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2

    .line 4190
    const-string v9, "}"

    if-ltz v8, :cond_2

    .line 4191
    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    .line 4209
    :cond_2
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->isAdEndCard(Ljava/util/List;)Z

    move-result v4

    const-wide/16 v10, 0x4b0

    if-eqz v4, :cond_5

    .line 4213
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentAdElapsedMs()J

    move-result-wide v12

    const-wide/16 v14, 0x7530

    cmp-long v4, v12, v14

    if-gez v4, :cond_3

    .line 4215
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    .line 4219
    :cond_3
    invoke-static {v5}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v3

    .line 4220
    invoke-static {v5}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result v4

    mul-int/lit16 v14, v3, 0x38a

    .line 4221
    div-int/lit16 v14, v14, 0x3e8

    mul-int/lit8 v15, v4, 0x68

    .line 4222
    div-int/lit16 v15, v15, 0x3e8
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_2

    .line 4223
    :try_start_3
    invoke-virtual {v5, v14, v15}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 4227
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->noteFallbackCloseUsed()V

    .line 4228
    invoke-static {v5}, Lcom/dualcore/teracookie/Automation;->noteAdCloseDispatched(Ljava/lang/Object;)V

    .line 4230
    :cond_4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",\"y\":"

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",\"accepted\":"

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ",\"watchedMs\":"

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ",\"screen\":\""

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "x"

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\"}"

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v6, :cond_5

    .line 4236
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V

    const/4 v0, 0x1

    return v0

    .line 4296
    :cond_5
    invoke-static {v0}, Lcom/dualcore/teracookie/AdCountdownProbe;->fromSnapshot(Ljava/util/List;)I

    move-result v2

    if-gez v2, :cond_6

    const/4 v2, 0x1

    goto :goto_0

    :cond_6
    const/4 v2, 0x0

    .line 4298
    :goto_0
    sget-wide v3, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    invoke-static {v3, v4}, Lcom/dualcore/teracookie/Automation;->mayCloseNow(J)Z

    move-result v3

    if-eqz v3, :cond_7

    if-eqz v2, :cond_7

    const/4 v2, 0x1

    goto :goto_1

    :cond_7
    const/4 v2, 0x0

    .line 4301
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_8
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0

    const-string v6, "alertview"

    const-string v8, ""

    if-eqz v4, :cond_c

    :try_start_4
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/A;

    if-eqz v4, :cond_8

    .line 4302
    iget-boolean v12, v4, La/A;->h:Z

    if-nez v12, :cond_9

    goto :goto_2

    .line 4305
    :cond_9
    iget-object v12, v4, La/A;->c:Ljava/lang/String;

    if-nez v12, :cond_a

    move-object v12, v8

    goto :goto_3

    :cond_a
    iget-object v12, v4, La/A;->c:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v12

    .line 4306
    :goto_3
    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 4307
    invoke-virtual {v12, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_b

    const-string v13, "video_common_alert"

    invoke-virtual {v12, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_b

    const-string v12, "confirm to close"

    .line 4308
    invoke-virtual {v4, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_b

    const-string v12, "\ud655\uc778 \ud6c4 \ub2eb"

    .line 4309
    invoke-virtual {v4, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_b

    const-string v12, "\ubcf4\uc0c1\uc744 \ud3ec\uae30"

    .line 4310
    invoke-virtual {v4, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_8

    :cond_b
    const/4 v3, 0x1

    goto :goto_4

    :cond_c
    const/4 v3, 0x0

    .line 4315
    :goto_4
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_d
    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v12
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    const-string v13, ",\"dispatchAccepted\":"

    const-string v14, ",\"centerY\":"

    const-string v15, "\",\"centerX\":"

    if-eqz v12, :cond_22

    :try_start_5
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, La/A;

    if-eqz v12, :cond_d

    .line 4316
    iget-boolean v10, v12, La/A;->h:Z

    if-eqz v10, :cond_21

    iget-boolean v10, v12, La/A;->f:Z

    if-nez v10, :cond_e

    goto/16 :goto_f

    .line 4319
    :cond_e
    iget-object v10, v12, La/A;->c:Ljava/lang/String;

    if-nez v10, :cond_f

    move-object v10, v8

    goto :goto_6

    :cond_f
    iget-object v10, v12, La/A;->c:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v10

    .line 4320
    :goto_6
    invoke-static {v12}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    move-object/from16 v16, v4

    .line 4322
    const-string v4, "alertview_confirm"

    invoke-virtual {v10, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_11

    const-string v4, "alertview_ok"

    .line 4323
    invoke-virtual {v10, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_11

    const-string v4, "close it"

    .line 4324
    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11

    const-string v4, "\uad11\uace0 \ub2eb\uae30"

    .line 4325
    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10

    goto :goto_7

    :cond_10
    const/4 v4, 0x0

    goto :goto_8

    :cond_11
    :goto_7
    const/4 v4, 0x1

    :goto_8
    if-eqz v2, :cond_13

    if-eqz v3, :cond_13

    if-eqz v4, :cond_13

    .line 4327
    invoke-virtual {v12}, La/A;->a()I

    move-result v4

    if-lez v4, :cond_13

    invoke-virtual {v12}, La/A;->b()I

    move-result v4

    if-lez v4, :cond_13

    .line 4328
    invoke-virtual {v12}, La/A;->a()I

    move-result v0

    invoke-virtual {v12}, La/A;->b()I

    move-result v1

    invoke-virtual {v5, v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v0

    .line 4329
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "event close_confirmation_accepted {\"id\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4331
    iget-object v2, v12, La/A;->c:Ljava/lang/String;

    if-nez v2, :cond_12

    goto :goto_9

    :cond_12
    iget-object v8, v12, La/A;->c:Ljava/lang/String;

    :goto_9
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4332
    invoke-virtual {v12}, La/A;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, La/A;->b()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",\"ageMs\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4333
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentAdElapsedMs()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4329
    invoke-static {v7, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 4338
    :cond_13
    const-string v4, "alertview_cancel"

    invoke-virtual {v10, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_14

    const-string v4, "continue"

    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_14

    const-string v4, "resume"

    .line 4339
    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_14

    const-string v4, "\uacc4\uc18d"

    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_14

    const-string v4, "\uc774\uc5b4 \ubcf4\uae30"

    .line 4340
    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_14

    const-string v4, "\ub2e4\uc2dc \uc2dc\uc791"

    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_20

    .line 4341
    :cond_14
    invoke-virtual {v12}, La/A;->a()I

    move-result v4

    if-lez v4, :cond_20

    invoke-virtual {v12}, La/A;->b()I

    move-result v4

    if-lez v4, :cond_20

    .line 4342
    invoke-virtual {v12}, La/A;->a()I

    move-result v0

    invoke-virtual {v12}, La/A;->b()I

    move-result v1

    invoke-virtual {v5, v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v0

    .line 4343
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "event close_confirmation_declined {\"id\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4345
    iget-object v2, v12, La/A;->c:Ljava/lang/String;

    if-nez v2, :cond_15

    move-object v2, v8

    goto :goto_a

    :cond_15
    iget-object v2, v12, La/A;->c:Ljava/lang/String;

    :goto_a
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4346
    invoke-virtual {v12}, La/A;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, La/A;->b()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4343
    invoke-static {v7, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_1f

    .line 4353
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0xafc8

    add-long/2addr v0, v2

    .line 4354
    :goto_b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-gez v2, :cond_1f

    const-wide/16 v2, 0x5dc

    .line 4355
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 4356
    invoke-virtual {v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_1e

    .line 4357
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_16

    goto :goto_e

    .line 4362
    :cond_16
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :cond_17
    :goto_c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La/A;

    if-eqz v7, :cond_17

    .line 4363
    iget-boolean v9, v7, La/A;->h:Z

    if-nez v9, :cond_18

    goto :goto_c

    .line 4366
    :cond_18
    iget-object v9, v7, La/A;->c:Ljava/lang/String;

    if-nez v9, :cond_19

    move-object v7, v8

    goto :goto_d

    :cond_19
    iget-object v7, v7, La/A;->c:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    .line 4367
    :goto_d
    invoke-virtual {v7, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_1a

    const/4 v3, 0x1

    .line 4370
    :cond_1a
    const-string v9, "mbridge_vfpv"

    invoke-virtual {v7, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_1b

    const-string v9, "tt_video_reward_container"

    .line 4371
    invoke-virtual {v7, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_17

    :cond_1b
    const/4 v4, 0x1

    goto :goto_c

    :cond_1c
    if-nez v3, :cond_1d

    if-nez v4, :cond_1d

    const/4 v4, 0x1

    return v4

    :cond_1d
    const/4 v4, 0x1

    goto :goto_b

    :cond_1e
    :goto_e
    const/4 v4, 0x1

    return v4

    :cond_1f
    const/4 v0, 0x0

    return v0

    :cond_20
    const/4 v4, 0x1

    move-object/from16 v4, v16

    :cond_21
    :goto_f
    const-wide/16 v10, 0x4b0

    goto/16 :goto_5

    :cond_22
    const/4 v4, 0x1

    .line 4387
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_23
    :goto_10
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_23

    .line 4388
    iget-boolean v6, v3, La/A;->h:Z

    if-eqz v6, :cond_23

    iget-boolean v6, v3, La/A;->f:Z

    if-nez v6, :cond_24

    goto :goto_10

    .line 4391
    :cond_24
    iget-object v6, v3, La/A;->c:Ljava/lang/String;

    if-nez v6, :cond_25

    move-object v6, v8

    goto :goto_11

    :cond_25
    iget-object v6, v3, La/A;->c:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    .line 4392
    :goto_11
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v10

    .line 4403
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->rewardCountdownActive()Z

    move-result v11

    if-nez v11, :cond_27

    const-string v11, "m-playable-skip"

    .line 4404
    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_26

    const-string v11, "com.dubox.drive:id/m-playable-skip"

    .line 4405
    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_27

    :cond_26
    move v11, v4

    goto :goto_12

    :cond_27
    const/4 v11, 0x0

    .line 4406
    :goto_12
    const-string v12, "close-or-skip"

    invoke-virtual {v6, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_29

    const-string v12, "close_or_skip"

    .line 4407
    invoke-virtual {v6, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_29

    if-nez v11, :cond_29

    const-string v12, ":id/close"

    .line 4409
    invoke-virtual {v6, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_29

    .line 4417
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_29

    const-string v12, "closebutton"

    .line 4418
    invoke-virtual {v6, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_29

    const-string v12, "tt_video_ad_close_layout"

    .line 4419
    invoke-virtual {v6, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_29

    const-string v6, "close button"

    .line 4420
    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_29

    .line 4421
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_28

    goto :goto_13

    :cond_28
    const/4 v6, 0x0

    goto :goto_14

    :cond_29
    :goto_13
    move v6, v4

    .line 4444
    :goto_14
    sget-wide v16, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    const-wide/16 v18, 0x0

    cmp-long v12, v16, v18

    if-eqz v12, :cond_2a

    if-eqz v11, :cond_2b

    :cond_2a
    const-string v11, "skip"

    .line 4445
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2c

    const-string v11, "skip ad"

    .line 4446
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2c

    const-string v11, "\uac74\ub108\ub6f0\uae30"

    .line 4447
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2c

    const-string v11, "\uad11\uace0 \uac74\ub108\ub6f0\uae30"

    .line 4448
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2b

    goto :goto_15

    :cond_2b
    const/4 v10, 0x0

    goto :goto_16

    :cond_2c
    :goto_15
    move v10, v4

    :goto_16
    if-nez v6, :cond_2d

    if-eqz v10, :cond_23

    .line 4450
    :cond_2d
    invoke-virtual {v3}, La/A;->a()I

    move-result v6

    if-lez v6, :cond_23

    invoke-virtual {v3}, La/A;->b()I

    move-result v6

    if-lez v6, :cond_23

    goto :goto_17

    :cond_2e
    const/4 v3, 0x0

    :goto_17
    if-nez v3, :cond_2f

    .line 4463
    invoke-static {v0, v5}, Lcom/dualcore/teracookie/Automation;->findAnonymousTopRightClose(Ljava/util/List;Landroid/content/Context;)La/A;

    move-result-object v3
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0

    :cond_2f
    if-nez v3, :cond_30

    const/4 v0, 0x0

    return v0

    :cond_30
    const/4 v0, 0x0

    .line 4475
    :try_start_6
    invoke-virtual {v3}, La/A;->a()I

    move-result v1

    invoke-virtual {v3}, La/A;->b()I

    move-result v2

    invoke-static {v1, v2}, Lcom/dualcore/teracookie/Automation;->shouldSendCloseTap(II)Z

    move-result v1
    :try_end_6
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_5
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_3

    if-nez v1, :cond_31

    return v0

    .line 4478
    :cond_31
    :try_start_7
    invoke-virtual {v3}, La/A;->a()I

    move-result v0

    invoke-virtual {v3}, La/A;->b()I

    move-result v1

    invoke-virtual {v5, v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v0

    .line 4479
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "event known_close_tapped {\"id\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4480
    iget-object v2, v3, La/A;->c:Ljava/lang/String;

    if-nez v2, :cond_32

    goto :goto_18

    :cond_32
    iget-object v8, v3, La/A;->c:Ljava/lang/String;

    :goto_18
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, La/A;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4481
    invoke-virtual {v3}, La/A;->b()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4479
    invoke-static {v7, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_33

    .line 4484
    invoke-static {v5}, Lcom/dualcore/teracookie/Automation;->noteAdCloseDispatched(Ljava/lang/Object;)V

    const-wide/16 v1, 0x4b0

    .line 4485
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    :cond_33
    return v0

    .line 4174
    :cond_34
    :goto_19
    const-string v0, "event known_close_scan {\"nodes\":0}"

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_0

    const/4 v0, 0x0

    return v0

    :catch_0
    const/4 v0, 0x0

    goto :goto_1a

    :catch_1
    const/4 v0, 0x0

    goto :goto_1b

    :catch_2
    move v0, v6

    :catch_3
    :goto_1a
    return v0

    :catch_4
    move v0, v6

    .line 4489
    :catch_5
    :goto_1b
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    return v0
.end method

.method private static tapLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;I)Z
    .locals 4

    .line 6404
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 6408
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-eqz v2, :cond_1

    .line 6409
    iget-boolean v3, v2, La/A;->h:Z

    if-nez v3, :cond_2

    goto :goto_0

    .line 6412
    :cond_2
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_0

    .line 6415
    :cond_3
    invoke-virtual {v2}, La/A;->a()I

    move-result v3

    .line 6416
    invoke-virtual {v2}, La/A;->b()I

    move-result v2

    add-int/2addr v2, p2

    if-lez v3, :cond_1

    if-gtz v2, :cond_4

    goto :goto_0

    .line 6420
    :cond_4
    const-string p1, "com.dubox.drive"

    invoke-virtual {p0, v3, v2, p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z

    move-result p0

    return p0

    :cond_5
    return v1
.end method

.method private static tapLabelBlind(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 6433
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 6437
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-eqz v2, :cond_1

    .line 6438
    iget-boolean v3, v2, La/A;->h:Z

    if-nez v3, :cond_2

    goto :goto_0

    .line 6441
    :cond_2
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    .line 6442
    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_0

    :cond_3
    if-eqz p2, :cond_4

    .line 6445
    invoke-virtual {v3, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_0

    .line 6448
    :cond_4
    invoke-virtual {v2}, La/A;->a()I

    move-result v3

    if-lez v3, :cond_1

    invoke-virtual {v2}, La/A;->b()I

    move-result v3

    if-gtz v3, :cond_5

    goto :goto_0

    .line 6451
    :cond_5
    invoke-virtual {v2}, La/A;->a()I

    move-result p1

    invoke-virtual {v2}, La/A;->b()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result p0

    return p0

    :cond_6
    return v1
.end method

.method private static tapLastResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)Z
    .locals 7

    .line 9282
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 9287
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_1

    .line 9288
    iget-boolean v4, v3, La/A;->h:Z

    if-eqz v4, :cond_1

    iget-object v4, v3, La/A;->c:Ljava/lang/String;

    if-nez v4, :cond_2

    goto :goto_0

    .line 9291
    :cond_2
    iget-object v4, v3, La/A;->c:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "/"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, La/A;->a()I

    move-result v4

    if-lez v4, :cond_1

    invoke-virtual {v3}, La/A;->b()I

    move-result v4

    if-gtz v4, :cond_3

    goto :goto_0

    :cond_3
    if-eqz v2, :cond_4

    .line 9294
    invoke-virtual {v3}, La/A;->b()I

    move-result v4

    invoke-virtual {v2}, La/A;->b()I

    move-result v5

    if-le v4, v5, :cond_1

    :cond_4
    move-object v2, v3

    goto :goto_0

    :cond_5
    if-eqz v2, :cond_6

    .line 9298
    invoke-virtual {v2}, La/A;->a()I

    move-result p1

    invoke-virtual {v2}, La/A;->b()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result p0

    if-eqz p0, :cond_6

    const/4 v1, 0x1

    :cond_6
    return v1
.end method

.method private static tapNodeOrBlind(Lcom/dualcore/teracookie/RewardAccessibilityService;La/A;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 5193
    :cond_0
    iget-boolean v1, p1, La/A;->f:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {p0, p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->J(La/A;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v2

    .line 5196
    :cond_1
    invoke-virtual {p1}, La/A;->a()I

    move-result v1

    .line 5197
    invoke-virtual {p1}, La/A;->b()I

    move-result p1

    if-lez v1, :cond_2

    if-lez p1, :cond_2

    .line 5198
    invoke-virtual {p0, v1, p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result p0

    if-eqz p0, :cond_2

    move v0, v2

    :cond_2
    :goto_0
    return v0
.end method

.method public static tapPangleCloseIfPresent(Ljava/lang/Object;)V
    .locals 5

    const-string v0, "event pangle_close_tapped {\"centerX\":"

    .line 4508
    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v1, :cond_0

    return-void

    .line 4511
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 4513
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 4514
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->hasPangleContainer(Ljava/util/List;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 4517
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/dualcore/teracookie/Automation;->findTopRightClose(Ljava/util/List;II)La/A;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    .line 4521
    :cond_2
    invoke-virtual {v1}, La/A;->a()I

    move-result v2

    invoke-virtual {v1}, La/A;->b()I

    move-result v3

    const-string v4, "com.dubox.drive"

    invoke-virtual {p0, v2, v3, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z

    move-result v2

    .line 4522
    const-string v3, "TBHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 4523
    invoke-virtual {v1}, La/A;->a()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ",\"centerY\":"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, La/A;->b()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ",\"dispatchAccepted\":"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4522
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v2, :cond_4

    .line 4526
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->noteAdCloseDispatched(Ljava/lang/Object;)V

    const-wide/16 v0, 0x4b0

    .line 4527
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_1

    :cond_3
    :goto_0
    return-void

    .line 4530
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :catch_1
    :cond_4
    :goto_1
    return-void
.end method

.method private static tapResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)Z
    .locals 6

    .line 9263
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 9267
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-eqz v2, :cond_1

    .line 9268
    iget-boolean v3, v2, La/A;->h:Z

    if-eqz v3, :cond_1

    iget-object v3, v2, La/A;->c:Ljava/lang/String;

    if-nez v3, :cond_2

    goto :goto_0

    .line 9271
    :cond_2
    iget-object v3, v2, La/A;->c:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, La/A;->a()I

    move-result v3

    if-lez v3, :cond_1

    invoke-virtual {v2}, La/A;->b()I

    move-result v3

    if-lez v3, :cond_1

    .line 9274
    invoke-virtual {v2}, La/A;->a()I

    move-result p1

    invoke-virtual {v2}, La/A;->b()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result p0

    return p0

    :cond_3
    return v1
.end method

.method private static tapUntil(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;I)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 8590
    :goto_0
    const-string v3, "}"

    const-string v4, "\",\"expect\":\""

    const-string v5, "event tap_until_failed {\"tap\":\""

    const-string v6, "TBHelper"

    const/4 v7, 0x1

    if-ge v1, p3, :cond_4

    .line 8591
    invoke-static {p0, p2}, Lcom/dualcore/teracookie/Automation;->findResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)La/A;

    move-result-object v2

    if-eqz v2, :cond_0

    return v7

    .line 8594
    :cond_0
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->tapResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 8595
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"reason\":\"tap_not_dispatched\",\"attempt\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v6, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_1
    move v2, v0

    :goto_1
    const/4 v3, 0x6

    if-ge v2, v3, :cond_3

    const-wide/16 v3, 0x2bc

    .line 8602
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    .line 8603
    invoke-static {p0, p2}, Lcom/dualcore/teracookie/Automation;->findResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)La/A;

    move-result-object v3

    if-eqz v3, :cond_2

    return v7

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    move v2, v7

    goto :goto_0

    .line 8608
    :cond_4
    invoke-static {p0, p2}, Lcom/dualcore/teracookie/Automation;->findResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)La/A;

    move-result-object p0

    if-eqz p0, :cond_5

    move v0, v7

    :cond_5
    if-nez v0, :cond_6

    .line 8613
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"reason\":\"expect_never_appeared\",\"tapped\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v6, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    return v0
.end method

.method private static tapUntriedEmail(Lcom/dualcore/teracookie/RewardAccessibilityService;)Ljava/lang/String;
    .locals 20

    move-object/from16 v0, p0

    .line 9371
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->readPickerFully(Lcom/dualcore/teracookie/RewardAccessibilityService;)Ljava/util/List;

    move-result-object v1

    .line 9383
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 9395
    sget-object v3, Lcom/dualcore/teracookie/Automation;->lastPickedEmail:Ljava/lang/String;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    if-eqz v1, :cond_1

    move v3, v5

    .line 9396
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v3, v6, :cond_1

    .line 9397
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La/A;

    if-eqz v6, :cond_0

    .line 9398
    iget-boolean v7, v6, La/A;->h:Z

    if-eqz v7, :cond_0

    sget-object v7, Lcom/dualcore/teracookie/Automation;->lastPickedEmail:Ljava/lang/String;

    invoke-static {v6}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    add-int/2addr v3, v4

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    move v3, v5

    .line 9408
    :goto_1
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->rememberPickerRoster(Ljava/util/List;)V

    .line 9409
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->dailyGoalsMet(Landroid/content/Context;)Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_2

    return-object v7

    .line 9410
    :cond_2
    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->learnPickerNames(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/util/List;)V

    .line 9411
    const-string v6, "\"}"

    const-string v8, " "

    const-string v9, "@"

    const-string v10, "}"

    const-string v11, ",\"spent\":"

    const-string v12, "TBHelper"

    if-eqz v1, :cond_10

    move v13, v5

    move v14, v13

    move v15, v14

    move/from16 v16, v15

    .line 9412
    :goto_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v5, v7, :cond_f

    add-int v7, v3, v5

    .line 9413
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v17

    rem-int v7, v7, v17

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La/A;

    if-eqz v7, :cond_d

    .line 9414
    iget-boolean v4, v7, La/A;->h:Z

    if-nez v4, :cond_3

    move/from16 v19, v3

    goto/16 :goto_4

    :cond_3
    add-int/lit8 v13, v13, 0x1

    .line 9418
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v4

    .line 9419
    invoke-virtual {v4, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_c

    invoke-virtual {v4, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_4

    goto/16 :goto_6

    :cond_4
    add-int/lit8 v14, v14, 0x1

    .line 9426
    invoke-static {v0, v4}, Lcom/dualcore/teracookie/Automation;->emailTried(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v18

    move/from16 v19, v3

    const/16 v3, 0x20

    if-eqz v18, :cond_9

    add-int/lit8 v15, v15, 0x1

    .line 9432
    sget-object v7, Lcom/dualcore/teracookie/Automation;->emailsTriedThisRun:Ljava/util/Set;

    invoke-interface {v7, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    const-string v7, "used_this_run"

    goto :goto_3

    .line 9433
    :cond_5
    invoke-static {v0, v4}, Lcom/dualcore/teracookie/Automation;->accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    .line 9434
    invoke-static {v0, v4}, Lcom/dualcore/teracookie/Automation;->accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Lcom/dualcore/teracookie/Automation;->accountDoneToday(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 9435
    const-string v7, "done_today"

    goto :goto_3

    .line 9436
    :cond_6
    const-string v7, "in_use"

    .line 9437
    :goto_3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x3d

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9441
    invoke-static {v0, v4}, Lcom/dualcore/teracookie/Automation;->emailAccountSpent(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    add-int/lit8 v3, v16, 0x1

    const/4 v4, 0x1

    if-le v14, v4, :cond_7

    if-lt v3, v14, :cond_7

    .line 9451
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v4, "event picker_all_spent_suspicious {\"emails\":"

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v12, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    move/from16 v16, v3

    :cond_8
    :goto_4
    const/16 v17, 0x1

    goto/16 :goto_7

    :cond_9
    const/16 v17, 0x1

    .line 9458
    invoke-virtual {v7}, La/A;->a()I

    move-result v18

    if-lez v18, :cond_b

    invoke-virtual {v7}, La/A;->b()I

    move-result v18

    if-gtz v18, :cond_a

    goto :goto_5

    .line 9463
    :cond_a
    invoke-virtual {v7}, La/A;->a()I

    move-result v3

    invoke-virtual {v7}, La/A;->b()I

    move-result v7

    invoke-virtual {v0, v3, v7}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 9464
    sget-object v0, Lcom/dualcore/teracookie/Automation;->lastPickerLabel:Ljava/lang/String;

    sput-object v0, Lcom/dualcore/teracookie/Automation;->pickedDisplayName:Ljava/lang/String;

    .line 9465
    sput-object v4, Lcom/dualcore/teracookie/Automation;->lastPickedEmail:Ljava/lang/String;

    .line 9466
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "event account_picker_pick {\"picked\":\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\",\"emails\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",\"skipped\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9469
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 9466
    invoke-static {v12, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v4

    .line 9459
    :cond_b
    :goto_5
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "=zero_bounds"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7

    :cond_c
    :goto_6
    move/from16 v19, v3

    const/16 v17, 0x1

    .line 9420
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_e

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v7, 0x1e

    if-gt v3, v7, :cond_e

    .line 9421
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/dualcore/teracookie/Automation;->lastPickerLabel:Ljava/lang/String;

    goto :goto_7

    :cond_d
    move/from16 v19, v3

    move/from16 v17, v4

    :cond_e
    :goto_7
    add-int/lit8 v5, v5, 0x1

    move/from16 v4, v17

    move/from16 v3, v19

    goto/16 :goto_2

    :cond_f
    move v5, v13

    move/from16 v2, v16

    goto :goto_8

    :cond_10
    move v2, v5

    move v14, v2

    move v15, v14

    .line 9475
    :goto_8
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "event account_picker_scan {\"visibleNodes\":"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",\"emails\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",\"alreadyUsed\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-lez v14, :cond_18

    if-lt v2, v14, :cond_18

    .line 9495
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_11
    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_17

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-eqz v2, :cond_11

    .line 9496
    iget-boolean v3, v2, La/A;->h:Z

    if-nez v3, :cond_12

    goto :goto_9

    .line 9499
    :cond_12
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v2

    .line 9500
    invoke-virtual {v2, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-virtual {v2, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_13

    goto :goto_9

    .line 9503
    :cond_13
    invoke-static {v0, v2}, Lcom/dualcore/teracookie/Automation;->accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 9504
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_11

    invoke-static {v0, v3}, Lcom/dualcore/teracookie/Automation;->accountDoneToday(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_14

    goto :goto_9

    .line 9507
    :cond_14
    const-string v4, "account_id"

    const-string v5, ""

    invoke-static {v0, v4, v5}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4, v0}, Lcom/dualcore/teracookie/Automation;->sameAccountEmail(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_15

    goto :goto_9

    .line 9512
    :cond_15
    invoke-static {v0, v3}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    const/16 v5, 0xc8

    if-lt v4, v5, :cond_16

    goto :goto_9

    .line 9517
    :cond_16
    invoke-static {v0, v3}, Lcom/dualcore/teracookie/Automation;->clearAccountDone(Landroid/content/Context;Ljava/lang/String;)V

    .line 9519
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "event picker_revive_account {\"email\":\""

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\",\"account\":\""

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a

    :cond_17
    const/4 v2, 0x0

    :goto_a
    if-nez v2, :cond_18

    .line 9525
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->markAllAccountsSpent(Landroid/content/Context;)V

    :cond_18
    const/4 v0, 0x0

    return-object v0
.end method

.method public static text(Landroid/content/Context;)I
    .locals 2

    .line 10883
    const-string v0, "tj_text"

    const v1, -0xe0c09

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private static text(La/A;)Ljava/lang/String;
    .locals 1

    .line 6458
    iget-object v0, p0, La/A;->d:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, La/A;->d:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 6459
    iget-object p0, p0, La/A;->d:Ljava/lang/String;

    return-object p0

    .line 6461
    :cond_0
    iget-object v0, p0, La/A;->e:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 6462
    iget-object p0, p0, La/A;->e:Ljava/lang/String;

    return-object p0

    .line 6464
    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method private static textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 0

    .line 11851
    invoke-virtual {p0, p1}, Lcom/dualcore/teracookie/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 11852
    instance-of p1, p0, Landroid/widget/TextView;

    if-eqz p1, :cond_0

    check-cast p0, Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static today()Ljava/lang/String;
    .locals 2

    .line 6804
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->dayKeyAt(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static topRightCloseCentre(Ljava/util/List;II)[I
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;II)[I"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_9

    if-lez p1, :cond_9

    if-gtz p2, :cond_0

    goto/16 :goto_2

    .line 9022
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move-object v1, v0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-eqz v2, :cond_1

    .line 9023
    iget-boolean v3, v2, La/A;->h:Z

    if-nez v3, :cond_2

    goto :goto_0

    .line 9026
    :cond_2
    iget v3, v2, La/A;->k:I

    iget v4, v2, La/A;->i:I

    sub-int/2addr v3, v4

    .line 9027
    iget v4, v2, La/A;->l:I

    iget v5, v2, La/A;->j:I

    sub-int/2addr v4, v5

    if-lez v3, :cond_1

    if-gtz v4, :cond_3

    goto :goto_0

    .line 9031
    :cond_3
    iget v5, v2, La/A;->i:I

    iget v6, v2, La/A;->k:I

    add-int/2addr v5, v6

    const/4 v6, 0x2

    div-int/2addr v5, v6

    .line 9032
    iget v7, v2, La/A;->j:I

    iget v8, v2, La/A;->l:I

    add-int/2addr v7, v8

    div-int/2addr v7, v6

    mul-int/lit8 v8, p1, 0x51

    .line 9033
    div-int/lit8 v8, v8, 0x64

    if-lt v5, v8, :cond_1

    if-gt v5, p1, :cond_1

    mul-int/lit8 v8, p2, 0x11

    div-int/lit8 v8, v8, 0x64

    if-le v7, v8, :cond_4

    goto :goto_0

    .line 9036
    :cond_4
    iget-object v8, v2, La/A;->b:Ljava/lang/String;

    if-nez v8, :cond_5

    const-string v2, ""

    goto :goto_1

    :cond_5
    iget-object v2, v2, La/A;->b:Ljava/lang/String;

    .line 9037
    :goto_1
    const-string v8, "Image"

    invoke-virtual {v2, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/16 v11, 0x46

    if-eqz v8, :cond_6

    if-gt v3, v11, :cond_6

    if-gt v4, v11, :cond_6

    if-nez v0, :cond_1

    .line 9039
    new-array v0, v6, [I

    aput v5, v0, v10

    aput v7, v0, v9

    goto :goto_0

    .line 9041
    :cond_6
    const-string v8, "View"

    invoke-virtual {v2, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    if-lt v3, v11, :cond_1

    const/16 v2, 0xc8

    if-gt v3, v2, :cond_1

    const/16 v2, 0x50

    if-lt v4, v2, :cond_1

    const/16 v2, 0xdc

    if-gt v4, v2, :cond_1

    if-nez v1, :cond_1

    .line 9043
    new-array v1, v6, [I

    aput v5, v1, v10

    aput v7, v1, v9

    goto :goto_0

    :cond_7
    if-eqz v0, :cond_8

    goto :goto_2

    :cond_8
    move-object v0, v1

    :cond_9
    :goto_2
    return-object v0
.end method

.method public static track(Landroid/content/Context;)I
    .locals 2

    .line 10900
    const-string v0, "tj_track"

    const v1, -0xd8cebd

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static tryAlternateAdEscape(Ljava/lang/Object;J)Z
    .locals 9

    .line 3323
    const-string v0, "skip"

    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 3326
    :cond_0
    invoke-static {p1, p2}, Lcom/dualcore/teracookie/Automation;->mayCloseNow(J)Z

    move-result p1

    if-nez p1, :cond_1

    return v2

    .line 3329
    :cond_1
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 3331
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_b

    .line 3332
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_2

    goto/16 :goto_3

    .line 3336
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "}"

    const-string v3, "TBHelper"

    const/4 v4, 0x1

    if-eqz p2, :cond_9

    :try_start_1
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, La/A;

    if-eqz p2, :cond_3

    .line 3337
    iget-boolean v5, p2, La/A;->h:Z

    if-nez v5, :cond_4

    goto :goto_0

    .line 3340
    :cond_4
    iget-object v5, p2, La/A;->c:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v6, ""

    if-nez v5, :cond_5

    move-object v5, v6

    goto :goto_1

    :cond_5
    :try_start_2
    iget-object v5, p2, La/A;->c:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    .line 3341
    :goto_1
    invoke-static {p2}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    .line 3342
    const-string v8, ":id/close"

    invoke-virtual {v5, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_6

    const-string v8, "close-or-skip"

    invoke-virtual {v5, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_6

    const-string v8, "dismiss"

    .line 3343
    invoke-virtual {v5, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_6

    invoke-virtual {v5, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "close"

    .line 3344
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "close button"

    .line 3345
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "skip ad"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "\ub2eb\uae30"

    .line 3346
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "\uac74\ub108\ub6f0\uae30"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 3350
    :cond_6
    invoke-virtual {p2}, La/A;->a()I

    move-result v5

    if-lez v5, :cond_3

    invoke-virtual {p2}, La/A;->b()I

    move-result v5

    if-gtz v5, :cond_7

    goto/16 :goto_0

    .line 3353
    :cond_7
    invoke-virtual {p2}, La/A;->a()I

    move-result v5

    invoke-virtual {p2}, La/A;->b()I

    move-result v7

    invoke-virtual {p0, v5, v7}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v5

    .line 3354
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "event alternate_escape_tapped {\"id\":\""

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3355
    iget-object v8, p2, La/A;->c:Ljava/lang/String;

    if-nez v8, :cond_8

    goto :goto_2

    :cond_8
    iget-object v6, p2, La/A;->c:Ljava/lang/String;

    :goto_2
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\",\"label\":\""

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\",\"centerX\":"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3356
    invoke-virtual {p2}, La/A;->a()I

    move-result v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ",\"centerY\":"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, La/A;->b()I

    move-result p2

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ",\"dispatchAccepted\":"

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 3354
    invoke-static {v3, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v5, :cond_3

    const-wide/16 p0, 0x3e8

    .line 3359
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V

    return v4

    .line 3365
    :cond_9
    invoke-virtual {p0, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    move-result p0

    .line 3367
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "event alternate_escape_back {\"dispatched\":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_a

    const-wide/16 p1, 0x4b0

    .line 3370
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    :cond_a
    return p0

    :catch_0
    :cond_b
    :goto_3
    return v2

    .line 3374
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v2
.end method

.method public static tryTapTopRightAdvance(Ljava/lang/Object;)Z
    .locals 6

    const-string v0, "event ad_advance_page_tapped {\"centerX\":"

    .line 1140
    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 1143
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 1144
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->advancePageBudgetLeft()Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    .line 1148
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    .line 1149
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v3

    .line 1150
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result v4

    .line 1149
    invoke-static {v1, v3, v4}, Lcom/dualcore/teracookie/Automation;->findTopRightAdvance(Ljava/util/List;II)La/A;

    move-result-object v1

    if-nez v1, :cond_2

    return v2

    .line 1154
    :cond_2
    invoke-virtual {v1}, La/A;->a()I

    move-result v3

    .line 1155
    invoke-virtual {v1}, La/A;->b()I

    move-result v1

    if-lez v3, :cond_5

    if-gtz v1, :cond_3

    goto :goto_0

    .line 1159
    :cond_3
    const-string v4, "com.dubox.drive"

    invoke-virtual {p0, v3, v1, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 1161
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->noteAdvancePageTap()V

    .line 1163
    :cond_4
    const-string v4, "TBHelper"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ",\"centerY\":"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ",\"taps\":"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v0, Lcom/dualcore/teracookie/Automation;->advancePageTaps:I

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ",\"watchedMs\":"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1167
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentAdElapsedMs()J

    move-result-wide v0

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ",\"dispatchAccepted\":"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1163
    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_5
    :goto_0
    return v2
.end method

.method public static unregisterService(Ljava/lang/Object;)V
    .locals 1

    .line 3438
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-eqz v0, :cond_0

    .line 3439
    sget-object v0, Lcom/dualcore/teracookie/Automation;->activeService:Lcom/dualcore/teracookie/ServiceHandle;

    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v0, p0}, Lcom/dualcore/teracookie/ServiceHandle;->unregister(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static updateCtaBar(Ljava/lang/Object;I)V
    .locals 1

    .line 11998
    instance-of v0, p0, Lcom/dualcore/teracookie/MainActivity;

    if-nez v0, :cond_0

    return-void

    .line 12001
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/MainActivity;

    .line 12003
    :try_start_0
    const-string v0, "ctaBar"

    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_2

    if-nez p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    .line 12005
    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    return-void
.end method

.method public static updateHome(Ljava/lang/Object;)V
    .locals 1

    .line 10912
    instance-of v0, p0, Lcom/dualcore/teracookie/MainActivity;

    if-nez v0, :cond_0

    return-void

    .line 10915
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/MainActivity;

    .line 10917
    :try_start_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->applyBottomNavigationInsets(Lcom/dualcore/teracookie/MainActivity;)V

    .line 10918
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->calibrateAllAccounts(Landroid/content/Context;)V

    .line 10919
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->fillRing(Lcom/dualcore/teracookie/MainActivity;)V

    .line 10920
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->fillPill(Lcom/dualcore/teracookie/MainActivity;)V

    .line 10921
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->fillTimeline(Lcom/dualcore/teracookie/MainActivity;)V

    .line 10922
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->fillAccounts(Lcom/dualcore/teracookie/MainActivity;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static waitForForeignWindow(J)V
    .locals 4

    .line 5873
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    add-long/2addr v0, p0

    .line 5874
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    cmp-long p0, p0, v0

    if-gez p0, :cond_2

    .line 5875
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentNodes()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 5877
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, La/A;

    if-eqz p1, :cond_0

    .line 5878
    iget-boolean v2, p1, La/A;->h:Z

    if-eqz v2, :cond_0

    iget-object v2, p1, La/A;->a:Ljava/lang/String;

    if-eqz v2, :cond_0

    const-string v2, "com.dualcore.teracookie"

    iget-object p1, p1, La/A;->a:Ljava/lang/String;

    .line 5879
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_1
    const-wide/16 p0, 0xfa

    .line 5885
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 5887
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :cond_2
    return-void
.end method

.method public static warn(Landroid/content/Context;)I
    .locals 2

    .line 10895
    const-string v0, "tj_warn"

    const/16 v1, -0x705d

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static wasAdLoadFailure(J)Z
    .locals 0

    .line 2298
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/AdTimingPolicy;->failedLoad(J)Z

    move-result p0

    return p0
.end method

.method public static watchRequestedElapsedMs()J
    .locals 4

    .line 3268
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->watchRequestedAtMs:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 3272
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    return-wide v2
.end method

.method public static watchWaitFloorMs()J
    .locals 2

    const-wide/16 v0, 0xfa

    return-wide v0
.end method

.method private static wildcardMatches(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 10040
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    if-ge v1, v3, :cond_8

    .line 10041
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v5, 0x2a

    if-ne v3, v5, :cond_5

    .line 10044
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_0

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v3, v5, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 10048
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v1, v3, :cond_1

    return v4

    .line 10052
    :cond_1
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 10059
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    const/4 v4, -0x1

    :goto_2
    if-ltz v2, :cond_3

    .line 10061
    invoke-static {p0, p1, v1, v2}, Lcom/dualcore/teracookie/Automation;->restMatches(Ljava/lang/String;Ljava/lang/String;II)Z

    move-result v5

    if-eqz v5, :cond_2

    move v4, v2

    :cond_2
    add-int/lit8 v2, v2, 0x1

    .line 10060
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    goto :goto_2

    :cond_3
    if-gez v4, :cond_4

    return v0

    :cond_4
    move v2, v4

    goto :goto_0

    .line 10070
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_7

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v4, v3, :cond_6

    goto :goto_3

    :cond_6
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_7
    :goto_3
    return v0

    .line 10077
    :cond_8
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v2, v1, :cond_9

    return v4

    :cond_9
    const/16 v1, 0x40

    .line 10082
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    if-gez p1, :cond_a

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result p0

    if-ne p0, v1, :cond_a

    move v0, v4

    :cond_a
    return v0
.end method
