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

.field private static volatile preparationWorker:Ljava/lang/Thread;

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

.field private static volatile unreadableRun:J

.field static volatile usedFallbackCloseLastAd:Z

.field private static verifiedAccount:Ljava/lang/String;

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

    .line 581
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCatalogueSeenThisRound:Z

    const-wide/16 v1, 0x0

    .line 1102
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->lastAdvanceDiagnosticAt:J

    .line 1117
    sput v0, Lcom/dualcore/teracookie/Automation;->advancePageTaps:I

    .line 1183
    sput v0, Lcom/dualcore/teracookie/Automation;->mediaAdvanceTaps:I

    .line 1318
    const-string v3, ""

    sput-object v3, Lcom/dualcore/teracookie/Automation;->stallSignature:Ljava/lang/String;

    .line 1319
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->stallSince:J

    .line 1320
    sput v0, Lcom/dualcore/teracookie/Automation;->stallTaps:I

    .line 1371
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->pangleAdSeenAt:J

    .line 1372
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->vungleAdSeenAt:J

    .line 1373
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->vungleCloseSeenAt:J

    .line 1565
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->wrongPageEscaped:Z

    .line 1566
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->giftCardFallbackCooldown:Z

    .line 2201
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->lastCloseTapAt:J

    .line 2202
    sput v0, Lcom/dualcore/teracookie/Automation;->lastCloseTapX:I

    .line 2203
    sput v0, Lcom/dualcore/teracookie/Automation;->lastCloseTapY:I

    .line 2279
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->adStartForLoadCheck:J

    .line 2364
    new-instance v4, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v4}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v4, Lcom/dualcore/teracookie/Automation;->loadRetryCountThisRound:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 2376
    new-instance v4, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v4}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v4, Lcom/dualcore/teracookie/Automation;->loadRetries:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 2396
    new-instance v4, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v4}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v4, Lcom/dualcore/teracookie/Automation;->promoCount:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 2493
    new-instance v4, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v4}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v4, Lcom/dualcore/teracookie/Automation;->promoCountThisAttempt:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v4, -0x1

    .line 2497
    sput v4, Lcom/dualcore/teracookie/Automation;->promoRoundSeen:I

    .line 2498
    sput v4, Lcom/dualcore/teracookie/Automation;->promoAttemptSeen:I

    .line 2593
    sput-object v3, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    .line 2594
    sput-object v3, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;

    .line 3009
    sput v0, Lcom/dualcore/teracookie/Automation;->adsThisRound:I

    .line 3012
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->usedFallbackCloseLastAd:Z

    .line 3244
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->slowStartUntilMs:J

    .line 3269
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->watchRequestedAtMs:J

    .line 3422
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->lastRewardCountdownSampleAt:J

    .line 3431
    new-instance v4, Lcom/dualcore/teracookie/ServiceHandle;

    invoke-direct {v4}, Lcom/dualcore/teracookie/ServiceHandle;-><init>()V

    sput-object v4, Lcom/dualcore/teracookie/Automation;->activeService:Lcom/dualcore/teracookie/ServiceHandle;

    .line 3671
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->storeKilledAtMs:J

    .line 3867
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->lastHostedStoreEscapeAt:J

    .line 3914
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    .line 3924
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->badgeAdStartMs:J

    .line 4731
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->countdownSeenAt:J

    .line 5172
    const-string v9, "com.vivo.permissionmanager"

    const-string v10, "com.iqoo.secure"

    const-string v5, "com.android.settings"

    const-string v6, "com.miui.securitycenter"

    const-string v7, "com.oplus.battery"

    const-string v8, "com.coloros.safecenter"

    filled-new-array/range {v5 .. v10}, [Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/dualcore/teracookie/Automation;->SETTINGS_PACKAGES:[Ljava/lang/String;

    .line 5254
    const-string v9, "force stop"

    const-string v10, "force-stop"

    const-string v5, "\uac15\uc81c \uc911\uc9c0"

    const-string v6, "\uac15\uc81c\uc911\uc9c0"

    const-string v7, "\uac15\uc81c \uc885\ub8cc"

    const-string v8, "\uac15\uc81c\uc885\ub8cc"

    filled-new-array/range {v5 .. v10}, [Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/dualcore/teracookie/Automation;->FORCE_STOP_LABELS:[Ljava/lang/String;

    .line 5261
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

    .line 5274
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

    .line 5899
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->lastOwnWindowLogAt:J

    .line 5954
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->lastProbeAt:J

    .line 5995
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCentreTried:Z

    .line 6005
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldMenuOpenedThisRound:Z

    .line 6201
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->chestTappedThisRound:Z

    .line 6538
    const-string v4, "(\\d+(?:\\.\\d+)?)\\s*(MB|GB|TB)\\s*/\\s*(\\d+(?:\\.\\d+)?)\\s*(MB|GB|TB)"

    .line 6539
    invoke-static {v4}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v4

    sput-object v4, Lcom/dualcore/teracookie/Automation;->STORAGE:Ljava/util/regex/Pattern;

    .line 6695
    sput-object v3, Lcom/dualcore/teracookie/Automation;->pickerDay:Ljava/lang/String;

    .line 6696
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    sput-object v4, Lcom/dualcore/teracookie/Automation;->pickerRoster:Ljava/util/Set;

    .line 6864
    const-string v4, "^\\s*([\\d,]{1,9})\\s*$"

    invoke-static {v4}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v4

    sput-object v4, Lcom/dualcore/teracookie/Automation;->GOLD_NUM:Ljava/util/regex/Pattern;

    .line 6943
    sput v0, Lcom/dualcore/teracookie/Automation;->adStartFailures:I

    .line 6946
    sput-object v3, Lcom/dualcore/teracookie/Automation;->lastStuckSignature:Ljava/lang/String;

    .line 6947
    sput v0, Lcom/dualcore/teracookie/Automation;->stuckRepeats:I

    .line 7373
    sput-object v3, Lcom/dualcore/teracookie/Automation;->verifiedAccount:Ljava/lang/String;

    const-wide/16 v4, -0x1

    .line 7802
    sput-wide v4, Lcom/dualcore/teracookie/Automation;->unreadableRun:J

    .line 8360
    const-string v4, "\ub300\uae30"

    const-string v5, "wait"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/dualcore/teracookie/Automation;->WAIT_LABELS:[Ljava/lang/String;

    .line 8369
    const-string v4, "close app"

    const-string v5, "close"

    const-string v6, "\uc571 \ub2eb\uae30"

    const-string v7, "\uc571 \uc885\ub8cc"

    const-string v8, "\ub2eb\uae30"

    filled-new-array {v6, v7, v8, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/dualcore/teracookie/Automation;->CLOSE_LABELS:[Ljava/lang/String;

    .line 9203
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->lastInertEscapeAt:J

    .line 9779
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 9780
    invoke-static {v1}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    sput-object v1, Lcom/dualcore/teracookie/Automation;->emailsTriedThisRun:Ljava/util/Set;

    .line 9815
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCatchupDone:Z

    .line 11154
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Lcom/dualcore/teracookie/Automation;->NAV_INSET_TAG:Ljava/lang/Object;

    .line 11678
    sput-object v3, Lcom/dualcore/teracookie/Automation;->pickedDisplayName:Ljava/lang/String;

    .line 11686
    sput-object v3, Lcom/dualcore/teracookie/Automation;->lastPickedEmail:Ljava/lang/String;

    .line 11689
    sput-object v3, Lcom/dualcore/teracookie/Automation;->lastPickerLabel:Ljava/lang/String;

    .line 11851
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

    .line 11113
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

    .line 6608
    const-string v0, ""

    .line 0
    const-string v1, "|"

    const/4 v2, 0x0

    if-eqz p1, :cond_2

    .line 6608
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 6612
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 6613
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v3

    const-string v4, "accounts_done_day"

    invoke-interface {p0, v4, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    return v2

    .line 6616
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

    .line 11994
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 11997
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

    .line 11998
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_2

    goto :goto_0

    .line 12001
    :cond_2
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v2

    .line 12002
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

    .line 12003
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    const/16 v1, 0x40

    .line 12005
    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :cond_1

    const/16 v1, 0x20

    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_1

    const/16 v1, 0x2a

    .line 12006
    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_1

    .line 12007
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    return-object v0
.end method

.method public static accountGold(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const-string v0, "gold_seen_"

    const-string v1, "gold_"

    .line 10937
    const-string v2, ""

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 10941
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 10942
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-wide/16 v3, 0x0

    .line 10943
    invoke-interface {p0, p1, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p0

    .line 10942
    invoke-static {v1, p0, p1}, Lcom/dualcore/teracookie/Automation;->displayGold(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_1
    :goto_0
    return-object v2
.end method

.method private static accountIdForEmailAndStorage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 9724
    const-string v0, ""

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 9727
    :cond_0
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 9728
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

    .line 9733
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "email_of_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 9734
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {p1, v0}, Lcom/dualcore/teracookie/Automation;->emailMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-object p2

    .line 9737
    :cond_2
    invoke-static {p0, p2, p1}, Lcom/dualcore/teracookie/Automation;->isStorageSharedWithOtherEmail(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    .line 9738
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

    .line 6513
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 6516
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

    .line 6517
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_2

    goto :goto_0

    .line 6520
    :cond_2
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v1

    .line 6521
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    .line 6524
    :cond_3
    sget-object v2, Lcom/dualcore/teracookie/Automation;->STORAGE:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 6525
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 6531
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

    .line 11760
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 11763
    :cond_0
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->storedAccountEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 11764
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->storedAccountName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->shortName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 11763
    invoke-static {v0, p0, p1}, Lcom/dualcore/teracookie/Automation;->accountLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 11761
    :cond_1
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method static accountLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_0

    .line 11772
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 11773
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    if-eqz p1, :cond_1

    .line 11775
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1

    .line 11776
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    if-nez p2, :cond_2

    .line 11778
    const-string p2, ""

    :cond_2
    return-object p2
.end method

.method private static accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 10027
    const-string v0, ""

    .line 0
    const-string v1, "acct_of_"

    .line 10027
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

    .line 7138
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 7142
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 7143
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

    .line 7146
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

    .line 7150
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

    .line 2707
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->adFamilyDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 2708
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->adTypeDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2709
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

    .line 2711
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

    .line 2718
    const-string v0, "applovin"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const p0, -0xf2b85f

    return p0

    .line 2719
    :cond_0
    const-string v0, "vungle"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const p0, -0xb5eb74

    return p0

    .line 2720
    :cond_1
    const-string v0, "mbridge"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const p0, -0xff9596

    return p0

    .line 2721
    :cond_2
    const-string v0, "pangle"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const p0, -0x109400

    return p0

    .line 2722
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

    .line 2688
    const-string v0, "applovin"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "AppLovin \uad11\uace0"

    return-object p0

    .line 2689
    :cond_0
    const-string v0, "vungle"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "Vungle \uad11\uace0"

    return-object p0

    .line 2690
    :cond_1
    const-string v0, "mbridge"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "MBridge \uad11\uace0"

    return-object p0

    .line 2691
    :cond_2
    const-string v0, "pangle"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "Pangle \uad11\uace0"

    return-object p0

    .line 2692
    :cond_3
    const-string v0, "unity"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    const-string p0, "Unity \uad11\uace0"

    return-object p0

    .line 2693
    :cond_4
    const-string p0, "\uae30\ud0c0 \uad11\uace0"

    return-object p0
.end method

.method private static adLabelScreenOn(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)Z
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 2530
    :cond_0
    iget-object v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    if-eqz v1, :cond_8

    .line 2531
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_2

    .line 2534
    :cond_1
    const-string v2, "com.dualcore.teracookie"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->isHomeLauncherPackage(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_2

    .line 2537
    :cond_2
    const-string v2, "com.dubox.drive"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_3

    return v2

    .line 2541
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

    .line 2542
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

    .line 2543
    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "pangle"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "playable"

    .line 2544
    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "video"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "dialog"

    .line 2545
    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "loading"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_5

    goto :goto_1

    .line 2552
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

    .line 3211
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 3212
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

    .line 3298
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    return-wide v0
.end method

.method public static adTooYoungToTimeOut(J)Z
    .locals 2

    .line 4834
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Lcom/dualcore/teracookie/AdTimingPolicy;->tooYoungForTimeout(JJ)Z

    move-result p0

    return p0
.end method

.method static adTypeDisplayName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2698
    const-string v0, "playable"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "\ud50c\ub808\uc774\uc5b4\ube14"

    return-object p0

    .line 2699
    :cond_0
    const-string v0, "endcard"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "\uc5d4\ub4dc\uce74\ub4dc"

    return-object p0

    .line 2700
    :cond_1
    const-string v0, "interstitial"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "\uc778\ud130\uc2a4\ud2f0\uc15c"

    return-object p0

    .line 2701
    :cond_2
    const-string v0, "video"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "\uc601\uc0c1"

    return-object p0

    .line 2702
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

    .line 2513
    const-string p0, "fail"

    return-object p0

    .line 2511
    :cond_0
    const-string p0, "miss"

    return-object p0

    .line 2509
    :cond_1
    const-string p0, "good"

    return-object p0
.end method

.method public static adWatchCapMs(I)J
    .locals 2

    .line 4877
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

    .line 2729
    sget-object v5, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    if-eqz v5, :cond_0

    return-void

    .line 2733
    :cond_0
    :try_start_0
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v6, p4

    .line 2734
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v6, -0x1

    .line 2735
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v6, 0x2

    const/high16 v7, 0x41300000    # 11.0f

    .line 2736
    invoke-virtual {v5, v6, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2737
    invoke-virtual {v5}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v6

    const/4 v7, 0x1

    invoke-virtual {v5, v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 v6, 0x11

    .line 2738
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 2743
    invoke-virtual/range {p1 .. p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->density:F

    const/high16 v7, 0x41000000    # 8.0f

    mul-float/2addr v7, v6

    .line 2744
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/high16 v9, 0x40200000    # 2.5f

    mul-float/2addr v9, v6

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 2745
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 2744
    invoke-virtual {v5, v8, v10, v11, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    move/from16 v8, p5

    .line 2746
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 2748
    new-instance v14, Landroid/view/WindowManager$LayoutParams;

    const/16 v12, 0x318

    const/4 v13, -0x3

    const/4 v9, -0x2

    const/4 v10, -0x2

    const/16 v11, 0x7f0

    move-object v8, v14

    invoke-direct/range {v8 .. v13}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v8, 0x33

    .line 2762
    iput v8, v14, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 2763
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v14, Landroid/view/WindowManager$LayoutParams;->x:I

    const/high16 v7, 0x42dc0000    # 110.0f

    mul-float/2addr v6, v7

    .line 2767
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v14, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 2769
    invoke-interface {p0, v5, v14}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2770
    sput-object v5, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    .line 2771
    sput-object v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelWindow:Landroid/view/WindowManager;

    .line 2772
    sput-object v2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    .line 2773
    sput-object v3, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    .line 2775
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

    .line 2781
    :catch_0
    :try_start_2
    invoke-static {p0, v5, v1}, Lcom/dualcore/teracookie/Automation;->startAdFamilyLabelLifetime(Landroid/view/WindowManager;Landroid/view/View;Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    const/4 v0, 0x0

    .line 2783
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelRequested:Z

    .line 2784
    const-string v0, ""

    sput-object v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    .line 2785
    sput-object v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;

    :goto_0
    return-void
.end method

.method public static advancePageBudgetLeft()Z
    .locals 2

    .line 1127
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

    .line 10365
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

    .line 6769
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

    .line 6770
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

    .line 6790
    :cond_1
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6791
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

    .line 5706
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

    .line 8054
    instance-of v2, p0, Landroid/content/Context;

    if-eqz v2, :cond_2

    instance-of v2, p1, Landroid/widget/TextView;

    if-nez v2, :cond_0

    goto :goto_0

    .line 8058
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

    .line 8059
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 8062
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

    .line 11162
    const-string v0, "bottomNavigation"

    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 11166
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lcom/dualcore/teracookie/Automation;->NAV_INSET_TAG:Ljava/lang/Object;

    if-ne v1, v2, :cond_1

    return-void

    .line 11169
    :cond_1
    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 11171
    invoke-virtual {p0}, Lcom/dualcore/teracookie/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 11172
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

    .line 11173
    :goto_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1e

    if-lt v2, v4, :cond_4

    invoke-virtual {v1}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 11176
    invoke-virtual {v1}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v1

    const/16 v2, 0x18

    if-eqz p0, :cond_3

    move v3, v2

    :cond_3
    invoke-interface {v1, v3, v2}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    goto :goto_2

    .line 11178
    :cond_4
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 11181
    invoke-virtual {v1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v2

    if-eqz p0, :cond_5

    or-int/lit16 p0, v2, 0x2010

    goto :goto_1

    :cond_5
    and-int/lit16 p0, v2, -0x2011

    .line 11182
    :goto_1
    invoke-virtual {v1, p0}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 11184
    :goto_2
    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result p0

    .line 11185
    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    .line 11186
    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    .line 11187
    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    .line 11188
    new-instance v4, Lcom/dualcore/teracookie/Automation$14;

    invoke-direct {v4, p0, v1, v2, v3}, Lcom/dualcore/teracookie/Automation$14;-><init>(IIII)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 11205
    invoke-virtual {v0}, Landroid/view/View;->requestApplyInsets()V

    return-void
.end method

.method public static applyScheduledRounds(Landroid/content/Context;)I
    .locals 0

    .line 667
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->scheduledRounds(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method private static asText(Landroid/view/View;)Landroid/widget/TextView;
    .locals 1

    .line 11527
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

    .line 8017
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 8021
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 8022
    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 8023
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

    .line 8024
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 8025
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    .line 8028
    :cond_1
    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 8029
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 8030
    array-length v3, v1

    add-int/lit8 v3, v3, -0x4f

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 8031
    :goto_0
    array-length v4, v1

    const/16 v5, 0xa

    if-ge v3, v4, :cond_3

    .line 8032
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_2

    .line 8033
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 8035
    :cond_2
    aget-object v4, v1, v3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 8037
    :cond_3
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 8038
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

    .line 8468
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 8469
    :goto_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    cmp-long p1, p1, v0

    if-gez p1, :cond_1

    .line 8470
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

    .line 8473
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static awaitBenefitsTree(J)Z
    .locals 4

    .line 5926
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    add-long/2addr v0, p0

    .line 5927
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    cmp-long p0, p0, v0

    const/4 p1, 0x0

    const-string v2, "TBHelper"

    if-gez p0, :cond_1

    .line 5928
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentNodes()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 5929
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    .line 5930
    const-string p0, "event benefits_tree_recovered {}"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    :cond_0
    const-wide/16 v2, 0xfa

    .line 5935
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 5937
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return p1

    .line 5941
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

    .line 5229
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p0

    .line 5231
    :goto_0
    invoke-interface {p4}, Lcom/dualcore/teracookie/Automation$Condition;->holds()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 5234
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    cmp-long p0, p0, v0

    if-ltz p0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 5237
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

    .line 10675
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p3

    .line 10676
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p3

    cmp-long p3, p3, v0

    if-gez p3, :cond_1

    .line 10677
    invoke-static {p0, p1, p2}, Lcom/dualcore/teracookie/Automation;->hasForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const-wide/16 p3, 0x320

    .line 10680
    invoke-static {p3, p4}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    .line 10682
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

    .line 8757
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p3

    .line 8758
    :goto_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result p3

    if-nez p3, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p3

    cmp-long p3, p3, v0

    if-gez p3, :cond_1

    .line 8759
    invoke-static {p0, p1, p2}, Lcom/dualcore/teracookie/Automation;->hasForeignLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const-wide/16 p3, 0x320

    .line 8762
    invoke-static {p3, p4}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    .line 8764
    :cond_1
    invoke-static {p0, p1, p2}, Lcom/dualcore/teracookie/Automation;->hasForeignLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static awaitLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 8743
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p2

    .line 8744
    :goto_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result p2

    const/4 p3, 0x1

    if-nez p2, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long p2, v2, v0

    if-gez p2, :cond_1

    .line 8745
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->findLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)La/A;

    move-result-object p2

    if-eqz p2, :cond_0

    return p3

    :cond_0
    const-wide/16 p2, 0x320

    .line 8748
    invoke-static {p2, p3}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    .line 8750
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

    .line 8871
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p2

    .line 8872
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    cmp-long p2, p2, v0

    if-gez p2, :cond_1

    .line 8873
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    .line 8874
    iget-object p2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const-wide/16 p2, 0x3e8

    .line 8877
    invoke-static {p2, p3}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    .line 8879
    :cond_1
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    .line 8880
    iget-object p0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static awaitResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 8730
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p2

    .line 8731
    :goto_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result p2

    const/4 p3, 0x1

    if-nez p2, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long p2, v2, v0

    if-gez p2, :cond_1

    .line 8732
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->findResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)La/A;

    move-result-object p2

    if-eqz p2, :cond_0

    return p3

    :cond_0
    const-wide/16 p2, 0x320

    .line 8735
    invoke-static {p2, p3}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    .line 8737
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

    .line 5209
    new-instance v0, Lcom/dualcore/teracookie/Automation$13;

    invoke-direct {v0, p0}, Lcom/dualcore/teracookie/Automation$13;-><init>(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-wide/16 v1, 0x96

    invoke-static {p1, p2, v1, v2, v0}, Lcom/dualcore/teracookie/Automation;->awaitCondition(JJLcom/dualcore/teracookie/Automation$Condition;)Z

    move-result p0

    return p0
.end method

.method private static backfillAccountPairings(Landroid/content/Context;)V
    .locals 12

    .line 11802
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

    .line 11805
    sput-boolean v4, Lcom/dualcore/teracookie/Automation;->pairingsBackfilled:Z

    .line 11807
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v5, 0x0

    .line 11808
    invoke-interface {p0, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, "TBHelper"

    if-eqz v6, :cond_1

    .line 11809
    :try_start_1
    const-string p0, "event account_pairings_backfilled {\"count\":0,\"reason\":\"already_done\"}"

    invoke-static {v7, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 11813
    :cond_1
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 11814
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v8

    .line 11816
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

    .line 11817
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    if-eqz v10, :cond_2

    .line 11818
    const-string v11, "email_of_"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_3

    goto :goto_0

    .line 11821
    :cond_3
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    .line 11822
    instance-of v11, v9, Ljava/lang/String;

    if-nez v11, :cond_4

    goto :goto_0

    .line 11825
    :cond_4
    check-cast v9, Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    const/16 v11, 0x9

    .line 11826
    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    .line 11827
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_2

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_5

    goto :goto_0

    .line 11832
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

    .line 11833
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v6, v11, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 11835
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

    .line 11836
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

    .line 11840
    :cond_8
    invoke-interface {v6, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-lez v5, :cond_9

    .line 11842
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

    .line 2578
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->badgeAdStartMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    const-wide/16 v5, -0x1

    if-gtz v4, :cond_0

    return-wide v5

    .line 2582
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

.method private static declared-synchronized beginPreparation(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z
    .locals 1

    const-class v0, Lcom/dualcore/teracookie/Automation;

    monitor-enter v0

    .line 7848
    :try_start_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result p0

    if-nez p0, :cond_1

    sget-object p0, Lcom/dualcore/teracookie/Automation;->preparationWorker:Ljava/lang/Thread;

    if-eqz p0, :cond_0

    goto :goto_0

    .line 7849
    :cond_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    sput-object p0, Lcom/dualcore/teracookie/Automation;->preparationWorker:Ljava/lang/Thread;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7850
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 7848
    :cond_1
    :goto_0
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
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

    .line 6291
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

    .line 6292
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_2

    goto :goto_0

    .line 6295
    :cond_2
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v2

    .line 6296
    const-string v3, "\uc601\uc0c1 \uc2dc\uccad"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_4

    const-string v3, "\uc601\uc0c1\uc2dc\uccad"

    .line 6297
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    const-string v3, "\uc77c\uc77c \ud61c\ud0dd"

    .line 6298
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    const-string v3, "Claimed"

    .line 6299
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_1

    .line 6302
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

    .line 6303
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

    .line 11103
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

    .line 1954
    const-string p0, "null"

    return-object p0

    .line 1962
    :cond_0
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 1963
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

    .line 1964
    iget-boolean v8, v7, La/A;->h:Z

    if-nez v8, :cond_2

    goto :goto_0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    .line 1968
    iget-object v8, v7, La/A;->c:Ljava/lang/String;

    if-eqz v8, :cond_3

    iget-object v8, v7, La/A;->c:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_3

    add-int/lit8 v2, v2, 0x1

    .line 1971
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

    .line 1973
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

    .line 1976
    :cond_5
    :goto_2
    iget-boolean v8, v7, La/A;->f:Z

    if-eqz v8, :cond_6

    add-int/lit8 v4, v4, 0x1

    .line 1979
    :cond_6
    iget-object v8, v7, La/A;->b:Ljava/lang/String;

    if-nez v8, :cond_7

    const-string v8, ""

    goto :goto_3

    :cond_7
    iget-object v8, v7, La/A;->b:Ljava/lang/String;

    .line 1980
    :goto_3
    const-string v9, "WebView"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_8

    add-int/lit8 v5, v5, 0x1

    .line 1983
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

    .line 1984
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1

    add-int/lit8 v6, v6, 0x1

    .line 1986
    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->size()I

    move-result v8

    const/4 v9, 0x3

    if-ge v8, v9, :cond_1

    .line 1987
    iget-object v7, v7, La/A;->a:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 1991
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

    .line 830
    const-string v2, "account_cycle_pending"

    const-string v3, "owed_runs_day"

    .line 0
    const-string v4, "event owed_rounds_booked {\"owed\":"

    const-string v5, "event owed_rounds_not_booked {\"owed\":"

    const/4 v6, 0x0

    .line 830
    :try_start_0
    invoke-static/range {p0 .. p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v7

    if-nez v7, :cond_0

    return v6

    .line 848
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

    .line 856
    :cond_2
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v8

    .line 858
    const-string v10, ""

    invoke-interface {v7, v3, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v15, "owed_runs_today"

    if-eqz v10, :cond_3

    .line 859
    :try_start_1
    invoke-interface {v7, v15, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v10

    move/from16 v16, v10

    goto :goto_0

    :cond_3
    move/from16 v16, v6

    .line 876
    :goto_0
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->allowanceDoneToday(Landroid/content/Context;)Z

    move-result v17

    .line 878
    invoke-interface {v7, v2, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v11

    .line 879
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->allAccountsSpentToday(Landroid/content/Context;)Z

    move-result v14

    .line 880
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->rememberedAccount(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10}, Lcom/dualcore/teracookie/Automation;->accountDoneToday(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v18

    move v10, v9

    move/from16 v12, v16

    move/from16 v13, v17

    move-object/from16 v19, v15

    move/from16 v15, v18

    .line 877
    invoke-static/range {v10 .. v15}, Lcom/dualcore/teracookie/Automation;->owedBookingSkipReason(IZIZZZ)Ljava/lang/String;

    move-result-object v10
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 881
    const-string v11, ",\"completed\":"

    const-string v12, "TBHelper"

    if-eqz v10, :cond_5

    if-eqz v17, :cond_4

    .line 885
    :try_start_2
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->rememberedAccount(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/dualcore/teracookie/Automation;->markAccountDone(Landroid/content/Context;Ljava/lang/String;)Z

    .line 887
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

    .line 892
    :cond_5
    const-string v5, "alarm"

    invoke-virtual {v0, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/AlarmManager;

    .line 893
    invoke-static {v0, v6}, La/g;->q(Landroid/content/Context;I)Landroid/app/PendingIntent;

    move-result-object v0

    if-eqz v5, :cond_7

    if-nez v0, :cond_6

    goto :goto_1

    .line 899
    :cond_6
    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    const/4 v10, 0x1

    invoke-interface {v7, v2, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v7, "account_cycle_booked_at"

    .line 900
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    invoke-interface {v2, v7, v13, v14}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 901
    invoke-interface {v2, v3, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    add-int/lit8 v3, v16, 0x1

    move-object/from16 v7, v19

    .line 902
    invoke-interface {v2, v7, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 903
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 904
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/32 v13, 0xafc8

    add-long/2addr v7, v13

    invoke-static {v5, v7, v8, v0}, Lcom/dualcore/teracookie/Automation;->setAlarm(Landroid/app/AlarmManager;JLandroid/app/PendingIntent;)V

    .line 905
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

    .line 3844
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 3847
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 3849
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v2, "com.dubox.drive"

    .line 3850
    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    const/high16 v2, 0x10000000

    .line 3854
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 v2, 0x200000

    .line 3855
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3856
    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->startActivity(Landroid/content/Intent;)V

    const-wide/16 v2, 0x384

    .line 3857
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    return v1

    .line 3860
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v1
.end method

.method private static buildAccountRowChild(Lcom/dualcore/teracookie/MainActivity;Landroid/view/ViewGroup;I)Landroid/view/View;
    .locals 5

    .line 11539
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

    .line 11542
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 11543
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-nez p2, :cond_2

    const/16 v2, 0x9

    .line 11547
    invoke-static {p0, v2}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v2

    iput v2, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 11549
    :cond_2
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 11550
    invoke-virtual {p1, v0, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 11551
    const-string v0, "glassCard"

    invoke-static {p1, v0}, Lcom/dualcore/teracookie/GlassSurface;->apply(Landroid/view/View;Ljava/lang/String;)V

    const v0, 0x800013

    .line 11552
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v0, 0x10

    .line 11553
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v2

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v3

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v4

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v0

    invoke-virtual {p1, v2, v3, v4, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 11555
    invoke-virtual {p0}, Lcom/dualcore/teracookie/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "drawable"

    invoke-virtual {p0}, Lcom/dualcore/teracookie/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "person"

    invoke-virtual {v0, v4, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 11554
    invoke-virtual {p1, v0, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    const/16 v0, 0xc

    .line 11556
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    if-eqz p2, :cond_3

    .line 11557
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->dim(Landroid/content/Context;)I

    move-result p0

    goto :goto_2

    :cond_3
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->text(Landroid/content/Context;)I

    move-result p0

    :goto_2
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p1

    .line 11560
    :cond_4
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 11561
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, 0x2

    .line 11562
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v0

    invoke-direct {p2, v2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0x12

    .line 11563
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v0

    iput v0, p2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v0, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/4 v0, 0x3

    .line 11564
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v0

    iput v0, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 11565
    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 11566
    const-string p2, "tj_track"

    invoke-static {p0, p2}, Lcom/dualcore/teracookie/Automation;->colorOf(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/16 p2, 0x8

    .line 11567
    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 11568
    new-instance p2, Landroid/view/View;

    invoke-direct {p2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 11569
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 11571
    invoke-virtual {p2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 11572
    const-string v0, "tj_accent"

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->colorOf(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p2, p0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 11573
    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-object p1
.end method

.method private static calibrateAllAccounts(Landroid/content/Context;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    .line 7356
    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->knownAccounts(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 7357
    invoke-static {p0, v3}, Lcom/dualcore/teracookie/Automation;->calibrateCountToStages(Landroid/content/Context;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static calibrateCountToStages(Landroid/content/Context;Ljava/lang/String;)V
    .locals 11

    .line 7297
    const-string v0, ""

    .line 0
    const-string v1, "calib "

    const-string v2, "event round_count_calibrated {\"account\":\""

    const-string v3, "rounds_day_"

    const-string v4, "rounds_"

    if-eqz p1, :cond_a

    .line 7297
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    goto/16 :goto_1

    .line 7301
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    if-nez v5, :cond_1

    return-void

    .line 7305
    :cond_1
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->stageImpliedTotal(Landroid/content/Context;Ljava/lang/String;)I

    move-result v6

    .line 7306
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 7307
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 7308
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

    .line 7314
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->finalStageCredit(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_4

    :cond_3
    if-ne v7, v9, :cond_5

    .line 7315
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

    .line 7319
    :cond_7
    invoke-static {v9, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-le v7, v9, :cond_8

    .line 7321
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

    .line 7323
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v5, v3, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 7324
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

    .line 7327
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

    .line 7328
    const-string v0, " final"

    :cond_9
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 7327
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

    .line 10737
    const-string v0, "account_cycle_pending"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    .line 10741
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 10742
    const-string v3, "schedule_enabled"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 10746
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->allAccountsSpentToday(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_6

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->roundsToday(Landroid/content/Context;)I

    move-result v3

    if-lez v3, :cond_2

    goto :goto_0

    .line 10751
    :cond_2
    const-string v3, "run_requested"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_6

    .line 10752
    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_0

    .line 10756
    :cond_3
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    const/16 v4, 0xb

    .line 10757
    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    mul-int/lit8 v4, v4, 0x3c

    const/16 v5, 0xc

    .line 10758
    invoke-virtual {v3, v5}, Ljava/util/Calendar;->get(I)I

    move-result v3

    add-int/2addr v4, v3

    const/16 v3, 0x65

    if-ge v4, v3, :cond_4

    return v1

    .line 10762
    :cond_4
    const-string v3, "alarm"

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/AlarmManager;

    .line 10763
    invoke-static {p0, v1}, La/g;->q(Landroid/content/Context;I)Landroid/app/PendingIntent;

    move-result-object p0

    if-eqz v3, :cond_6

    if-nez p0, :cond_5

    goto :goto_0

    .line 10767
    :cond_5
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const/4 v4, 0x1

    invoke-interface {v2, v0, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "account_cycle_booked_at"

    .line 10768
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-interface {v0, v2, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 10769
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/32 v7, 0xea60

    add-long/2addr v5, v7

    invoke-static {v3, v5, v6, p0}, Lcom/dualcore/teracookie/Automation;->setAlarm(Landroid/app/AlarmManager;JLandroid/app/PendingIntent;)V

    .line 10770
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

    .line 2561
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentAdElapsedMs()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    .line 2563
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->badgeElapsedMs()J

    move-result-wide v0

    :cond_0
    cmp-long v2, v0, v2

    if-gez v2, :cond_1

    const/4 v0, -0x1

    return v0

    :cond_1
    const-wide/16 v2, 0x3e8

    .line 2568
    div-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method public static clearAccountDone(Landroid/content/Context;Ljava/lang/String;)V
    .locals 6

    .line 6644
    const-string v0, "accounts_done_today"

    .line 0
    const-string v1, "event account_done_cleared {\"account\":\""

    const-string v2, "|"

    if-eqz p1, :cond_2

    .line 6644
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 6648
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 6649
    const-string v3, ""

    invoke-interface {p0, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 6650
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 6651
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    return-void

    .line 6654
    :cond_1
    invoke-virtual {v3, v4, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 6655
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6656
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

    .line 3977
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->hideAdFamilyLabel()V

    const-wide/16 v0, 0x0

    .line 3978
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    const/4 v0, 0x0

    .line 3979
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

    .line 7011
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 7014
    :cond_0
    sget v0, Lcom/dualcore/teracookie/Automation;->adStartFailures:I

    const/4 v2, 0x1

    add-int/2addr v0, v2

    sput v0, Lcom/dualcore/teracookie/Automation;->adStartFailures:I

    const/4 v3, 0x2

    if-ge v0, v3, :cond_1

    return v1

    .line 7018
    :cond_1
    sput v1, Lcom/dualcore/teracookie/Automation;->adStartFailures:I

    .line 7019
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 7021
    :try_start_0
    const-string v0, "TBHelper"

    const-string v3, "event ad_start_failures_reset_host {}"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7022
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->forceStopHost(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 7023
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->resetHostTask(Ljava/lang/Object;)Z

    :cond_2
    const-wide/16 v3, 0x9c4

    .line 7025
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    :catch_0
    return v1

    .line 7028
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v1
.end method

.method public static clearLoadCheckStart()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 3990
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->adStartForLoadCheck:J

    return-void
.end method

.method public static clearNotResponding(Ljava/lang/Object;)V
    .locals 1

    .line 8075
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-eqz v0, :cond_0

    .line 8076
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->rememberService(Ljava/lang/Object;)V

    .line 8077
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->dismissNotRespondingDialog(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    :cond_0
    return-void
.end method

.method public static clearRetries(Landroid/content/Context;)V
    .locals 2

    .line 12293
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 12295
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

    .line 3683
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->storeKilledAtMs:J

    return-void
.end method

.method public static clearWatchRequested()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 3282
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->watchRequestedAtMs:J

    return-void
.end method

.method public static closeAdLandingPage(Ljava/lang/Object;)V
    .locals 6

    const-string v0, "event ad_landing_page_closed {\"foreground\":\""

    .line 3548
    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v1, :cond_0

    return-void

    .line 3551
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 3555
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "event landing_page_check {\"foreground\":\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3556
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

    .line 3557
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

    .line 3558
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->storeWasJustKilled()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3555
    const-string v2, "TBHelper"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3560
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->closeStoreIfForeground()Z

    move-result v1

    if-nez v1, :cond_3

    .line 3566
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->escapeHostedStorePage(Ljava/lang/Object;)Z

    return-void

    .line 3569
    :cond_3
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->storeSettleMs()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 3570
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3572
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

    .line 3570
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3578
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->isHostedStorePage(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 3579
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->escapeHostedStorePage(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_3

    .line 3582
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

    .line 10632
    const-string v0, "com.alibaba.aliexpresshd"

    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->readForeignWindow(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 10636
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

    .line 10637
    iget-boolean v3, v2, La/A;->h:Z

    if-eqz v3, :cond_1

    iget-object v3, v2, La/A;->c:Ljava/lang/String;

    if-nez v3, :cond_2

    goto :goto_0

    .line 10640
    :cond_2
    iget-object v3, v2, La/A;->c:Ljava/lang/String;

    const-string v4, "iv_close_poplayer_image"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_0

    .line 10643
    :cond_3
    invoke-virtual {v2}, La/A;->a()I

    move-result v3

    .line 10644
    invoke-virtual {v2}, La/A;->b()I

    move-result v4

    if-lez v3, :cond_1

    if-gtz v4, :cond_4

    goto :goto_0

    .line 10648
    :cond_4
    invoke-virtual {p0, v3, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 10649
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

    .line 6217
    div-int/lit8 p3, p3, 0xa

    .line 6218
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

    .line 6219
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    if-nez v2, :cond_2

    goto :goto_0

    .line 6222
    :cond_2
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    const-string v3, "/close"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    .line 6225
    :cond_3
    invoke-virtual {v1}, La/A;->a()I

    move-result v2

    sub-int/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    .line 6226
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

    .line 11092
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

    .line 11096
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

    .line 11587
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 11588
    invoke-virtual {p0}, Lcom/dualcore/teracookie/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "color"

    invoke-virtual {p0}, Lcom/dualcore/teracookie/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p1, v2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 11587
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

    .line 6713
    array-length p0, p3

    if-eq p0, p1, :cond_0

    goto :goto_1

    .line 6714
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

    .line 1281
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

    .line 1282
    iget-boolean v1, v0, La/A;->h:Z

    if-nez v1, :cond_1

    goto :goto_0

    .line 1285
    :cond_1
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v1

    .line 1286
    invoke-static {v1}, La/m;->ak(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    .line 1289
    :cond_2
    invoke-virtual {v0}, La/A;->a()I

    move-result v1

    .line 1290
    invoke-virtual {v0}, La/A;->b()I

    move-result v0

    .line 1291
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

    .line 496
    :cond_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object p0

    :goto_0
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 497
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    .line 501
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

    .line 502
    iget-boolean v2, v1, La/A;->h:Z

    if-eqz v2, :cond_2

    const-string v2, "com.dubox.drive"

    iget-object v3, v1, La/A;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, v1, La/A;->d:Ljava/lang/String;

    .line 503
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

    .line 9465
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

    .line 9466
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_2

    goto :goto_0

    .line 9469
    :cond_2
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x40

    .line 9470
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

    .line 7117
    const-string v0, ""

    .line 0
    const-string v1, "rounds_day_"

    const-string v2, "rounds_"

    .line 7117
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 7118
    const-string v4, "account_id"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 7119
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    return-void

    .line 7122
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 7123
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 7124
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

    .line 7125
    :goto_0
    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    const/16 v5, 0xc8

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 7126
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v1, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 7129
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->progressForToday(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v4, v0}, Lcom/dualcore/teracookie/Automation;->recordStageProgress(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 7130
    invoke-static {p0, v4}, Lcom/dualcore/teracookie/Automation;->calibrateCountToStages(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static creditGoldEarnedWhileAway(Lcom/dualcore/teracookie/RewardAccessibilityService;J)V
    .locals 11

    .line 9833
    sget-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCatchupDone:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 9836
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCatchupDone:Z

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_1

    return-void

    .line 9840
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

    .line 9850
    const-string v5, "}"

    const-string v6, ",\"gain\":"

    const-string v7, ",\"goldNow\":"

    const-string v8, "TBHelper"

    if-ltz v4, :cond_4

    const-wide/16 v9, 0x14

    cmp-long v4, v0, v9

    if-lez v4, :cond_3

    goto :goto_0

    .line 9862
    :cond_3
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->countRound(Landroid/content/Context;)V

    .line 9863
    invoke-static {p0, p1, p2}, Lcom/dualcore/teracookie/Automation;->storeGold(Landroid/content/Context;J)V

    .line 9864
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

    .line 9855
    :cond_4
    :goto_0
    invoke-static {p0, p1, p2}, Lcom/dualcore/teracookie/Automation;->storeGold(Landroid/content/Context;J)V

    .line 9856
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

    .line 3935
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    const-wide/16 v0, -0x1

    goto :goto_0

    .line 3936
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

    .line 3100
    sget v1, Lcom/dualcore/teracookie/Automation;->adsThisRound:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private static currentBadgeService()Ljava/lang/Object;
    .locals 1

    .line 3062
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

    .line 5909
    sget-object v0, Lcom/dualcore/teracookie/Automation;->activeService:Lcom/dualcore/teracookie/ServiceHandle;

    invoke-virtual {v0}, Lcom/dualcore/teracookie/ServiceHandle;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 5914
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

    .line 10227
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 10230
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

    .line 10233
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

    .line 776
    const-string v0, "account_cycle_booked_at"

    const-string v1, "account_cycle_pending"

    .line 0
    const-string v2, "event cycle_pending_cleared {\"ageMs\":"

    const/4 v3, 0x0

    .line 776
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 777
    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 v4, 0x0

    .line 780
    invoke-interface {p0, v0, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 781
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

    .line 784
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 785
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 786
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

    .line 6721
    :try_start_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->rememberedAccount(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 6722
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->isMultiAccountEnabled(Landroid/content/Context;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_2

    .line 6723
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

    .line 6725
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

    .line 6726
    :cond_3
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 6727
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 6728
    invoke-static {p0, v5}, Lcom/dualcore/teracookie/Automation;->accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 6729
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

    .line 6731
    :cond_6
    :try_start_2
    invoke-interface {v4, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v1, :cond_7

    monitor-exit v0

    return v3

    .line 6732
    :cond_7
    :try_start_3
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->knownAccounts(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    move v5, v3

    :goto_0
    if-ge v5, v2, :cond_9

    aget-object v6, v1, v5

    .line 6733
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

    .line 6735
    :cond_9
    :try_start_4
    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 6737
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

    .line 6738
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

    .line 6725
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

    .line 442
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    .line 448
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

    .line 449
    iget-boolean v6, v4, La/A;->h:Z

    if-nez v6, :cond_2

    goto :goto_0

    .line 452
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

    .line 455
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

    .line 456
    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_5

    iget-object v6, v4, La/A;->c:Ljava/lang/String;

    const-string v7, ":id/watch"

    .line 457
    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    :cond_5
    move v1, v5

    .line 460
    :cond_6
    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v4

    .line 461
    const-string v6, "\uc601\uc0c1 \uc2dc\uccad"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_7

    const-string v6, "\uc601\uc0c1\uc2dc\uccad"

    .line 462
    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_8

    :cond_7
    move v1, v5

    :cond_8
    if-nez v2, :cond_1

    .line 465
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

    .line 6820
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 6821
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 p0, 0xb

    const/4 p1, -0x1

    .line 6822
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->add(II)V

    .line 6823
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

    .line 4619
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->displaySize(Landroid/content/Context;)[I

    move-result-object v0

    const/4 v1, 0x1

    .line 4620
    aget v0, v0, v1

    if-lez v0, :cond_0

    return v0

    .line 4624
    :cond_0
    :try_start_0
    invoke-static {p0}, La/d;->b(Landroid/content/Context;)La/d;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 4625
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4632
    :catch_0
    :cond_1
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 4633
    iget v0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    if-lez v0, :cond_2

    .line 4634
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

    .line 4590
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->displaySize(Landroid/content/Context;)[I

    move-result-object v0

    const/4 v1, 0x0

    .line 4591
    aget v0, v0, v1

    if-lez v0, :cond_0

    return v0

    .line 4595
    :cond_0
    :try_start_0
    invoke-static {p0}, La/d;->b(Landroid/content/Context;)La/d;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 4596
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4607
    :catch_0
    :cond_1
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 4608
    iget v0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    if-lez v0, :cond_2

    .line 4609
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

    .line 11109
    const-string v0, "tj_dim"

    const v1, -0x675d4c

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static dim2(Landroid/content/Context;)I
    .locals 2

    .line 11111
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

    .line 9752
    :try_start_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    .line 9753
    invoke-virtual {p0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    const-wide/16 v1, 0x4b0

    .line 9755
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 9757
    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 9758
    const-string v0, "picker_dismissed"

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_1

    .line 9760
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

    .line 8326
    :try_start_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->notRespondingShowing(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 8329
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

    .line 8330
    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 8331
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->notRespondingShowing(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 8332
    const-string p0, "event anr_dialog_cleared_by_wait {}"

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 8338
    :cond_1
    sget-object v1, Lcom/dualcore/teracookie/Automation;->CLOSE_LABELS:[Ljava/lang/String;

    const-string v5, "anr_dialog_closed_app"

    invoke-static {p0, v1, v5}, Lcom/dualcore/teracookie/Automation;->tapDialogRow(Lcom/dualcore/teracookie/RewardAccessibilityService;[Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    const-wide/16 v5, 0x7d0

    if-eqz v1, :cond_2

    .line 8339
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V

    .line 8340
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 8341
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 8342
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8343
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->notRespondingShowing(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 8342
    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    const/4 v0, 0x2

    .line 8348
    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    .line 8350
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V

    .line 8351
    const-string p0, "event anr_dialog_home {}"

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 8353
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

    .line 8180
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 8183
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 8185
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 8186
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_1

    .line 8191
    :cond_1
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->isDailyBenefitPanel(Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_2

    return v1

    .line 8194
    :cond_2
    const-string v2, ""

    .line 8195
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

    .line 8196
    iget-object v5, v4, La/A;->a:Ljava/lang/String;

    if-eqz v5, :cond_3

    iget-object v5, v4, La/A;->a:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    .line 8197
    iget-object v2, v4, La/A;->a:Ljava/lang/String;

    .line 8201
    :cond_4
    const-string v3, "com.dubox.drive"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 8202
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

    .line 8203
    iget-boolean v10, v4, La/A;->h:Z

    if-eqz v10, :cond_5

    iget-object v10, v4, La/A;->c:Ljava/lang/String;

    if-nez v10, :cond_6

    goto :goto_0

    .line 8206
    :cond_6
    iget-object v10, v4, La/A;->c:Ljava/lang/String;

    .line 8208
    const-string v11, "/tv_back"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 8209
    invoke-virtual {v4}, La/A;->a()I

    move-result v11

    invoke-virtual {v4}, La/A;->b()I

    move-result v12

    invoke-virtual {p0, v11, v12}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v11

    .line 8210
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

    .line 8214
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    return v5

    .line 8224
    :cond_7
    const-string v11, "/ivClose"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_8

    .line 8225
    invoke-virtual {v4}, La/A;->a()I

    move-result v11

    invoke-virtual {v4}, La/A;->b()I

    move-result v12

    invoke-virtual {p0, v11, v12}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v11

    .line 8226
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

    .line 8230
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    return v5

    :cond_8
    if-eqz v2, :cond_5

    .line 8234
    const-string v11, "/left_button"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_5

    .line 8235
    invoke-virtual {v4}, La/A;->a()I

    move-result v10

    invoke-virtual {v4}, La/A;->b()I

    move-result v4

    invoke-virtual {p0, v10, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v4

    .line 8236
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

    .line 8240
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    return v5

    .line 8252
    :cond_9
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->isPromoDialogShowing(Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 8253
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v2

    .line 8254
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result v3

    .line 8253
    invoke-static {v0, v2, v3}, Lcom/dualcore/teracookie/Automation;->findPromoDialogClose(Ljava/util/List;II)La/A;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 8256
    invoke-virtual {v0}, La/A;->a()I

    move-result v2

    invoke-virtual {v0}, La/A;->b()I

    move-result v3

    invoke-virtual {p0, v2, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result p0

    .line 8257
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "event startup_popup_dismissed {\"id\":\"promo_close\",\"accepted\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ",\"x\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 8259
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

    .line 8257
    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_a

    .line 8261
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    return v5

    :catch_0
    :cond_a
    :goto_1
    return v1

    .line 8268
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v1
.end method

.method static displayGold(Ljava/lang/String;J)Ljava/lang/String;
    .locals 4

    .line 10929
    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 10930
    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->parseGold(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-gtz p0, :cond_1

    goto :goto_0

    :cond_1
    move-wide p1, v0

    :goto_0
    cmp-long p0, p1, v2

    if-lez p0, :cond_2

    .line 10932
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%,d"

    invoke-static {p0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_2
    const-string p0, ""

    :goto_1
    return-object p0
.end method

.method private static displaySize(Landroid/content/Context;)[I
    .locals 4

    const/4 v0, 0x0

    .line 4659
    :try_start_0
    const-string v1, "window"

    .line 4660
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    if-eqz p0, :cond_2

    .line 4662
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    .line 4663
    invoke-interface {p0}, Landroid/view/WindowManager;->getMaximumWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 4665
    invoke-virtual {v1}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 4666
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    if-lez v2, :cond_0

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-lez v2, :cond_0

    .line 4667
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    .line 4668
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

    .line 4673
    :cond_1
    :try_start_2
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 4674
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 4676
    invoke-virtual {p0, v2}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 4677
    iget p0, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    if-lez p0, :cond_3

    iget p0, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    if-lez p0, :cond_3

    .line 4678
    iget v0, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 4679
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

    .line 4692
    :goto_3
    filled-new-array {p0, v0}, [I

    move-result-object p0

    return-object p0
.end method

.method private static dp(Lcom/dualcore/teracookie/MainActivity;I)I
    .locals 1

    int-to-float p1, p1

    .line 11581
    invoke-virtual {p0}, Lcom/dualcore/teracookie/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    .line 11579
    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static emailAccountSpent(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 4

    .line 9645
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 9646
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

    .line 9652
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_1

    invoke-static {p0, v0, p1}, Lcom/dualcore/teracookie/Automation;->isStorageSharedWithOtherEmail(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 9653
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "email_of_"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 9654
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

    .line 10109
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 10110
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 10111
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_3

    .line 10114
    :cond_1
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    const/16 v1, 0x2a

    .line 10117
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-ltz v3, :cond_3

    move v3, v2

    goto :goto_0

    :cond_3
    move v3, v0

    .line 10118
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

    .line 10122
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->localPart(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 10123
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->localPart(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 10124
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

    .line 10127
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

    .line 10034
    sget-object v0, Lcom/dualcore/teracookie/Automation;->emailsTriedThisRun:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 10040
    :cond_0
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 10041
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->accountDoneToday(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 10058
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

.method private static declared-synchronized endPreparation()V
    .locals 3

    const-class v0, Lcom/dualcore/teracookie/Automation;

    monitor-enter v0

    .line 7854
    :try_start_0
    sget-object v1, Lcom/dualcore/teracookie/Automation;->preparationWorker:Ljava/lang/Thread;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    if-ne v1, v2, :cond_0

    const/4 v1, 0x0

    sput-object v1, Lcom/dualcore/teracookie/Automation;->preparationWorker:Ljava/lang/Thread;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7855
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static ensureAccountName(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V
    .locals 11

    const-string v0, "event account_name_read {\"account\":\""

    const-string v1, "event account_name_not_found {\"account\":\""

    const-string v2, "event account_identity_skipped {\"account\":\""

    if-eqz p1, :cond_6

    .line 11889
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_6

    .line 11892
    :cond_0
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->storedAccountName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    .line 11893
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->storedAccountEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v3, :cond_1

    if-nez v4, :cond_1

    return-void

    :cond_1
    const-wide/16 v5, 0x7d0

    .line 11898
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

    .line 11899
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

    .line 11926
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 11928
    :try_start_2
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    .line 11930
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :goto_0
    return-void

    :cond_2
    const-wide/16 v9, 0x320

    .line 11904
    :try_start_3
    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V

    if-eqz v3, :cond_4

    .line 11906
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->nameAboveSwitchAccount(Lcom/dualcore/teracookie/RewardAccessibilityService;)Ljava/lang/String;

    move-result-object v2

    .line 11907
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-string v7, "\"}"

    if-nez v3, :cond_3

    .line 11908
    :try_start_4
    invoke-static {p0, p1, v2}, Lcom/dualcore/teracookie/Automation;->rememberAccountName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 11909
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

    .line 11912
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

    .line 11917
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->readAndRememberEmail(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 11926
    :cond_5
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_4

    :catch_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 11928
    :goto_2
    :try_start_5
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_3

    .line 11930
    :catch_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    goto :goto_3

    .line 11920
    :catch_3
    :try_start_6
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 11926
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    goto :goto_2

    :goto_3
    return-void

    :goto_4
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 11928
    :try_start_7
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_7
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_7} :catch_4

    goto :goto_5

    .line 11930
    :catch_4
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 11932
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

    .line 6370
    sget-boolean v1, Lcom/dualcore/teracookie/Automation;->goldCentreTried:Z

    const/4 v2, 0x0

    if-nez v1, :cond_4

    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v1, :cond_0

    goto :goto_0

    .line 6373
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 6374
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->isGoldCentreCheckIn(Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    :cond_1
    const/4 v1, 0x1

    .line 6377
    sput-boolean v1, Lcom/dualcore/teracookie/Automation;->goldCentreTried:Z

    .line 6378
    const-string v1, "event gold_centre_recovery_start {}"

    const-string v3, "TBHelper"

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6380
    :try_start_0
    const-string v1, "\uc218\ub839"

    invoke-static {p0, v1, v2}, Lcom/dualcore/teracookie/Automation;->tapLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 6381
    const-string v1, "event gold_centre_checkin_claimed {}"

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v4, 0x9c4

    .line 6382
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 6383
    const-string v1, "\uc54c\uaca0\uc2b5\ub2c8\ub2e4"

    invoke-static {p0, v1, v2}, Lcom/dualcore/teracookie/Automation;->tapLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 6384
    const-string v1, "event gold_centre_dialog_dismissed {}"

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v4, 0x5dc

    .line 6385
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 6389
    :cond_2
    const-string v1, "\uc601\uc0c1 \uc2dc\uccad"

    const/16 v4, -0x50

    invoke-static {p0, v1, v4}, Lcom/dualcore/teracookie/Automation;->tapLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;I)Z

    move-result p0

    .line 6390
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

    .line 6393
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    return p0

    :catch_0
    return v2

    .line 6397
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

    .line 3700
    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 3703
    :cond_0
    sget-wide v3, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    invoke-static {v3, v4}, Lcom/dualcore/teracookie/Automation;->mayCloseNow(J)Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    .line 3706
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 3707
    sget-wide v5, Lcom/dualcore/teracookie/Automation;->lastHostedStoreEscapeAt:J

    sub-long v5, v3, v5

    const-wide/16 v7, 0xfa0

    cmp-long v1, v5, v7

    if-gez v1, :cond_2

    return v2

    .line 3710
    :cond_2
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 3712
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    .line 3717
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->isHostedStorePage(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    .line 3718
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->isStorePageInsideHost(Ljava/util/List;)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_0

    :cond_3
    return v2

    .line 3722
    :cond_4
    :goto_0
    sput-wide v3, Lcom/dualcore/teracookie/Automation;->lastHostedStoreEscapeAt:J

    const/4 v3, 0x1

    .line 3723
    invoke-virtual {p0, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    move-result p0

    .line 3725
    const-string v3, "TBHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ",\"nodes\":"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v1, :cond_5

    move v0, v2

    goto :goto_1

    .line 3727
    :cond_5
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    :goto_1
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3725
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_6

    const-wide/16 v0, 0x0

    .line 3731
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->storeKilledAtMs:J

    const-wide/16 v0, 0x4b0

    .line 3732
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_6
    return p0

    :catch_0
    return v2

    .line 3736
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v2
.end method

.method public static escapeUntaggedAdSurface(Ljava/lang/Object;)Z
    .locals 5

    const-string v0, "event untagged_surface_back {\"dispatchAccepted\":"

    .line 8914
    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 8918
    :cond_0
    sget-wide v3, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    invoke-static {v3, v4}, Lcom/dualcore/teracookie/Automation;->mayCloseNow(J)Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    .line 8921
    :cond_1
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 8923
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    .line 8924
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->isUntaggedSurface(Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    const/4 v1, 0x1

    .line 8927
    invoke-virtual {p0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    move-result p0

    .line 8929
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

    .line 8932
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    return p0

    :catch_0
    return v2

    .line 8936
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v2
.end method

.method public static escapeWebViewOnlySurface(Ljava/lang/Object;)Z
    .locals 16

    move-object/from16 v0, p0

    .line 9263
    instance-of v1, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 9266
    :cond_0
    sget-wide v3, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    invoke-static {v3, v4}, Lcom/dualcore/teracookie/Automation;->mayCloseNow(J)Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    .line 9272
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 9273
    sget-wide v5, Lcom/dualcore/teracookie/Automation;->lastInertEscapeAt:J

    sub-long v5, v3, v5

    const-wide/16 v7, 0x3a98

    cmp-long v1, v5, v7

    if-gez v1, :cond_2

    return v2

    .line 9276
    :cond_2
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 9278
    :try_start_0
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    .line 9279
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v5

    .line 9280
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result v6

    .line 9281
    invoke-static {v1, v5, v6}, Lcom/dualcore/teracookie/Automation;->inertSurfaceKind(Ljava/util/List;II)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_3

    return v2

    .line 9285
    :cond_3
    sput-wide v3, Lcom/dualcore/teracookie/Automation;->lastInertEscapeAt:J

    .line 9289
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

    .line 9294
    :try_start_1
    div-int/lit16 v1, v1, 0x3e8

    mul-int/lit8 v3, v6, 0x49

    .line 9295
    div-int/lit16 v3, v3, 0x3e8

    .line 9296
    invoke-virtual {v0, v1, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v14

    .line 9297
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

    .line 9300
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 9301
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    invoke-static {v1, v5, v6}, Lcom/dualcore/teracookie/Automation;->inertSurfaceKind(Ljava/util/List;II)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_4

    const/4 v1, 0x1

    return v1

    :cond_4
    const/4 v1, 0x2

    .line 9304
    invoke-virtual {v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    .line 9306
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v1, 0x320

    .line 9308
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 9314
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->relaunchHostAfterHome(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    return v0

    .line 9316
    :cond_5
    const-string v3, "top_right_x"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 9320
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

    .line 9324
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

    .line 9325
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

    .line 9329
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 9330
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    invoke-static {v1, v5, v6}, Lcom/dualcore/teracookie/Automation;->inertSurfaceKind(Ljava/util/List;II)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_7

    const/4 v1, 0x1

    return v1

    :cond_7
    const/4 v1, 0x2

    .line 9333
    invoke-virtual {v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    .line 9335
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v1, 0x320

    .line 9337
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 9338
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

    .line 9340
    invoke-virtual {v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    move-result v3

    .line 9342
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

    .line 9344
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 9350
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    invoke-static {v1, v5, v6}, Lcom/dualcore/teracookie/Automation;->inertSurfaceKind(Ljava/util/List;II)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_9

    const/4 v1, 0x1

    return v1

    :cond_9
    const/4 v1, 0x2

    .line 9353
    invoke-virtual {v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    .line 9355
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\",\"afterBackStillThere\":true}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v1, 0x320

    .line 9357
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 9359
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

    .line 9361
    :goto_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    return v0
.end method

.method public static escapeWrongTeraPage(Ljava/lang/Object;)Z
    .locals 8

    .line 1480
    const-string v0, "SafeBox"

    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 1485
    :cond_0
    sget-boolean v1, Lcom/dualcore/teracookie/Automation;->wrongPageEscaped:Z

    if-eqz v1, :cond_1

    return v2

    .line 1488
    :cond_1
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 1490
    :try_start_0
    iget-object v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    if-nez v1, :cond_2

    const-string v1, ""

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    .line 1491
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

    .line 1493
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v5

    if-eqz v5, :cond_7

    .line 1495
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La/A;

    .line 1496
    invoke-static {v6}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v6

    .line 1497
    const-string v7, "\ube44\ubc00\uacf5\uac04"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    const-string v7, "\ucf54\ud37c \uc5f4\uae30"

    .line 1498
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    :cond_6
    move v3, v4

    :cond_7
    if-nez v3, :cond_8

    return v2

    .line 1508
    :cond_8
    sput-boolean v4, Lcom/dualcore/teracookie/Automation;->wrongPageEscaped:Z

    .line 1509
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

    .line 1513
    invoke-virtual {p0, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    const-wide/16 v0, 0x4b0

    .line 1515
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 1516
    invoke-virtual {p0, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    .line 1518
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 1519
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    const-wide/16 v0, 0x7d0

    .line 1520
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return v4

    :catch_0
    return v2

    .line 1523
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v2
.end method

.method static estimateMinutes(IJI)I
    .locals 2

    const/4 v0, 0x3

    if-lt p3, v0, :cond_0

    long-to-double p1, p1

    int-to-double v0, p3

    div-double/2addr p1, v0

    goto :goto_0

    :cond_0
    const-wide p1, 0x40ead590b21642c8L    # 54956.52173913043

    :goto_0
    int-to-double v0, p0

    mul-double/2addr v0, p1

    const-wide p0, 0x40ed4c0000000000L    # 60000.0

    div-double/2addr v0, p0

    .line 12155
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-int p0, p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static declared-synchronized eventSnapshot(Landroid/content/Context;)Lcom/dualcore/teracookie/Automation$EventSnapshot;
    .locals 11

    const-class v0, Lcom/dualcore/teracookie/Automation;

    monitor-enter v0

    const/4 v1, 0x0

    .line 10826
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "events"

    const-string v3, "[]"

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 10827
    sget-object v2, Lcom/dualcore/teracookie/Automation;->eventSnapshotCache:Lcom/dualcore/teracookie/Automation$EventSnapshot;

    if-eqz v2, :cond_0

    .line 10828
    iget-object v3, v2, Lcom/dualcore/teracookie/Automation$EventSnapshot;->raw:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_0

    .line 10829
    monitor-exit v0

    return-object v2

    .line 10831
    :cond_0
    :try_start_1
    const-string v2, ""

    .line 10834
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 10835
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    move v6, v1

    move v7, v6

    :goto_0
    if-ltz v4, :cond_7

    .line 10836
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_1

    goto :goto_1

    .line 10840
    :cond_1
    const-string v9, "details"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_2

    goto :goto_1

    :cond_2
    if-nez v6, :cond_3

    .line 10844
    const-string v9, "round"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 10845
    const-string v6, "round"

    invoke-virtual {v8, v6, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    move v7, v6

    move v6, v5

    .line 10848
    :cond_3
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_5

    .line 10849
    const-string v9, "progress_after"

    const-string v10, ""

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 10850
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_4

    .line 10851
    const-string v9, "progress"

    const-string v10, ""

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :cond_4
    const/16 v8, 0x2f

    .line 10853
    invoke-virtual {v9, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-lez v8, :cond_5

    move-object v2, v9

    :cond_5
    if-eqz v6, :cond_6

    .line 10857
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_6

    goto :goto_2

    :cond_6
    :goto_1
    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    .line 10861
    :cond_7
    :goto_2
    new-instance v3, Lcom/dualcore/teracookie/Automation$EventSnapshot;

    invoke-direct {v3, p0, v2, v7}, Lcom/dualcore/teracookie/Automation$EventSnapshot;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 10862
    sput-object v3, Lcom/dualcore/teracookie/Automation;->eventSnapshotCache:Lcom/dualcore/teracookie/Automation$EventSnapshot;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 10863
    monitor-exit v0

    return-object v3

    :catchall_0
    move-exception p0

    goto :goto_3

    .line 10865
    :catch_0
    :try_start_2
    new-instance p0, Lcom/dualcore/teracookie/Automation$EventSnapshot;

    const-string v2, ""

    const-string v3, ""

    invoke-direct {p0, v2, v3, v1}, Lcom/dualcore/teracookie/Automation$EventSnapshot;-><init>(Ljava/lang/String;Ljava/lang/String;I)V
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

    .line 11607
    :try_start_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    .line 11610
    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    .line 11611
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 11614
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-gtz p2, :cond_2

    const/16 p1, 0x8

    .line 11616
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->setVisibility(I)V

    return-void

    .line 11619
    :cond_2
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    if-eqz p3, :cond_3

    .line 11620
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

    .line 11621
    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 11622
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

    .line 11445
    const-string v1, "accountsRows"

    invoke-virtual {v0, v1}, Lcom/dualcore/teracookie/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 11446
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-nez v2, :cond_0

    return-void

    .line 11449
    :cond_0
    check-cast v1, Landroid/view/ViewGroup;

    .line 11450
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->knownAccounts(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v2

    .line 11452
    array-length v3, v2

    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->accountRowChildCount(I)I

    move-result v3

    .line 11453
    :goto_0
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-le v4, v3, :cond_1

    .line 11454
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->removeViewAt(I)V

    goto :goto_0

    .line 11456
    :cond_1
    :goto_1
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v4, v3, :cond_3

    .line 11457
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    invoke-static {v0, v1, v4}, Lcom/dualcore/teracookie/Automation;->buildAccountRowChild(Lcom/dualcore/teracookie/MainActivity;Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_2

    goto :goto_2

    .line 11461
    :cond_2
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_1

    .line 11463
    :cond_3
    :goto_2
    array-length v3, v2

    const-string v4, "glassCard"

    const-string v5, "person"

    const-string v6, "drawable"

    const/4 v7, 0x0

    if-nez v3, :cond_5

    .line 11464
    invoke-virtual {v1, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->asText(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_4

    const/4 v2, 0x0

    .line 11466
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 11467
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setClickable(Z)V

    .line 11469
    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v5, v6, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 11468
    invoke-virtual {v1, v2, v7, v7, v7}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 11470
    const-string v2, "\uccab \uc2dc\uccad \ud6c4 \uacc4\uc815\ubcc4 \ubcf4\uc0c1\uc744 \ubcfc \uc218 \uc788\uc5b4\uc694."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11471
    invoke-static {v1, v4}, Lcom/dualcore/teracookie/GlassSurface;->apply(Landroid/view/View;Ljava/lang/String;)V

    .line 11472
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->dim(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 11474
    :cond_4
    invoke-static {v0, v7, v7}, Lcom/dualcore/teracookie/Automation;->fillAccountsHeading(Lcom/dualcore/teracookie/MainActivity;II)V

    return-void

    .line 11477
    :cond_5
    const-string v3, "account_id"

    const-string v8, ""

    invoke-static {v0, v3, v8}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move v8, v7

    move v9, v8

    move v10, v9

    .line 11480
    :goto_3
    array-length v11, v2

    if-ge v8, v11, :cond_a

    .line 11481
    aget-object v11, v2, v8

    .line 11482
    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    .line 11483
    invoke-static {v0, v11}, Lcom/dualcore/teracookie/Automation;->accountGold(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 11484
    invoke-static {v0, v11}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v14

    .line 11485
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    .line 11486
    invoke-static {v0, v11}, Lcom/dualcore/teracookie/Automation;->accountLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11487
    const-string v7, "\n"

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " / 200  \u00b7 Gold "

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr v9, v14

    add-int/lit16 v10, v10, 0xc8

    .line 11490
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_6

    const-string v13, "\u2014"

    :cond_6
    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v12, :cond_7

    .line 11492
    const-string v7, "  \u00b7 \ud604\uc7ac"

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    mul-int/lit8 v7, v8, 0x2

    .line 11494
    invoke-virtual {v1, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v13

    invoke-static {v13}, Lcom/dualcore/teracookie/Automation;->asText(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v13

    if-eqz v13, :cond_9

    .line 11496
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11497
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->text(Landroid/content/Context;)I

    move-result v15

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 11499
    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    move-object/from16 v16, v2

    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v5, v6, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 11500
    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    move-object/from16 v17, v3

    const-string v3, "detail_arrow"

    move-object/from16 v18, v4

    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15, v3, v6, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x0

    .line 11498
    invoke-virtual {v13, v2, v4, v3, v4}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 11501
    new-instance v2, Lcom/dualcore/teracookie/Automation$15;

    invoke-direct {v2, v0, v11}, Lcom/dualcore/teracookie/Automation$15;-><init>(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz v12, :cond_8

    .line 11506
    const-string v2, "glassCurrent"

    goto :goto_4

    :cond_8
    move-object/from16 v2, v18

    :goto_4
    invoke-static {v13, v2}, Lcom/dualcore/teracookie/GlassSurface;->apply(Landroid/view/View;Ljava/lang/String;)V

    .line 11507
    invoke-virtual {v13, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_5

    :cond_9
    move-object/from16 v16, v2

    move-object/from16 v17, v3

    move-object/from16 v18, v4

    const/4 v4, 0x0

    :goto_5
    add-int/lit8 v7, v7, 0x1

    .line 11509
    invoke-virtual {v1, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const/16 v3, 0xc8

    invoke-static {v2, v14, v3, v12, v0}, Lcom/dualcore/teracookie/Automation;->fillAccountBarIn(Landroid/view/View;IIZLcom/dualcore/teracookie/MainActivity;)V

    add-int/lit8 v8, v8, 0x1

    move v7, v4

    move-object/from16 v2, v16

    move-object/from16 v3, v17

    move-object/from16 v4, v18

    goto/16 :goto_3

    .line 11511
    :cond_a
    invoke-static {v0, v9, v10}, Lcom/dualcore/teracookie/Automation;->fillAccountsHeading(Lcom/dualcore/teracookie/MainActivity;II)V

    return-void
.end method

.method private static fillAccountsHeading(Lcom/dualcore/teracookie/MainActivity;II)V
    .locals 2

    .line 11655
    const-string v0, "accountsHeading"

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-lez p2, :cond_1

    .line 11661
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

    .line 11662
    :cond_1
    const-string p1, "\uacc4\uc815\ubcc4 \uc9c4\ud589"

    .line 11660
    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static fillPill(Lcom/dualcore/teracookie/MainActivity;)V
    .locals 6

    .line 11295
    const-string v0, ""

    const-string v1, "runStatePill"

    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x0

    .line 11302
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    const-string v4, "status"

    const-string v5, "{}"

    invoke-static {p0, v4, v5}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 11303
    const-string v4, "state"

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 11304
    const-string v4, "round"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 11312
    :catch_0
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->preparingRun()Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "REQUESTED"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "VERIFYING_APP"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 11314
    :cond_1
    const-string v3, "WATCHING"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 11315
    const-string v3, "\uc2dc\uce6d \uc911"

    goto :goto_1

    .line 11316
    :cond_2
    const-string v3, "OPENING"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 11317
    const-string v3, "\uad11\uace0 \uc5ec\ub294 \uc911"

    goto :goto_1

    .line 11318
    :cond_3
    const-string v3, "READING"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 11319
    const-string v3, "\uc9c4\ud589 \uc77d\ub294 \uc911"

    goto :goto_1

    .line 11320
    :cond_4
    const-string v3, "RETURNING"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 11321
    const-string v3, "\ub3cc\uc544\uc624\ub294 \uc911"

    goto :goto_1

    .line 11322
    :cond_5
    const-string v3, "STARTING"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 11323
    const-string v3, "\uc2dc\uc791 \uc911"

    goto :goto_1

    :cond_6
    const/4 v3, 0x0

    goto :goto_1

    .line 11313
    :cond_7
    :goto_0
    const-string v3, "\uc900\ube44 \uc911"

    :goto_1
    if-eqz v3, :cond_9

    if-lez v2, :cond_8

    .line 11326
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "  \u00b7  "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\ud68c\ucc28"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_8
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11327
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->accent(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    .line 11330
    :cond_9
    const-string v2, "COMPLETED"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 11331
    const-string v0, "\uc624\ub298 \ubaa9\ud45c \uc644\ub8cc"

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11332
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->ok(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    .line 11335
    :cond_a
    const-string v0, "\ub300\uae30 \uc911"

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11336
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->dim(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private static fillRing(Lcom/dualcore/teracookie/MainActivity;)V
    .locals 11

    .line 11209
    const-string v0, "ringGauge"

    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 11210
    instance-of v1, v0, Lcom/dualcore/teracookie/RewardWaveView;

    if-nez v1, :cond_0

    return-void

    .line 11213
    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->knownAccounts(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v1

    .line 11214
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->isMultiAccountEnabled(Landroid/content/Context;)Z

    move-result v2

    const/16 v3, 0xc8

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    array-length v2, v1

    if-le v2, v5, :cond_3

    .line 11220
    array-length v2, v1

    mul-int/2addr v2, v3

    .line 11222
    array-length v6, v1

    move v7, v4

    move v8, v7

    :goto_0
    if-ge v7, v6, :cond_2

    aget-object v9, v1, v7

    .line 11223
    invoke-static {p0, v9}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v10

    add-int/2addr v8, v10

    .line 11225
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

    .line 11234
    :cond_3
    const-string v1, "account_id"

    const-string v2, ""

    invoke-static {p0, v1, v2}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v6

    if-nez v6, :cond_4

    .line 11241
    sget-object v7, Lcom/dualcore/teracookie/Automation;->PROGRESS:Ljava/util/regex/Pattern;

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->progressForToday(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 11242
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->find()Z

    move-result v8

    if-eqz v8, :cond_4

    .line 11244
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

    .line 11250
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

    .line 11255
    :cond_5
    invoke-static {p0, v8, v3, v5}, Lcom/dualcore/teracookie/Automation;->fillRingLabels(Lcom/dualcore/teracookie/MainActivity;IIZ)V

    .line 11256
    check-cast v0, Lcom/dualcore/teracookie/RewardWaveView;

    const-string v1, "rewardProgressCurrent"

    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v0, v8, v3, p0}, Lcom/dualcore/teracookie/RewardWaveView;->setProgress(IILandroid/widget/TextView;)V

    return-void
.end method

.method private static fillRingLabels(Lcom/dualcore/teracookie/MainActivity;IIZ)V
    .locals 6

    .line 11266
    const-string v0, "rewardProgressCurrent"

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 11267
    const-string v1, "rewardProgressTotal"

    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 11268
    const-string v2, "rewardProgressRemaining"

    invoke-static {p0, v2}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    if-eqz v0, :cond_0

    .line 11270
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    if-eqz v1, :cond_3

    .line 11273
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11274
    const-string v0, "goalPercent"

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_3

    if-lez p2, :cond_1

    mul-int/lit16 v1, p1, 0x3e8

    .line 11276
    div-int/2addr v1, p2

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 11277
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

    .line 11288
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

    .line 11289
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->text(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_3

    .line 11285
    :cond_6
    :goto_2
    const-string p1, "\uc624\ub298 \ubcf4\uc0c1 \uc644\ub8cc"

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11286
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->ok(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_3
    return-void
.end method

.method private static fillTimeline(Lcom/dualcore/teracookie/MainActivity;)V
    .locals 21

    move-object/from16 v0, p0

    .line 11347
    const-string v1, "timeline1"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 11348
    const-string v2, "timeline2"

    invoke-static {v0, v2}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 11349
    const-string v3, "timeline3"

    invoke-static {v0, v3}, Lcom/dualcore/teracookie/Automation;->textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    if-nez v1, :cond_0

    return-void

    .line 11355
    :cond_0
    invoke-virtual {v1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v4, v4, Landroid/view/View;

    if-eqz v4, :cond_1

    .line 11356
    invoke-virtual {v1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_f

    .line 11357
    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-eqz v4, :cond_2

    goto/16 :goto_9

    :cond_2
    const/4 v4, 0x3

    .line 11365
    new-array v5, v4, [I

    .line 11366
    new-array v6, v4, [Z

    .line 11367
    new-array v7, v4, [J

    const/4 v8, 0x0

    .line 11372
    :try_start_0
    new-instance v11, Lorg/json/JSONArray;

    const-string v12, "events"

    const-string v13, "[]"

    invoke-static {v0, v12, v13}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 11373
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

    .line 11374
    :try_start_1
    invoke-virtual {v11, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    if-nez v15, :cond_4

    :cond_3
    :goto_2
    move-object/from16 v18, v11

    goto :goto_3

    .line 11378
    :cond_4
    const-string v4, "type"

    const-string v9, ""

    invoke-virtual {v15, v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 11379
    const-string v9, "round_complete"

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    .line 11380
    const-string v10, "round_failed"

    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v9, :cond_5

    if-nez v4, :cond_5

    goto :goto_2

    .line 11384
    :cond_5
    const-string v4, "details"

    invoke-virtual {v15, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_6

    goto :goto_2

    .line 11388
    :cond_6
    const-string v10, "round"

    invoke-virtual {v4, v10, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-lez v4, :cond_3

    if-lt v4, v13, :cond_7

    goto :goto_2

    .line 11393
    :cond_7
    aput v4, v5, v14

    .line 11394
    aput-boolean v9, v6, v14

    .line 11395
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

    .line 11402
    const-string v4, "\uc544\uc9c1 \uc2e4\ud589 \uae30\ub85d\uc774 \uc5c6\uc2b5\ub2c8\ub2e4"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11403
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->dim(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 11404
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->hide(Landroid/widget/TextView;)V

    .line 11405
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->hide(Landroid/widget/TextView;)V

    return-void

    .line 11410
    :cond_9
    filled-new-array {v1, v2, v3}, [Landroid/widget/TextView;

    move-result-object v1

    add-int/lit8 v2, v14, -0x1

    :goto_4
    if-ltz v2, :cond_e

    .line 11413
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 11414
    aget v4, v5, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    aget-boolean v4, v6, v2

    if-eqz v4, :cond_a

    .line 11415
    const-string v4, "\ud68c\ucc28 \uc644\ub8cc"

    goto :goto_5

    .line 11416
    :cond_a
    const-string v4, "\ud68c\ucc28 \uc2e4\ud328"

    .line 11414
    :goto_5
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v2, 0x1

    if-ge v4, v14, :cond_b

    .line 11420
    aget-wide v9, v7, v2

    const-wide/16 v11, 0x0

    cmp-long v13, v9, v11

    if-lez v13, :cond_c

    aget-wide v16, v7, v4

    cmp-long v4, v16, v11

    if-lez v4, :cond_c

    sub-long v9, v9, v16

    const-wide/16 v16, 0x3e8

    .line 11421
    div-long v9, v9, v16

    cmp-long v4, v9, v11

    if-lez v4, :cond_c

    const-wide/16 v16, 0x258

    cmp-long v4, v9, v16

    if-gez v4, :cond_c

    .line 11423
    const-string v4, "  \u00b7  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "\ucd08"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6

    :cond_b
    const-wide/16 v11, 0x0

    .line 11426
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

    .line 11430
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

    .line 7341
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountDoneToday(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 7345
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

    .line 4007
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_4

    .line 4010
    :cond_0
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v1

    .line 4011
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result p1

    mul-int/lit8 v2, v1, 0x50

    .line 4012
    div-int/lit8 v2, v2, 0x64

    mul-int/lit8 v3, p1, 0x14

    .line 4013
    div-int/lit8 v3, v3, 0x64

    .line 4021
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

    .line 4022
    iget-boolean v8, v5, La/A;->h:Z

    if-eqz v8, :cond_1

    iget-object v8, v5, La/A;->c:Ljava/lang/String;

    if-eqz v8, :cond_1

    iget-object v5, v5, La/A;->c:Ljava/lang/String;

    const-string v8, "interactive-html-stage"

    .line 4023
    invoke-virtual {v5, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    move v4, v6

    goto :goto_0

    :cond_2
    move v4, v7

    .line 4037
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

    .line 4038
    iget-boolean v8, v8, La/A;->h:Z

    if-eqz v8, :cond_3

    goto :goto_1

    :cond_4
    move v6, v7

    .line 4043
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

    .line 4051
    iget-boolean v8, v7, La/A;->h:Z

    if-nez v8, :cond_7

    goto :goto_2

    :cond_7
    if-nez v6, :cond_8

    .line 4054
    iget-boolean v8, v7, La/A;->g:Z

    if-eqz v8, :cond_5

    iget-boolean v8, v7, La/A;->f:Z

    if-nez v8, :cond_8

    goto :goto_2

    .line 4057
    :cond_8
    iget-boolean v8, v7, La/A;->f:Z

    if-nez v8, :cond_9

    if-nez v4, :cond_9

    goto :goto_2

    .line 4060
    :cond_9
    iget-object v8, v7, La/A;->c:Ljava/lang/String;

    if-nez v8, :cond_a

    const-string v8, ""

    goto :goto_3

    :cond_a
    iget-object v8, v7, La/A;->c:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 4065
    :goto_3
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_b

    const-string v9, "close"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_b

    goto :goto_2

    .line 4068
    :cond_b
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_c

    goto :goto_2

    .line 4071
    :cond_c
    iget v8, v7, La/A;->k:I

    iget v9, v7, La/A;->i:I

    sub-int/2addr v8, v9

    .line 4072
    iget v9, v7, La/A;->l:I

    iget v10, v7, La/A;->j:I

    sub-int/2addr v9, v10

    const/16 v10, 0x14

    if-lt v8, v10, :cond_5

    if-lt v9, v10, :cond_5

    .line 4073
    div-int/lit8 v10, v1, 0x5

    if-gt v8, v10, :cond_5

    div-int/lit8 v10, p1, 0xa

    if-le v9, v10, :cond_d

    goto :goto_2

    .line 4076
    :cond_d
    invoke-virtual {v7}, La/A;->a()I

    move-result v10

    .line 4077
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

    .line 5342
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->settingsNodes(Lcom/dualcore/teracookie/RewardAccessibilityService;)Ljava/util/List;

    move-result-object p0

    .line 5343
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

    .line 5344
    iget-boolean v2, v1, La/A;->h:Z

    if-eqz v2, :cond_0

    invoke-virtual {v1}, La/A;->a()I

    move-result v2

    if-lez v2, :cond_0

    invoke-virtual {v1}, La/A;->b()I

    move-result v2

    if-gtz v2, :cond_1

    goto :goto_0

    .line 5347
    :cond_1
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/dualcore/teracookie/Automation;->isForceStopButton(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .line 5353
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

    .line 5354
    iget-boolean v3, v1, La/A;->h:Z

    if-nez v3, :cond_4

    goto :goto_1

    .line 5357
    :cond_4
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    .line 5358
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->isForbiddenAppInfoLabel(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_1

    .line 5361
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

    .line 5369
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

    .line 5411
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->settingsNodes(Lcom/dualcore/teracookie/RewardAccessibilityService;)Ljava/util/List;

    move-result-object p0

    .line 5413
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

    .line 5414
    iget-object v4, v1, La/A;->c:Ljava/lang/String;

    if-nez v4, :cond_1

    goto :goto_0

    .line 5417
    :cond_1
    iget-object v4, v1, La/A;->c:Ljava/lang/String;

    const-string v5, "/alertTitle"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 5418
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

    .line 5428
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

    .line 5429
    iget-boolean v5, v4, La/A;->h:Z

    if-nez v5, :cond_4

    goto :goto_2

    .line 5432
    :cond_4
    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v4

    .line 5433
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 5434
    const-string v6, "\uac15\uc81c"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    const-string v7, "?"

    if-eqz v6, :cond_7

    const-string v6, "\uc885\ub8cc"

    .line 5435
    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5

    const-string v6, "\uc911\uc9c0"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 5436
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

    .line 5437
    :goto_3
    const-string v6, "force stop"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 5438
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

    .line 5448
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

    .line 5449
    iget-boolean v3, v2, La/A;->h:Z

    if-eqz v3, :cond_d

    invoke-virtual {v2}, La/A;->a()I

    move-result v3

    if-lez v3, :cond_d

    invoke-virtual {v2}, La/A;->b()I

    move-result v3

    if-gtz v3, :cond_e

    goto :goto_6

    .line 5452
    :cond_e
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    .line 5455
    iget-object v4, v2, La/A;->c:Ljava/lang/String;

    if-eqz v4, :cond_f

    iget-object v4, v2, La/A;->c:Ljava/lang/String;

    const-string v5, "/button1"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_f

    .line 5456
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->isForbiddenAppInfoLabel(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_f

    sget-object v4, Lcom/dualcore/teracookie/Automation;->CONFIRM_LABELS:[Ljava/lang/String;

    .line 5457
    invoke-static {v3, v4}, Lcom/dualcore/teracookie/Automation;->matchesDialogRow(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_f

    return-object v2

    .line 5462
    :cond_f
    sget-object v4, Lcom/dualcore/teracookie/Automation;->CONFIRM_LABELS:[Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/dualcore/teracookie/Automation;->matchesDialogRow(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 5463
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->isForbiddenAppInfoLabel(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_d

    .line 5464
    invoke-static {p0, v2}, Lcom/dualcore/teracookie/Automation;->smallestClickableContainer(Ljava/util/List;La/A;)La/A;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 5465
    invoke-static {p0, v2}, Lcom/dualcore/teracookie/Automation;->smallestClickableContainer(Ljava/util/List;La/A;)La/A;

    move-result-object v2

    :cond_10
    return-object v2

    :cond_11
    return-object v0
.end method

.method private static findLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)La/A;
    .locals 3

    .line 8788
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 8792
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

    .line 8793
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_2

    goto :goto_0

    .line 8796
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

    .line 4554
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

    .line 4555
    iget-boolean v2, v1, La/A;->h:Z

    if-eqz v2, :cond_1

    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    if-nez v2, :cond_2

    goto :goto_0

    .line 4558
    :cond_2
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    const-string v3, "tt_video_ad_close_layout"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    .line 4563
    :cond_3
    iget-boolean v2, v1, La/A;->f:Z

    if-eqz v2, :cond_4

    return-object v1

    :cond_4
    if-nez v0, :cond_1

    .line 4566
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

    .line 8127
    div-int/lit16 v1, v1, 0x3e8

    const/16 v2, 0x28

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 8130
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

    .line 8131
    iget-boolean v4, v3, La/A;->h:Z

    if-nez v4, :cond_2

    goto :goto_0

    .line 8134
    :cond_2
    iget-object v4, v3, La/A;->b:Ljava/lang/String;

    if-nez v4, :cond_3

    const-string v4, ""

    goto :goto_1

    :cond_3
    iget-object v4, v3, La/A;->b:Ljava/lang/String;

    .line 8135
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

    .line 8138
    :cond_4
    iget v4, v3, La/A;->k:I

    iget v5, v3, La/A;->i:I

    sub-int/2addr v4, v5

    .line 8139
    iget v5, v3, La/A;->l:I

    iget v6, v3, La/A;->j:I

    sub-int/2addr v5, v6

    if-lez v4, :cond_1

    if-lez v5, :cond_1

    if-gt v4, v1, :cond_1

    if-le v5, v1, :cond_5

    goto :goto_0

    .line 8143
    :cond_5
    invoke-virtual {v3}, La/A;->a()I

    move-result v6

    .line 8144
    invoke-virtual {v3}, La/A;->b()I

    move-result v7

    .line 8146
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

    .line 8149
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

    .line 8805
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 8809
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

    .line 8810
    iget-boolean v2, v1, La/A;->h:Z

    if-eqz v2, :cond_1

    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    if-nez v2, :cond_2

    goto :goto_0

    .line 8813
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

    .line 2035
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

    .line 2040
    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->hasVerifiedMBridgePlayableSkip(Ljava/util/List;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 2043
    sput-object v0, Lcom/dualcore/teracookie/Automation;->stallSignature:Ljava/lang/String;

    .line 2044
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->stallSince:J

    return-object v3

    .line 2051
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->hasRewardCountdown(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-object v3

    .line 2054
    :cond_2
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->layoutSignature(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    .line 2055
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 2056
    sget-object v6, Lcom/dualcore/teracookie/Automation;->stallSignature:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    .line 2057
    sput-object v0, Lcom/dualcore/teracookie/Automation;->stallSignature:Ljava/lang/String;

    .line 2058
    sput-wide v4, Lcom/dualcore/teracookie/Automation;->stallSince:J

    return-object v3

    .line 2061
    :cond_3
    sget-wide v6, Lcom/dualcore/teracookie/Automation;->stallSince:J

    cmp-long v0, v6, v1

    if-nez v0, :cond_4

    .line 2062
    sput-wide v4, Lcom/dualcore/teracookie/Automation;->stallSince:J

    return-object v3

    :cond_4
    sub-long v0, v4, v6

    const-wide/16 v6, 0x2710

    cmp-long v0, v0, v6

    if-ltz v0, :cond_e

    .line 2065
    sget v0, Lcom/dualcore/teracookie/Automation;->stallTaps:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_5

    goto/16 :goto_1

    :cond_5
    mul-int/lit8 v0, p1, 0x1e

    .line 2068
    div-int/lit8 v0, v0, 0x64

    mul-int/lit8 v2, p2, 0x14

    .line 2069
    div-int/lit8 v2, v2, 0x64

    .line 2072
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

    .line 2073
    iget-boolean v9, v8, La/A;->h:Z

    if-eqz v9, :cond_6

    iget-boolean v9, v8, La/A;->g:Z

    if-nez v9, :cond_7

    goto :goto_0

    .line 2076
    :cond_7
    iget v9, v8, La/A;->k:I

    iget v10, v8, La/A;->i:I

    sub-int/2addr v9, v10

    .line 2077
    iget v10, v8, La/A;->l:I

    iget v11, v8, La/A;->j:I

    sub-int/2addr v10, v11

    const/16 v11, 0x8

    if-le v9, v11, :cond_6

    if-gt v10, v11, :cond_8

    goto :goto_0

    .line 2082
    :cond_8
    div-int/lit8 v12, p1, 0x4

    if-gt v9, v12, :cond_6

    div-int/lit8 v9, p2, 0x8

    if-le v10, v9, :cond_9

    goto :goto_0

    .line 2085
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

    .line 2091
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

    .line 2100
    sget p0, Lcom/dualcore/teracookie/Automation;->stallTaps:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcom/dualcore/teracookie/Automation;->stallTaps:I

    .line 2101
    sput-wide v4, Lcom/dualcore/teracookie/Automation;->stallSince:J

    :cond_e
    :goto_1
    return-object v3

    .line 2036
    :cond_f
    :goto_2
    sput-object v0, Lcom/dualcore/teracookie/Automation;->stallSignature:Ljava/lang/String;

    .line 2037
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

    .line 1206
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d

    if-lez p1, :cond_d

    if-gtz p2, :cond_0

    goto/16 :goto_2

    .line 1209
    :cond_0
    sget v1, Lcom/dualcore/teracookie/Automation;->mediaAdvanceTaps:I

    const/4 v2, 0x1

    if-lt v1, v2, :cond_1

    return-object v0

    .line 1216
    :cond_1
    sget-wide v3, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    invoke-static {v3, v4}, Lcom/dualcore/teracookie/Automation;->mayCloseNow(J)Z

    move-result v1

    if-nez v1, :cond_2

    return-object v0

    :cond_2
    mul-int/lit8 v1, p1, 0x5

    .line 1225
    div-int/lit8 v1, v1, 0x64

    mul-int/lit8 p1, p1, 0xb

    .line 1226
    div-int/lit8 p1, p1, 0x64

    mul-int/lit8 v3, p2, 0x4d

    .line 1227
    div-int/lit16 v3, v3, 0x3e8

    mul-int/lit8 p2, p2, 0x9

    .line 1228
    div-int/lit8 p2, p2, 0x64

    .line 1231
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

    .line 1238
    iget-boolean v7, v6, La/A;->h:Z

    if-eqz v7, :cond_3

    iget-boolean v7, v6, La/A;->g:Z

    if-nez v7, :cond_4

    goto :goto_0

    .line 1241
    :cond_4
    iget v7, v6, La/A;->k:I

    iget v8, v6, La/A;->i:I

    sub-int/2addr v7, v8

    .line 1242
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

    .line 1250
    :cond_6
    invoke-virtual {v6}, La/A;->a()I

    move-result v9

    .line 1251
    invoke-virtual {v6}, La/A;->b()I

    move-result v10

    if-lez v9, :cond_3

    if-lez v10, :cond_3

    if-lt v9, v1, :cond_3

    if-gt v9, p1, :cond_3

    if-lt v10, v3, :cond_3

    if-le v10, p2, :cond_7

    goto :goto_0

    .line 1256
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

    .line 1257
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

    .line 1258
    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_3

    const-string v10, "left_button"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_9

    goto :goto_0

    .line 1264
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

    .line 1274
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

    .line 957
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    if-lez p1, :cond_8

    if-gtz p2, :cond_0

    goto/16 :goto_1

    :cond_0
    mul-int/lit8 v1, p1, 0x2d

    .line 960
    div-int/lit8 v1, v1, 0x64

    mul-int/lit8 v2, p2, 0x16

    .line 961
    div-int/lit8 v2, v2, 0x64

    .line 963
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

    .line 964
    iget-boolean v4, v3, La/A;->h:Z

    if-eqz v4, :cond_1

    iget-boolean v4, v3, La/A;->g:Z

    if-nez v4, :cond_2

    goto :goto_0

    .line 967
    :cond_2
    invoke-virtual {v3}, La/A;->a()I

    move-result v4

    .line 968
    invoke-virtual {v3}, La/A;->b()I

    move-result v5

    if-lez v4, :cond_1

    if-lez v5, :cond_1

    if-gt v4, v1, :cond_1

    if-le v5, v2, :cond_3

    goto :goto_0

    .line 972
    :cond_3
    invoke-virtual {v3}, La/A;->f()I

    move-result v4

    if-lez v4, :cond_1

    invoke-virtual {v3}, La/A;->c()I

    move-result v4

    if-gtz v4, :cond_4

    goto :goto_0

    .line 977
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

    .line 980
    :cond_5
    invoke-virtual {v3}, La/A;->d()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, La/m;->ak(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6

    goto :goto_0

    :cond_6
    if-eqz v0, :cond_7

    .line 983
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

    .line 1020
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_11

    if-lez p1, :cond_11

    if-gtz p2, :cond_0

    goto/16 :goto_5

    .line 1023
    :cond_0
    sget-wide v1, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    invoke-static {v1, v2}, Lcom/dualcore/teracookie/Automation;->mayCloseNow(J)Z

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    .line 1026
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->hasPangleContainer(Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_2

    return-object v0

    :cond_2
    mul-int/lit8 v1, p1, 0xc

    .line 1029
    div-int/lit8 v1, v1, 0x64

    sub-int v1, p1, v1

    mul-int/lit8 v2, p2, 0xf

    .line 1030
    div-int/lit8 v2, v2, 0x64

    .line 1033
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

    .line 1034
    iget-boolean v7, v5, La/A;->h:Z

    if-nez v7, :cond_4

    goto :goto_0

    .line 1037
    :cond_4
    iget-object v7, v5, La/A;->c:Ljava/lang/String;

    if-nez v7, :cond_5

    goto :goto_1

    :cond_5
    iget-object v6, v5, La/A;->c:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 1038
    :goto_1
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_6

    goto :goto_0

    .line 1041
    :cond_6
    invoke-static {v5}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_7

    goto :goto_0

    .line 1044
    :cond_7
    iget v6, v5, La/A;->k:I

    iget v7, v5, La/A;->i:I

    sub-int/2addr v6, v7

    .line 1045
    iget v7, v5, La/A;->l:I

    iget v8, v5, La/A;->j:I

    sub-int/2addr v7, v8

    mul-int/lit8 v8, p1, 0x32

    .line 1050
    div-int/lit16 v8, v8, 0x3e8

    const/16 v9, 0xa

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    if-lt v6, v8, :cond_3

    if-lt v7, v8, :cond_3

    .line 1051
    div-int/lit8 v8, p1, 0x4

    if-gt v6, v8, :cond_3

    mul-int/lit8 v8, p2, 0x5a

    div-int/lit16 v8, v8, 0x3e8

    if-le v7, v8, :cond_8

    goto :goto_0

    .line 1055
    :cond_8
    invoke-virtual {v5}, La/A;->a()I

    move-result v8

    .line 1056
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

    .line 1071
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->pangleDiagnosticDue()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 1073
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1074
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

    .line 1075
    iget-boolean v4, v3, La/A;->h:Z

    if-nez v4, :cond_c

    goto :goto_2

    .line 1078
    :cond_c
    iget v4, v3, La/A;->k:I

    iget v5, v3, La/A;->i:I

    sub-int/2addr v4, v5

    .line 1079
    iget v5, v3, La/A;->l:I

    iget v7, v3, La/A;->j:I

    sub-int/2addr v5, v7

    .line 1080
    invoke-virtual {v3}, La/A;->a()I

    move-result v7

    .line 1081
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

    .line 1086
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    const/16 v10, 0xdc

    if-ge v9, v10, :cond_b

    .line 1087
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-nez v9, :cond_e

    move-object v9, v6

    goto :goto_3

    :cond_e
    const-string v9, ";"

    :goto_3
    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1088
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "x"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "@"

    .line 1089
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " id="

    .line 1090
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

    .line 1093
    :cond_10
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "event advance_scan_miss {\"topRight\":"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ",\"gate\":"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v1, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    .line 1095
    invoke-static {v1, v2}, Lcom/dualcore/teracookie/Automation;->mayCloseNow(J)Z

    move-result p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, ",\"budget\":"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1096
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

    .line 1093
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

    .line 1414
    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->findPangleCloseNode(Ljava/util/List;)La/A;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    mul-int/lit8 v1, p1, 0x4b

    .line 1420
    div-int/lit8 v1, v1, 0x64

    mul-int/lit8 v2, p2, 0x19

    .line 1421
    div-int/lit8 v2, v2, 0x64

    .line 1422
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

    .line 1423
    iget-boolean v5, v4, La/A;->h:Z

    if-nez v5, :cond_3

    goto :goto_0

    .line 1426
    :cond_3
    iget v5, v4, La/A;->i:I

    iget v6, v4, La/A;->k:I

    add-int/2addr v5, v6

    div-int/lit8 v5, v5, 0x2

    .line 1427
    iget v6, v4, La/A;->j:I

    iget v7, v4, La/A;->l:I

    add-int/2addr v6, v7

    div-int/lit8 v6, v6, 0x2

    .line 1428
    iget v7, v4, La/A;->k:I

    iget v8, v4, La/A;->i:I

    sub-int/2addr v7, v8

    .line 1429
    iget v8, v4, La/A;->l:I

    iget v9, v4, La/A;->j:I

    sub-int/2addr v8, v9

    mul-int/lit8 v9, p1, 0x23

    .line 1433
    div-int/lit16 v9, v9, 0x3e8

    const/16 v10, 0xa

    invoke-static {v10, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    if-lt v5, v1, :cond_2

    if-gt v6, v2, :cond_2

    if-lt v7, v9, :cond_2

    if-lt v8, v9, :cond_2

    .line 1434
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

    .line 5075
    const-string v0, "}"

    const-string v1, "host_force_stop_failed"

    .line 0
    const-string v2, "event host_force_stop_relaunched {\"ready\":"

    const-string v3, "event host_force_stopped {\"stopped\":"

    const-string v4, "event host_force_stop_tapped {\"x\":"

    .line 5075
    instance-of v5, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v6, 0x0

    if-nez v5, :cond_0

    return v6

    .line 5078
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 5080
    :try_start_0
    new-instance v5, Landroid/content/Intent;

    const-string v7, "android.settings.APPLICATION_DETAILS_SETTINGS"

    const-string v8, "package:com.dubox.drive"

    .line 5081
    invoke-static {v8}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    invoke-direct {v5, v7, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v7, 0x10000000

    .line 5082
    invoke-virtual {v5, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const v7, 0x8000

    .line 5083
    invoke-virtual {v5, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 5084
    invoke-virtual {p0, v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->startActivity(Landroid/content/Intent;)V

    const-wide/16 v7, 0x3a98

    .line 5085
    invoke-static {p0, v7, v8}, Lcom/dualcore/teracookie/Automation;->awaitSettingsOpen(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z

    move-result v5

    if-nez v5, :cond_1

    .line 5086
    const-string p0, "app info did not open"

    invoke-static {v1, p0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    return v6

    .line 5093
    :cond_1
    new-instance v5, Lcom/dualcore/teracookie/Automation$9;

    invoke-direct {v5, p0}, Lcom/dualcore/teracookie/Automation$9;-><init>(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-wide/16 v7, 0x96

    const-wide/16 v9, 0x5dc

    invoke-static {v9, v10, v7, v8, v5}, Lcom/dualcore/teracookie/Automation;->awaitCondition(JJLcom/dualcore/teracookie/Automation$Condition;)Z

    .line 5099
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->findForceStopButton(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/A;

    move-result-object v5

    if-nez v5, :cond_2

    .line 5101
    const-string v0, "force stop button not found"

    invoke-static {v1, v0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 5102
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveSettings(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    return v6

    .line 5106
    :cond_2
    iget-boolean v9, v5, La/A;->g:Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v10, 0x1

    const-string v11, "TBHelper"

    if-nez v9, :cond_3

    .line 5107
    :try_start_1
    const-string v0, "event host_force_stop_not_needed {}"

    invoke-static {v11, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5108
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveSettings(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    return v10

    .line 5111
    :cond_3
    invoke-static {p0, v5}, Lcom/dualcore/teracookie/Automation;->tapNodeOrBlind(Lcom/dualcore/teracookie/RewardAccessibilityService;La/A;)Z

    .line 5112
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 5113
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

    .line 5112
    invoke-static {v11, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5117
    new-instance v4, Lcom/dualcore/teracookie/Automation$10;

    invoke-direct {v4, p0}, Lcom/dualcore/teracookie/Automation$10;-><init>(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-wide/16 v12, 0xfa0

    invoke-static {v12, v13, v7, v8, v4}, Lcom/dualcore/teracookie/Automation;->awaitCondition(JJLcom/dualcore/teracookie/Automation$Condition;)Z

    .line 5123
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->findForceStopConfirm(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/A;

    move-result-object v4

    if-nez v4, :cond_4

    .line 5125
    const-string v0, "confirm button not found"

    invoke-static {v1, v0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 5126
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveSettings(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    return v6

    .line 5129
    :cond_4
    invoke-static {p0, v4}, Lcom/dualcore/teracookie/Automation;->tapNodeOrBlind(Lcom/dualcore/teracookie/RewardAccessibilityService;La/A;)Z

    .line 5132
    new-instance v4, Lcom/dualcore/teracookie/Automation$11;

    invoke-direct {v4, p0}, Lcom/dualcore/teracookie/Automation$11;-><init>(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-wide/16 v12, 0x9c4

    invoke-static {v12, v13, v7, v8, v4}, Lcom/dualcore/teracookie/Automation;->awaitCondition(JJLcom/dualcore/teracookie/Automation$Condition;)Z

    .line 5140
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->findForceStopButton(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/A;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 5141
    iget-boolean v4, v4, La/A;->g:Z

    if-nez v4, :cond_5

    move v4, v10

    goto :goto_0

    :cond_5
    move v4, v6

    .line 5142
    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v11, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5144
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveSettings(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    .line 5145
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 5146
    invoke-static {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->s(Landroid/content/Context;)Z

    .line 5151
    :cond_6
    new-instance v3, Lcom/dualcore/teracookie/Automation$12;

    invoke-direct {v3, p0}, Lcom/dualcore/teracookie/Automation$12;-><init>(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-wide/16 v12, 0x4b0

    invoke-static {v12, v13, v7, v8, v3}, Lcom/dualcore/teracookie/Automation;->awaitCondition(JJLcom/dualcore/teracookie/Automation$Condition;)Z

    const-wide/16 v7, 0x61a8

    .line 5156
    invoke-static {p0, v7, v8}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z

    move-result p0

    .line 5157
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

    .line 5164
    :catch_0
    const-string p0, "exception"

    invoke-static {v1, p0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    return v6

    .line 5161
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

    .line 5005
    instance-of v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v3, 0x0

    if-eqz v2, :cond_7

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_1

    .line 5008
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 5010
    :try_start_0
    new-instance v2, Landroid/content/Intent;

    const-string v4, "android.settings.APPLICATION_DETAILS_SETTINGS"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 5011
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v2, v4, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v1, 0x10000000

    .line 5012
    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const v1, 0x8000

    .line 5013
    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 5014
    invoke-virtual {p0, v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->startActivity(Landroid/content/Intent;)V

    const-wide/16 v1, 0x2ee0

    .line 5015
    invoke-static {p0, v1, v2}, Lcom/dualcore/teracookie/Automation;->awaitSettingsOpen(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "store_force_stop_failed"

    if-nez v1, :cond_1

    .line 5016
    :try_start_1
    const-string p0, "app info did not open"

    invoke-static {v2, p0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    .line 5022
    :cond_1
    new-instance v1, Lcom/dualcore/teracookie/Automation$6;

    invoke-direct {v1, p0}, Lcom/dualcore/teracookie/Automation$6;-><init>(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-wide/16 v4, 0x4b0

    const-wide/16 v6, 0x96

    invoke-static {v4, v5, v6, v7, v1}, Lcom/dualcore/teracookie/Automation;->awaitCondition(JJLcom/dualcore/teracookie/Automation$Condition;)Z

    .line 5027
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->findForceStopButton(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/A;

    move-result-object v1

    if-nez v1, :cond_2

    .line 5029
    const-string p1, "force stop button not found"

    invoke-static {v2, p1}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 5030
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveSettings(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    return v3

    .line 5033
    :cond_2
    iget-boolean v2, v1, La/A;->g:Z
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v8, 0x1

    const-string v9, "TBHelper"

    if-nez v2, :cond_3

    .line 5034
    :try_start_2
    const-string p1, "event store_force_stop_not_needed {}"

    invoke-static {v9, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5035
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveSettings(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    return v8

    .line 5038
    :cond_3
    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->tapNodeOrBlind(Lcom/dualcore/teracookie/RewardAccessibilityService;La/A;)Z

    .line 5039
    new-instance v1, Lcom/dualcore/teracookie/Automation$7;

    invoke-direct {v1, p0}, Lcom/dualcore/teracookie/Automation$7;-><init>(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    invoke-static {v4, v5, v6, v7, v1}, Lcom/dualcore/teracookie/Automation;->awaitCondition(JJLcom/dualcore/teracookie/Automation$Condition;)Z

    .line 5044
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->findForceStopConfirm(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/A;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 5046
    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->tapNodeOrBlind(Lcom/dualcore/teracookie/RewardAccessibilityService;La/A;)Z

    .line 5047
    new-instance v1, Lcom/dualcore/teracookie/Automation$8;

    invoke-direct {v1, p0}, Lcom/dualcore/teracookie/Automation$8;-><init>(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-wide/16 v4, 0x5dc

    invoke-static {v4, v5, v6, v7, v1}, Lcom/dualcore/teracookie/Automation;->awaitCondition(JJLcom/dualcore/teracookie/Automation$Condition;)Z

    .line 5054
    :cond_4
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->findForceStopButton(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/A;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 5055
    iget-boolean v1, v1, La/A;->g:Z

    if-nez v1, :cond_5

    goto :goto_0

    :cond_5
    move v8, v3

    .line 5056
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

    .line 5059
    const-string v0, "com.android.vending"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 5062
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->noteStoreForceStopped()V

    .line 5064
    :cond_6
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->leaveSettings(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    return v8

    :catch_0
    return v3

    .line 5067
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

    .line 4990
    const-string v0, "com.android.vending"

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->forceStopPackage(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static fullEmailFor(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 7528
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

    .line 7529
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 7530
    const-string v1, "storage_of_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/16 v1, 0xb

    .line 7533
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 7534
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

    .line 7541
    :catch_0
    :cond_2
    const-string p0, ""

    return-object p0
.end method

.method public static glass(Landroid/content/Context;)I
    .locals 2

    .line 11123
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

    .line 7050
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

    .line 7051
    iget-boolean v3, v2, La/A;->h:Z

    if-eqz v3, :cond_1

    const-string v3, "com.dubox.drive"

    iget-object v4, v2, La/A;->a:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    .line 7054
    :cond_2
    const-string v3, "my_gold_num"

    invoke-virtual {v2, v3}, La/A;->g(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_0

    .line 7057
    :cond_3
    sget-object v3, Lcom/dualcore/teracookie/Automation;->GOLD_NUM:Ljava/util/regex/Pattern;

    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 7058
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 p0, 0x1

    .line 7060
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

    .line 6871
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->rememberedAccount(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 6872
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

    .line 9169
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    if-lez p1, :cond_8

    if-gtz p2, :cond_0

    goto/16 :goto_2

    .line 9174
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

    .line 9175
    iget-boolean v5, v3, La/A;->h:Z

    if-nez v5, :cond_2

    goto :goto_0

    .line 9178
    :cond_2
    iget v5, v3, La/A;->k:I

    iget v6, v3, La/A;->i:I

    sub-int/2addr v5, v6

    .line 9179
    iget v6, v3, La/A;->l:I

    iget v7, v3, La/A;->j:I

    sub-int/2addr v6, v7

    if-lez v5, :cond_1

    if-gtz v6, :cond_3

    goto :goto_0

    .line 9183
    :cond_3
    iget v7, v3, La/A;->i:I

    iget v8, v3, La/A;->k:I

    add-int/2addr v7, v8

    div-int/lit8 v7, v7, 0x2

    .line 9184
    iget v8, v3, La/A;->j:I

    iget v9, v3, La/A;->l:I

    add-int/2addr v8, v9

    div-int/lit8 v8, v8, 0x2

    mul-int/lit8 v9, p1, 0x13

    .line 9186
    div-int/lit8 v9, v9, 0x64

    if-gt v7, v9, :cond_1

    mul-int/lit8 v7, p2, 0xb

    div-int/lit8 v7, v7, 0x64

    if-le v8, v7, :cond_4

    goto :goto_0

    .line 9189
    :cond_4
    iget-object v7, v3, La/A;->b:Ljava/lang/String;

    if-nez v7, :cond_5

    const-string v3, ""

    goto :goto_1

    :cond_5
    iget-object v3, v3, La/A;->b:Ljava/lang/String;

    .line 9191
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

    .line 9195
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

    .line 11058
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 11062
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

    .line 11063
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

    .line 11064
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

    .line 10659
    invoke-virtual {p0, p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->readForeignWindow(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return p1

    .line 10663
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

    .line 10664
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

    .line 8774
    invoke-virtual {p0, p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->readForeignWindow(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return p1

    .line 8778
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

    .line 8779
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

    .line 517
    :cond_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object p0

    :goto_0
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    .line 518
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    .line 521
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

    .line 522
    iget-boolean v2, v1, La/A;->h:Z

    if-eqz v2, :cond_2

    const-string v2, "com.dubox.drive"

    iget-object v3, v1, La/A;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_1

    .line 525
    :cond_3
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v1

    .line 526
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    const/16 v2, 0x2f

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_4

    goto :goto_1

    .line 529
    :cond_4
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->parseProgress(Ljava/lang/String;)[I

    move-result-object v1

    if-eqz v1, :cond_2

    const/4 v2, 0x1

    .line 530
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

    .line 1451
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

    .line 1452
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    if-nez v2, :cond_2

    goto :goto_0

    .line 1455
    :cond_2
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    const-string v3, "tt_video_reward_container"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    const-string v3, "tt_full_reward_video_loading"

    .line 1456
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v1, v1, La/A;->c:Ljava/lang/String;

    const-string v2, "tt_video_ad_close_layout"

    .line 1457
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1461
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

    .line 2111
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

    .line 2112
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_2

    goto :goto_0

    .line 2115
    :cond_2
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 2116
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    .line 2119
    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    .line 2120
    const-string v3, "left to be rewarded"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_6

    const-string v3, "watch the entire video"

    .line 2121
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v3, "you will not be rewarded"

    .line 2122
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v3, "have been rewarded"

    .line 2123
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_1

    .line 2146
    :cond_4
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 2147
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->isNumericCountdown(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 2150
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->markRewardCountdownSeen()V

    return v4

    .line 2153
    :cond_5
    const-string v2, "\ucd08"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x6

    if-gt v1, v2, :cond_1

    .line 2154
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->markRewardCountdownSeen()V

    return v4

    .line 2129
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

    .line 5496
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

    .line 5497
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

    .line 9079
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    if-lez p1, :cond_8

    if-gtz p2, :cond_0

    goto/16 :goto_2

    .line 9084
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

    .line 9085
    iget-boolean v5, v3, La/A;->h:Z

    if-nez v5, :cond_2

    goto :goto_0

    .line 9088
    :cond_2
    iget v5, v3, La/A;->k:I

    iget v6, v3, La/A;->i:I

    sub-int/2addr v5, v6

    .line 9089
    iget v6, v3, La/A;->l:I

    iget v7, v3, La/A;->j:I

    sub-int/2addr v6, v7

    if-lez v5, :cond_1

    if-gtz v6, :cond_3

    goto :goto_0

    .line 9093
    :cond_3
    iget v7, v3, La/A;->i:I

    iget v8, v3, La/A;->k:I

    add-int/2addr v7, v8

    div-int/lit8 v7, v7, 0x2

    .line 9094
    iget v8, v3, La/A;->j:I

    iget v9, v3, La/A;->l:I

    add-int/2addr v8, v9

    div-int/lit8 v8, v8, 0x2

    mul-int/lit8 v9, p1, 0x51

    .line 9096
    div-int/lit8 v9, v9, 0x64

    if-lt v7, v9, :cond_1

    if-gt v7, p1, :cond_1

    mul-int/lit8 v7, p2, 0xd

    div-int/lit8 v7, v7, 0x64

    if-le v8, v7, :cond_4

    goto :goto_0

    .line 9099
    :cond_4
    iget-object v7, v3, La/A;->b:Ljava/lang/String;

    if-nez v7, :cond_5

    const-string v3, ""

    goto :goto_1

    :cond_5
    iget-object v3, v3, La/A;->b:Ljava/lang/String;

    .line 9100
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

    .line 9102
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

    .line 2013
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

    .line 2014
    iget-boolean v4, v3, La/A;->h:Z

    if-eqz v4, :cond_0

    const-string v4, "com.dubox.drive"

    iget-object v5, v3, La/A;->a:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "m-playable-skip"

    iget-object v3, v3, La/A;->c:Ljava/lang/String;

    .line 2015
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2016
    sget-boolean p0, Lcom/dualcore/teracookie/Automation;->mbridgePlayableSkipSeenThisAd:Z

    if-nez p0, :cond_1

    .line 2017
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentAdElapsedMs()J

    move-result-wide v3

    cmp-long p0, v3, v0

    if-ltz p0, :cond_1

    .line 2019
    :try_start_0
    const-string p0, "TBHelper"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "event mbridge_skip_per_ad_guard_armed {\"ageMs\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2021
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentAdElapsedMs()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2019
    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2026
    :catch_0
    :cond_1
    sput-boolean v2, Lcom/dualcore/teracookie/Automation;->mbridgePlayableSkipSeenThisAd:Z

    return v2

    .line 2031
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

    .line 8045
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 8046
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 p0, 0xb

    .line 8047
    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    const/16 p1, 0xc

    .line 8048
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    .line 8049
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

    .line 12098
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public static hideAdFamilyLabel()V
    .locals 4

    .line 2861
    sget-object v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    .line 2862
    sget-object v1, Lcom/dualcore/teracookie/Automation;->adFamilyLabelWindow:Landroid/view/WindowManager;

    const/4 v2, 0x0

    .line 2863
    sput-object v2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    .line 2864
    sput-object v2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelWindow:Landroid/view/WindowManager;

    const/4 v2, 0x0

    .line 2865
    sput-boolean v2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelRequested:Z

    .line 2866
    const-string v2, ""

    sput-object v2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    .line 2867
    sput-object v2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;

    if-eqz v0, :cond_1

    if-nez v1, :cond_0

    goto :goto_0

    .line 2872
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

    .line 3075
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

    .line 6321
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

    .line 6322
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_2

    goto :goto_0

    .line 6325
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

    .line 6326
    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    :cond_3
    return v3

    .line 6329
    :cond_4
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v1

    .line 6330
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

    .line 7376
    const-string v0, ""

    sput-object v0, Lcom/dualcore/teracookie/Automation;->verifiedAccount:Ljava/lang/String;

    .line 7377
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v0, :cond_0

    return-void

    .line 7380
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 7384
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->backfillAccountPairings(Landroid/content/Context;)V

    const/4 v0, 0x4

    .line 7385
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->readAccountId(Lcom/dualcore/teracookie/RewardAccessibilityService;I)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 7392
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    const/16 v0, 0x8

    .line 7393
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->readAccountId(Lcom/dualcore/teracookie/RewardAccessibilityService;I)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    .line 7396
    :cond_2
    const-string p0, "TBHelper"

    const-string v0, "event account_not_identified {}"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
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

    .line 8985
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

    .line 8990
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_6

    .line 8998
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/dualcore/teracookie/Automation;->hasCornerCloseIcon(Ljava/util/List;II)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 8999
    const-string p0, "corner_x"

    return-object p0

    .line 9004
    :cond_1
    invoke-static {p0, p1, p2}, Lcom/dualcore/teracookie/Automation;->hasTopRightCloseIcon(Ljava/util/List;II)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 9005
    const-string p0, "top_right_x"

    return-object p0

    .line 9009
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

    .line 9010
    iget-boolean v4, v2, La/A;->h:Z

    if-nez v4, :cond_4

    goto :goto_0

    .line 9013
    :cond_4
    iget-object v4, v2, La/A;->b:Ljava/lang/String;

    const-string v5, ""

    if-nez v4, :cond_5

    move-object v4, v5

    goto :goto_1

    :cond_5
    iget-object v4, v2, La/A;->b:Ljava/lang/String;

    .line 9014
    :goto_1
    iget-object v6, v2, La/A;->c:Ljava/lang/String;

    if-nez v6, :cond_6

    goto :goto_2

    :cond_6
    iget-object v5, v2, La/A;->c:Ljava/lang/String;

    .line 9016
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

    .line 9021
    :goto_3
    const-string v8, "mbridge_vfpv"

    invoke-virtual {v5, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    .line 9025
    const-string v9, "tt_video_reward_container"

    invoke-virtual {v5, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    .line 9031
    const-string v10, "mbridge_sound_switch"

    invoke-virtual {v5, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_9

    const-string v10, "mbridge_top_control"

    .line 9032
    invoke-virtual {v5, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_9

    const-string v10, "TextView"

    .line 9033
    invoke-virtual {v4, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_9

    const-string v10, "ImageView"

    .line 9034
    invoke-virtual {v4, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_9

    const-string v10, "Image"

    .line 9035
    invoke-virtual {v4, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    goto :goto_4

    :cond_8
    move v7, p1

    .line 9040
    :cond_9
    :goto_4
    const-string v4, "mlc_pre_loader"

    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v6, :cond_a

    if-nez p2, :cond_a

    .line 9042
    const-string p2, "webview"

    goto :goto_5

    :cond_a
    if-eqz v8, :cond_b

    if-nez p2, :cond_b

    .line 9044
    const-string p2, "mbridge"

    goto :goto_5

    :cond_b
    if-eqz v9, :cond_c

    if-nez p2, :cond_c

    .line 9046
    const-string p2, "pangle"

    goto :goto_5

    :cond_c
    if-eqz v4, :cond_d

    if-nez p2, :cond_d

    move-object p2, v3

    .line 9050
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

    .line 9060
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

.method public static declared-synchronized interruptPreparation()V
    .locals 3

    const-class v0, Lcom/dualcore/teracookie/Automation;

    monitor-enter v0

    .line 7814
    :try_start_0
    sget-object v1, Lcom/dualcore/teracookie/Automation;->preparationWorker:Ljava/lang/Thread;

    const/4 v2, 0x0

    .line 7815
    sput-object v2, Lcom/dualcore/teracookie/Automation;->preparationWorker:Ljava/lang/Thread;

    if-eqz v1, :cond_0

    .line 7816
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7817
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static isAccountSwitchChanged(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 9668
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 9671
    :cond_0
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 p1, 0x1

    if-nez p0, :cond_1

    return p1

    :cond_1
    if-eqz p2, :cond_2

    .line 9674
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

    .line 4117
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 4121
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

    .line 4122
    iget-object v4, v2, La/A;->c:Ljava/lang/String;

    if-nez v4, :cond_2

    goto :goto_0

    .line 4125
    :cond_2
    iget-object v2, v2, La/A;->c:Ljava/lang/String;

    .line 4126
    const-string v4, "adxBox"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "adxImage"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "adxButton"

    .line 4127
    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    :cond_3
    add-int/lit8 v1, v1, 0x1

    :cond_4
    const/16 v4, 0x2f

    .line 4131
    invoke-virtual {v2, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    add-int/2addr v4, v3

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 4132
    const-string v3, "close"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    const-string v3, "close_button"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5

    const-string v3, "skip"

    .line 4133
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

    .line 2257
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const-string v1, "TBHelper"

    if-gtz v0, :cond_0

    .line 2258
    const-string v0, "event ad_return_guard {\"verdict\":\"no_start_time\"}"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0

    .line 2262
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 2263
    sget-wide v4, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    sub-long v6, v2, v4

    .line 2264
    invoke-static {v4, v5, v2, v3}, Lcom/dualcore/teracookie/AdTimingPolicy;->tooYoungToReturn(JJ)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2266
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

    .line 10349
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

.method private static isAliDailyCheckmarkVisible(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z
    .locals 7

    const/4 v0, 0x0

    .line 10528
    :try_start_0
    const-string v1, "com.alibaba.aliexpresshd"

    invoke-virtual {p0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->readForeignWindow(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_7

    .line 10529
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 10535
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

    if-eqz v4, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/A;

    if-eqz v4, :cond_1

    .line 10536
    iget-boolean v5, v4, La/A;->h:Z

    if-nez v5, :cond_2

    goto :goto_0

    .line 10539
    :cond_2
    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 10540
    const-string v5, "\ub9e4\uc77c \ucf54\uc778"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_3

    move v1, v6

    goto :goto_1

    .line 10542
    :cond_3
    const-string v5, "\uc624\ub298"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    move v2, v6

    goto :goto_1

    .line 10544
    :cond_4
    const-string v5, "\u2713"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "\u2714"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v4, :cond_6

    :cond_5
    move v3, v6

    :cond_6
    :goto_1
    if-eqz v1, :cond_1

    if-eqz v2, :cond_1

    if-eqz v3, :cond_1

    return v6

    :catch_0
    :cond_7
    :goto_2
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

    .line 3995
    invoke-static {p0}, Lcom/dualcore/teracookie/ScreenClassifier;->blankWebView(Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method private static isClaimedLabel(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 604
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 605
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x18

    if-le v1, v2, :cond_1

    goto :goto_0

    .line 608
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 609
    const-string v2, "claimed"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "received"

    .line 610
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "\uc218\ub839\uc644\ub8cc"

    .line 611
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "\uc218\ub839 \uc644\ub8cc"

    .line 612
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "\ubc1b\uae30 \uc644\ub8cc"

    .line 613
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "\uc644\ub8cc"

    .line 614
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

    .line 8289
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

    .line 8293
    :cond_2
    iget-object v5, v3, La/A;->c:Ljava/lang/String;

    if-nez v5, :cond_3

    const-string v5, ""

    goto :goto_1

    :cond_3
    iget-object v5, v3, La/A;->c:Ljava/lang/String;

    .line 8294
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

    .line 8297
    :cond_5
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    .line 8298
    const-string v5, "\uc77c\uc77c \ud61c\ud0dd \uc81c\uacf5"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "\uc601\uc0c1 \uc2dc\uccad ("

    .line 8299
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

    .line 3764
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    .line 3769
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

    .line 3770
    iget-boolean v5, v3, La/A;->h:Z

    if-nez v5, :cond_2

    goto :goto_0

    .line 3773
    :cond_2
    iget-object v5, v3, La/A;->c:Ljava/lang/String;

    if-nez v5, :cond_3

    const-string v5, ""

    goto :goto_1

    :cond_3
    iget-object v5, v3, La/A;->c:Ljava/lang/String;

    .line 3774
    :goto_1
    const-string v6, "interactive-html-stage"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    move v1, v4

    .line 3777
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

    .line 3781
    :cond_5
    iget v5, v3, La/A;->k:I

    iget v6, v3, La/A;->i:I

    sub-int/2addr v5, v6

    .line 3782
    iget v6, v3, La/A;->l:I

    iget v7, v3, La/A;->j:I

    sub-int/2addr v6, v7

    const/16 v7, 0x28

    if-lt v5, v7, :cond_1

    const/16 v8, 0xc8

    if-gt v5, v8, :cond_1

    if-lt v6, v7, :cond_1

    if-gt v6, v8, :cond_1

    .line 3784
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

    .line 5288
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 5289
    sget-object v1, Lcom/dualcore/teracookie/Automation;->FORBIDDEN_LABELS:[Ljava/lang/String;

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 5290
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

    .line 5306
    const-string v1, "/button4"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 5309
    :cond_0
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->isForbiddenAppInfoLabel(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    .line 5312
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

    .line 6347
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

    .line 556
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 561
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

    .line 562
    iget-boolean v5, v3, La/A;->h:Z

    if-nez v5, :cond_2

    goto :goto_0

    .line 565
    :cond_2
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    .line 566
    const-string v5, "\uc0c1\ud488 \uad50\ud658"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    move v1, v4

    .line 569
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

    .line 3817
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 3818
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 3821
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

    .line 3822
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_1

    .line 3826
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

    .line 3497
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    :cond_0
    move v1, v0

    move v2, v1

    .line 3506
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_a

    .line 3507
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_9

    .line 3508
    iget-boolean v4, v3, La/A;->h:Z

    if-nez v4, :cond_1

    goto :goto_2

    .line 3511
    :cond_1
    iget-object v3, v3, La/A;->c:Ljava/lang/String;

    if-eqz v3, :cond_9

    .line 3512
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_2

    .line 3515
    :cond_2
    const-string v4, "bg_statusbar"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 3517
    :cond_3
    const-string v4, "search_text_foreground"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_1

    .line 3519
    :cond_4
    const-string v4, "photoDecorate"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_1

    .line 3521
    :cond_5
    const-string v4, "rb_trans_btn"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_1

    .line 3523
    :cond_6
    const-string v4, "ivPremiumDiscount"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_1

    .line 3525
    :cond_7
    const-string v4, "layout_search"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_8

    goto :goto_1

    .line 3527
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

    .line 3534
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "event home_probe {\"markers\":"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",\"nodes\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3535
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

    .line 3534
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

    .line 4696
    invoke-static {p0}, Lcom/dualcore/teracookie/ScreenClassifier;->hostLoadingDialog(Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method public static isHostedStorePage(Ljava/lang/Object;)Z
    .locals 5

    .line 3644
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 3647
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 3649
    const-string v0, "com.android.vending"

    iget-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 3652
    :cond_1
    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    const-string v2, ""

    if-nez v0, :cond_2

    move-object v0, v2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    .line 3653
    :goto_0
    const-string v3, "com.dubox.drive."

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    return v1

    .line 3656
    :cond_3
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->storeWasJustKilled()Z

    move-result v1

    .line 3664
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "event hosted_store_probe {\"foreground\":\""

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3665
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

    .line 3664
    const-string v0, "TBHelper"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public static isManualCheckPromoLabel(Ljava/lang/String;)Z
    .locals 1

    .line 2490
    const-string v0, "\ucde8\uc18c"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isMultiAccountEnabled(Landroid/content/Context;)Z
    .locals 2

    const/4 v0, 0x0

    .line 6483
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

    .line 8400
    :cond_0
    const-string v1, "\uc751\ub2f5\ud558\uc9c0 \uc54a\uc74c"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "isn\'t responding"

    .line 8401
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "keeps stopping"

    .line 8402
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

    .line 2166
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2167
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x6

    if-gt v1, v2, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 2170
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v2, v1, -0x1

    .line 2171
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

    .line 2179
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

    .line 5833
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 5837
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

    .line 5838
    iget-boolean v3, v2, La/A;->h:Z

    if-eqz v3, :cond_1

    iget-object v3, v2, La/A;->a:Ljava/lang/String;

    if-nez v3, :cond_2

    goto :goto_0

    .line 5841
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

    .line 5852
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 5853
    sget-wide v4, Lcom/dualcore/teracookie/Automation;->lastOwnWindowLogAt:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0xbb8

    cmp-long p0, v4, v6

    if-ltz p0, :cond_5

    .line 5854
    sput-wide v2, Lcom/dualcore/teracookie/Automation;->lastOwnWindowLogAt:J

    .line 5856
    :try_start_0
    const-string p0, "TBHelper"

    const-string v0, "event own_window_ignored {}"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_5
    const-wide/16 v2, 0x1770

    .line 5872
    invoke-static {v2, v3}, Lcom/dualcore/teracookie/Automation;->waitForForeignWindow(J)V

    :cond_6
    return v1

    :cond_7
    :goto_1
    return v0
.end method

.method public static isPangleAdRecent()Z
    .locals 4

    .line 1401
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->pangleAdSeenAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 1402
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

    .line 3459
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

    .line 8090
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 8093
    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->homeMarkersVisible(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 8097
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

    .line 8098
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_3

    goto :goto_0

    .line 8101
    :cond_3
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v1

    .line 8102
    const-string v2, "\uc9c0\uae08 \ubcf4\uae30"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "\ud655\uc778"

    .line 8103
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "\uc9c0\uae08 \uc5f4\uae30"

    .line 8104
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

    .line 8897
    invoke-static {p0}, Lcom/dualcore/teracookie/ScreenClassifier;->rewardConfirmed(Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method static isSettingsPackage(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 5182
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 5185
    :cond_0
    sget-object v1, Lcom/dualcore/teracookie/Automation;->SETTINGS_PACKAGES:[Ljava/lang/String;

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 5186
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

    .line 12065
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

    .line 12069
    aget-object v4, v0, v2

    .line 12070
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

    .line 12075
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

    .line 9694
    const-string v0, ""

    .line 0
    const-string v1, "email_at_"

    const-string v2, "email_of_"

    const/4 v3, 0x0

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    .line 9694
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto/16 :goto_0

    .line 9698
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 9699
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    .line 9700
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    invoke-static {p2, v2}, Lcom/dualcore/teracookie/Automation;->emailMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    return v4

    .line 9703
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 9704
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {p2, v0}, Lcom/dualcore/teracookie/Automation;->emailMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    return v4

    .line 9707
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

    .line 9708
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 9709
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

    .line 9710
    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 9711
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

    .line 3615
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 3620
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

    .line 3621
    iget-boolean v5, v3, La/A;->h:Z

    if-eqz v5, :cond_1

    iget-object v5, v3, La/A;->a:Ljava/lang/String;

    if-nez v5, :cond_2

    goto :goto_0

    .line 3624
    :cond_2
    const-string v5, "com.android.vending"

    iget-object v6, v3, La/A;->a:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    move v1, v4

    goto :goto_0

    .line 3626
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

    .line 6960
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 6963
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 6965
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object p0

    .line 6966
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p0, :cond_3

    .line 6968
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

    .line 6972
    :cond_1
    iget v3, v2, La/A;->i:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v3, 0x2c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v4, v2, La/A;->j:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v4, v2, La/A;->k:I

    .line 6973
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v3, v2, La/A;->l:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 6974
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

    .line 6977
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 6978
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    return v1

    .line 6981
    :cond_4
    sget-object v0, Lcom/dualcore/teracookie/Automation;->lastStuckSignature:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_5

    .line 6982
    sget p0, Lcom/dualcore/teracookie/Automation;->stuckRepeats:I

    add-int/2addr p0, v2

    sput p0, Lcom/dualcore/teracookie/Automation;->stuckRepeats:I

    goto :goto_2

    .line 6984
    :cond_5
    sput-object p0, Lcom/dualcore/teracookie/Automation;->lastStuckSignature:Ljava/lang/String;

    .line 6985
    sput v2, Lcom/dualcore/teracookie/Automation;->stuckRepeats:I

    .line 6987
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

    .line 8951
    invoke-static {p0}, Lcom/dualcore/teracookie/ScreenClassifier;->untaggedSurface(Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method public static isVungleAdRecent()Z
    .locals 4

    .line 1382
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->vungleAdSeenAt:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 1383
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

    .line 1392
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->vungleCloseSeenAt:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 1393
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

    .line 8967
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

    .line 8972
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

    .line 10955
    const-string v0, "account_id"

    const-string v1, ""

    const-string v2, "account_order"

    const/4 v3, 0x0

    if-nez p0, :cond_0

    .line 10956
    new-array p0, v3, [Ljava/lang/String;

    return-object p0

    .line 10959
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 10960
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x3

    if-ge v5, v6, :cond_1

    .line 10961
    new-array p0, v3, [Ljava/lang/String;

    return-object p0

    .line 10967
    :cond_1
    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 10968
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 10970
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

    .line 10971
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_2

    goto :goto_2

    :cond_2
    const/16 v11, 0x2f

    .line 10974
    invoke-virtual {v10, v11}, Ljava/lang/String;->indexOf(I)I

    move-result v11

    if-gez v11, :cond_5

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3

    goto :goto_1

    .line 10990
    :cond_3
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_4

    .line 10991
    invoke-static {p0, v10}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v11

    if-nez v11, :cond_4

    .line 10992
    invoke-static {p0, v10}, Lcom/dualcore/teracookie/Automation;->accountDoneToday(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_4

    .line 10993
    invoke-static {p0, v10}, Lcom/dualcore/teracookie/Automation;->stageImpliedTotal(Landroid/content/Context;Ljava/lang/String;)I

    move-result v11

    if-nez v11, :cond_4

    goto :goto_1

    .line 10997
    :cond_4
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_5
    :goto_1
    move v8, v9

    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 11002
    :cond_6
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v4

    sub-int/2addr v4, v9

    :goto_3
    if-ltz v4, :cond_d

    .line 11003
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const/16 v7, 0x3a

    .line 11004
    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-gtz v7, :cond_7

    goto :goto_4

    .line 11008
    :cond_7
    invoke-virtual {v6, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    add-int/lit8 v7, v7, 0x1

    .line 11009
    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 11010
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v11

    if-gez v11, :cond_8

    goto :goto_4

    .line 11014
    :cond_8
    invoke-static {p0, v10}, Lcom/dualcore/teracookie/Automation;->storedAccountEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 11015
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_c

    invoke-static {v7, v12}, Lcom/dualcore/teracookie/Automation;->emailMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_c

    .line 11016
    invoke-static {p0, v10}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v7

    .line 11017
    invoke-static {p0, v6}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v8

    .line 11016
    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 11018
    invoke-static {p0, v6}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v8

    if-le v7, v8, :cond_9

    .line 11019
    invoke-static {p0, v6, v7}, Lcom/dualcore/teracookie/Automation;->setAccountRounds(Landroid/content/Context;Ljava/lang/String;I)V

    .line 11021
    :cond_9
    invoke-static {p0, v10}, Lcom/dualcore/teracookie/Automation;->accountDoneToday(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 11022
    invoke-static {p0, v6}, Lcom/dualcore/teracookie/Automation;->markAccountDone(Landroid/content/Context;Ljava/lang/String;)Z

    .line 11024
    :cond_a
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    .line 11025
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    move-object v1, v6

    .line 11028
    :cond_b
    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move v8, v9

    :cond_c
    :goto_4
    add-int/lit8 v4, v4, -0x1

    goto :goto_3

    :cond_d
    if-eqz v8, :cond_10

    .line 11033
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 11034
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

    .line 11035
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 11037
    :cond_e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_f

    .line 11038
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 11040
    :cond_f
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 11041
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 11043
    :cond_10
    new-array p0, v3, [Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 11045
    :catch_0
    new-array p0, v3, [Ljava/lang/String;

    return-object p0
.end method

.method public static lastBenefitsTreeWasEmpty()Z
    .locals 1

    .line 5904
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentNodes()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 5905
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

    .line 12112
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->eventSnapshot(Landroid/content/Context;)Lcom/dualcore/teracookie/Automation$EventSnapshot;

    move-result-object p0

    iget p0, p0, Lcom/dualcore/teracookie/Automation$EventSnapshot;->round:I

    return p0
.end method

.method public static lastWatchDurationMs()J
    .locals 4

    .line 2293
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->adStartForLoadCheck:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 2297
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    return-wide v2
.end method

.method private static latestProgress(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 10923
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->eventSnapshot(Landroid/content/Context;)Lcom/dualcore/teracookie/Automation$EventSnapshot;

    move-result-object p0

    iget-object p0, p0, Lcom/dualcore/teracookie/Automation$EventSnapshot;->progress:Ljava/lang/String;

    return-object p0
.end method

.method private static launchHostCleanTask(Landroid/content/Context;)Z
    .locals 4

    .line 5646
    const-string v0, "TBHelper"

    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move-object v1, p0

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v2

    .line 5648
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v3, "com.dubox.drive"

    .line 5649
    invoke-virtual {v1, v3}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    if-nez v1, :cond_1

    .line 5651
    const-string p0, "event host_clean_task_failed {\"detail\":\"no launch intent\"}"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_1
    const/high16 v3, 0x14200000

    .line 5656
    invoke-virtual {v1, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const v3, 0x8000

    .line 5657
    invoke-virtual {v1, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 5658
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 5659
    const-string p0, "event host_relaunched_clean_task {}"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    .line 5662
    :catch_0
    const-string p0, "event host_clean_task_failed {\"detail\":\"rejected\"}"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method

.method private static launchHostForeground(Landroid/content/Context;)Z
    .locals 4

    .line 9245
    const-string v0, "TBHelper"

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-string v3, "com.dubox.drive"

    .line 9246
    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    if-nez v2, :cond_0

    .line 9248
    const-string p0, "event host_foreground_launch_failed {\"detail\":\"no launch intent\"}"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_0
    const/high16 v3, 0x10000000

    .line 9252
    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 9253
    invoke-virtual {p0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    .line 9256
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

    .line 2188
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2189
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2190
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

    .line 2194
    :cond_0
    iget v2, v1, La/A;->i:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x2c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v3, v1, La/A;->j:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v3, v1, La/A;->k:I

    .line 2195
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v1, v1, La/A;->l:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x3b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 2197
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

    .line 11706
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

    .line 11707
    iget-boolean v3, v2, La/A;->h:Z

    if-nez v3, :cond_3

    goto :goto_1

    .line 11710
    :cond_3
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 11711
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_1

    .line 11714
    :cond_4
    const-string v3, "@"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5

    .line 11715
    invoke-static {p0, v2}, Lcom/dualcore/teracookie/Automation;->accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 11716
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 11717
    invoke-static {p0, v2, v1}, Lcom/dualcore/teracookie/Automation;->rememberAccountName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 11720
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

    .line 10612
    :try_start_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    .line 10613
    invoke-virtual {p0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    const-wide/16 v1, 0x4b0

    .line 10615
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 10618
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

    .line 5507
    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    const-wide/16 v0, 0x4b0

    .line 5509
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    return-void
.end method

.method public static line(Landroid/content/Context;)I
    .locals 2

    .line 11105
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

    .line 2352
    sget-object v0, Lcom/dualcore/teracookie/Automation;->loadRetryCountThisRound:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_0

    const/4 v0, 0x0

    return v0

    .line 2355
    :cond_0
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    const/4 v0, 0x1

    return v0
.end method

.method public static loadRetryCount()I
    .locals 1

    .line 2381
    sget-object v0, Lcom/dualcore/teracookie/Automation;->loadRetries:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method private static localPart(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x40

    .line 10132
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_0

    const/4 v1, 0x0

    .line 10133
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static log(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 8856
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

    .line 3138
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

.method private static logAliStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V
    .locals 8

    .line 10564
    :try_start_0
    const-string v0, "com.alibaba.aliexpresshd"

    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->readForeignWindow(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 10565
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 10566
    :cond_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    :cond_1
    const/4 v1, 0x0

    if-nez v0, :cond_2

    move v2, v1

    goto :goto_0

    .line 10568
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    .line 10569
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_a

    .line 10572
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v4, v1

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La/A;

    if-eqz v5, :cond_3

    .line 10573
    iget-boolean v6, v5, La/A;->h:Z

    if-nez v6, :cond_4

    goto :goto_1

    .line 10576
    :cond_4
    invoke-static {v5}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 10577
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_5

    goto :goto_1

    .line 10580
    :cond_5
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_6

    invoke-virtual {v5, v1}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x30

    if-lt v6, v7, :cond_6

    invoke-virtual {v5, v1}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x39

    if-gt v6, v7, :cond_6

    goto :goto_1

    .line 10583
    :cond_6
    const-string v6, ".png_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, ".jpg_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7

    goto :goto_1

    .line 10586
    :cond_7
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x24

    if-le v6, v7, :cond_8

    .line 10587
    invoke-virtual {v5, v1, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    :cond_8
    if-lez v4, :cond_9

    .line 10590
    const-string v6, " | "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_9
    const/16 v6, 0x22

    const/16 v7, 0x27

    .line 10592
    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0xa

    const/16 v7, 0x20

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0xd

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    const/16 v5, 0xf

    if-lt v4, v5, :cond_3

    .line 10599
    :cond_a
    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, ""

    if-nez v0, :cond_b

    move-object v0, v1

    goto :goto_2

    :cond_b
    :try_start_1
    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    .line 10600
    :goto_2
    iget-object v4, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    if-nez v4, :cond_c

    goto :goto_3

    :cond_c
    iget-object v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    .line 10601
    :goto_3
    const-string p0, "TBHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "event ali_checkin_step {\"detail\":\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"pkg\":\""

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"window\":\""

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"nodes\":"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ",\"labels\":\""

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "\"}"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    return-void
.end method

.method public static logEarlyCloseProbe(JZ)V
    .locals 2

    .line 5989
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

    .line 7969
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    .line 7970
    const-string v1, ""

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    .line 7974
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    .line 7975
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

    .line 7976
    iget-boolean v5, v4, La/A;->h:Z

    if-eqz v5, :cond_0

    const-string v5, "com.dubox.drive"

    iget-object v6, v4, La/A;->a:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    .line 7979
    :cond_1
    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v5

    .line 7980
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_0

    .line 7983
    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 7984
    sget-object v6, Lcom/dualcore/teracookie/Automation;->PROGRESS:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 7985
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 7986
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

    .line 7989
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

    .line 7994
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

    .line 7997
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "}"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 7994
    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7998
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "spent "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " prog "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7999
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

    .line 8000
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 7998
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->auditAppend(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V
    .locals 6

    .line 8828
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 8830
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 8833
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

    .line 8834
    iget-boolean v4, v3, La/A;->h:Z

    if-eqz v4, :cond_0

    const/4 v4, 0x6

    if-lt v2, v4, :cond_1

    goto :goto_0

    .line 8837
    :cond_1
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    .line 8838
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x28

    if-le v4, v5, :cond_2

    goto :goto_0

    .line 8841
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_3

    .line 8842
    const-string v4, " | "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 8844
    :cond_3
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 8851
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

    .line 6578
    const-string v0, "accounts_done_day"

    const-string v1, ""

    .line 0
    const-string v2, "|"

    const/4 v3, 0x0

    if-eqz p1, :cond_5

    .line 6578
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    .line 6582
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 6583
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v5

    .line 6584
    invoke-interface {v4, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, "accounts_done_today"

    if-nez v6, :cond_1

    .line 6585
    :try_start_1
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6, v0, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 6586
    invoke-interface {v0, v7, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6588
    :cond_1
    invoke-interface {v4, v7, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 6589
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

    .line 6592
    :cond_2
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 6593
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

    .line 6592
    invoke-interface {v1, v7, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 6593
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6597
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0xc7

    if-ne v0, v1, :cond_4

    const/16 v0, 0xc8

    .line 6598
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

    .line 3944
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->watchRequestedAtMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 3946
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    invoke-static {v4, v5}, Lcom/dualcore/teracookie/Automation;->noteAdStartLatency(J)V

    .line 3947
    sput-wide v2, Lcom/dualcore/teracookie/Automation;->watchRequestedAtMs:J

    .line 3949
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    .line 3950
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->adStartForLoadCheck:J

    .line 3956
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->badgeAdStartMs:J

    const/4 v0, 0x0

    .line 3957
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->mbridgePlayableSkipSeenThisAd:Z

    return-void
.end method

.method private static markAliDone(Landroid/content/Context;)V
    .locals 2

    .line 10373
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

    .line 6678
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->roundsToday(Landroid/content/Context;)I

    move-result v1

    .line 6679
    const-string v2, "TBHelper"

    if-gtz v1, :cond_0

    .line 6680
    const-string p0, "event all_accounts_spent_not_recorded {\"reason\":\"no rounds yet today\"}"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 6685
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

    .line 6686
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

    .line 5676
    instance-of v0, p0, Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    .line 5680
    :cond_0
    :try_start_0
    check-cast p0, Landroid/content/Context;

    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 5681
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "reward_progress"

    const-string v1, "200/200"

    .line 5682
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "reward_progress_at"

    .line 5683
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "allowance_done_day"

    .line 5684
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 5685
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static markEmailTried(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 10222
    sget-object p0, Lcom/dualcore/teracookie/Automation;->emailsTriedThisRun:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static markPangleAdSeen()V
    .locals 2

    .line 1397
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/dualcore/teracookie/Automation;->pangleAdSeenAt:J

    return-void
.end method

.method public static markRewardCountdownSeen()V
    .locals 2

    .line 4735
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/dualcore/teracookie/Automation;->countdownSeenAt:J

    return-void
.end method

.method public static markVungleAdSeen()V
    .locals 2

    .line 1377
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/dualcore/teracookie/Automation;->vungleAdSeenAt:J

    return-void
.end method

.method public static markVungleCloseSeen()V
    .locals 2

    .line 1388
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/dualcore/teracookie/Automation;->vungleCloseSeenAt:J

    return-void
.end method

.method static maskEmail(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 7632
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 7635
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x40

    .line 7636
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :cond_7

    const/16 v2, 0x2a

    .line 7637
    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_1

    goto/16 :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 7640
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 7641
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 7642
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v4, 0x1

    if-ge v1, v4, :cond_2

    return-object v0

    :cond_2
    const/16 v0, 0x8

    if-lt v1, v0, :cond_3

    .line 7647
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

    .line 7649
    const-string v5, "***"

    if-lt v1, v0, :cond_4

    .line 7650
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

    .line 7653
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

    .line 7658
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 7660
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

    .line 8415
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 8416
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x14

    if-le v1, v2, :cond_1

    goto :goto_1

    .line 8419
    :cond_1
    array-length v1, p1

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p1, v2

    .line 8420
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

    .line 3158
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Lcom/dualcore/teracookie/AdTimingPolicy;->closeAllowed(JJ)Z

    move-result p0

    return p0
.end method

.method public static mayStartScheduledRun(Landroid/content/Context;)Z
    .locals 4

    .line 10287
    const-string v0, "account_cycle_pending"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    .line 10291
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-nez p0, :cond_1

    return v1

    .line 10299
    :cond_1
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 10301
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 10303
    :cond_2
    const-string v0, "schedule_enabled"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_3

    return v0

    :cond_3
    if-eqz v2, :cond_4

    .line 10307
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

    .line 5533
    const-string v0, "rounds_since_host_restart"

    .line 0
    const-string v1, "event host_periodic_reset {\"rounds\":"

    .line 5533
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    :cond_0
    const/4 v3, 0x0

    .line 5537
    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    const/16 v5, 0x32

    if-ge v4, v5, :cond_1

    .line 5539
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    .line 5542
    :cond_1
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5543
    const-string v0, "TBHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",\"reason\":\"round_count_threshold\",\"memoryMeasured\":false}"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5549
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->forceStopHost(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 5550
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->resetHostTask(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    return-void
.end method

.method private static mergeStageLedgers(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 10021
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/StageLedger;->merge(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static migrateAccount(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 9906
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

    .line 9907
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

    .line 9911
    :cond_0
    :try_start_0
    invoke-static/range {p0 .. p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v15

    if-nez v15, :cond_1

    return-void

    .line 9915
    :cond_1
    invoke-interface {v15}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    move-object/from16 v16, v3

    .line 9916
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v17, v7

    .line 9919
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

    .line 9920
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

    .line 9921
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

    .line 9922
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

    .line 9924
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

    .line 9926
    invoke-static {v8, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 9925
    invoke-interface {v7, v3, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    :cond_4
    move-object/from16 v19, v3

    move-object/from16 v22, v8

    .line 9928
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

    .line 9930
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    invoke-interface {v15, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 9931
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v15, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long v3, v6, v3

    if-lez v3, :cond_5

    .line 9933
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 9935
    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 9936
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

    .line 9937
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

    .line 9938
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

    .line 9939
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

    .line 9941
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

    .line 9942
    invoke-interface {v15, v3, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 9943
    invoke-interface {v15, v8, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 9941
    invoke-static {v3, v8}, Lcom/dualcore/teracookie/Automation;->mergeStageLedgers(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 9944
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_6

    .line 9945
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 9949
    :cond_6
    invoke-interface {v15}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v3

    .line 9950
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

    .line 9951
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

    .line 9952
    invoke-interface {v0, v8}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    .line 9957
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

    .line 9958
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_9

    .line 9959
    const-string v6, "acct_of_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 9960
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 9961
    invoke-interface {v0, v5, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_4

    :cond_a
    move-object/from16 v3, v18

    .line 9964
    invoke-interface {v15, v3, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 9965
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

    .line 9966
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

    .line 9967
    invoke-virtual {v4, v5, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->pipeList(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 9966
    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_b
    move-object/from16 v3, v16

    .line 9969
    invoke-interface {v15, v3, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 9970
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

    .line 9971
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

    .line 9975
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

    .line 9976
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 9978
    :cond_d
    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->pipeList(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 9979
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 9980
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

    .line 9982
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

    .line 9990
    const-string v0, ""

    invoke-interface {p1, p3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 9991
    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz v1, :cond_0

    .line 9992
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    if-eqz p1, :cond_1

    .line 9993
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 9994
    invoke-interface {p0, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 9996
    :cond_1
    invoke-interface {p0, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method private static nameAboveSwitchAccount(Lcom/dualcore/teracookie/RewardAccessibilityService;)Ljava/lang/String;
    .locals 7

    .line 12022
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object p0

    .line 12024
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 12027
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

    .line 12028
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

    .line 12036
    :cond_3
    invoke-virtual {v2}, La/A;->b()I

    move-result v1

    .line 12039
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

    .line 12040
    iget-boolean v4, v3, La/A;->h:Z

    if-nez v4, :cond_5

    goto :goto_1

    .line 12043
    :cond_5
    invoke-virtual {v3}, La/A;->b()I

    move-result v4

    if-lez v4, :cond_4

    if-ge v4, v1, :cond_4

    sub-int v5, v1, v4

    const/16 v6, 0xdc

    if-le v5, v6, :cond_6

    goto :goto_1

    .line 12048
    :cond_6
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 12049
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

    .line 12052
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

    .line 8375
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 8379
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

    .line 8383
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

    .line 2934
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentBadgeService()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2936
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->noteAdCloseDispatched(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static noteAdCloseDispatched(Ljava/lang/Object;)V
    .locals 7

    const-string v0, "event ad_verdict_decided {\"round\":"

    .line 2898
    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v1, :cond_0

    return-void

    .line 2901
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 2902
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->rememberService(Ljava/lang/Object;)V

    .line 2903
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentAdElapsedMs()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gez v5, :cond_1

    .line 2907
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->badgeElapsedMs()J

    move-result-wide v1

    :cond_1
    cmp-long v3, v1, v3

    if-gez v3, :cond_2

    return-void

    .line 2912
    :cond_2
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentAttemptNumber()I

    move-result v3

    .line 2913
    sget-boolean v4, Lcom/dualcore/teracookie/Automation;->usedFallbackCloseLastAd:Z

    invoke-static {v3, v1, v2, v4}, Lcom/dualcore/teracookie/Automation;->adVerdictForWatch(IJZ)I

    move-result v4

    .line 2915
    :try_start_0
    const-string v5, "TBHelper"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2916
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

    .line 2919
    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->adVerdictLabel(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\"}"

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2915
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

    .line 3257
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

    .line 3023
    sget v0, Lcom/dualcore/teracookie/Automation;->adsThisRound:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/dualcore/teracookie/Automation;->adsThisRound:I

    const/4 v0, 0x0

    .line 3027
    sput v0, Lcom/dualcore/teracookie/Automation;->consecutiveEntryFailures:I

    .line 3028
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->usedFallbackCloseLastAd:Z

    .line 3030
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->hideAdFamilyLabel()V

    return-void
.end method

.method public static noteAdWatchFailed(Ljava/lang/Object;)V
    .locals 3

    const-string v0, "event ad_verdict_decided {\"round\":"

    .line 2946
    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v1, :cond_0

    return-void

    .line 2949
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 2950
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->rememberService(Ljava/lang/Object;)V

    .line 2952
    :try_start_0
    const-string v1, "TBHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2953
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->lastRound(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ",\"attempt\":"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p0, Lcom/dualcore/teracookie/Automation;->adsThisRound:I

    const/4 v0, 0x1

    .line 2954
    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ",\"verdict\":\"fail\"}"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2952
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static noteAdvancePageTap()V
    .locals 2

    .line 1121
    sget v0, Lcom/dualcore/teracookie/Automation;->advancePageTaps:I

    const/16 v1, 0x3e8

    if-ge v0, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 1122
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

    .line 3096
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->usedFallbackCloseLastAd:Z

    return-void
.end method

.method public static noteGoldExchangeCatalogueSeen()Z
    .locals 3

    .line 592
    sget-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCatalogueSeenThisRound:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    .line 595
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCatalogueSeenThisRound:Z

    .line 596
    const-string v1, "TBHelper"

    const-string v2, "event benefits_page_absent_gold_catalogue {}"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public static notePromoBannerOnly()V
    .locals 2

    .line 3002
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

    .line 2430
    sget-object v0, Lcom/dualcore/teracookie/Automation;->promoCountThisAttempt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    return-void
.end method

.method public static noteStoreForceStopped()V
    .locals 2

    .line 3678
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/dualcore/teracookie/Automation;->storeKilledAtMs:J

    return-void
.end method

.method public static noteWatchRequested()V
    .locals 2

    .line 3266
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/dualcore/teracookie/Automation;->watchRequestedAtMs:J

    return-void
.end method

.method public static ok(Landroid/content/Context;)I
    .locals 2

    .line 11117
    const-string v0, "tj_ok"

    const v1, -0x821c3d

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static onAccent(Landroid/content/Context;)I
    .locals 2

    .line 11115
    const-string v0, "tj_on_accent"

    const v1, -0xe8ede1

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static onDailyRewardDone(Ljava/lang/Object;)Z
    .locals 6

    .line 7692
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 7695
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 7696
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 7697
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->isMultiAccountEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    .line 7700
    :cond_2
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->cycleCount(Landroid/content/Context;)I

    move-result v0

    const/16 v2, 0xc

    .line 7701
    const-string v3, "TBHelper"

    if-lt v0, v2, :cond_4

    .line 7705
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->roundsToday(Landroid/content/Context;)I

    move-result v2

    .line 7706
    const-string v4, "}"

    if-gtz v2, :cond_3

    .line 7707
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->resetCycleCount(Landroid/content/Context;)V

    .line 7709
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

    .line 7713
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "event account_cycle_limit {\"cycles\":"

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 7721
    :cond_4
    :goto_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->allAccountsSpentToday(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 7722
    const-string p0, "event account_cycle_all_spent {}"

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 7728
    :cond_5
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->accountIdFromNodes(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    .line 7729
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 7730
    const-string v1, "account_id"

    const-string v2, ""

    invoke-static {p0, v1, v2}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 7731
    :cond_6
    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->resolveAccountKey(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 7734
    :goto_1
    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->markAccountDone(Landroid/content/Context;Ljava/lang/String;)Z

    .line 7737
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->progressForToday(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/dualcore/teracookie/Automation;->recordStageProgress(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 7738
    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->calibrateCountToStages(Landroid/content/Context;Ljava/lang/String;)V

    .line 7740
    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->logSpentSnapshot(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    .line 7741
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

    .line 7745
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

    .line 259
    invoke-static {v14}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v13

    .line 261
    :cond_1
    :try_start_0
    invoke-static {v14}, Lcom/dualcore/teracookie/Automation;->isMultiAccountEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    return v13

    .line 264
    :cond_2
    invoke-static {v14}, Lcom/dualcore/teracookie/Automation;->cycleCount(Landroid/content/Context;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v5, 0xc

    .line 265
    const-string v15, "}"

    if-lt v0, v5, :cond_4

    .line 270
    :try_start_1
    invoke-static {v14}, Lcom/dualcore/teracookie/Automation;->roundsToday(Landroid/content/Context;)I

    move-result v5

    if-gtz v5, :cond_3

    .line 272
    invoke-static {v14}, Lcom/dualcore/teracookie/Automation;->resetCycleCount(Landroid/content/Context;)V

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move v6, v13

    goto :goto_0

    .line 278
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v13

    :cond_4
    move v6, v0

    .line 283
    :goto_0
    invoke-virtual {v14}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->accountIdFromNodes(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    .line 284
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 285
    const-string v0, "account_id"

    const-string v3, ""

    invoke-static {v14, v0, v3}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 286
    :cond_5
    invoke-static {v14, v0}, Lcom/dualcore/teracookie/Automation;->resolveAccountKey(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object v5, v0

    if-eqz p1, :cond_7

    .line 290
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_2

    :cond_6
    move-object/from16 v0, p1

    goto :goto_3

    .line 291
    :cond_7
    :goto_2
    invoke-static {v14}, Lcom/dualcore/teracookie/Automation;->progressForToday(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 293
    :goto_3
    invoke-static {v13, v0, v13}, Lcom/dualcore/teracookie/Automation;->spentReason(ZLjava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 303
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->benefitEntryFailures()I

    move-result v3

    const/4 v4, 0x3

    const/16 v16, 0x1

    if-lt v3, v4, :cond_8

    move/from16 v3, v16

    goto :goto_4

    :cond_8
    move v3, v13

    .line 304
    :goto_4
    invoke-static {v14, v5}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    .line 305
    invoke-static {v14}, Lcom/dualcore/teracookie/Automation;->countClaimedTiersOnScreen(Lcom/dualcore/teracookie/RewardAccessibilityService;)I

    move-result v13

    move-object/from16 p0, v0

    .line 306
    invoke-static {v14}, Lcom/dualcore/teracookie/Automation;->hasLiveProgressCounterOnScreen(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    move-object/from16 v17, v10

    .line 308
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->benefitEntryFailures()I

    move-result v10

    .line 307
    invoke-static {v4, v13, v0, v10}, Lcom/dualcore/teracookie/Automation;->isCompletedByClaimedTiers(IIZI)Z

    move-result v10
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    move-object/from16 v18, v8

    const-string v8, "claimed_tiers"

    move-object/from16 p1, v8

    const/16 v8, 0xc8

    if-eqz v10, :cond_9

    .line 315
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

    :cond_9
    if-eqz v3, :cond_a

    if-lt v4, v8, :cond_a

    if-nez v0, :cond_a

    .line 322
    const-string v0, "daily_reward_done"

    move-object v10, v0

    :goto_5
    const/4 v13, 0x0

    goto :goto_6

    :cond_a
    move-object/from16 v10, p0

    move v13, v3

    :goto_6
    if-eqz v13, :cond_b

    .line 330
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\",\"entryFailures\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 332
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->benefitEntryFailures()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",\"reason\":\"benefits page withheld\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 330
    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    invoke-static {v14}, Lcom/dualcore/teracookie/Automation;->showProgressUnavailable(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    .line 339
    :cond_b
    invoke-static {v14}, Lcom/dualcore/teracookie/Automation;->allAccountsSpentToday(Landroid/content/Context;)Z

    move-result v4

    .line 340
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

    .line 338
    invoke-static/range {v0 .. v6}, Lcom/dualcore/teracookie/Automation;->shouldSwitchAccountOnEnd(Ljava/lang/String;ZIIZII)Z

    move-result v0
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    const-string v1, ",\"cycles\":"

    const-string v2, ",\"entryFailures\":"

    const-string v3, "\",\"failures\":"

    if-nez v0, :cond_c

    .line 341
    :try_start_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 344
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->benefitEntryFailures()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 341
    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0

    .line 348
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 351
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

    .line 348
    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v13, :cond_d

    .line 385
    const-string v0, "not_spent"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_7

    :cond_d
    const/16 v16, 0x0

    :goto_7
    if-eqz v16, :cond_e

    move-object/from16 v0, v20

    .line 387
    invoke-static {v0, v8}, Lcom/dualcore/teracookie/Automation;->markAccountDone(Landroid/content/Context;Ljava/lang/String;)Z

    goto :goto_8

    :cond_e
    move-object/from16 v0, v20

    .line 389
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

    .line 393
    :goto_8
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->progressForToday(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v8, v1}, Lcom/dualcore/teracookie/Automation;->recordStageProgress(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 394
    invoke-static {v0, v8}, Lcom/dualcore/teracookie/Automation;->calibrateCountToStages(Landroid/content/Context;Ljava/lang/String;)V

    if-eqz v16, :cond_f

    move-object/from16 v1, p1

    .line 395
    invoke-virtual {v1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 396
    invoke-static {v0, v8}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0xc8

    if-ge v1, v2, :cond_f

    .line 397
    invoke-static {v0, v8, v2}, Lcom/dualcore/teracookie/Automation;->setAccountRounds(Landroid/content/Context;Ljava/lang/String;I)V

    .line 399
    :cond_f
    invoke-static {v0, v8}, Lcom/dualcore/teracookie/Automation;->logSpentSnapshot(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    .line 400
    invoke-static {v0, v14, v8}, Lcom/dualcore/teracookie/Automation;->performAccountSwitch(Lcom/dualcore/teracookie/RewardAccessibilityService;ILjava/lang/String;)Z

    move-result v0
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0

    return v0

    .line 402
    :catch_0
    const-string v0, "event account_handover_failed {}"

    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0
.end method

.method public static onRunFinished(Landroid/content/Context;I)Z
    .locals 4

    .line 689
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const-string v1, "TBHelper"

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 690
    const-string p0, "event stopped_run_no_followup {}"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 693
    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->dailyGoalsMet(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 694
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->clearRetries(Landroid/content/Context;)V

    .line 696
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/dualcore/teracookie/MainActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v0, 0x34000000

    .line 697
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 700
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 701
    const-string p0, "event daily_complete_return_home {}"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 703
    const-string p1, "daily_complete_return_failed"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return v2

    :cond_1
    if-lez p1, :cond_2

    .line 707
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->clearRetries(Landroid/content/Context;)V

    .line 711
    :cond_2
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->bookOwedRounds(Landroid/content/Context;I)Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_3

    return v3

    .line 724
    :cond_3
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->cycleRunPending(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 725
    const-string p0, "event retry_skipped_for_cycle_run {}"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 740
    :cond_4
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->rememberedAccount(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_5

    return v2

    .line 744
    :cond_5
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->allAccountsSpentToday(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 745
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->allowanceDoneToday(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 746
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->bookOwedRounds(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_6

    return v3

    :cond_6
    if-lez p1, :cond_7

    return v2

    .line 753
    :cond_7
    invoke-static {p0, v2}, Lcom/dualcore/teracookie/Automation;->scheduleRetry(Landroid/content/Context;I)Z

    move-result p0

    return p0
.end method

.method public static openBenefitFromGiftCard(Ljava/lang/Object;)Z
    .locals 30

    move-object/from16 v0, p0

    .line 1718
    instance-of v1, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 1721
    :cond_0
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 1722
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->rememberService(Ljava/lang/Object;)V

    .line 1723
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x2710

    add-long/2addr v5, v3

    .line 1730
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v1

    .line 1731
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result v7

    const-wide/16 v8, 0x0

    move v10, v2

    .line 1732
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    cmp-long v11, v11, v5

    const-string v12, "}"

    const-string v13, "TBHelper"

    if-gez v11, :cond_28

    .line 1733
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v11

    if-eqz v11, :cond_27

    .line 1734
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_1

    goto/16 :goto_16

    .line 1738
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

    .line 1740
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

    .line 1741
    iget-boolean v9, v8, La/A;->h:Z

    if-eqz v9, :cond_6

    iget-object v9, v8, La/A;->a:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3

    goto :goto_2

    .line 1744
    :cond_3
    invoke-static {v8}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    move/from16 v25, v10

    .line 1745
    const-string v10, "\uae30\ud504\ud2b8\uce74\ub4dc"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4

    const-string v10, "gift card"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 1746
    :cond_4
    invoke-virtual {v8}, La/A;->a()I

    move-result v9

    .line 1747
    invoke-virtual {v8}, La/A;->b()I

    move-result v10

    if-lez v9, :cond_5

    mul-int/lit8 v26, v1, 0x28

    move-object/from16 v27, v8

    .line 1753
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

    .line 1760
    :cond_8
    invoke-virtual {v8}, La/A;->a()I

    move-result v9

    :goto_4
    if-nez v8, :cond_9

    const/4 v10, 0x0

    goto :goto_5

    .line 1761
    :cond_9
    invoke-virtual {v8}, La/A;->b()I

    move-result v10

    :goto_5
    if-lez v9, :cond_12

    if-gtz v10, :cond_a

    goto/16 :goto_9

    .line 1773
    :cond_a
    invoke-static {v0, v8}, Lcom/dualcore/teracookie/Automation;->tapNodeOrBlind(Lcom/dualcore/teracookie/RewardAccessibilityService;La/A;)Z

    move-result v8

    .line 1774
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

    .line 1782
    :cond_b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 1786
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v10, 0xbb8

    add-long/2addr v4, v10

    .line 1787
    :cond_c
    :goto_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    cmp-long v1, v10, v4

    if-gez v1, :cond_11

    const-wide/16 v10, 0xfa

    .line 1788
    invoke-static {v10, v11}, Lcom/dualcore/teracookie/Automation;->sleepBriefly(J)V

    .line 1789
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_d

    goto :goto_6

    .line 1794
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

    .line 1795
    iget-boolean v11, v10, La/A;->h:Z

    if-eqz v11, :cond_e

    iget-object v11, v10, La/A;->a:Ljava/lang/String;

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_f

    goto :goto_7

    .line 1798
    :cond_f
    iget-object v11, v10, La/A;->c:Ljava/lang/String;

    if-nez v11, :cond_10

    move-object/from16 v11, v19

    goto :goto_8

    :cond_10
    iget-object v11, v10, La/A;->c:Ljava/lang/String;

    .line 1799
    :goto_8
    invoke-static {v10}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 1800
    invoke-virtual {v11, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_11

    invoke-virtual {v11, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_11

    .line 1801
    invoke-virtual {v11, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_11

    .line 1802
    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_11

    .line 1803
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

    .line 1832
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

    .line 1833
    iget-boolean v1, v11, La/A;->h:Z

    if-eqz v1, :cond_1e

    iget-object v1, v11, La/A;->a:Ljava/lang/String;

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    goto/16 :goto_13

    .line 1836
    :cond_14
    iget-object v1, v11, La/A;->c:Ljava/lang/String;

    if-nez v1, :cond_15

    move-object/from16 v1, v19

    goto :goto_c

    :cond_15
    iget-object v1, v11, La/A;->c:Ljava/lang/String;

    .line 1837
    :goto_c
    invoke-static {v11}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v26

    move-object/from16 v27, v6

    invoke-virtual/range {v26 .. v26}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v26, v5

    .line 1838
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 1839
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v28

    move-object/from16 v29, v13

    const-string v13, "watch video"

    if-nez v28, :cond_17

    .line 1840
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

    .line 1841
    invoke-virtual {v6, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_19

    .line 1842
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

    .line 1843
    :goto_10
    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1b

    invoke-virtual {v1, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1b

    .line 1844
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

    .line 1851
    invoke-virtual {v11}, La/A;->b()I

    move-result v1

    mul-int/lit8 v5, v7, 0x14

    div-int/lit8 v5, v5, 0x64

    if-lt v1, v5, :cond_1f

    .line 1852
    invoke-virtual {v11}, La/A;->b()I

    move-result v1

    mul-int/lit8 v5, v7, 0x46

    div-int/lit8 v5, v5, 0x64

    if-gt v1, v5, :cond_1f

    if-eqz v9, :cond_1d

    .line 1853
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

    .line 1864
    invoke-virtual {v8}, La/A;->a()I

    move-result v1

    .line 1865
    invoke-virtual {v8}, La/A;->b()I

    move-result v2

    .line 1866
    invoke-static {v0, v8}, Lcom/dualcore/teracookie/Automation;->tapNodeOrBlind(Lcom/dualcore/teracookie/RewardAccessibilityService;La/A;)Z

    move-result v0

    .line 1867
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "event gift_card_watch_tapped {\"centerX\":"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",\"resourceId\":\""

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1871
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

    .line 1867
    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_22
    move-object/from16 v2, v29

    const-wide/16 v5, 0x5dc

    .line 1875
    const-string v1, "event gift_card_leftmost_coin_tapped {\"centerX\":"

    if-eqz v9, :cond_23

    if-eqz v25, :cond_23

    .line 1880
    invoke-virtual {v9}, La/A;->a()I

    move-result v3

    .line 1881
    invoke-virtual {v9}, La/A;->b()I

    move-result v8

    mul-int/lit8 v9, v24, 0x3f

    div-int/lit16 v9, v9, 0x3e8

    sub-int/2addr v8, v9

    const/4 v9, 0x1

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 1882
    invoke-virtual {v0, v3, v8}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v9

    .line 1883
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

    .line 1890
    invoke-static {v5, v6}, Lcom/dualcore/teracookie/Automation;->sleepBriefly(J)V

    const/4 v0, 0x1

    return v0

    :cond_23
    if-eqz v10, :cond_24

    if-eqz v25, :cond_24

    .line 1896
    invoke-virtual {v10}, La/A;->a()I

    move-result v1

    .line 1897
    invoke-virtual {v10}, La/A;->b()I

    move-result v3

    .line 1898
    invoke-static {v0, v10}, Lcom/dualcore/teracookie/Automation;->tapNodeOrBlind(Lcom/dualcore/teracookie/RewardAccessibilityService;La/A;)Z

    move-result v0

    .line 1899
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

    .line 1906
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long v8, v8, v22

    const-wide/16 v10, 0x1770

    cmp-long v3, v8, v10

    if-ltz v3, :cond_25

    move/from16 v3, v24

    mul-int/lit16 v8, v3, 0x8f

    .line 1911
    div-int/lit16 v8, v8, 0x3e8

    mul-int/lit16 v9, v3, 0x37f

    .line 1912
    div-int/lit16 v9, v9, 0x3e8

    .line 1913
    invoke-virtual {v0, v8, v9}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v10

    .line 1914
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

    .line 1920
    invoke-static {v5, v6}, Lcom/dualcore/teracookie/Automation;->sleepBriefly(J)V

    const/4 v0, 0x1

    return v0

    :cond_25
    move/from16 v3, v24

    :cond_26
    const-wide/16 v1, 0x1f4

    .line 1924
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

    .line 1735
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

    .line 1926
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "event gift_card_entry_timeout {\"elapsedMs\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1928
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

    .line 1926
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0
.end method

.method public static openDailyBenefitPanelFromHome(Ljava/lang/Object;)Z
    .locals 8

    .line 6112
    sget-boolean v0, Lcom/dualcore/teracookie/Automation;->chestTappedThisRound:Z

    const/4 v1, 0x0

    if-nez v0, :cond_f

    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 6115
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 6117
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 6118
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_5

    .line 6121
    :cond_1
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->isDailyBenefitPanel(Ljava/util/List;)Z

    move-result v2

    if-nez v2, :cond_e

    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->benefitsPanelVisible(Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_5

    .line 6124
    :cond_2
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->homeMarkersVisible(Ljava/util/List;)Z

    move-result v2

    if-nez v2, :cond_3

    return v1

    :cond_3
    const/4 v2, 0x1

    .line 6127
    sput-boolean v2, Lcom/dualcore/teracookie/Automation;->chestTappedThisRound:Z

    .line 6135
    const-string v3, "none"

    .line 6136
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

    .line 6137
    iget-object v6, v5, La/A;->c:Ljava/lang/String;

    if-nez v6, :cond_5

    goto :goto_0

    .line 6140
    :cond_5
    iget-object v6, v5, La/A;->c:Ljava/lang/String;

    .line 6141
    const-string v7, "/bonus_bag"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_6

    const-string v7, "/treasure_chest"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 6147
    :cond_6
    invoke-virtual {v5}, La/A;->a()I

    move-result v4

    .line 6148
    invoke-virtual {v5}, La/A;->b()I

    move-result v6

    if-lez v4, :cond_b

    if-gtz v6, :cond_7

    goto :goto_3

    .line 6160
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

    .line 6163
    invoke-static {v0, v4, v6, v2}, Lcom/dualcore/teracookie/Automation;->closeSitsNear(Ljava/util/List;III)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 6165
    div-int/lit8 v0, v2, 0x4

    sub-int v0, v4, v0

    .line 6166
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

    .line 6172
    :cond_a
    :goto_2
    invoke-virtual {p0, v4, v6}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v0

    .line 6173
    const-string v3, "resource_id"

    goto :goto_4

    :cond_b
    :goto_3
    move v0, v1

    :goto_4
    if-nez v0, :cond_c

    .line 6179
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v0

    .line 6180
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result v2

    mul-int/lit16 v0, v0, 0x35d

    .line 6181
    div-int/lit16 v0, v0, 0x3e8

    mul-int/lit16 v2, v2, 0x294

    div-int/lit16 v2, v2, 0x3e8

    invoke-virtual {p0, v0, v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v0

    .line 6183
    const-string v3, "permille"

    .line 6185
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

    .line 6188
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

    .line 6185
    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_d

    const-wide/16 v2, 0x9c4

    .line 6190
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

    .line 6194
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

    .line 6031
    const-string v0, "TBHelper"

    .line 0
    const-string v1, "event gold_centre_menu_opened {\"dispatchAccepted\":"

    const-string v2, "event gold_centre_avatar_tapped {\"dispatchAccepted\":"

    .line 6031
    sget-boolean v3, Lcom/dualcore/teracookie/Automation;->goldMenuOpenedThisRound:Z

    const/4 v4, 0x0

    if-nez v3, :cond_8

    instance-of v3, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v3, :cond_0

    goto/16 :goto_1

    .line 6034
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 6036
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 6037
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto/16 :goto_0

    .line 6040
    :cond_1
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->benefitsPanelVisible(Ljava/util/List;)Z

    move-result v5

    if-eqz v5, :cond_2

    return v4

    .line 6043
    :cond_2
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->homeMarkersVisible(Ljava/util/List;)Z

    move-result v3

    if-nez v3, :cond_3

    return v4

    :cond_3
    const/4 v3, 0x1

    .line 6046
    sput-boolean v3, Lcom/dualcore/teracookie/Automation;->goldMenuOpenedThisRound:Z

    .line 6052
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v3

    .line 6053
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result v5

    mul-int/lit8 v6, v3, 0x4f

    .line 6054
    div-int/lit16 v6, v6, 0x3e8

    mul-int/lit8 v7, v5, 0x3e

    div-int/lit16 v7, v7, 0x3e8

    invoke-virtual {p0, v6, v7}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v6

    .line 6056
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

    .line 6062
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    .line 6066
    const-string v2, "Gold \uc13c\ud130"

    invoke-static {p0, v2, v4}, Lcom/dualcore/teracookie/Automation;->tapLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_5

    mul-int/lit16 v3, v3, 0x11a

    .line 6071
    div-int/lit16 v3, v3, 0x3e8

    mul-int/lit16 v5, v5, 0x2cc

    div-int/lit16 v5, v5, 0x3e8

    invoke-virtual {p0, v3, v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v2

    .line 6074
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

    .line 6077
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

    .line 6081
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

    .line 932
    const-string p0, "nothing owed"

    return-object p0

    :cond_0
    if-eqz p1, :cond_1

    .line 935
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

    .line 941
    const-string p0, "daily follow-up limit"

    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0

    .line 938
    :cond_4
    :goto_0
    const-string p0, "allowance spent"

    return-object p0
.end method

.method private static pangleDiagnosticDue()Z
    .locals 6

    .line 1106
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1107
    sget-wide v2, Lcom/dualcore/teracookie/Automation;->lastAdvanceDiagnosticAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    const/4 v0, 0x0

    return v0

    .line 1110
    :cond_0
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->lastAdvanceDiagnosticAt:J

    const/4 v0, 0x1

    return v0
.end method

.method private static parseGold(Ljava/lang/String;)J
    .locals 4

    const-wide/16 v0, 0x0

    if-eqz p0, :cond_1

    .line 10794
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 10798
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

    .line 5796
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 5798
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :goto_0
    return-void
.end method

.method private static performAccountSwitch(Lcom/dualcore/teracookie/RewardAccessibilityService;ILjava/lang/String;)Z
    .locals 1

    .line 7873
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->beginPreparation(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 7875
    :cond_0
    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/dualcore/teracookie/Automation;->switchAccountsWhileRunning(Lcom/dualcore/teracookie/RewardAccessibilityService;ILjava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7877
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->endPreparation()V

    return p0

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->endPreparation()V

    .line 7878
    throw p0
.end method

.method private static pipeList(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 10001
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    if-eqz p0, :cond_1

    .line 10003
    const-string v1, "\\|"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    .line 10004
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    .line 10005
    invoke-virtual {v0, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 10009
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 10010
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

    .line 10011
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 10013
    :cond_2
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_3

    .line 10014
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 10016
    :cond_3
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 12104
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

.method public static prepareRun(Ljava/lang/Object;)V
    .locals 1

    .line 7858
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v0, :cond_0

    return-void

    .line 7859
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 7860
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->beginPreparation(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 7862
    :cond_1
    :try_start_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->identifyAccount(Ljava/lang/Object;)V

    .line 7863
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    .line 7867
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->endPreparation()V

    return-void

    .line 7864
    :cond_2
    :try_start_1
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetEmailsTried()V

    .line 7865
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->runAliCheckin(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 7867
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->endPreparation()V

    return-void

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->endPreparation()V

    .line 7868
    throw p0
.end method

.method public static preparingRun()Z
    .locals 1

    .line 7820
    sget-object v0, Lcom/dualcore/teracookie/Automation;->preparationWorker:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static progressForToday(Landroid/content/Context;)Ljava/lang/String;
    .locals 7

    .line 6840
    const-string v0, ""

    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    .line 6844
    :cond_0
    const-string v1, "reward_progress"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 6845
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 6848
    :cond_1
    const-string v2, "reward_progress_at"

    const-wide/16 v3, 0x0

    invoke-interface {p0, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v5

    cmp-long p0, v5, v3

    if-lez p0, :cond_3

    .line 6849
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

    .line 2420
    sget v0, Lcom/dualcore/teracookie/Automation;->promoRoundSeen:I

    const/4 v1, 0x0

    if-ne p0, v0, :cond_0

    sget v0, Lcom/dualcore/teracookie/Automation;->promoAttemptSeen:I

    if-eq p1, v0, :cond_1

    .line 2421
    :cond_0
    sput p0, Lcom/dualcore/teracookie/Automation;->promoRoundSeen:I

    .line 2422
    sput p1, Lcom/dualcore/teracookie/Automation;->promoAttemptSeen:I

    .line 2423
    sget-object p0, Lcom/dualcore/teracookie/Automation;->promoCountThisAttempt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 2425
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

    .line 2454
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 2457
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 2459
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_8

    .line 2460
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_3

    .line 2464
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/AdCountdownProbe;->fromSnapshot(Ljava/util/List;)I

    move-result v0

    const/4 v2, 0x1

    if-ltz v0, :cond_2

    return v2

    .line 2467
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

    .line 2471
    :cond_4
    iget-object v3, v0, La/A;->c:Ljava/lang/String;

    if-nez v3, :cond_5

    const-string v3, ""

    goto :goto_1

    :cond_5
    iget-object v3, v0, La/A;->c:Ljava/lang/String;

    .line 2472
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

    .line 2473
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_2

    .line 2476
    :cond_6
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v0

    .line 2477
    const-string v3, "\uc218\ub839 \uc131\uacf5"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "\uc601\uc0c1 \uacc4\uc18d \ubcf4\uae30"

    .line 2478
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "\ubcf4\uc0c1 \uc9c0\uae09"

    .line 2479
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

    .line 12138
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 12139
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    int-to-float p2, p2

    .line 12140
    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    if-eqz p3, :cond_0

    .line 12141
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->text(Landroid/content/Context;)I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->dim(Landroid/content/Context;)I

    move-result p0

    :goto_0
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p0, 0x11

    .line 12142
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    if-eqz p3, :cond_1

    .line 12143
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_1
    return-object v0
.end method

.method private static readAccountId(Lcom/dualcore/teracookie/RewardAccessibilityService;I)Z
    .locals 9

    .line 7407
    const-string v0, "account_id"

    const-string v1, ""

    const-string v2, "account_order"

    const-string v3, "|"

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, p1, :cond_6

    .line 7408
    :try_start_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v6

    if-eqz v6, :cond_0

    return v4

    .line 7409
    :cond_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v6

    invoke-static {v6}, Lcom/dualcore/teracookie/Automation;->accountIdFromNodes(Ljava/util/List;)Ljava/lang/String;

    move-result-object v6

    .line 7410
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v7

    if-eqz v7, :cond_1

    return v4

    .line 7411
    :cond_1
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_5

    .line 7420
    invoke-static {p0, v6}, Lcom/dualcore/teracookie/Automation;->resolveAccountKey(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 7421
    sput-object p1, Lcom/dualcore/teracookie/Automation;->verifiedAccount:Ljava/lang/String;

    .line 7422
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 7423
    invoke-interface {v5, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 7424
    invoke-interface {v5, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 7425
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 7426
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 7427
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_2

    move-object v7, v3

    :cond_2
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 7429
    :cond_3
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 7432
    const-string v1, "reward_progress"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "reward_progress_at"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 7434
    :cond_4
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 7435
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

    .line 7438
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 7435
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7442
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->ensureAccountName(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v3

    :cond_5
    const-wide/16 v6, 0x384

    .line 7445
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 7448
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :catch_1
    :cond_6
    return v4
.end method

.method private static readAndRememberEmail(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 11943
    const-string v0, "nickname"

    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->tapResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "event account_email_not_found {\"account\":\""

    const-string v2, "TBHelper"

    if-nez v0, :cond_0

    .line 11944
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"reason\":\"nickname_not_tapped\"}"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 11948
    :cond_0
    const-string v0, "tv_email"

    const-wide/16 v3, 0x2710

    invoke-static {p0, v0, v3, v4}, Lcom/dualcore/teracookie/Automation;->awaitResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    move-result v0

    if-nez v0, :cond_1

    .line 11949
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"reason\":\"email_not_visible\"}"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 11953
    :cond_1
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->accountEmailFromNodes(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    .line 11954
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 11955
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"reason\":\"email_empty\"}"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 11959
    :cond_2
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 11960
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 11961
    invoke-static {p0, v1, p1}, Lcom/dualcore/teracookie/Automation;->migrateAccount(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 11963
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

    .line 11964
    invoke-interface {v3, v4, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "email_of_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 11965
    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "email_shown_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 11970
    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 11971
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 11975
    invoke-static {p0, p1, v0}, Lcom/dualcore/teracookie/Automation;->rememberEmailAtStorage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 11983
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v3, "event account_email_read {\"account\":\""

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\",\"email\":\""

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\",\"migratedFrom\":\""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11985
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

    .line 11983
    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static readOpeningWindow(Lcom/dualcore/teracookie/RewardAccessibilityService;)Ljava/util/List;
    .locals 7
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

    .line 7824
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    .line 7825
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return-object v2

    .line 7826
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    .line 7828
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    const-wide/16 v5, 0x1770

    add-long/2addr v3, v5

    .line 7829
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    cmp-long v1, v5, v3

    if-gez v1, :cond_3

    const-wide/16 v0, 0x1f4

    .line 7831
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 7836
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-object v2

    .line 7837
    :cond_2
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    .line 7833
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return-object v2

    .line 7839
    :cond_3
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v1

    if-eqz v1, :cond_4

    return-object v2

    .line 7840
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    return-object v0

    .line 7841
    :cond_5
    iget-wide v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->q:J

    sput-wide v0, Lcom/dualcore/teracookie/Automation;->unreadableRun:J

    .line 7842
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetBenefitEntryFailures()V

    .line 7843
    const-string p0, "TBHelper"

    const-string v0, "event opening_window_unreadable {}"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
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

    .line 9432
    const-string v0, "com.google.android.gms"

    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->readForeignWindow(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 9433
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

    .line 9439
    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 9444
    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->readForeignWindow(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 9445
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

    .line 9441
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :cond_2
    :goto_2
    if-lez v2, :cond_3

    .line 9453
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

    .line 7187
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    if-nez p2, :cond_0

    goto/16 :goto_2

    .line 7190
    :cond_0
    sget-object v0, Lcom/dualcore/teracookie/Automation;->PROGRESS:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p2

    .line 7191
    invoke-virtual {p2}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 7197
    :try_start_0
    invoke-virtual {p2, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    .line 7198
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

    .line 7209
    :cond_2
    :try_start_1
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-nez p0, :cond_3

    return-void

    .line 7213
    :cond_3
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->stageLedgerKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 7214
    const-string v3, ""

    invoke-interface {p0, p1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 7216
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 7217
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const/16 v6, 0x3a

    const/16 v7, 0x7c

    if-nez v5, :cond_8

    .line 7218
    const-string v5, "\\|"

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v5, v3

    const/4 v8, 0x0

    move v9, v8

    :goto_0
    if-ge v9, v5, :cond_8

    aget-object v10, v3, v9

    .line 7219
    const-string v11, ":"

    invoke-virtual {v10, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    .line 7220
    array-length v11, v10
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    if-eq v11, v2, :cond_4

    goto :goto_1

    .line 7226
    :cond_4
    :try_start_2
    aget-object v11, v10, v8

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    .line 7227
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

    .line 7237
    :cond_5
    :try_start_3
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v12

    if-lez v12, :cond_6

    .line 7238
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 7240
    :cond_6
    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :catch_0
    :cond_7
    :goto_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 7243
    :cond_8
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_9

    .line 7244
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 7246
    :cond_9
    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 7247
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

    .line 5610
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->resetHostTask(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 5618
    invoke-static {v1, v0, v2}, Lcom/dualcore/teracookie/TimeoutRecoveryPolicy;->shouldEscalateAfterCleanHome(ZZZ)Z

    move-result v1

    const-string v2, "TBHelper"

    if-eqz v1, :cond_0

    .line 5619
    const-string v0, "event timeout_recovery_force_stop_started {\"reason\":\"home_not_confirmed\",\"expiredAd\":true}"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5622
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->forceStopHost(Ljava/lang/Object;)Z

    move-result v0

    .line 5624
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "event timeout_recovery_force_stop_result {\"homeReady\":"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",\"alreadyEscalated\":true}"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5628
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

    .line 3436
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-eqz v0, :cond_0

    .line 3437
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

    .line 9226
    :try_start_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostForeground(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_0

    return v1

    .line 9230
    :cond_0
    const-string v2, "com.dubox.drive"

    const-wide/16 v3, 0x2ee0

    invoke-static {p0, v2, v3, v4}, Lcom/dualcore/teracookie/Automation;->awaitPackage(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    move-result p0

    .line 9231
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

    .line 9235
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v1
.end method

.method public static rememberAccount(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 6543
    const-string v0, "account_id"

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 6547
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 6548
    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 6549
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 6550
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 6553
    const-string p1, "reward_progress"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "reward_progress_at"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 6555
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

    .line 11737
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

    .line 11741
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

    .line 11742
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 11743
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

    .line 10882
    const-string v0, "account_order"

    .line 0
    const-string v1, "|"

    const-string v2, "prog_"

    const-string v3, "gold_"

    .line 10882
    instance-of v4, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v4, :cond_0

    return-void

    .line 10885
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 10886
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->accountIdFromNodes(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4

    .line 10887
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    sget-object v4, Lcom/dualcore/teracookie/Automation;->verifiedAccount:Ljava/lang/String;

    goto :goto_0

    :cond_1
    invoke-static {p0, v4}, Lcom/dualcore/teracookie/Automation;->resolveAccountKey(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 10888
    :goto_0
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    return-void

    .line 10890
    :cond_2
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 10891
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 10892
    const-string v7, "account_id"

    invoke-interface {v6, v7, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    if-eqz p1, :cond_3

    .line 10893
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_3

    .line 10894
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v6, v3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 10899
    :cond_3
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->latestProgress(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 10900
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    .line 10901
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v6, p1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 10904
    :cond_4
    const-string p0, ""

    invoke-interface {v5, v0, p0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 10905
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 10906
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    move-object p0, v1

    :cond_5
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v6, v0, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 10908
    :cond_6
    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static rememberAccountSnapshotSafe(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 6

    .line 10779
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v0, :cond_0

    return-void

    .line 10782
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 10783
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->registerService(Ljava/lang/Object;)V

    .line 10784
    instance-of v0, p1, Ljava/lang/String;

    const-string v1, ""

    if-eqz v0, :cond_1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    move-object p1, v1

    .line 10785
    :goto_0
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->parseGold(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_2

    const-string v0, "0"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    move-object v1, p1

    .line 10786
    :goto_1
    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->rememberAccountSnapshot(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10789
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->parseGold(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->creditGoldEarnedWhileAway(Lcom/dualcore/teracookie/RewardAccessibilityService;J)V

    return-void
.end method

.method private static rememberEmailAccount(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const-string v0, "acct_of_"

    if-eqz p1, :cond_2

    .line 9876
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 9883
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

    .line 9884
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 9887
    invoke-static {p0, v1, p1}, Lcom/dualcore/teracookie/Automation;->isStorageSharedWithOtherEmail(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 9888
    invoke-static {p0, v1, p2}, Lcom/dualcore/teracookie/Automation;->migrateAccount(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 9891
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

    .line 7593
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    if-eqz p2, :cond_2

    .line 7594
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 7598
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

    .line 7599
    invoke-interface {p0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 7600
    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 7601
    invoke-static {p2}, Lcom/dualcore/teracookie/Automation;->maskEmail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 7602
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 7603
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 7605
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

    .line 6699
    :try_start_0
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v1

    .line 6700
    sget-object v2, Lcom/dualcore/teracookie/Automation;->pickerDay:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 6701
    sget-object v2, Lcom/dualcore/teracookie/Automation;->pickerRoster:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 6702
    sput-object v1, Lcom/dualcore/teracookie/Automation;->pickerDay:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    if-nez p0, :cond_1

    .line 6704
    monitor-exit v0

    return-void

    .line 6705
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

    .line 6706
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_3

    goto :goto_0

    .line 6707
    :cond_3
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v1

    .line 6708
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

    .line 6710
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

    .line 3056
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-eqz v0, :cond_0

    .line 3057
    sput-object p0, Lcom/dualcore/teracookie/Automation;->lastService:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public static rememberedAccount(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 6563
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

    .line 2839
    :try_start_0
    invoke-interface {p0, p1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2843
    :catch_0
    sget-object p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    if-ne p0, p1, :cond_0

    const/4 p0, 0x0

    .line 2844
    sput-object p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    .line 2845
    sput-object p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelWindow:Landroid/view/WindowManager;

    const/4 p0, 0x0

    .line 2846
    sput-boolean p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelRequested:Z

    .line 2847
    const-string p0, ""

    sput-object p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    .line 2848
    sput-object p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;

    .line 2851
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

    .line 7775
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-eqz v0, :cond_0

    .line 7776
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->showProgressUnavailable(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    :cond_0
    return-void
.end method

.method public static resetAdPatternTracking()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 1335
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->pangleAdSeenAt:J

    .line 1336
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->vungleAdSeenAt:J

    .line 1337
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->vungleCloseSeenAt:J

    .line 1338
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->countdownSeenAt:J

    const/4 v0, 0x0

    .line 1339
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->mbridgePlayableSkipSeenThisAd:Z

    .line 1343
    invoke-static {}, Lcom/dualcore/teracookie/AdPatternTrace;->resetForNewAd()V

    .line 1344
    invoke-static {}, Lcom/dualcore/teracookie/AdCloseController;->resetVungleCloseAttempts()V

    return-void
.end method

.method public static resetAdStartFailures()V
    .locals 1

    const/4 v0, 0x0

    .line 7037
    sput v0, Lcom/dualcore/teracookie/Automation;->adStartFailures:I

    return-void
.end method

.method public static resetAdStartLatency()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 3287
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->slowStartUntilMs:J

    return-void
.end method

.method public static resetAdsThisRound()V
    .locals 1

    const/4 v0, 0x0

    .line 3044
    sput v0, Lcom/dualcore/teracookie/Automation;->adsThisRound:I

    .line 3045
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->usedFallbackCloseLastAd:Z

    return-void
.end method

.method public static resetAdvancePageTracking()V
    .locals 1

    const/4 v0, 0x0

    .line 1132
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

    .line 6236
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->chestTappedThisRound:Z

    return-void
.end method

.method public static resetCloseTapDedupe()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 2232
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->lastCloseTapAt:J

    const/4 v0, 0x0

    .line 2233
    sput v0, Lcom/dualcore/teracookie/Automation;->lastCloseTapX:I

    .line 2234
    sput v0, Lcom/dualcore/teracookie/Automation;->lastCloseTapY:I

    return-void
.end method

.method static resetCycleCount(Landroid/content/Context;)V
    .locals 2

    .line 10263
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "account_cycle_day"

    .line 10264
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "account_cycle_count"

    const/4 v1, 0x0

    .line 10265
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 10266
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

    .line 5958
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->lastProbeAt:J

    return-void
.end method

.method public static resetEmailsTried()V
    .locals 1

    .line 9784
    sget-object v0, Lcom/dualcore/teracookie/Automation;->emailsTriedThisRun:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method public static resetGoldCatalogueVerdict()V
    .locals 1

    const/4 v0, 0x0

    .line 578
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCatalogueSeenThisRound:Z

    return-void
.end method

.method public static resetGoldCentreRecovery()V
    .locals 1

    const/4 v0, 0x0

    .line 5999
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCentreTried:Z

    .line 6000
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldMenuOpenedThisRound:Z

    .line 6001
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->goldCatalogueSeenThisRound:Z

    .line 6002
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->chestTappedThisRound:Z

    return-void
.end method

.method public static resetHostIfStuck(Ljava/lang/Object;)V
    .locals 2

    .line 1538
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v0, :cond_0

    return-void

    .line 1541
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 1543
    :try_start_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->isStuckOnSameScreen(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 1546
    :cond_1
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetStuckScreen()V

    const/4 v0, 0x1

    .line 1549
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->giftCardFallbackCooldown:Z

    .line 1550
    const-string v0, "TBHelper"

    const-string v1, "event stuck_screen_reset_host {}"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1553
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->resetHostTask(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1554
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->forceStopHost(Ljava/lang/Object;)Z

    :cond_2
    const-wide/16 v0, 0x9c4

    .line 1556
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 1558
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

    .line 5573
    const-string v0, "TBHelper"

    .line 0
    const-string v1, "event host_task_reset {\"ready\":"

    .line 5573
    instance-of v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return v3

    .line 5576
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x2

    .line 5578
    :try_start_0
    invoke-virtual {p0, v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->t(I)Z

    const-wide/16 v4, 0x4b0

    .line 5579
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 5580
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 5581
    invoke-static {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->s(Landroid/content/Context;)Z

    :cond_1
    const-wide/16 v4, 0x258

    .line 5585
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    const-wide/16 v4, 0x4e20

    .line 5588
    invoke-static {p0, v4, v5}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z

    move-result p0

    .line 5589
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

    .line 5596
    :catch_0
    const-string p0, "event host_task_reset_failed {}"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 5593
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v3
.end method

.method static resetLoadCheckForTest()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 2283
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->adStartForLoadCheck:J

    return-void
.end method

.method public static resetLoadRetryBudget()V
    .locals 2

    .line 2361
    sget-object v0, Lcom/dualcore/teracookie/Automation;->loadRetryCountThisRound:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method public static resetMediaAdvanceTracking()V
    .locals 1

    const/4 v0, 0x0

    .line 1187
    sput v0, Lcom/dualcore/teracookie/Automation;->mediaAdvanceTaps:I

    return-void
.end method

.method public static resetPromoCount()V
    .locals 2

    .line 2401
    sget-object v0, Lcom/dualcore/teracookie/Automation;->promoCount:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method public static resetRewardCountdown()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 4740
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->countdownSeenAt:J

    .line 4742
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->lastRewardCountdownSampleAt:J

    return-void
.end method

.method public static resetStallTracking()V
    .locals 2

    .line 1324
    const-string v0, ""

    sput-object v0, Lcom/dualcore/teracookie/Automation;->stallSignature:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 1325
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->stallSince:J

    const/4 v0, 0x0

    .line 1326
    sput v0, Lcom/dualcore/teracookie/Automation;->stallTaps:I

    return-void
.end method

.method public static resetStuckScreen()V
    .locals 1

    .line 6995
    const-string v0, ""

    sput-object v0, Lcom/dualcore/teracookie/Automation;->lastStuckSignature:Ljava/lang/String;

    const/4 v0, 0x0

    .line 6996
    sput v0, Lcom/dualcore/teracookie/Automation;->stuckRepeats:I

    return-void
.end method

.method public static resetWrongPageGuard()V
    .locals 1

    const/4 v0, 0x0

    .line 1570
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->wrongPageEscaped:Z

    .line 1571
    sput-boolean v0, Lcom/dualcore/teracookie/Automation;->giftCardFallbackCooldown:Z

    return-void
.end method

.method private static resolveAccountKey(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const-string v0, "event account_key_relinked {\"storage\":\""

    const-string v1, "storage_of_"

    const-string v2, "email_at_"

    .line 7475
    const-string v3, ""

    if-eqz p0, :cond_a

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto/16 :goto_3

    .line 7479
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 7480
    const-string v4, "account_id"

    invoke-interface {p0, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 7481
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

    .line 7484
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

    .line 7485
    :cond_2
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 7486
    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    return-object p1

    .line 7489
    :cond_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p0, v5, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4

    .line 7490
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_6

    .line 7494
    :cond_4
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->maskEmail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 7495
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_5

    .line 7496
    invoke-static {p0, v2}, Lcom/dualcore/teracookie/Automation;->fullEmailFor(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 7498
    :cond_5
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    .line 7499
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 7500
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

    .line 7506
    :cond_7
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_1
    if-nez v4, :cond_8

    goto :goto_2

    .line 7507
    :cond_8
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 7505
    :goto_2
    invoke-static {p1, v2, p0, v3}, Lcom/dualcore/teracookie/Automation;->resolveAccountKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 7508
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 7509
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

    .line 7556
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p1, :cond_3

    .line 7559
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_3

    .line 7562
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    .line 7563
    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    if-eqz p3, :cond_3

    .line 7569
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    return-object p2

    :cond_3
    :goto_0
    return-object p0

    .line 7557
    :cond_4
    :goto_1
    const-string p0, ""

    return-object p0
.end method

.method private static restMatches(Ljava/lang/String;Ljava/lang/String;II)Z
    .locals 4

    .line 10195
    :cond_0
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ge p2, v0, :cond_6

    .line 10196
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v3, 0x2a

    if-ne v0, v3, :cond_3

    .line 10198
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_1

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v3, :cond_1

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 10201
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lt p2, v0, :cond_2

    return v2

    .line 10204
    :cond_2
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 10205
    invoke-virtual {p0, v0, p3}, Ljava/lang/String;->indexOf(II)I

    move-result p3

    if-gez p3, :cond_0

    return v1

    .line 10211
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

    .line 10218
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

    .line 4916
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v0, :cond_0

    return-void

    .line 4919
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 4920
    const-string v0, "TBHelper"

    const-string v1, "event benefit_entry_host_restarting {}"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x2

    .line 4922
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->t(I)Z

    const-wide/16 v0, 0x320

    .line 4923
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 4924
    const-string v0, "activity"

    .line 4925
    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    if-eqz v0, :cond_1

    .line 4927
    const-string v1, "com.dubox.drive"

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V

    :cond_1
    const-wide/16 v0, 0x1f4

    .line 4929
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 4930
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 4931
    invoke-static {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->s(Landroid/content/Context;)Z

    :cond_2
    const-wide/16 v0, 0x9c4

    .line 4933
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 4935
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

    .line 3886
    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v1, :cond_0

    return-void

    .line 3889
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 3891
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    .line 3892
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->isBlankWebView(Ljava/util/List;)Z

    move-result v2

    .line 3895
    sget-wide v3, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_1

    .line 3896
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    sub-long/2addr v3, v5

    const-wide/32 v5, 0xafc8

    cmp-long v3, v3, v5

    if-lez v3, :cond_1

    .line 3897
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v3

    .line 3898
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result v4

    .line 3897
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

    .line 3902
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

    .line 3904
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    const-wide/16 v0, 0x9c4

    .line 3905
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_1

    .line 3907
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

    .line 4815
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->countdownSeenAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 4816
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

    .line 4772
    invoke-static {p0}, Lcom/dualcore/teracookie/AdCountdownProbe;->fromSnapshot(Ljava/util/List;)I

    move-result p0

    if-ltz p0, :cond_0

    .line 4774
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

    .line 4805
    invoke-static {p0}, Lcom/dualcore/teracookie/AdCountdownProbe;->fromSnapshot(Ljava/util/List;)I

    move-result p0

    if-gez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 4809
    :cond_0
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->markRewardCountdownSeen()V

    const/4 p0, 0x1

    return p0
.end method

.method public static rewardEarned(Ljava/lang/Object;Z)Z
    .locals 11

    const-string v0, "event ad_verdict_final {\"earned\":"

    .line 6891
    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v1, :cond_0

    return p1

    .line 6894
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 6895
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->registerService(Ljava/lang/Object;)V

    .line 6898
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->hideAdFamilyLabel()V

    .line 6899
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    .line 6900
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->goldFromNodes(Ljava/util/List;)J

    move-result-wide v2

    .line 6901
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

    .line 6904
    invoke-static {p0, v2, v3}, Lcom/dualcore/teracookie/Automation;->storeGold(Landroid/content/Context;J)V

    :cond_2
    if-nez p1, :cond_4

    if-eqz v6, :cond_3

    goto :goto_1

    :cond_3
    move v9, v10

    .line 6907
    :cond_4
    :goto_1
    invoke-static {v9}, Lcom/dualcore/teracookie/AdCloseController;->onRewardVerdict(Z)V

    .line 6913
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->isRewardConfirmedScreen(Ljava/util/List;)Z

    move-result v1

    .line 6914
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

    .line 6923
    :try_start_0
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentAttemptNumber()I

    move-result p1

    .line 6924
    sget-boolean v2, Lcom/dualcore/teracookie/Automation;->usedFallbackCloseLastAd:Z

    invoke-static {p1, v9, v2}, Lcom/dualcore/teracookie/Automation;->adVerdictFor(IZZ)I

    move-result v2

    .line 6925
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ",\"attempts\":"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ",\"verdict\":\""

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6928
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->adVerdictLabel(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\"}"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 6925
    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    if-eqz v9, :cond_5

    .line 6933
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->countRound(Landroid/content/Context;)V

    .line 6937
    :cond_5
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->maybeRestartHostForMemory(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    .line 6938
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->rememberService(Ljava/lang/Object;)V

    return v9
.end method

.method public static roundDeadlineMs(I)J
    .locals 2

    .line 4858
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->rewardCountdownActive()Z

    move-result p0

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->isPangleAdRecent()Z

    move-result v0

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->isVungleCloseRecent()Z

    move-result v1

    .line 4857
    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/AdTimingPolicy;->roundDeadlineMs(ZZZ)J

    move-result-wide v0

    return-wide v0
.end method

.method static roundInterval(JJII)J
    .locals 2

    sub-long/2addr p2, p0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-lez p0, :cond_0

    if-lez p4, :cond_0

    add-int/lit8 p4, p4, 0x1

    if-ne p5, p4, :cond_0

    const-wide/16 p0, 0x1388

    cmp-long p0, p2, p0

    if-ltz p0, :cond_0

    const-wide/32 p0, 0x493e0

    cmp-long p0, p2, p0

    if-gtz p0, :cond_0

    goto :goto_0

    :cond_0
    move-wide p2, v0

    :goto_0
    return-wide p2
.end method

.method public static roundsToday(Landroid/content/Context;)I
    .locals 5

    .line 6744
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->knownAccounts(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v4, v0, v2

    .line 6745
    invoke-static {p0, v4}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return v3
.end method

.method public static runAliCheckin(Ljava/lang/Object;)V
    .locals 18

    move-object/from16 v0, p0

    .line 10393
    const-string v1, "\ubc1b\uae30"

    const-string v2, "\uacc4\uc815"

    const-string v3, "exception"

    const-string v4, "\ucf54\uc778 \ub354 \ubc1b\uae30"

    const-string v5, "com.dubox.drive"

    const-string v6, "com.alibaba.aliexpresshd"

    instance-of v7, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v7, :cond_0

    return-void

    .line 10396
    :cond_0
    move-object v7, v0

    check-cast v7, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 10397
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_17

    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->isAliCheckinEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_10

    .line 10400
    :cond_1
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->aliDoneToday(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 10403
    :cond_2
    const-string v0, "event ali_checkin_begin {}"

    const-string v8, "TBHelper"

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v9, 0x1770

    const-wide/16 v11, 0x2710

    .line 10407
    :try_start_0
    invoke-virtual {v7}, Lcom/dualcore/teracookie/RewardAccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_8
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_e

    :catch_0
    const/4 v0, 0x0

    .line 10411
    :goto_0
    const-string v13, "ali_checkin_failed"

    if-nez v0, :cond_3

    .line 10415
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v14, "android.intent.action.MAIN"

    invoke-direct {v0, v14}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 10416
    const-string v14, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v14}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 10417
    const-string v14, "com.aliexpress.app.FirstActivity"

    invoke-virtual {v0, v6, v14}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_3
    const v14, 0x10008000

    .line 10419
    invoke-virtual {v0, v14}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 10420
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v14
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_8
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_7
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v14, :cond_5

    .line 10508
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 10509
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 10511
    :try_start_2
    invoke-static {v7, v5, v11, v12}, Lcom/dualcore/teracookie/Automation;->awaitPackage(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    .line 10512
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 10513
    invoke-static {v7, v9, v10}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    .line 10516
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_4
    :goto_1
    return-void

    .line 10421
    :cond_5
    :try_start_3
    invoke-virtual {v7, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->startActivity(Landroid/content/Intent;)V

    const-wide/16 v14, 0x5dc

    .line 10422
    invoke-static {v14, v15}, Ljava/lang/Thread;->sleep(J)V

    .line 10426
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->closeAliPoplayer(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    .line 10427
    const-string v0, "launched"

    invoke-static {v7, v0}, Lcom/dualcore/teracookie/Automation;->logAliStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    .line 10428
    invoke-static {v7, v6, v2, v11, v12}, Lcom/dualcore/teracookie/Automation;->tapForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v0

    const-wide/16 v16, 0x4b0

    if-nez v0, :cond_7

    .line 10431
    const-string v0, "promo_back_dismiss"

    invoke-static {v7, v0}, Lcom/dualcore/teracookie/Automation;->logAliStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 10432
    invoke-virtual {v7, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    .line 10434
    invoke-static/range {v16 .. v17}, Ljava/lang/Thread;->sleep(J)V

    .line 10435
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->closeAliPoplayer(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    .line 10436
    invoke-static {v7, v6, v2, v11, v12}, Lcom/dualcore/teracookie/Automation;->tapForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v0

    if-nez v0, :cond_7

    .line 10437
    const-string v0, "account_tab_missing"

    invoke-static {v7, v0}, Lcom/dualcore/teracookie/Automation;->logAliStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    .line 10438
    const-string v0, "account tab not found"

    invoke-static {v13, v0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 10439
    const-string v0, "ali fail account_tab"

    invoke-static {v7, v0}, Lcom/dualcore/teracookie/Automation;->auditAppend(Landroid/content/Context;Ljava/lang/String;)V

    .line 10440
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->leaveAli(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_8
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_7
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 10508
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 10509
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 10511
    :try_start_4
    invoke-static {v7, v5, v11, v12}, Lcom/dualcore/teracookie/Automation;->awaitPackage(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    .line 10512
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 10513
    invoke-static {v7, v9, v10}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_2

    .line 10516
    :catch_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_6
    :goto_2
    return-void

    .line 10444
    :cond_7
    :try_start_5
    const-string v0, "account_tab_tapped"

    invoke-static {v7, v0}, Lcom/dualcore/teracookie/Automation;->logAliStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    .line 10445
    invoke-static {v14, v15}, Ljava/lang/Thread;->sleep(J)V

    .line 10446
    const-string v0, "\ucf54\uc778\ubc1b\uae30"

    const-wide/16 v14, 0x3a98

    invoke-static {v7, v6, v0, v14, v15}, Lcom/dualcore/teracookie/Automation;->tapForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v0

    if-nez v0, :cond_9

    .line 10447
    const-string v0, "coin_entry_missing"

    invoke-static {v7, v0}, Lcom/dualcore/teracookie/Automation;->logAliStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    .line 10448
    const-string v0, "coin entry not found"

    invoke-static {v13, v0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 10449
    const-string v0, "ali fail coin_entry"

    invoke-static {v7, v0}, Lcom/dualcore/teracookie/Automation;->auditAppend(Landroid/content/Context;Ljava/lang/String;)V

    .line 10450
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->leaveAli(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_8
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_7
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 10508
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 10509
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 10511
    :try_start_6
    invoke-static {v7, v5, v11, v12}, Lcom/dualcore/teracookie/Automation;->awaitPackage(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    .line 10512
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 10513
    invoke-static {v7, v9, v10}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z
    :try_end_6
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_3

    goto :goto_3

    .line 10516
    :catch_3
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_8
    :goto_3
    return-void

    .line 10453
    :cond_9
    :try_start_7
    const-string v0, "coin_entry_tapped"

    invoke-static {v7, v0}, Lcom/dualcore/teracookie/Automation;->logAliStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    .line 10454
    invoke-static/range {v16 .. v17}, Ljava/lang/Thread;->sleep(J)V

    .line 10456
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->closeAliPoplayer(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    .line 10457
    const-string v0, "coin_page_opened"

    invoke-static {v7, v0}, Lcom/dualcore/teracookie/Automation;->logAliStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    const-wide/16 v14, 0xbb8

    .line 10458
    invoke-static {v7, v6, v4, v14, v15}, Lcom/dualcore/teracookie/Automation;->awaitForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v0
    :try_end_7
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_7} :catch_8
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    const-string v2, "ali already_done"

    const-string v14, "event ali_checkin_already_done {}"

    if-nez v0, :cond_13

    .line 10459
    :try_start_8
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->isAliDailyCheckmarkVisible(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_a

    :cond_a
    const-wide/16 v9, 0x4e20

    .line 10466
    invoke-static {v7, v6, v1, v9, v10}, Lcom/dualcore/teracookie/Automation;->awaitForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v0

    if-nez v0, :cond_e

    .line 10467
    invoke-static {v7, v6, v4}, Lcom/dualcore/teracookie/Automation;->hasForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 10468
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->isAliDailyCheckmarkVisible(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_4

    .line 10473
    :cond_b
    const-string v0, "claim_button_missing"

    invoke-static {v7, v0}, Lcom/dualcore/teracookie/Automation;->logAliStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    .line 10474
    const-string v0, "claim button not found"

    invoke-static {v13, v0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 10475
    const-string v0, "ali fail claim_missing"

    invoke-static {v7, v0}, Lcom/dualcore/teracookie/Automation;->auditAppend(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_5

    .line 10469
    :cond_c
    :goto_4
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->markAliDone(Landroid/content/Context;)V

    .line 10470
    invoke-static {v8, v14}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 10471
    invoke-static {v7, v2}, Lcom/dualcore/teracookie/Automation;->auditAppend(Landroid/content/Context;Ljava/lang/String;)V

    .line 10477
    :goto_5
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->leaveAli(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    :try_end_8
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_8} :catch_8
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_7
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 10508
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 10509
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 10511
    :try_start_9
    invoke-static {v7, v5, v11, v12}, Lcom/dualcore/teracookie/Automation;->awaitPackage(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    .line 10512
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_d

    const-wide/16 v1, 0x1770

    .line 10513
    invoke-static {v7, v1, v2}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z
    :try_end_9
    .catch Ljava/lang/InterruptedException; {:try_start_9 .. :try_end_9} :catch_4

    goto :goto_6

    .line 10516
    :catch_4
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_d
    :goto_6
    return-void

    :cond_e
    const-wide/16 v9, 0x1388

    .line 10480
    :try_start_a
    invoke-static {v7, v6, v1, v9, v10}, Lcom/dualcore/teracookie/Automation;->tapForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v0

    if-nez v0, :cond_10

    .line 10481
    const-string v0, "claim_tap_failed"

    invoke-static {v7, v0}, Lcom/dualcore/teracookie/Automation;->logAliStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    .line 10482
    const-string v0, "claim tap failed"

    invoke-static {v13, v0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 10483
    const-string v0, "ali fail claim_tap"

    invoke-static {v7, v0}, Lcom/dualcore/teracookie/Automation;->auditAppend(Landroid/content/Context;Ljava/lang/String;)V

    .line 10484
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->leaveAli(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    :try_end_a
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_a} :catch_8
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_a} :catch_7
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 10508
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 10509
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 10511
    :try_start_b
    invoke-static {v7, v5, v11, v12}, Lcom/dualcore/teracookie/Automation;->awaitPackage(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    .line 10512
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_f

    const-wide/16 v1, 0x1770

    .line 10513
    invoke-static {v7, v1, v2}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z
    :try_end_b
    .catch Ljava/lang/InterruptedException; {:try_start_b .. :try_end_b} :catch_5

    goto :goto_7

    .line 10516
    :catch_5
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_f
    :goto_7
    return-void

    .line 10487
    :cond_10
    :try_start_c
    const-string v0, "claim_tapped"

    invoke-static {v7, v0}, Lcom/dualcore/teracookie/Automation;->logAliStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    const-wide/16 v0, 0x9c4

    .line 10488
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    const-wide/16 v0, 0x3a98

    .line 10489
    invoke-static {v7, v6, v4, v0, v1}, Lcom/dualcore/teracookie/Automation;->awaitForeignExact(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v0

    if-nez v0, :cond_12

    .line 10490
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->isAliDailyCheckmarkVisible(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_8

    .line 10495
    :cond_11
    const-string v0, "done_not_confirmed"

    invoke-static {v7, v0}, Lcom/dualcore/teracookie/Automation;->logAliStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    .line 10496
    const-string v0, "done state not confirmed"

    invoke-static {v13, v0}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 10497
    const-string v0, "ali fail done_unconfirmed"

    invoke-static {v7, v0}, Lcom/dualcore/teracookie/Automation;->auditAppend(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_9

    .line 10491
    :cond_12
    :goto_8
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->markAliDone(Landroid/content/Context;)V

    .line 10492
    const-string v0, "event ali_checkin_done {}"

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 10493
    const-string v0, "ali done"

    invoke-static {v7, v0}, Lcom/dualcore/teracookie/Automation;->auditAppend(Landroid/content/Context;Ljava/lang/String;)V

    .line 10499
    :goto_9
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->leaveAli(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    :try_end_c
    .catch Ljava/lang/InterruptedException; {:try_start_c .. :try_end_c} :catch_8
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_c} :catch_7
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    .line 10508
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 10509
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 10511
    :try_start_d
    invoke-static {v7, v5, v11, v12}, Lcom/dualcore/teracookie/Automation;->awaitPackage(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    .line 10512
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0
    :try_end_d
    .catch Ljava/lang/InterruptedException; {:try_start_d .. :try_end_d} :catch_9

    if-nez v0, :cond_15

    goto :goto_c

    .line 10460
    :cond_13
    :goto_a
    :try_start_e
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->markAliDone(Landroid/content/Context;)V

    .line 10461
    invoke-static {v8, v14}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 10462
    invoke-static {v7, v2}, Lcom/dualcore/teracookie/Automation;->auditAppend(Landroid/content/Context;Ljava/lang/String;)V

    .line 10463
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->leaveAli(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    :try_end_e
    .catch Ljava/lang/InterruptedException; {:try_start_e .. :try_end_e} :catch_8
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_e} :catch_7
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    .line 10508
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_14

    .line 10509
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 10511
    :try_start_f
    invoke-static {v7, v5, v11, v12}, Lcom/dualcore/teracookie/Automation;->awaitPackage(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    .line 10512
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_14

    const-wide/16 v1, 0x1770

    .line 10513
    invoke-static {v7, v1, v2}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z
    :try_end_f
    .catch Ljava/lang/InterruptedException; {:try_start_f .. :try_end_f} :catch_6

    goto :goto_b

    .line 10516
    :catch_6
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_14
    :goto_b
    return-void

    .line 10503
    :catch_7
    :try_start_10
    invoke-static {v7, v3}, Lcom/dualcore/teracookie/Automation;->logAliStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    .line 10504
    invoke-static {v13, v3}, Lcom/dualcore/teracookie/Automation;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 10505
    const-string v0, "ali fail exception"

    invoke-static {v7, v0}, Lcom/dualcore/teracookie/Automation;->auditAppend(Landroid/content/Context;Ljava/lang/String;)V

    .line 10506
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->leaveAli(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    .line 10508
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 10509
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 10511
    :try_start_11
    invoke-static {v7, v5, v11, v12}, Lcom/dualcore/teracookie/Automation;->awaitPackage(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    .line 10512
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0
    :try_end_11
    .catch Ljava/lang/InterruptedException; {:try_start_11 .. :try_end_11} :catch_9

    if-nez v0, :cond_15

    goto :goto_c

    .line 10501
    :catch_8
    :try_start_12
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    .line 10508
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 10509
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 10511
    :try_start_13
    invoke-static {v7, v5, v11, v12}, Lcom/dualcore/teracookie/Automation;->awaitPackage(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    .line 10512
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_15

    :goto_c
    const-wide/16 v1, 0x1770

    .line 10513
    invoke-static {v7, v1, v2}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z
    :try_end_13
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_13} :catch_9

    goto :goto_d

    .line 10516
    :catch_9
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_15
    :goto_d
    return-void

    .line 10508
    :goto_e
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v1

    if-nez v1, :cond_16

    .line 10509
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 10511
    :try_start_14
    invoke-static {v7, v5, v11, v12}, Lcom/dualcore/teracookie/Automation;->awaitPackage(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    .line 10512
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v1

    if-nez v1, :cond_16

    const-wide/16 v1, 0x1770

    .line 10513
    invoke-static {v7, v1, v2}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z
    :try_end_14
    .catch Ljava/lang/InterruptedException; {:try_start_14 .. :try_end_14} :catch_a

    goto :goto_f

    .line 10516
    :catch_a
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 10519
    :cond_16
    :goto_f
    throw v0

    :cond_17
    :goto_10
    return-void
.end method

.method static sameAccountEmail(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z
    .locals 5

    .line 10070
    const-string v0, ""

    .line 0
    const-string v1, "email_shown_"

    const-string v2, "email_of_"

    const/4 v3, 0x0

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_0

    .line 10073
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 10074
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    const/16 v4, 0x40

    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-gez v4, :cond_1

    goto :goto_0

    .line 10077
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 10078
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    return v3

    .line 10082
    :cond_2
    :try_start_0
    invoke-static {p2}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    .line 10083
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 10084
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 10085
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

    .line 3396
    :try_start_0
    sget-object v0, Lcom/dualcore/teracookie/Automation;->activeService:Lcom/dualcore/teracookie/ServiceHandle;

    invoke-virtual {v0}, Lcom/dualcore/teracookie/ServiceHandle;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v0, :cond_0

    return-void

    .line 3405
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 3406
    const-class v3, Lcom/dualcore/teracookie/Automation;

    monitor-enter v3
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 3407
    :try_start_1
    sget-wide v4, Lcom/dualcore/teracookie/Automation;->lastRewardCountdownSampleAt:J

    invoke-static {v1, v2, v4, v5}, Lcom/dualcore/teracookie/Automation;->shouldSampleRewardCountdown(JJ)Z

    move-result v4

    if-nez v4, :cond_1

    .line 3408
    monitor-exit v3

    return-void

    .line 3410
    :cond_1
    sput-wide v1, Lcom/dualcore/teracookie/Automation;->lastRewardCountdownSampleAt:J

    .line 3411
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3412
    :try_start_2
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 3413
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    .line 3416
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

    .line 3411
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

    .line 10326
    :try_start_0
    const-string v1, "alarm"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AlarmManager;

    .line 10327
    invoke-static {p0, v0}, La/g;->q(Landroid/content/Context;I)Landroid/app/PendingIntent;

    move-result-object v2

    if-eqz v1, :cond_1

    if-nez v2, :cond_0

    goto :goto_0

    .line 10331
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

    .line 10332
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-interface {p0, v3, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 10333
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

    .line 12310
    const-string v0, "schedule_retry_day"

    const/4 v1, 0x0

    if-eqz p0, :cond_7

    if-lez p1, :cond_0

    goto :goto_2

    .line 12315
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 12316
    const-string v2, "schedule_enabled"

    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 12322
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->allAccountsSpentToday(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 12323
    const-string p0, "TBHelper"

    const-string p1, "event schedule_retry_skipped_all_spent {}"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 12326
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

    .line 12327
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

    .line 12331
    :cond_4
    const-string v4, "alarm"

    invoke-virtual {p0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/AlarmManager;

    .line 12332
    invoke-static {p0, v1}, La/g;->q(Landroid/content/Context;I)Landroid/app/PendingIntent;

    move-result-object p0

    if-eqz v4, :cond_6

    if-nez p0, :cond_5

    goto :goto_1

    .line 12336
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/32 v7, 0x36ee80

    add-long/2addr v5, v7

    .line 12337
    invoke-static {v4, v5, v6, p0}, Lcom/dualcore/teracookie/Automation;->setAlarm(Landroid/app/AlarmManager;JLandroid/app/PendingIntent;)V

    .line 12338
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 p1, 0x1

    add-int/2addr v2, p1

    .line 12339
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

    .line 12311
    :cond_7
    :goto_2
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->clearRetries(Landroid/content/Context;)V

    return v1
.end method

.method public static scheduledRounds(Landroid/content/Context;)I
    .locals 4

    const/4 v0, 0x0

    .line 636
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    if-nez v1, :cond_0

    return v0

    .line 640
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

    .line 641
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->rememberedAccount(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    rsub-int p0, p0, 0xc8

    if-gtz p0, :cond_1

    return v0

    .line 647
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

    .line 7157
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/16 v2, 0xc8

    .line 7161
    :try_start_0
    invoke-static {v2, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v2, 0x0

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 7162
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 7163
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 7164
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 7165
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

    .line 12355
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_1

    invoke-virtual {p0}, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 12356
    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 12362
    :catch_0
    :cond_1
    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static setAliCheckinEnabled(Landroid/content/Context;Z)V
    .locals 1

    .line 10357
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

    .line 10241
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "account_cycle_day"

    .line 10242
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "account_cycle_count"

    .line 10243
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

    .line 6491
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

    .line 5473
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 5474
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->hasSettingsNode(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 5477
    :cond_0
    iget-object v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 5478
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "com.dubox.drive"

    .line 5479
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "com.dualcore.teracookie"

    .line 5480
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 5481
    invoke-virtual {p0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->readForeignWindow(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 5482
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    .line 5486
    :cond_1
    sget-object v1, Lcom/dualcore/teracookie/Automation;->SETTINGS_PACKAGES:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 5487
    invoke-virtual {p0, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->readForeignWindow(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 5488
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

    .line 5492
    :cond_4
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_1
    return-object v0
.end method

.method static sharedStorageAccountId(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_3

    .line 9683
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p2, :cond_2

    if-eqz p1, :cond_2

    .line 9686
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    .line 9689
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

    .line 9684
    :cond_3
    :goto_1
    const-string p0, ""

    return-object p0
.end method

.method private static shortName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2f

    .line 11673
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_0

    const/4 v1, 0x0

    .line 11674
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

    .line 2327
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->lastWatchDurationMs()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ltz v2, :cond_0

    .line 2328
    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->wasAdLoadFailure(J)Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    .line 2330
    :goto_0
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->clearLoadCheckStart()V

    if-nez v2, :cond_1

    return v4

    .line 2334
    :cond_1
    sget-object v2, Lcom/dualcore/teracookie/Automation;->loadRetries:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 2335
    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logAdLoadFailedRetry(J)V

    return v3
.end method

.method static shouldSampleRewardCountdown(JJ)Z
    .locals 0

    .line 3426
    invoke-static {p0, p1, p2, p3}, Lcom/dualcore/teracookie/AdTimingPolicy;->shouldSampleCountdown(JJ)Z

    move-result p0

    return p0
.end method

.method public static shouldSendCloseTap(II)Z
    .locals 6

    .line 2215
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 2216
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

    .line 2220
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

    .line 2224
    :cond_0
    sput-wide v0, Lcom/dualcore/teracookie/Automation;->lastCloseTapAt:J

    .line 2225
    sput p0, Lcom/dualcore/teracookie/Automation;->lastCloseTapX:I

    .line 2226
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

    .line 12087
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 12091
    :cond_1
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 12092
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x0

    .line 12093
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    :cond_2
    :goto_0
    const/16 p1, 0x8

    .line 12088
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private static showAccountDetails(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)V
    .locals 6

    .line 11640
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 11641
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountGold(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 11642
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

    .line 11643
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

    .line 11646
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

    .line 11648
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 11649
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->accountLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "\ub2eb\uae30"

    const/4 v0, 0x0

    .line 11650
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public static showAdFamilyLabel(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    .line 2604
    const-string v0, ""

    if-nez p2, :cond_0

    move-object v5, v0

    goto :goto_0

    :cond_0
    move-object v5, p2

    :goto_0
    if-eqz p1, :cond_a

    .line 2605
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_1

    goto/16 :goto_2

    .line 2609
    :cond_1
    sget-object p2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    sget-object p2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;

    .line 2610
    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    sget-object p2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    if-nez p2, :cond_2

    sget-boolean p2, Lcom/dualcore/teracookie/Automation;->adFamilyLabelRequested:Z

    if-eqz p2, :cond_3

    :cond_2
    return-void

    .line 2614
    :cond_3
    instance-of p2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez p2, :cond_4

    return-void

    .line 2617
    :cond_4
    move-object v3, p0

    check-cast v3, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 2618
    invoke-static {v3, p1}, Lcom/dualcore/teracookie/Automation;->adLabelScreenOn(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_5

    return-void

    .line 2621
    :cond_5
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->chipElapsedSeconds()I

    move-result p0

    invoke-static {p1, v5, p0}, Lcom/dualcore/teracookie/Automation;->adFamilyChipText(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    .line 2622
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->adFamilyColor(Ljava/lang/String;)I

    move-result v7

    .line 2627
    sget-object p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    instance-of p0, p0, Landroid/widget/TextView;

    if-eqz p0, :cond_6

    .line 2628
    sget-object p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    check-cast p0, Landroid/widget/TextView;

    .line 2630
    sput-object p1, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    .line 2631
    sput-object v5, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;

    .line 2633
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

    .line 2654
    :cond_6
    sget-object p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelView:Landroid/view/View;

    if-eqz p0, :cond_7

    .line 2655
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->hideAdFamilyLabel()V

    .line 2657
    :cond_7
    sget-boolean p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelRequested:Z

    if-eqz p0, :cond_8

    return-void

    :cond_8
    const/4 p0, 0x1

    .line 2660
    sput-boolean p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelRequested:Z

    .line 2661
    sput-object p1, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    .line 2662
    sput-object v5, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;

    const/4 p0, 0x0

    .line 2664
    :try_start_1
    const-string p2, "window"

    .line 2665
    invoke-virtual {v3, p2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Landroid/view/WindowManager;

    if-nez v2, :cond_9

    .line 2667
    sput-boolean p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelRequested:Z

    .line 2668
    sput-object v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    .line 2669
    sput-object v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;

    return-void

    .line 2672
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

    .line 2680
    :catch_1
    sput-boolean p0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelRequested:Z

    .line 2681
    sput-object v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelFamily:Ljava/lang/String;

    .line 2682
    sput-object v0, Lcom/dualcore/teracookie/Automation;->adFamilyLabelType:Ljava/lang/String;

    :goto_1
    return-void

    .line 2606
    :cond_a
    :goto_2
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->hideAdFamilyLabel()V

    return-void
.end method

.method private static showProgressUnavailable(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    .locals 4

    .line 7782
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 7783
    const-string v1, "state"

    const-string v2, "CANCELLED"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 7784
    const-string v1, "detail"

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->progressUnavailableDetail()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 7785
    const-string v1, "progressUnavailable"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 7786
    const-string v1, "dryRun"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 7787
    const-string v1, "round"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 7788
    const-string v1, "completedRounds"

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->roundsToday(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 7789
    const-string v1, "updatedAtMs"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 7790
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

    .line 12192
    :goto_0
    new-instance v3, Landroid/app/Dialog;

    invoke-direct {v3, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 12193
    invoke-virtual {v3, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 12194
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 12195
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x14

    .line 12196
    invoke-static {p0, v5}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v6

    const/16 v7, 0x1c

    .line 12197
    invoke-static {p0, v7}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v7

    invoke-virtual {v4, v6, v7, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 12198
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    sget-object v7, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v8, -0xa0c0e

    const v9, -0x71912

    const v10, -0x1e1301

    filled-new-array {v10, v8, v9}, [I

    move-result-object v8

    invoke-direct {v6, v7, v8}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 v7, 0x1e

    .line 12201
    invoke-static {p0, v7}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 12202
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v7

    const v8, -0x45000001

    invoke-virtual {v6, v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 12203
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v2, :cond_1

    .line 12204
    const-string v6, "\uc811\uadfc\uc131 \uc124\uc815\uc774 \ud544\uc694\ud574\uc694"

    goto :goto_1

    :cond_1
    const-string v6, "\uad11\uace0 \uc2dc\uccad\uc744 \uc2dc\uc791\ud560\uae4c\uc694?"

    :goto_1
    invoke-static {p0, v6, v5, v0}, Lcom/dualcore/teracookie/Automation;->promptText(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-nez v2, :cond_7

    .line 12207
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->isMultiAccountEnabled(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 12208
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->rememberedAccount(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v5

    rsub-int v5, v5, 0xc8

    .line 12209
    invoke-static {p1, v5}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 12211
    :cond_2
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->viewingMinutes(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v5

    .line 12212
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ""

    const/16 v8, 0x3c

    if-lt v5, v8, :cond_3

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit8 v10, v5, 0x3c

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "\uc2dc\uac04"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_3
    move-object v9, v7

    :goto_2
    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12213
    rem-int/lit8 v9, v5, 0x3c

    if-nez v9, :cond_4

    goto :goto_3

    :cond_4
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    if-lt v5, v8, :cond_5

    const-string v7, " "

    :cond_5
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

    if-nez p1, :cond_6

    .line 12214
    const-string p1, "\uc624\ub298 \ubaa9\ud45c \uc644\ub8cc"

    goto :goto_4

    :cond_6
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\ud68c \uae30\uc900  \u00b7  \uc57d "

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_4
    const/16 v5, 0x11

    invoke-static {p0, p1, v5, v0}, Lcom/dualcore/teracookie/Automation;->promptText(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v5, 0x10

    .line 12215
    invoke-static {p0, v5}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v5

    invoke-virtual {p1, v1, v5, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 12216
    invoke-virtual {v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_7
    if-eqz v2, :cond_8

    .line 12218
    const-string p1, "\uc811\uadfc\uc131\uc5d0\uc11c \ud14c\ub77c\ucac0\ucfe0\ub97c \ucf1c \uc8fc\uc138\uc694."

    goto :goto_5

    .line 12219
    :cond_8
    const-string p1, "\uc54c\ub9bc\uc5d0\uc11c \uc5b8\uc81c\ub4e0 \uc911\uc9c0\ud560 \uc218 \uc788\uc5b4\uc694."

    :goto_5
    const/16 v5, 0xe

    .line 12218
    invoke-static {p0, p1, v5, v1}, Lcom/dualcore/teracookie/Automation;->promptText(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v5, 0x8

    .line 12220
    invoke-static {p0, v5}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v6

    const/16 v7, 0x16

    invoke-static {p0, v7}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v7

    invoke-virtual {p1, v1, v6, v1, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 12221
    invoke-virtual {v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 12222
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 12223
    new-instance v6, Landroid/widget/Button;

    invoke-direct {v6, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 12224
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 12225
    const-string v8, "\ucde8\uc18c"

    invoke-virtual {v6, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    if-eqz v2, :cond_9

    .line 12226
    const-string v2, "\uc124\uc815 \uc5f4\uae30"

    goto :goto_6

    :cond_9
    const-string v2, "\uc2dc\uc791"

    :goto_6
    invoke-virtual {v7, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 12227
    filled-new-array {v6, v7}, [Landroid/widget/Button;

    move-result-object v2

    move v8, v1

    :goto_7
    const/4 v9, -0x2

    const/4 v10, 0x2

    if-ge v8, v10, :cond_d

    aget-object v10, v2, v8

    const/4 v11, 0x0

    .line 12228
    invoke-virtual {v10, v11}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    const/4 v12, 0x0

    .line 12229
    invoke-virtual {v10, v12}, Landroid/widget/Button;->setElevation(F)V

    .line 12230
    invoke-virtual {v10, v11}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    if-ne v10, v7, :cond_a

    .line 12231
    const-string v11, "glassDark"

    goto :goto_8

    :cond_a
    const-string v11, "glassCard"

    :goto_8
    invoke-static {v10, v11}, Lcom/dualcore/teracookie/GlassSurface;->apply(Landroid/view/View;Ljava/lang/String;)V

    if-ne v10, v7, :cond_b

    const/4 v11, -0x1

    goto :goto_9

    .line 12232
    :cond_b
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->text(Landroid/content/Context;)I

    move-result v11

    :goto_9
    invoke-virtual {v10, v11}, Landroid/widget/Button;->setTextColor(I)V

    const/high16 v11, 0x41800000    # 16.0f

    .line 12233
    invoke-virtual {v10, v0, v11}, Landroid/widget/Button;->setTextSize(IF)V

    .line 12234
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v11}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 12235
    invoke-virtual {v10, v1, v1, v1, v1}, Landroid/widget/Button;->setPadding(IIII)V

    const/16 v11, 0x36

    .line 12236
    invoke-static {p0, v11}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/widget/Button;->setMinHeight(I)V

    .line 12237
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v11, v1, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-ne v10, v7, :cond_c

    .line 12238
    invoke-static {p0, v5}, Lcom/dualcore/teracookie/Automation;->dp(Lcom/dualcore/teracookie/MainActivity;I)I

    move-result v9

    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 12239
    :cond_c
    invoke-virtual {p1, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    .line 12241
    :cond_d
    new-instance v2, Lcom/dualcore/teracookie/Automation$17;

    invoke-direct {v2, v3}, Lcom/dualcore/teracookie/Automation$17;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v6, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 12244
    new-instance v2, Lcom/dualcore/teracookie/Automation$18;

    invoke-direct {v2, v3, p2}, Lcom/dualcore/teracookie/Automation$18;-><init>(Landroid/app/Dialog;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v7, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 12250
    invoke-virtual {v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 12251
    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 12252
    invoke-virtual {p1, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 12253
    invoke-virtual {v3, p1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 12254
    invoke-virtual {v3, v0}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 12255
    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 12256
    new-instance p2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p2, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, p2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const p2, 0x3ea3d70a    # 0.32f

    .line 12257
    invoke-virtual {p1, p2}, Landroid/view/Window;->setDimAmount(F)V

    const/16 p2, 0x17c

    .line 12258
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

    .line 12259
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private static sleepBriefly(J)V
    .locals 0

    .line 1936
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1938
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

    .line 5387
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

    .line 5388
    iget-boolean v4, v3, La/A;->h:Z

    if-eqz v4, :cond_1

    iget-boolean v4, v3, La/A;->f:Z

    if-nez v4, :cond_2

    goto :goto_0

    .line 5391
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

    .line 5394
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

    .line 7283
    invoke-static {p0}, Lcom/dualcore/teracookie/StageLedger;->floor(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static stageImpliedTotal(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 7260
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 7264
    :cond_0
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    .line 7268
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

    .line 7182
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

    .line 7288
    invoke-static {p0}, Lcom/dualcore/teracookie/StageLedger;->topOneShort(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static startAdFamilyLabelLifetime(Landroid/view/WindowManager;Landroid/view/View;Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    .locals 10

    .line 2794
    new-instance v8, Landroid/os/Handler;

    .line 2795
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v8, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 2796
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    const/4 v0, -0x1

    .line 2797
    filled-new-array {v0}, [I

    move-result-object v6

    .line 2798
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

    .line 11121
    const-string v0, "tj_stop_bg"

    const v1, -0xc5e0d8

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private static stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z
    .locals 7

    .line 7809
    iget-wide v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->q:J

    sget-object v2, Lcom/dualcore/teracookie/RewardAccessibilityService;->t:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    sget-wide v4, Lcom/dualcore/teracookie/Automation;->unreadableRun:J

    .line 7810
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v6

    if-nez v6, :cond_1

    iget-object p0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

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
    move v6, p0

    .line 7809
    invoke-static/range {v0 .. v6}, Lcom/dualcore/teracookie/Automation;->suppressFollowup(JJJZ)Z

    move-result p0

    return p0
.end method

.method private static storeGold(Landroid/content/Context;J)V
    .locals 5

    const-string v0, "gold_"

    const-string v1, "gold_seen_"

    .line 7098
    :try_start_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->rememberedAccount(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 7099
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v3, "gold_seen_day"

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->today()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 7100
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v1, "gold_seen"

    goto :goto_0

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-interface {p0, v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 7101
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 7102
    :cond_1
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

    .line 3688
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->storeKilledAtMs:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 3689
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

    .line 11855
    const-string v0, ""

    .line 0
    const-string v1, "email_at_"

    const-string v2, "email_of_"

    .line 11855
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 11856
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 11857
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_0
    const/16 v3, 0x3a

    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-lez v4, :cond_1

    .line 11858
    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x40

    .line 11859
    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-lez v4, :cond_1

    move-object v2, v3

    :cond_1
    if-eqz v2, :cond_2

    .line 11863
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    .line 11864
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 11869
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

    .line 11870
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

    .line 11783
    const-string v0, ""

    .line 0
    const-string v1, "name_of_"

    .line 11783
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

    .line 7086
    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    if-nez v2, :cond_0

    return-wide v0

    .line 7090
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

    .line 12121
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

    .line 12123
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

    .line 12125
    :goto_1
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_2
    const/4 v4, 0x1

    if-ne v2, p1, :cond_3

    move v5, v4

    goto :goto_2

    :cond_3
    move v5, v1

    .line 12126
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

    .line 12128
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

    .line 12129
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->text(Landroid/content/Context;)I

    move-result v7

    goto :goto_5

    :cond_7
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->dim(Landroid/content/Context;)I

    move-result v7

    :goto_5
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 12130
    invoke-virtual {v3}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v7

    aget-object v7, v7, v4

    if-eqz v7, :cond_9

    .line 12131
    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    if-eqz v5, :cond_8

    goto :goto_6

    :cond_8
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->text(Landroid/content/Context;)I

    move-result v6

    :goto_6
    invoke-virtual {v7, v6}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 12132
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

    .line 12262
    const-string v0, "runIcon"

    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 12263
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\uc911\uc9c0"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    .line 12264
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 12265
    const-string v2, "glassDark"

    invoke-static {p1, v2}, Lcom/dualcore/teracookie/GlassSurface;->apply(Landroid/view/View;Ljava/lang/String;)V

    .line 12266
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->fillPill(Lcom/dualcore/teracookie/MainActivity;)V

    .line 12267
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 v2, 0x0

    .line 12268
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 12269
    invoke-virtual {p0}, Lcom/dualcore/teracookie/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    if-eqz v1, :cond_0

    .line 12270
    const-string v1, "stop"

    goto :goto_0

    :cond_0
    const-string v1, "play"

    :goto_0
    const-string v2, "drawable"

    invoke-virtual {p0}, Lcom/dualcore/teracookie/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 12269
    invoke-virtual {p1, v1, v2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method static suppressFollowup(JJJZ)Z
    .locals 2

    if-nez p6, :cond_1

    const-wide/16 v0, 0x0

    cmp-long p6, p0, v0

    if-ltz p6, :cond_0

    cmp-long p2, p0, p2

    if-lez p2, :cond_1

    cmp-long p0, p0, p4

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

.method private static switchAccountsWhileRunning(Lcom/dualcore/teracookie/RewardAccessibilityService;ILjava/lang/String;)Z
    .locals 6

    .line 7883
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    return v0

    .line 7885
    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->dailyGoalsMet(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_1

    return v0

    .line 7889
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->resetHostTask(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    .line 7890
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result p2

    if-eqz p2, :cond_2

    return v0

    .line 7891
    :cond_2
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->forceStopHost(Ljava/lang/Object;)Z

    .line 7894
    :cond_3
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result p2

    if-eqz p2, :cond_4

    return v0

    .line 7895
    :cond_4
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->switchToNextAccount(Ljava/lang/Object;)Z

    move-result p2

    move v1, v0

    .line 7901
    :goto_0
    const-string v2, "}"

    const-string v3, "TBHelper"

    if-nez p2, :cond_9

    const/4 v4, 0x2

    if-ge v1, v4, :cond_9

    .line 7905
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v4

    if-eqz v4, :cond_5

    return v0

    .line 7906
    :cond_5
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->allAccountsSpentToday(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 7907
    const-string v1, "event account_cycle_retry_skipped {}"

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_6
    const-wide/16 v4, 0x2ee0

    .line 7914
    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 7919
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result p2

    if-eqz p2, :cond_7

    return v0

    .line 7920
    :cond_7
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->dismissNotRespondingDialog(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    .line 7921
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v4, "event account_cycle_retry {\"attempt\":"

    invoke-direct {p2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7923
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result p2

    if-eqz p2, :cond_8

    return v0

    .line 7924
    :cond_8
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->switchToNextAccount(Ljava/lang/Object;)Z

    move-result p2

    goto :goto_0

    .line 7916
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v0

    .line 7926
    :cond_9
    :goto_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v1

    if-eqz v1, :cond_a

    return v0

    :cond_a
    if-nez p2, :cond_b

    .line 7928
    const-string p0, "event account_cycle_no_switch {}"

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 7936
    :cond_b
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->benefitEntryFailures()I

    move-result p2

    const/4 v1, 0x3

    const/4 v4, 0x1

    if-lt p2, v1, :cond_c

    move p2, v4

    goto :goto_2

    :cond_c
    move p2, v0

    .line 7937
    :goto_2
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->resetBenefitEntryFailures()V

    .line 7938
    const-string v1, "event benefit_entry_failures_reset {}"

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7939
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v1

    if-eqz v1, :cond_d

    return v0

    .line 7940
    :cond_d
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->scheduleCycleRun(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_e

    if-nez p2, :cond_e

    add-int/2addr p1, v4

    .line 7953
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->setCycleCount(Landroid/content/Context;I)V

    .line 7955
    :cond_e
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "event account_cycle_run_booked {\"booked\":"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ",\"entryDriven\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public static switchToNextAccount(Ljava/lang/Object;)Z
    .locals 17

    move-object/from16 v0, p0

    .line 8491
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

    .line 8494
    :cond_0
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 8500
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v9

    invoke-static {v9}, Lcom/dualcore/teracookie/Automation;->accountIdFromNodes(Ljava/util/List;)Ljava/lang/String;

    move-result-object v9

    .line 8501
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    const-string v12, ""

    if-eqz v11, :cond_1

    .line 8502
    const-string v9, "account_id"

    invoke-static {v0, v9, v12}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_0

    .line 8503
    :cond_1
    invoke-static {v0, v9}, Lcom/dualcore/teracookie/Automation;->resolveAccountKey(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 8505
    :goto_0
    :try_start_0
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    move-result v11

    if-nez v11, :cond_2

    return v10

    :cond_2
    const-wide/16 v13, 0x7530

    .line 8511
    invoke-static {v0, v7, v13, v14}, Lcom/dualcore/teracookie/Automation;->awaitResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    move-result v11

    const-wide/16 v13, 0x61a8

    if-nez v11, :cond_3

    .line 8516
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->dismissNotRespondingDialog(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    .line 8517
    invoke-static {v0, v7, v13, v14}, Lcom/dualcore/teracookie/Automation;->awaitResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    move-result v11

    if-nez v11, :cond_3

    .line 8518
    const-string v1, "host_main_not_reached"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    :cond_3
    const-wide/16 v13, 0x3a98

    .line 8527
    invoke-static {v0, v13, v14}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z

    const-wide/16 v15, 0x9c4

    .line 8528
    invoke-static/range {v15 .. v16}, Ljava/lang/Thread;->sleep(J)V

    const/4 v11, 0x5

    .line 8535
    invoke-static {v0, v7, v5, v11}, Lcom/dualcore/teracookie/Automation;->tapUntil(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v7

    if-nez v7, :cond_4

    .line 8536
    const-string v1, "side_menu_not_opened"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    .line 8539
    :cond_4
    const-string v7, "ok_side_menu"

    invoke-static {v0, v7}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    .line 8541
    invoke-static {v0, v5}, Lcom/dualcore/teracookie/Automation;->tapResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 8542
    const-string v1, "switch_entry_not_found"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    :cond_5
    const-wide/16 v13, 0x4e20

    .line 8546
    invoke-static {v0, v4, v13, v14}, Lcom/dualcore/teracookie/Automation;->awaitResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    move-result v5

    if-nez v5, :cond_6

    .line 8547
    const-string v1, "login_history_not_opened"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    .line 8550
    :cond_6
    const-string v5, "ok_login_history"

    invoke-static {v0, v5}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    const-wide/16 v13, 0x5dc

    .line 8551
    invoke-static {v13, v14}, Ljava/lang/Thread;->sleep(J)V

    const-wide/16 v13, 0x3e8

    .line 8557
    invoke-static {v0, v6, v13, v14}, Lcom/dualcore/teracookie/Automation;->awaitLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    move-result v5

    move v7, v10

    :goto_1
    const/4 v11, 0x3

    if-ge v7, v11, :cond_8

    if-nez v5, :cond_8

    .line 8559
    invoke-static {v0, v4}, Lcom/dualcore/teracookie/Automation;->tapLastResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_7

    .line 8560
    const-string v1, "history_row_not_found"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    :cond_7
    const-wide/16 v13, 0x3a98

    .line 8567
    invoke-static {v0, v6, v13, v14}, Lcom/dualcore/teracookie/Automation;->awaitLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    move-result v5

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_8
    if-nez v5, :cond_9

    .line 8570
    const-string v1, "login_page_not_opened"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    .line 8573
    :cond_9
    const-string v4, "ok_login_page"

    invoke-static {v0, v4}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    const-wide/16 v4, 0x5dc

    .line 8574
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 8576
    const-string v4, "Google"

    invoke-static {v0, v4, v6}, Lcom/dualcore/teracookie/Automation;->tapLabelBlind(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_a

    .line 8577
    const-string v1, "google_button_not_found"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    :cond_a
    const-wide/16 v4, 0x61a8

    .line 8580
    invoke-static {v0, v3, v4, v5}, Lcom/dualcore/teracookie/Automation;->awaitPackage(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    move-result v6

    if-nez v6, :cond_b

    .line 8581
    const-string v1, "google_picker_not_opened"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    .line 8586
    :cond_b
    const-string v4, "@"

    const-wide/16 v5, 0x61a8

    invoke-static {v0, v3, v4, v5, v6}, Lcom/dualcore/teracookie/Automation;->awaitForeignLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v3

    if-nez v3, :cond_c

    .line 8587
    const-string v1, "google_picker_empty"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    .line 8590
    :cond_c
    const-string v3, "ok_picker_readable"

    invoke-static {v0, v3}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    const-wide/16 v3, 0x4b0

    .line 8591
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    .line 8593
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v3

    if-eqz v3, :cond_d

    return v10

    .line 8594
    :cond_d
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->tapUntriedEmail(Lcom/dualcore/teracookie/RewardAccessibilityService;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_e

    .line 8596
    const-string v1, "no_untried_email"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    .line 8600
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->dismissAccountPicker(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    return v10

    .line 8603
    :cond_e
    invoke-static {v0, v3}, Lcom/dualcore/teracookie/Automation;->markEmailTried(Landroid/content/Context;Ljava/lang/String;)V

    .line 8604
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

    .line 8607
    const-string v4, "com.dubox.drive"

    const-wide/32 v5, 0xea60

    invoke-static {v0, v4, v5, v6}, Lcom/dualcore/teracookie/Automation;->awaitPackage(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;J)Z

    move-result v4

    if-nez v4, :cond_f

    .line 8608
    const-string v1, "host_did_not_return"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    .line 8628
    :cond_f
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->dismissNotRespondingDialog(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-wide/16 v4, 0x4650

    .line 8629
    invoke-static {v0, v4, v5}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z

    move-result v6

    if-nez v6, :cond_10

    .line 8630
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->dismissNotRespondingDialog(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    .line 8631
    invoke-static {v0, v4, v5}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z

    .line 8634
    :cond_10
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->accountIdFromNodes(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4

    .line 8635
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_12

    .line 8641
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v4

    if-eqz v4, :cond_11

    return v10

    .line 8642
    :cond_11
    const-string v4, "after_unreadable_relaunch"

    invoke-static {v0, v4}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    .line 8643
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->launchHostCleanTask(Landroid/content/Context;)Z

    .line 8644
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->dismissNotRespondingDialog(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-wide/16 v4, 0x61a8

    .line 8645
    invoke-static {v0, v4, v5}, Lcom/dualcore/teracookie/Automation;->awaitAccountLine(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z

    .line 8646
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->accountIdFromNodes(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4

    .line 8648
    :cond_12
    invoke-static {v3, v9, v0}, Lcom/dualcore/teracookie/Automation;->sameAccountEmail(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    move-result v5

    .line 8649
    invoke-static {v9, v4, v3, v5}, Lcom/dualcore/teracookie/Automation;->isAccountSwitchChanged(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_16

    .line 8653
    invoke-static {v0, v3, v4}, Lcom/dualcore/teracookie/Automation;->accountIdForEmailAndStorage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 8654
    invoke-static {v0, v3, v6}, Lcom/dualcore/teracookie/Automation;->rememberEmailAccount(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 8655
    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_13

    .line 8656
    invoke-static {v0, v4, v3}, Lcom/dualcore/teracookie/Automation;->rememberEmailAtStorage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    .line 8659
    :cond_13
    :try_start_1
    invoke-static {v0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 8660
    invoke-interface {v4, v1, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 8661
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "email_of_"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 8662
    invoke-interface {v4, v11, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "email_shown_"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 8663
    invoke-interface {v4, v11, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 8664
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_15

    .line 8665
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 8666
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_14

    move-object v7, v8

    :cond_14
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 8665
    invoke-interface {v3, v1, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 8668
    :cond_15
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2

    .line 8672
    :catch_0
    :try_start_2
    invoke-static {v0, v6}, Lcom/dualcore/teracookie/Automation;->rememberAccount(Landroid/content/Context;Ljava/lang/String;)V

    .line 8673
    sget-object v1, Lcom/dualcore/teracookie/Automation;->pickedDisplayName:Ljava/lang/String;

    invoke-static {v0, v6, v1}, Lcom/dualcore/teracookie/Automation;->rememberAccountName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    move-object v4, v6

    .line 8675
    :cond_16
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

    .line 8682
    :catch_1
    const-string v1, "exception"

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->logStep(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)V

    return v10

    .line 8679
    :catch_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    return v10
.end method

.method public static tapBonusBag(Ljava/lang/Object;)Z
    .locals 16

    move-object/from16 v0, p0

    .line 1583
    instance-of v1, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 1586
    :cond_0
    check-cast v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 1587
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x2ee0

    add-long/2addr v5, v3

    move v1, v2

    .line 1590
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    cmp-long v7, v7, v5

    const-string v8, "TBHelper"

    if-gez v7, :cond_f

    .line 1591
    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v7

    .line 1592
    sput-object v7, Lcom/dualcore/teracookie/Automation;->lastBonusBagNodes:Ljava/util/List;

    .line 1597
    invoke-static {v7}, Lcom/dualcore/teracookie/ScreenClassifier;->skipHomeBonusBagSearch(Ljava/util/List;)Z

    move-result v9

    const-string v10, "}"

    if-eqz v9, :cond_1

    .line 1598
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "event bonus_bag_search_shortcut {\"reason\":\"known_non_home_panel\",\"elapsedMs\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1599
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v3

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1598
    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1608
    :cond_1
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->isHostLoadingDialog(Ljava/util/List;)Z

    move-result v9

    .line 1607
    invoke-static {v7, v9}, Lcom/dualcore/teracookie/ScreenClassifier;->bonusBagStopReason(Ljava/util/List;Z)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_2

    .line 1610
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "event bonus_bag_search_shortcut {\"reason\":\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\",\"elapsedMs\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1612
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v3

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1610
    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_2
    if-eqz v7, :cond_b

    .line 1616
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

    .line 1617
    iget-boolean v13, v12, La/A;->h:Z

    if-eqz v13, :cond_3

    iget-object v13, v12, La/A;->c:Ljava/lang/String;

    if-nez v13, :cond_4

    goto :goto_1

    .line 1620
    :cond_4
    iget-object v13, v12, La/A;->c:Ljava/lang/String;

    const-string v14, "bonus_bag"

    invoke-virtual {v13, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_5

    iget-object v13, v12, La/A;->c:Ljava/lang/String;

    const-string v14, "treasure_chest"

    .line 1621
    invoke-virtual {v13, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_5

    goto :goto_1

    .line 1624
    :cond_5
    invoke-virtual {v12}, La/A;->a()I

    move-result v13

    .line 1625
    invoke-virtual {v12}, La/A;->b()I

    move-result v14

    if-lez v13, :cond_3

    if-gtz v14, :cond_6

    goto :goto_1

    .line 1637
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

    .line 1640
    invoke-static {v7, v13, v14, v2}, Lcom/dualcore/teracookie/Automation;->closeSitsNear(Ljava/util/List;III)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 1641
    div-int/lit8 v9, v2, 0x4

    sub-int v9, v13, v9

    .line 1642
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

    .line 1648
    :cond_9
    :goto_3
    const-string v2, "com.dubox.drive"

    invoke-virtual {v0, v13, v14, v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 1649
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

    .line 1653
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_4
    const/4 v0, 0x1

    goto :goto_5

    .line 1655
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

    .line 1668
    :cond_b
    sget-boolean v2, Lcom/dualcore/teracookie/Automation;->giftCardFallbackCooldown:Z

    if-nez v2, :cond_c

    .line 1669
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

    .line 1673
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sub-long/2addr v11, v3

    sget-boolean v7, Lcom/dualcore/teracookie/Automation;->giftCardFallbackCooldown:Z

    .line 1672
    invoke-static {v11, v12, v1, v2, v7}, Lcom/dualcore/teracookie/ScreenClassifier;->giftCardFallbackReady(JIZZ)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 1675
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "event bonus_bag_alternative_ready {\"elapsedMs\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1677
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1675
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

    .line 1684
    :try_start_1
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_0

    .line 1686
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    return v2

    .line 1693
    :cond_f
    sget-object v0, Lcom/dualcore/teracookie/Automation;->lastBonusBagNodes:Ljava/util/List;

    const-string v1, "event bonus_bag_search_timeout {\"elapsedMs\":"

    if-eqz v0, :cond_10

    .line 1694
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1695
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ",\"shape\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/dualcore/teracookie/Automation;->lastBonusBagNodes:Ljava/util/List;

    .line 1696
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->bonusBagShape(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1694
    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8

    .line 1698
    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1699
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ",\"shape\":\"no_nodes\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1698
    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_8
    const/4 v0, 0x0

    return v0
.end method

.method private static tapDialogRow(Lcom/dualcore/teracookie/RewardAccessibilityService;[Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 8438
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 8442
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

    .line 8446
    :cond_2
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 8447
    invoke-static {v3, p1}, Lcom/dualcore/teracookie/Automation;->matchesDialogRow(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_0

    .line 8450
    :cond_3
    invoke-virtual {v2}, La/A;->a()I

    move-result v4

    if-lez v4, :cond_1

    invoke-virtual {v2}, La/A;->b()I

    move-result v4

    if-gtz v4, :cond_4

    goto :goto_0

    .line 8453
    :cond_4
    invoke-virtual {v2}, La/A;->a()I

    move-result p1

    invoke-virtual {v2}, La/A;->b()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    .line 8454
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "event "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " {\"label\":\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"x\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 8455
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

    .line 8454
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

    .line 10694
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p3

    .line 10695
    :goto_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->stopped(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result p3

    if-nez p3, :cond_5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p3

    cmp-long p3, p3, v0

    if-gez p3, :cond_5

    .line 10696
    invoke-virtual {p0, p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->readForeignWindow(Ljava/lang/String;)Ljava/util/List;

    move-result-object p3

    if-eqz p3, :cond_4

    .line 10698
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

    .line 10699
    iget-boolean v2, p4, La/A;->h:Z

    if-nez v2, :cond_1

    goto :goto_1

    .line 10702
    :cond_1
    invoke-static {p4}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    .line 10705
    :cond_2
    invoke-virtual {p4}, La/A;->a()I

    move-result v2

    if-lez v2, :cond_0

    invoke-virtual {p4}, La/A;->b()I

    move-result v2

    if-gtz v2, :cond_3

    goto :goto_1

    .line 10708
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

    .line 10713
    invoke-static {p3, p4}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    :cond_5
    const/4 p0, 0x0

    return p0
.end method

.method public static tapKnownCloseControl(Ljava/lang/Object;)Z
    .locals 20

    move-object/from16 v0, p0

    .line 4165
    const-string v1, "close"

    .line 0
    const-string v2, "event ad_end_card_closed {\"x\":"

    const-string v3, "event ad_end_card_waiting {\"watchedMs\":"

    const-string v4, "event close_refused_countdown {\"remainingSeconds\":"

    .line 4165
    instance-of v5, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v6, 0x0

    if-nez v5, :cond_0

    return v6

    .line 4168
    :cond_0
    move-object v5, v0

    check-cast v5, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 4169
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->rememberService(Ljava/lang/Object;)V

    .line 4175
    :try_start_0
    invoke-virtual {v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    const-wide/16 v7, 0x12c

    .line 4176
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V

    .line 4177
    invoke-virtual {v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_2

    .line 4178
    const-string v7, "TBHelper"

    if-eqz v0, :cond_34

    :try_start_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_1

    goto/16 :goto_19

    .line 4194
    :cond_1
    invoke-static {v0}, Lcom/dualcore/teracookie/AdCountdownProbe;->fromSnapshot(Ljava/util/List;)I

    move-result v8
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2

    .line 4195
    const-string v9, "}"

    if-ltz v8, :cond_2

    .line 4196
    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    .line 4214
    :cond_2
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->isAdEndCard(Ljava/util/List;)Z

    move-result v4

    const-wide/16 v10, 0x4b0

    if-eqz v4, :cond_5

    .line 4218
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentAdElapsedMs()J

    move-result-wide v12

    const-wide/16 v14, 0x7530

    cmp-long v4, v12, v14

    if-gez v4, :cond_3

    .line 4220
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    .line 4224
    :cond_3
    invoke-static {v5}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v3

    .line 4225
    invoke-static {v5}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result v4

    mul-int/lit16 v14, v3, 0x38a

    .line 4226
    div-int/lit16 v14, v14, 0x3e8

    mul-int/lit8 v15, v4, 0x68

    .line 4227
    div-int/lit16 v15, v15, 0x3e8
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_2

    .line 4228
    :try_start_3
    invoke-virtual {v5, v14, v15}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 4232
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->noteFallbackCloseUsed()V

    .line 4233
    invoke-static {v5}, Lcom/dualcore/teracookie/Automation;->noteAdCloseDispatched(Ljava/lang/Object;)V

    .line 4235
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

    .line 4241
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V

    const/4 v0, 0x1

    return v0

    .line 4301
    :cond_5
    invoke-static {v0}, Lcom/dualcore/teracookie/AdCountdownProbe;->fromSnapshot(Ljava/util/List;)I

    move-result v2

    if-gez v2, :cond_6

    const/4 v2, 0x1

    goto :goto_0

    :cond_6
    const/4 v2, 0x0

    .line 4303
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

    .line 4306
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

    .line 4307
    iget-boolean v12, v4, La/A;->h:Z

    if-nez v12, :cond_9

    goto :goto_2

    .line 4310
    :cond_9
    iget-object v12, v4, La/A;->c:Ljava/lang/String;

    if-nez v12, :cond_a

    move-object v12, v8

    goto :goto_3

    :cond_a
    iget-object v12, v4, La/A;->c:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v12

    .line 4311
    :goto_3
    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 4312
    invoke-virtual {v12, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_b

    const-string v13, "video_common_alert"

    invoke-virtual {v12, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_b

    const-string v12, "confirm to close"

    .line 4313
    invoke-virtual {v4, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_b

    const-string v12, "\ud655\uc778 \ud6c4 \ub2eb"

    .line 4314
    invoke-virtual {v4, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_b

    const-string v12, "\ubcf4\uc0c1\uc744 \ud3ec\uae30"

    .line 4315
    invoke-virtual {v4, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_8

    :cond_b
    const/4 v3, 0x1

    goto :goto_4

    :cond_c
    const/4 v3, 0x0

    .line 4320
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

    .line 4321
    iget-boolean v10, v12, La/A;->h:Z

    if-eqz v10, :cond_21

    iget-boolean v10, v12, La/A;->f:Z

    if-nez v10, :cond_e

    goto/16 :goto_f

    .line 4324
    :cond_e
    iget-object v10, v12, La/A;->c:Ljava/lang/String;

    if-nez v10, :cond_f

    move-object v10, v8

    goto :goto_6

    :cond_f
    iget-object v10, v12, La/A;->c:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v10

    .line 4325
    :goto_6
    invoke-static {v12}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    move-object/from16 v16, v4

    .line 4327
    const-string v4, "alertview_confirm"

    invoke-virtual {v10, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_11

    const-string v4, "alertview_ok"

    .line 4328
    invoke-virtual {v10, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_11

    const-string v4, "close it"

    .line 4329
    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11

    const-string v4, "\uad11\uace0 \ub2eb\uae30"

    .line 4330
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

    .line 4332
    invoke-virtual {v12}, La/A;->a()I

    move-result v4

    if-lez v4, :cond_13

    invoke-virtual {v12}, La/A;->b()I

    move-result v4

    if-lez v4, :cond_13

    .line 4333
    invoke-virtual {v12}, La/A;->a()I

    move-result v0

    invoke-virtual {v12}, La/A;->b()I

    move-result v1

    invoke-virtual {v5, v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v0

    .line 4334
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "event close_confirmation_accepted {\"id\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4336
    iget-object v2, v12, La/A;->c:Ljava/lang/String;

    if-nez v2, :cond_12

    goto :goto_9

    :cond_12
    iget-object v8, v12, La/A;->c:Ljava/lang/String;

    :goto_9
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4337
    invoke-virtual {v12}, La/A;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, La/A;->b()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",\"ageMs\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4338
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentAdElapsedMs()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4334
    invoke-static {v7, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 4343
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

    .line 4344
    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_14

    const-string v4, "\uacc4\uc18d"

    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_14

    const-string v4, "\uc774\uc5b4 \ubcf4\uae30"

    .line 4345
    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_14

    const-string v4, "\ub2e4\uc2dc \uc2dc\uc791"

    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_20

    .line 4346
    :cond_14
    invoke-virtual {v12}, La/A;->a()I

    move-result v4

    if-lez v4, :cond_20

    invoke-virtual {v12}, La/A;->b()I

    move-result v4

    if-lez v4, :cond_20

    .line 4347
    invoke-virtual {v12}, La/A;->a()I

    move-result v0

    invoke-virtual {v12}, La/A;->b()I

    move-result v1

    invoke-virtual {v5, v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v0

    .line 4348
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "event close_confirmation_declined {\"id\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4350
    iget-object v2, v12, La/A;->c:Ljava/lang/String;

    if-nez v2, :cond_15

    move-object v2, v8

    goto :goto_a

    :cond_15
    iget-object v2, v12, La/A;->c:Ljava/lang/String;

    :goto_a
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4351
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

    .line 4348
    invoke-static {v7, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_1f

    .line 4358
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0xafc8

    add-long/2addr v0, v2

    .line 4359
    :goto_b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-gez v2, :cond_1f

    const-wide/16 v2, 0x5dc

    .line 4360
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 4361
    invoke-virtual {v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_1e

    .line 4362
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_16

    goto :goto_e

    .line 4367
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

    .line 4368
    iget-boolean v9, v7, La/A;->h:Z

    if-nez v9, :cond_18

    goto :goto_c

    .line 4371
    :cond_18
    iget-object v9, v7, La/A;->c:Ljava/lang/String;

    if-nez v9, :cond_19

    move-object v7, v8

    goto :goto_d

    :cond_19
    iget-object v7, v7, La/A;->c:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    .line 4372
    :goto_d
    invoke-virtual {v7, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_1a

    const/4 v3, 0x1

    .line 4375
    :cond_1a
    const-string v9, "mbridge_vfpv"

    invoke-virtual {v7, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_1b

    const-string v9, "tt_video_reward_container"

    .line 4376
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

    .line 4392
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

    .line 4393
    iget-boolean v6, v3, La/A;->h:Z

    if-eqz v6, :cond_23

    iget-boolean v6, v3, La/A;->f:Z

    if-nez v6, :cond_24

    goto :goto_10

    .line 4396
    :cond_24
    iget-object v6, v3, La/A;->c:Ljava/lang/String;

    if-nez v6, :cond_25

    move-object v6, v8

    goto :goto_11

    :cond_25
    iget-object v6, v3, La/A;->c:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    .line 4397
    :goto_11
    invoke-static {v3}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v10

    .line 4408
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->rewardCountdownActive()Z

    move-result v11

    if-nez v11, :cond_27

    const-string v11, "m-playable-skip"

    .line 4409
    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_26

    const-string v11, "com.dubox.drive:id/m-playable-skip"

    .line 4410
    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_27

    :cond_26
    move v11, v4

    goto :goto_12

    :cond_27
    const/4 v11, 0x0

    .line 4411
    :goto_12
    const-string v12, "close-or-skip"

    invoke-virtual {v6, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_29

    const-string v12, "close_or_skip"

    .line 4412
    invoke-virtual {v6, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_29

    if-nez v11, :cond_29

    const-string v12, ":id/close"

    .line 4414
    invoke-virtual {v6, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_29

    .line 4422
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_29

    const-string v12, "closebutton"

    .line 4423
    invoke-virtual {v6, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_29

    const-string v12, "tt_video_ad_close_layout"

    .line 4424
    invoke-virtual {v6, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_29

    const-string v6, "close button"

    .line 4425
    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_29

    .line 4426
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

    .line 4449
    :goto_14
    sget-wide v16, Lcom/dualcore/teracookie/Automation;->lastAdStartMs:J

    const-wide/16 v18, 0x0

    cmp-long v12, v16, v18

    if-eqz v12, :cond_2a

    if-eqz v11, :cond_2b

    :cond_2a
    const-string v11, "skip"

    .line 4450
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2c

    const-string v11, "skip ad"

    .line 4451
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2c

    const-string v11, "\uac74\ub108\ub6f0\uae30"

    .line 4452
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2c

    const-string v11, "\uad11\uace0 \uac74\ub108\ub6f0\uae30"

    .line 4453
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

    .line 4455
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

    .line 4468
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

    .line 4480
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

    .line 4483
    :cond_31
    :try_start_7
    invoke-virtual {v3}, La/A;->a()I

    move-result v0

    invoke-virtual {v3}, La/A;->b()I

    move-result v1

    invoke-virtual {v5, v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v0

    .line 4484
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "event known_close_tapped {\"id\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4485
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

    .line 4486
    invoke-virtual {v3}, La/A;->b()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4484
    invoke-static {v7, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_33

    .line 4489
    invoke-static {v5}, Lcom/dualcore/teracookie/Automation;->noteAdCloseDispatched(Ljava/lang/Object;)V

    const-wide/16 v1, 0x4b0

    .line 4490
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    :cond_33
    return v0

    .line 4179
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

    .line 4494
    :catch_5
    :goto_1b
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    return v0
.end method

.method private static tapLabel(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;I)Z
    .locals 4

    .line 6410
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 6414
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

    .line 6415
    iget-boolean v3, v2, La/A;->h:Z

    if-nez v3, :cond_2

    goto :goto_0

    .line 6418
    :cond_2
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_0

    .line 6421
    :cond_3
    invoke-virtual {v2}, La/A;->a()I

    move-result v3

    .line 6422
    invoke-virtual {v2}, La/A;->b()I

    move-result v2

    add-int/2addr v2, p2

    if-lez v3, :cond_1

    if-gtz v2, :cond_4

    goto :goto_0

    .line 6426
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

    .line 6439
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 6443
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

    .line 6444
    iget-boolean v3, v2, La/A;->h:Z

    if-nez v3, :cond_2

    goto :goto_0

    .line 6447
    :cond_2
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v3

    .line 6448
    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_0

    :cond_3
    if-eqz p2, :cond_4

    .line 6451
    invoke-virtual {v3, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_0

    .line 6454
    :cond_4
    invoke-virtual {v2}, La/A;->a()I

    move-result v3

    if-lez v3, :cond_1

    invoke-virtual {v2}, La/A;->b()I

    move-result v3

    if-gtz v3, :cond_5

    goto :goto_0

    .line 6457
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

    .line 9389
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 9394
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

    .line 9395
    iget-boolean v4, v3, La/A;->h:Z

    if-eqz v4, :cond_1

    iget-object v4, v3, La/A;->c:Ljava/lang/String;

    if-nez v4, :cond_2

    goto :goto_0

    .line 9398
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

    .line 9401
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

    .line 9405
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

    .line 5198
    :cond_0
    iget-boolean v1, p1, La/A;->f:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {p0, p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->J(La/A;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v2

    .line 5201
    :cond_1
    invoke-virtual {p1}, La/A;->a()I

    move-result v1

    .line 5202
    invoke-virtual {p1}, La/A;->b()I

    move-result p1

    if-lez v1, :cond_2

    if-lez p1, :cond_2

    .line 5203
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

    .line 4513
    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-nez v1, :cond_0

    return-void

    .line 4516
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 4518
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 4519
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->hasPangleContainer(Ljava/util/List;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 4522
    :cond_1
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/dualcore/teracookie/Automation;->findTopRightClose(Ljava/util/List;II)La/A;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    .line 4526
    :cond_2
    invoke-virtual {v1}, La/A;->a()I

    move-result v2

    invoke-virtual {v1}, La/A;->b()I

    move-result v3

    const-string v4, "com.dubox.drive"

    invoke-virtual {p0, v2, v3, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z

    move-result v2

    .line 4527
    const-string v3, "TBHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 4528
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

    .line 4527
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v2, :cond_4

    .line 4531
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->noteAdCloseDispatched(Ljava/lang/Object;)V

    const-wide/16 v0, 0x4b0

    .line 4532
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_1

    :cond_3
    :goto_0
    return-void

    .line 4535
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

    .line 9370
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 9374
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

    .line 9375
    iget-boolean v3, v2, La/A;->h:Z

    if-eqz v3, :cond_1

    iget-object v3, v2, La/A;->c:Ljava/lang/String;

    if-nez v3, :cond_2

    goto :goto_0

    .line 9378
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

    .line 9381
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

    .line 8697
    :goto_0
    const-string v3, "}"

    const-string v4, "\",\"expect\":\""

    const-string v5, "event tap_until_failed {\"tap\":\""

    const-string v6, "TBHelper"

    const/4 v7, 0x1

    if-ge v1, p3, :cond_4

    .line 8698
    invoke-static {p0, p2}, Lcom/dualcore/teracookie/Automation;->findResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)La/A;

    move-result-object v2

    if-eqz v2, :cond_0

    return v7

    .line 8701
    :cond_0
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/Automation;->tapResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 8702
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

    .line 8709
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    .line 8710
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

    .line 8715
    :cond_4
    invoke-static {p0, p2}, Lcom/dualcore/teracookie/Automation;->findResource(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)La/A;

    move-result-object p0

    if-eqz p0, :cond_5

    move v0, v7

    :cond_5
    if-nez v0, :cond_6

    .line 8720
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

    .line 9478
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->readPickerFully(Lcom/dualcore/teracookie/RewardAccessibilityService;)Ljava/util/List;

    move-result-object v1

    .line 9490
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 9502
    sget-object v3, Lcom/dualcore/teracookie/Automation;->lastPickedEmail:Ljava/lang/String;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    if-eqz v1, :cond_1

    move v3, v5

    .line 9503
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v3, v6, :cond_1

    .line 9504
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La/A;

    if-eqz v6, :cond_0

    .line 9505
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

    .line 9515
    :goto_1
    invoke-static {v1}, Lcom/dualcore/teracookie/Automation;->rememberPickerRoster(Ljava/util/List;)V

    .line 9516
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->dailyGoalsMet(Landroid/content/Context;)Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_2

    return-object v7

    .line 9517
    :cond_2
    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->learnPickerNames(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/util/List;)V

    .line 9518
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

    .line 9519
    :goto_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v5, v7, :cond_f

    add-int v7, v3, v5

    .line 9520
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v17

    rem-int v7, v7, v17

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La/A;

    if-eqz v7, :cond_d

    .line 9521
    iget-boolean v4, v7, La/A;->h:Z

    if-nez v4, :cond_3

    move/from16 v19, v3

    goto/16 :goto_4

    :cond_3
    add-int/lit8 v13, v13, 0x1

    .line 9525
    invoke-static {v7}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v4

    .line 9526
    invoke-virtual {v4, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_c

    invoke-virtual {v4, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_4

    goto/16 :goto_6

    :cond_4
    add-int/lit8 v14, v14, 0x1

    .line 9533
    invoke-static {v0, v4}, Lcom/dualcore/teracookie/Automation;->emailTried(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v18

    move/from16 v19, v3

    const/16 v3, 0x20

    if-eqz v18, :cond_9

    add-int/lit8 v15, v15, 0x1

    .line 9539
    sget-object v7, Lcom/dualcore/teracookie/Automation;->emailsTriedThisRun:Ljava/util/Set;

    invoke-interface {v7, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    const-string v7, "used_this_run"

    goto :goto_3

    .line 9540
    :cond_5
    invoke-static {v0, v4}, Lcom/dualcore/teracookie/Automation;->accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    .line 9541
    invoke-static {v0, v4}, Lcom/dualcore/teracookie/Automation;->accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Lcom/dualcore/teracookie/Automation;->accountDoneToday(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 9542
    const-string v7, "done_today"

    goto :goto_3

    .line 9543
    :cond_6
    const-string v7, "in_use"

    .line 9544
    :goto_3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x3d

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9548
    invoke-static {v0, v4}, Lcom/dualcore/teracookie/Automation;->emailAccountSpent(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    add-int/lit8 v3, v16, 0x1

    const/4 v4, 0x1

    if-le v14, v4, :cond_7

    if-lt v3, v14, :cond_7

    .line 9558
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

    .line 9565
    invoke-virtual {v7}, La/A;->a()I

    move-result v18

    if-lez v18, :cond_b

    invoke-virtual {v7}, La/A;->b()I

    move-result v18

    if-gtz v18, :cond_a

    goto :goto_5

    .line 9570
    :cond_a
    invoke-virtual {v7}, La/A;->a()I

    move-result v3

    invoke-virtual {v7}, La/A;->b()I

    move-result v7

    invoke-virtual {v0, v3, v7}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 9571
    sget-object v0, Lcom/dualcore/teracookie/Automation;->lastPickerLabel:Ljava/lang/String;

    sput-object v0, Lcom/dualcore/teracookie/Automation;->pickedDisplayName:Ljava/lang/String;

    .line 9572
    sput-object v4, Lcom/dualcore/teracookie/Automation;->lastPickedEmail:Ljava/lang/String;

    .line 9573
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "event account_picker_pick {\"picked\":\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\",\"emails\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",\"skipped\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9576
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 9573
    invoke-static {v12, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v4

    .line 9566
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

    .line 9527
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_e

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v7, 0x1e

    if-gt v3, v7, :cond_e

    .line 9528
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

    .line 9582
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

    .line 9602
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

    .line 9603
    iget-boolean v3, v2, La/A;->h:Z

    if-nez v3, :cond_12

    goto :goto_9

    .line 9606
    :cond_12
    invoke-static {v2}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v2

    .line 9607
    invoke-virtual {v2, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-virtual {v2, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_13

    goto :goto_9

    .line 9610
    :cond_13
    invoke-static {v0, v2}, Lcom/dualcore/teracookie/Automation;->accountOfEmail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 9611
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_11

    invoke-static {v0, v3}, Lcom/dualcore/teracookie/Automation;->accountDoneToday(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_14

    goto :goto_9

    .line 9614
    :cond_14
    const-string v4, "account_id"

    const-string v5, ""

    invoke-static {v0, v4, v5}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4, v0}, Lcom/dualcore/teracookie/Automation;->sameAccountEmail(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_15

    goto :goto_9

    .line 9619
    :cond_15
    invoke-static {v0, v3}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    const/16 v5, 0xc8

    if-lt v4, v5, :cond_16

    goto :goto_9

    .line 9624
    :cond_16
    invoke-static {v0, v3}, Lcom/dualcore/teracookie/Automation;->clearAccountDone(Landroid/content/Context;Ljava/lang/String;)V

    .line 9626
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

    .line 9632
    invoke-static/range {p0 .. p0}, Lcom/dualcore/teracookie/Automation;->markAllAccountsSpent(Landroid/content/Context;)V

    :cond_18
    const/4 v0, 0x0

    return-object v0
.end method

.method public static text(Landroid/content/Context;)I
    .locals 2

    .line 11107
    const-string v0, "tj_text"

    const v1, -0xe0c09

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private static text(La/A;)Ljava/lang/String;
    .locals 1

    .line 6464
    iget-object v0, p0, La/A;->d:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, La/A;->d:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 6465
    iget-object p0, p0, La/A;->d:Ljava/lang/String;

    return-object p0

    .line 6467
    :cond_0
    iget-object v0, p0, La/A;->e:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 6468
    iget-object p0, p0, La/A;->e:Ljava/lang/String;

    return-object p0

    .line 6470
    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method private static textView(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 0

    .line 12079
    invoke-virtual {p0, p1}, Lcom/dualcore/teracookie/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 12080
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

    .line 6810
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

    .line 9129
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

    .line 9130
    iget-boolean v3, v2, La/A;->h:Z

    if-nez v3, :cond_2

    goto :goto_0

    .line 9133
    :cond_2
    iget v3, v2, La/A;->k:I

    iget v4, v2, La/A;->i:I

    sub-int/2addr v3, v4

    .line 9134
    iget v4, v2, La/A;->l:I

    iget v5, v2, La/A;->j:I

    sub-int/2addr v4, v5

    if-lez v3, :cond_1

    if-gtz v4, :cond_3

    goto :goto_0

    .line 9138
    :cond_3
    iget v5, v2, La/A;->i:I

    iget v6, v2, La/A;->k:I

    add-int/2addr v5, v6

    const/4 v6, 0x2

    div-int/2addr v5, v6

    .line 9139
    iget v7, v2, La/A;->j:I

    iget v8, v2, La/A;->l:I

    add-int/2addr v7, v8

    div-int/2addr v7, v6

    mul-int/lit8 v8, p1, 0x51

    .line 9140
    div-int/lit8 v8, v8, 0x64

    if-lt v5, v8, :cond_1

    if-gt v5, p1, :cond_1

    mul-int/lit8 v8, p2, 0x11

    div-int/lit8 v8, v8, 0x64

    if-le v7, v8, :cond_4

    goto :goto_0

    .line 9143
    :cond_4
    iget-object v8, v2, La/A;->b:Ljava/lang/String;

    if-nez v8, :cond_5

    const-string v2, ""

    goto :goto_1

    :cond_5
    iget-object v2, v2, La/A;->b:Ljava/lang/String;

    .line 9144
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

    .line 9146
    new-array v0, v6, [I

    aput v5, v0, v10

    aput v7, v0, v9

    goto :goto_0

    .line 9148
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

    .line 9150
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

    .line 11124
    const-string v0, "tj_track"

    const v1, -0xd8cebd

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static tryAlternateAdEscape(Ljava/lang/Object;J)Z
    .locals 9

    .line 3328
    const-string v0, "skip"

    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 3331
    :cond_0
    invoke-static {p1, p2}, Lcom/dualcore/teracookie/Automation;->mayCloseNow(J)Z

    move-result p1

    if-nez p1, :cond_1

    return v2

    .line 3334
    :cond_1
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 3336
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_b

    .line 3337
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_2

    goto/16 :goto_3

    .line 3341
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

    .line 3342
    iget-boolean v5, p2, La/A;->h:Z

    if-nez v5, :cond_4

    goto :goto_0

    .line 3345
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

    .line 3346
    :goto_1
    invoke-static {p2}, Lcom/dualcore/teracookie/Automation;->text(La/A;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    .line 3347
    const-string v8, ":id/close"

    invoke-virtual {v5, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_6

    const-string v8, "close-or-skip"

    invoke-virtual {v5, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_6

    const-string v8, "dismiss"

    .line 3348
    invoke-virtual {v5, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_6

    invoke-virtual {v5, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "close"

    .line 3349
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "close button"

    .line 3350
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "skip ad"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "\ub2eb\uae30"

    .line 3351
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "\uac74\ub108\ub6f0\uae30"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 3355
    :cond_6
    invoke-virtual {p2}, La/A;->a()I

    move-result v5

    if-lez v5, :cond_3

    invoke-virtual {p2}, La/A;->b()I

    move-result v5

    if-gtz v5, :cond_7

    goto/16 :goto_0

    .line 3358
    :cond_7
    invoke-virtual {p2}, La/A;->a()I

    move-result v5

    invoke-virtual {p2}, La/A;->b()I

    move-result v7

    invoke-virtual {p0, v5, v7}, Lcom/dualcore/teracookie/RewardAccessibilityService;->tapBlind(II)Z

    move-result v5

    .line 3359
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "event alternate_escape_tapped {\"id\":\""

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3360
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

    .line 3361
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

    .line 3359
    invoke-static {v3, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v5, :cond_3

    const-wide/16 p0, 0x3e8

    .line 3364
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V

    return v4

    .line 3370
    :cond_9
    invoke-virtual {p0, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->performGlobalAction(I)Z

    move-result p0

    .line 3372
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

    .line 3375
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

    .line 3379
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return v2
.end method

.method public static tryTapTopRightAdvance(Ljava/lang/Object;)Z
    .locals 6

    const-string v0, "event ad_advance_page_tapped {\"centerX\":"

    .line 1145
    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 1148
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 1149
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->advancePageBudgetLeft()Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    .line 1153
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v1

    .line 1154
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenWidth(Landroid/content/Context;)I

    move-result v3

    .line 1155
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->deviceScreenHeight(Landroid/content/Context;)I

    move-result v4

    .line 1154
    invoke-static {v1, v3, v4}, Lcom/dualcore/teracookie/Automation;->findTopRightAdvance(Ljava/util/List;II)La/A;

    move-result-object v1

    if-nez v1, :cond_2

    return v2

    .line 1159
    :cond_2
    invoke-virtual {v1}, La/A;->a()I

    move-result v3

    .line 1160
    invoke-virtual {v1}, La/A;->b()I

    move-result v1

    if-lez v3, :cond_5

    if-gtz v1, :cond_3

    goto :goto_0

    .line 1164
    :cond_3
    const-string v4, "com.dubox.drive"

    invoke-virtual {p0, v3, v1, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 1166
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->noteAdvancePageTap()V

    .line 1168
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

    .line 1172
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

    .line 1168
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

    .line 3443
    instance-of v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-eqz v0, :cond_0

    .line 3444
    sget-object v0, Lcom/dualcore/teracookie/Automation;->activeService:Lcom/dualcore/teracookie/ServiceHandle;

    check-cast p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v0, p0}, Lcom/dualcore/teracookie/ServiceHandle;->unregister(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static updateCtaBar(Ljava/lang/Object;I)V
    .locals 1

    .line 12274
    instance-of v0, p0, Lcom/dualcore/teracookie/MainActivity;

    if-nez v0, :cond_0

    return-void

    .line 12277
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/MainActivity;

    .line 12279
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

    .line 12281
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

    .line 11136
    instance-of v0, p0, Lcom/dualcore/teracookie/MainActivity;

    if-nez v0, :cond_0

    return-void

    .line 11139
    :cond_0
    check-cast p0, Lcom/dualcore/teracookie/MainActivity;

    .line 11141
    :try_start_0
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->applyBottomNavigationInsets(Lcom/dualcore/teracookie/MainActivity;)V

    .line 11142
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->calibrateAllAccounts(Landroid/content/Context;)V

    .line 11143
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->fillRing(Lcom/dualcore/teracookie/MainActivity;)V

    .line 11144
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->fillPill(Lcom/dualcore/teracookie/MainActivity;)V

    .line 11145
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->fillTimeline(Lcom/dualcore/teracookie/MainActivity;)V

    .line 11146
    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->fillAccounts(Lcom/dualcore/teracookie/MainActivity;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static viewingMinutes(Lcom/dualcore/teracookie/MainActivity;I)I
    .locals 17

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    .line 12162
    :try_start_0
    new-instance v3, Lorg/json/JSONArray;

    const-string v4, "events"

    const-string v5, "[]"

    move-object/from16 v6, p0

    invoke-static {v6, v4, v5}, Lcom/dualcore/teracookie/Automation;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 12163
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    add-int/lit8 v4, v4, -0x1

    move v5, v0

    move v13, v5

    move-wide v6, v1

    move-wide v10, v6

    :goto_0
    if-ltz v4, :cond_6

    const/16 v8, 0x1e

    if-ge v5, v8, :cond_6

    .line 12164
    :try_start_1
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_0

    goto :goto_3

    .line 12166
    :cond_0
    const-string v9, "type"

    const-string v12, ""

    invoke-virtual {v8, v9, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 12167
    const-string v12, "run_"

    invoke-virtual {v9, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_5

    const-string v12, "round_failed"

    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_5

    const-string v12, "account_handover"

    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    goto :goto_2

    .line 12171
    :cond_1
    const-string v12, "round_complete"

    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2

    goto :goto_3

    .line 12172
    :cond_2
    const-string v9, "details"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_3

    move v14, v0

    goto :goto_1

    .line 12173
    :cond_3
    const-string v12, "round"

    invoke-virtual {v9, v12, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    move v14, v9

    .line 12174
    :goto_1
    const-string v9, "timestampMs"

    invoke-virtual {v8, v9, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v15

    move-wide v8, v15

    move v12, v14

    .line 12175
    invoke-static/range {v8 .. v13}, Lcom/dualcore/teracookie/Automation;->roundInterval(JJII)J

    move-result-wide v8
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    cmp-long v10, v8, v1

    if-lez v10, :cond_4

    add-long/2addr v6, v8

    add-int/lit8 v5, v5, 0x1

    :cond_4
    move v13, v14

    move-wide v10, v15

    goto :goto_3

    :cond_5
    :goto_2
    move v13, v0

    :goto_3
    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    :catch_0
    move v0, v5

    move-wide v1, v6

    :catch_1
    move v5, v0

    move-wide v6, v1

    :cond_6
    move/from16 v0, p1

    .line 12186
    invoke-static {v0, v6, v7, v5}, Lcom/dualcore/teracookie/Automation;->estimateMinutes(IJI)I

    move-result v0

    return v0
.end method

.method private static waitForForeignWindow(J)V
    .locals 4

    .line 5879
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    add-long/2addr v0, p0

    .line 5880
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    cmp-long p0, p0, v0

    if-gez p0, :cond_2

    .line 5881
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->currentNodes()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 5883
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

    .line 5884
    iget-boolean v2, p1, La/A;->h:Z

    if-eqz v2, :cond_0

    iget-object v2, p1, La/A;->a:Ljava/lang/String;

    if-eqz v2, :cond_0

    const-string v2, "com.dualcore.teracookie"

    iget-object p1, p1, La/A;->a:Ljava/lang/String;

    .line 5885
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_1
    const-wide/16 p0, 0xfa

    .line 5891
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 5893
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :cond_2
    return-void
.end method

.method public static warn(Landroid/content/Context;)I
    .locals 2

    .line 11119
    const-string v0, "tj_warn"

    const/16 v1, -0x705d

    invoke-static {p0, v0, v1}, Lcom/dualcore/teracookie/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static wasAdLoadFailure(J)Z
    .locals 0

    .line 2303
    invoke-static {p0, p1}, Lcom/dualcore/teracookie/AdTimingPolicy;->failedLoad(J)Z

    move-result p0

    return p0
.end method

.method public static watchRequestedElapsedMs()J
    .locals 4

    .line 3273
    sget-wide v0, Lcom/dualcore/teracookie/Automation;->watchRequestedAtMs:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 3277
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

    .line 10147
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    if-ge v1, v3, :cond_8

    .line 10148
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v5, 0x2a

    if-ne v3, v5, :cond_5

    .line 10151
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_0

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v3, v5, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 10155
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v1, v3, :cond_1

    return v4

    .line 10159
    :cond_1
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 10166
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    const/4 v4, -0x1

    :goto_2
    if-ltz v2, :cond_3

    .line 10168
    invoke-static {p0, p1, v1, v2}, Lcom/dualcore/teracookie/Automation;->restMatches(Ljava/lang/String;Ljava/lang/String;II)Z

    move-result v5

    if-eqz v5, :cond_2

    move v4, v2

    :cond_2
    add-int/lit8 v2, v2, 0x1

    .line 10167
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    goto :goto_2

    :cond_3
    if-gez v4, :cond_4

    return v0

    :cond_4
    move v2, v4

    goto :goto_0

    .line 10177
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

    .line 10184
    :cond_8
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v2, v1, :cond_9

    return v4

    :cond_9
    const/16 v1, 0x40

    .line 10189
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
