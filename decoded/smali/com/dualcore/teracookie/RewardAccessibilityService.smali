.class public final Lcom/dualcore/teracookie/RewardAccessibilityService;
.super Landroid/accessibilityservice/AccessibilityService;
.source "SourceFile"

# interfaces
.implements La/r;


# static fields
.field public static final s:Ljava/lang/Object;

.field public static final t:Ljava/util/concurrent/atomic/AtomicLong;


# instance fields
.field public final a:Ljava/util/concurrent/ExecutorService;

.field public final b:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final c:Ljava/lang/Object;

.field public final d:Ljava/lang/Object;

.field public final e:Ljava/lang/Object;

.field public final f:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public g:La/w;

.field public h:J

.field public volatile i:Z

.field public volatile j:Z

.field public k:Ljava/util/concurrent/Future;

.field public l:Landroid/os/PowerManager$WakeLock;

.field public m:Landroid/os/PowerManager$WakeLock;

.field public volatile n:Ljava/lang/String;

.field public volatile o:Ljava/lang/String;

.field public volatile p:I

.field public volatile q:J

.field public volatile r:Z

.field public volatile u:J


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->s:Ljava/lang/Object;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, -0x1

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->t:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->a:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->c:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->d:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->e:Ljava/lang/Object;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    const-wide/16 v0, -0x1388

    iput-wide v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->h:J

    const-string v0, ""

    iput-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    iput-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->q:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->u:J

    return-void
.end method

.method public static E(Landroid/view/accessibility/AccessibilityNodeInfo;La/u;ZLa/d;I)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    # Some playable ads expose a very deep accessibility child chain. Bound
    # recursion before getChild() can exhaust the worker stack.
    move/from16 v2, p4
    const/16 v3, 0x20

    if-lt v2, v3, :accessibility_tree_depth_ok

    return-void

    :accessibility_tree_depth_ok

    invoke-virtual {v1}, La/u;->a()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_c

    :cond_0
    const-string v2, ""

    if-nez p2, :cond_3

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v4

    if-nez v4, :cond_1

    move-object v4, v2

    goto :goto_0

    :cond_1
    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_0
    const-string v5, "android.webkit.WebView"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v4, 0x1

    :goto_2
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v0, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    new-instance v6, La/A;

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v7

    if-nez v7, :cond_4

    move-object v7, v2

    goto :goto_3

    :cond_4
    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_3
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v8

    if-nez v8, :cond_5

    move-object v8, v2

    goto :goto_4

    :cond_5
    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_4
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v10

    if-nez v10, :cond_6

    move-object v10, v2

    goto :goto_5

    :cond_6
    invoke-interface {v10}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v10

    :goto_5
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v11

    if-nez v11, :cond_7

    :goto_6
    move-object v11, v2

    goto :goto_7

    :cond_7
    invoke-interface {v11}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_6

    :goto_7
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v12

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v13

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v14

    # Some rewarded-ad SDKs expose an enabled, visible close control as a
    # non-clickable TextView. Permit gesture targeting only for TeraBox's
    # explicit close resource id; the ad-flow selector still checks its size,
    # position, and minimum watch interval before dispatching a tap.
    if-nez v12, :ad_close_gesture_done

    if-eqz v9, :ad_close_gesture_done

    if-eqz v13, :ad_close_gesture_done

    if-eqz v14, :ad_close_gesture_done

    const-string v2, "com.dubox.drive"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :ad_close_gesture_done

    const-string v2, "close"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :ad_close_gesture_eligible

    const-string v2, "/close"

    invoke-virtual {v9, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :ad_close_gesture_done

    :ad_close_gesture_eligible
    const/4 v12, 0x1

    :ad_close_gesture_done

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isFocusable()Z

    iget v15, v5, Landroid/graphics/Rect;->left:I

    iget v2, v5, Landroid/graphics/Rect;->top:I

    iget v3, v5, Landroid/graphics/Rect;->right:I

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    move-object/from16 v19, p3

    move/from16 v16, v2

    move/from16 v17, v3

    move/from16 v18, v5

    invoke-direct/range {v6 .. v19}, La/A;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZIIIILa/d;)V

    if-eqz v4, :cond_8

    iget-object v2, v1, La/u;->b:Ljava/util/ArrayList;

    goto :goto_8

    :cond_8
    iget-object v2, v1, La/u;->a:Ljava/util/ArrayList;

    :goto_8
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/16 v5, 0x200

    if-lt v3, v5, :cond_9

    goto :goto_9

    :cond_9
    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_9
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v2

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v2, :cond_b

    invoke-virtual {v1}, La/u;->a()Z

    move-result v5

    if-nez v5, :cond_b

    invoke-virtual {v0, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v5

    if-nez v5, :cond_a

    move-object/from16 v6, p3

    goto :goto_b

    :cond_a
    move-object/from16 v6, p3

    :try_start_0
    add-int/lit8 v7, p4, 0x1
    invoke-static {v5, v1, v4, v6, v7}, Lcom/dualcore/teracookie/RewardAccessibilityService;->E(Landroid/view/accessibility/AccessibilityNodeInfo;La/u;ZLa/d;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    :goto_b
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :catchall_0
    move-exception v0

    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    throw v0

    :cond_b
    :goto_c
    return-void
.end method

.method public static I(Lcom/dualcore/teracookie/RewardAccessibilityService;)J
    .locals 2

    invoke-static {p0}, La/g;->l(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide v0, 0x7fffffffffffffffL

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->e(J)V

    goto :goto_0

    :cond_0
    invoke-static {p0}, La/g;->k(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "reward_helper"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "latest_stop_generation"

    invoke-static {p0, v0}, La/g;->u(Landroid/content/SharedPreferences;Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->e(J)V

    :cond_1
    :goto_0
    sget-object p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->t:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    return-wide v0
.end method

.method public static K(Landroid/content/Context;)La/f;
    .locals 19

    const-string v6, "automation_generation"

    const-string v0, "active_run_generation"

    const-string v1, "active_run_resumes"

    const-string v2, "active_run_remaining"

    const-string v3, "request_generation"

    const-string v4, "request_dry_run"

    const-string v5, "run_requested"

    const-string v7, "latest_stop_generation"

    const/4 v8, 0x1

    const/4 v9, 0x0

    const-wide v10, 0x7fffffffffffffffL

    :try_start_0
    invoke-static/range {p0 .. p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v14
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-static {v14}, La/g;->j(Landroid/content/SharedPreferences;)Z

    move-result v15

    if-eqz v15, :cond_1

    invoke-static {v14, v6}, La/g;->u(Landroid/content/SharedPreferences;Ljava/lang/String;)J

    move-result-wide v15
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    cmp-long v17, v15, v10

    if-eqz v17, :cond_1

    const-wide/16 v17, -0x1

    :try_start_2
    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->incrementExact(J)J

    move-result-wide v12

    const-wide/16 v15, 0x0

    cmp-long v15, v12, v15

    if-ltz v15, :cond_0

    move v15, v8

    goto :goto_0

    :cond_0
    move v15, v9

    :goto_0
    if-eqz v15, :cond_2

    invoke-interface {v14}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v15

    invoke-interface {v15, v6, v12, v13}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v15

    invoke-interface {v15, v7, v12, v13}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v15

    invoke-interface {v15, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v15

    invoke-interface {v15, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v15

    invoke-interface {v15, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v15

    invoke-interface {v15, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v15

    invoke-interface {v15, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v15

    invoke-interface {v15, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v15

    invoke-interface {v15}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v15
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_2

    if-eqz v15, :cond_2

    goto :goto_2

    :catch_0
    :cond_1
    const-wide/16 v17, -0x1

    goto :goto_1

    :catch_1
    const-wide/16 v17, -0x1

    const/4 v14, 0x0

    :catch_2
    :cond_2
    :goto_1
    if-nez v14, :cond_3

    :try_start_3
    invoke-static/range {p0 .. p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v14

    :cond_3
    invoke-interface {v14}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v12

    invoke-interface {v12, v6, v10, v11}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v12

    invoke-interface {v12, v7, v10, v11}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    const-string v12, "automation_terminal_blocked"

    invoke-interface {v7, v12, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_3

    if-eqz v1, :cond_4

    move-wide v12, v10

    goto :goto_2

    :catch_3
    :cond_4
    move-wide/from16 v12, v17

    :goto_2
    cmp-long v1, v12, v17

    if-eqz v1, :cond_6

    invoke-static {v12, v13}, Lcom/dualcore/teracookie/RewardAccessibilityService;->e(J)V

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->interruptPreparation()V

    const-string v2, "Stopped by user"

    const/4 v3, 0x0

    const/16 v1, 0xd

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    move-object v1, v0

    cmp-long v0, v12, v10

    if-nez v0, :cond_5

    invoke-static {v1}, La/g;->l(Landroid/content/Context;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v2, "stop_transition"

    const-string v3, "terminalBlocked"

    const-string v4, "source"

    filled-new-array {v3, v0, v4, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "automation_generation_terminal_blocked"

    invoke-static {v1, v2, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_5
    new-instance v0, La/f;

    invoke-direct {v0, v12, v13, v8}, La/f;-><init>(JZ)V

    return-object v0

    :cond_6
    move-object/from16 v1, p0

    sget-object v2, Lcom/dualcore/teracookie/RewardAccessibilityService;->t:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-static {v1}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-static {v4, v6}, La/g;->u(Landroid/content/SharedPreferences;Ljava/lang/String;)J

    move-result-wide v4

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    const-string v8, "reward_helper"

    invoke-virtual {v7, v8, v9}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v7

    invoke-static {v7, v0}, La/g;->u(Landroid/content/SharedPreferences;Ljava/lang/String;)J

    move-result-wide v10

    invoke-static {v4, v5, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    :try_start_4
    invoke-static {v2, v3}, Ljava/lang/Math;->incrementExact(J)J

    move-result-wide v2
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_4

    move-wide v10, v2

    goto :goto_3

    :catch_4
    move-wide/from16 v10, v17

    :goto_3
    cmp-long v0, v10, v17

    if-eqz v0, :cond_7

    invoke-static {v10, v11}, Lcom/dualcore/teracookie/RewardAccessibilityService;->e(J)V

    :cond_7
    const-string v2, "STOP could not be durably persisted; cancelling this live run"

    const/4 v3, 0x0

    const/16 v1, 0xf

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v8, v9}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-static {v2, v6}, La/g;->u(Landroid/content/SharedPreferences;Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "fallbackGeneration"

    const-string v4, "automationGeneration"

    filled-new-array {v3, v1, v4, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "stop_cleanup_persistence_failed"

    invoke-static {v0, v2, v1}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    new-instance v0, La/f;

    invoke-direct {v0, v10, v11, v9}, La/f;-><init>(JZ)V

    return-object v0
.end method

.method public static L(La/w;La/x;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, La/w;->d(La/x;)Ljava/lang/String;

    move-result-object p0

    iget p1, p1, La/x;->a:I

    invoke-static {p1}, La/p;->f(I)I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const-string p1, "\uc0ac\uc6a9 \uae30\uac04 \uc0c1\ud0dc\ub97c \ud655\uc778\ud560 \uc218 \uc5c6\uc5b4 \uc790\ub3d9\ud654\ub97c \uc911\uc9c0\ud588\uc2b5\ub2c8\ub2e4. "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p1, "\uc0ac\uc6a9 \uae30\uac04 \uc815\ubcf4\uac00 \uc62c\ubc14\ub974\uc9c0 \uc54a\uc544 \uc790\ub3d9\ud654\ub97c \uc911\uc9c0\ud588\uc2b5\ub2c8\ub2e4. "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p1, "\uae30\uae30 \uc2dc\uac04\uc774 \uc774\uc804\uc73c\ub85c \ubcc0\uacbd\ub418\uc5b4 \uc790\ub3d9\ud654\ub97c \uc911\uc9c0\ud588\uc2b5\ub2c8\ub2e4. "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \ubaa8\ub4e0 \uc124\uce58\ubcf8\uc740 "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Ljava/time/format/DateTimeFormatter;->ISO_INSTANT:Ljava/time/format/DateTimeFormatter;

    const-wide v0, 0x1a0c9a18180L

    invoke-static {v0, v1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\uc5d0 \ub3d9\uc2dc\uc5d0 \uc911\uc9c0\ub429\ub2c8\ub2e4."

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static a(Lcom/dualcore/teracookie/RewardAccessibilityService;Z)Z
    .locals 8

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-string v0, "wake_lock_unavailable"

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    :try_start_0
    const-class v2, Landroid/os/PowerManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PowerManager;

    if-nez v2, :cond_2

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p0, v0, v2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    goto :goto_1

    :catch_0
    move-exception v2

    goto :goto_0

    :cond_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ":RewardWorkflow"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v2

    iput-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->l:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v2, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_1

    :cond_3
    iget-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->l:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v4, 0x2ca1c80

    invoke-virtual {v2, v4, v5}, Landroid/os/PowerManager$WakeLock;->acquire(J)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :goto_0
    const/4 v4, 0x0

    iput-object v4, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->l:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-string v4, "error"

    filled-new-array {v4, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {p0, v0, v2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    :goto_1
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v0

    if-nez v0, :cond_4

    goto/16 :goto_d

    :cond_4
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->c()V

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v0

    if-nez v0, :cond_5

    goto/16 :goto_d

    :cond_5
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v0

    if-nez v0, :cond_6

    goto/16 :goto_6

    :cond_6
    invoke-static {p0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "screen_timeout_unchanged"

    const-string v2, "reason"

    const-string v4, "WRITE_SETTINGS not granted"

    filled-new-array {v2, v4}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {p0, v0, v2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    goto/16 :goto_6

    :cond_7
    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->d:Ljava/lang/Object;

    monitor-enter v0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v4, "screen_off_timeout"

    const/16 v5, 0x7530

    invoke-static {v2, v4, v5}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    const v4, 0x1b7740

    if-lt v2, v4, :cond_8

    const-string v4, "screen_timeout_unchanged"

    const-string v5, "reason"

    const-string v6, "already long enough"

    const-string v7, "timeoutMs"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v5, v6, v7, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {p0, v4, v2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto/16 :goto_6

    :catchall_0
    move-exception p0

    goto/16 :goto_f

    :goto_2
    move v4, v1

    goto/16 :goto_4

    :catch_1
    move-exception v2

    goto :goto_2

    :cond_8
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "reward_helper"

    invoke-virtual {v5, v6, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v6, "prior_screen_timeout"

    invoke-interface {v5, v6, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v5

    if-nez v5, :cond_9

    const-string v2, "screen_timeout_unchanged"

    const-string v4, "reason"

    const-string v5, "prior value persistence failed"

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {p0, v2, v4}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto/16 :goto_6

    :cond_9
    :try_start_5
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v5

    if-nez v5, :cond_a

    invoke-static {p0}, La/g;->e(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-string v2, "screen_timeout_unchanged"

    const-string v4, "reason"

    const-string v5, "automation no longer allowed"

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {p0, v2, v4}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto/16 :goto_6

    :goto_3
    move v4, v3

    goto :goto_4

    :catch_2
    move-exception v2

    goto :goto_3

    :cond_a
    :try_start_7
    invoke-static {p0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_b

    invoke-static {p0}, La/g;->e(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-string v2, "screen_timeout_unchanged"

    const-string v4, "reason"

    const-string v5, "WRITE_SETTINGS not granted"

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {p0, v2, v4}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :try_start_8
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto :goto_6

    :cond_b
    :try_start_9
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v6, "screen_off_timeout"

    invoke-static {v5, v6, v4}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v5

    if-eqz v5, :cond_c

    const-string v5, "screen_timeout_extended"

    const-string v6, "from"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v7, "to"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v6, v2, v7, v4}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {p0, v5, v2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_9} :catch_2
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    :try_start_a
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    goto :goto_6

    :cond_c
    :try_start_b
    invoke-static {p0}, La/g;->e(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-string v2, "screen_timeout_unchanged"

    const-string v4, "reason"

    const-string v5, "putInt returned false"

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {p0, v2, v4}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_b
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_b} :catch_2
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    goto :goto_5

    :goto_4
    :try_start_c
    const-string v5, "screen_timeout_unchanged"

    const-string v6, "error"

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-string v7, "priorValuePersisted"

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    filled-new-array {v6, v2, v7, v4}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {p0, v5, v2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    :goto_5
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    :goto_6
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v0

    if-nez v0, :cond_d

    goto/16 :goto_d

    :cond_d
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->M()V

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_d

    :cond_e
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v0

    if-nez v0, :cond_f

    goto/16 :goto_b

    :cond_f
    invoke-static {p0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string v0, "brightness_unchanged"

    const-string v2, "reason"

    const-string v4, "WRITE_SETTINGS not granted"

    filled-new-array {v2, v4}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {p0, v0, v2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    goto/16 :goto_b

    :cond_10
    iget-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->d:Ljava/lang/Object;

    monitor-enter v2

    :try_start_d
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v4, "screen_brightness"

    const/16 v5, 0x80

    invoke-static {v0, v4, v5}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/16 v4, 0xa

    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-lt v4, v0, :cond_11

    const-string v4, "brightness_unchanged"

    const-string v5, "reason"

    const-string v6, "already at or below run brightness"

    const-string v7, "brightness"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v5, v6, v7, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p0, v4, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_d
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_d} :catch_3
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    :try_start_e
    monitor-exit v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    goto/16 :goto_b

    :catchall_1
    move-exception p0

    goto/16 :goto_e

    :goto_7
    move v4, v1

    goto/16 :goto_9

    :catch_3
    move-exception v0

    goto :goto_7

    :cond_11
    :try_start_f
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "reward_helper"

    invoke-virtual {v5, v6, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v6, "prior_brightness"

    invoke-interface {v5, v6, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v5

    if-nez v5, :cond_12

    const-string v0, "brightness_unchanged"

    const-string v4, "reason"

    const-string v5, "prior value persistence failed"

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {p0, v0, v4}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_f} :catch_3
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    :try_start_10
    monitor-exit v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    goto/16 :goto_b

    :cond_12
    :try_start_11
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v5

    if-nez v5, :cond_13

    invoke-static {p0}, La/g;->d(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-string v0, "brightness_unchanged"

    const-string v4, "reason"

    const-string v5, "automation no longer allowed"

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {p0, v0, v4}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_11} :catch_4
    .catchall {:try_start_11 .. :try_end_11} :catchall_1

    :try_start_12
    monitor-exit v2
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_1

    goto/16 :goto_b

    :goto_8
    move v4, v3

    goto :goto_9

    :catch_4
    move-exception v0

    goto :goto_8

    :cond_13
    :try_start_13
    invoke-static {p0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_14

    invoke-static {p0}, La/g;->d(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-string v0, "brightness_unchanged"

    const-string v4, "reason"

    const-string v5, "WRITE_SETTINGS not granted"

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {p0, v0, v4}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_13
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_13} :catch_4
    .catchall {:try_start_13 .. :try_end_13} :catchall_1

    :try_start_14
    monitor-exit v2
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_1

    goto :goto_b

    :cond_14
    :try_start_15
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v6, "screen_brightness"

    invoke-static {v5, v6, v4}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v5

    if-eqz v5, :cond_15

    const-string v5, "brightness_lowered"

    const-string v6, "from"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v7, "to"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v6, v0, v7, v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p0, v5, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_15
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_15} :catch_4
    .catchall {:try_start_15 .. :try_end_15} :catchall_1

    :try_start_16
    monitor-exit v2
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_1

    goto :goto_b

    :cond_15
    :try_start_17
    invoke-static {p0}, La/g;->d(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-string v0, "brightness_unchanged"

    const-string v4, "reason"

    const-string v5, "putInt returned false"

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {p0, v0, v4}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_17
    .catch Ljava/lang/RuntimeException; {:try_start_17 .. :try_end_17} :catch_4
    .catchall {:try_start_17 .. :try_end_17} :catchall_1

    goto :goto_a

    :goto_9
    :try_start_18
    const-string v5, "brightness_unchanged"

    const-string v6, "error"

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v7, "priorValuePersisted"

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    filled-new-array {v6, v0, v7, v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p0, v5, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    :goto_a
    monitor-exit v2
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_1

    :goto_b
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_d

    :cond_16
    :try_start_19
    const-class v0, Landroid/app/admin/DevicePolicyManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/admin/DevicePolicyManager;

    new-instance v2, Landroid/content/ComponentName;

    const-class v4, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-direct {v2, p0, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    if-eqz v0, :cond_18

    invoke-virtual {v0, v2}, Landroid/app/admin/DevicePolicyManager;->isAdminActive(Landroid/content/ComponentName;)Z

    move-result v2

    if-eqz v2, :cond_18

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/admin/DevicePolicyManager;->isDeviceOwnerApp(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_17

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/admin/DevicePolicyManager;->isProfileOwnerApp(Ljava/lang/String;)Z

    move-result v0
    :try_end_19
    .catch Ljava/lang/RuntimeException; {:try_start_19 .. :try_end_19} :catch_5

    if-eqz v0, :cond_18

    :cond_17
    move v0, v3

    goto :goto_c

    :catch_5
    :cond_18
    move v0, v1

    :goto_c
    const-string v2, "screen_off_left_unchanged"

    const-string v4, "devicePolicyAvailable"

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {v4, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p0, v2, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "run_resources_prepared"

    const-string v2, "dryRun"

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v4, "wakeLockHeld"

    iget-object v5, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->l:Landroid/os/PowerManager$WakeLock;

    if-eqz v5, :cond_19

    invoke-virtual {v5}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v5

    if-eqz v5, :cond_19

    move v1, v3

    :cond_19
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v2, p1, v4, v1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p0, v0, p1}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    move v1, v3

    :goto_d
    return v1

    :goto_e
    :try_start_1a
    monitor-exit v2
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_1

    throw p0

    :goto_f
    :try_start_1b
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_0

    throw p0
.end method

.method public static b(Lcom/dualcore/teracookie/RewardAccessibilityService;Z)I
    .locals 6

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "rounds"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v3, 0x12c

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-eqz p1, :cond_0

    iput v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->p:I

    return v0

    :cond_0
    const/4 p1, 0x0

    :try_start_0
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "active_run_remaining"

    invoke-interface {v3, v4, p1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v3, -0x1

    :goto_0
    if-lez v3, :cond_1

    move v0, v3

    :cond_1
    iput v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->p:I

    iget-wide v4, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->q:J

    invoke-static {p0, v0, v4, v5, p1}, La/g;->r(Lcom/dualcore/teracookie/RewardAccessibilityService;IJZ)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v0, "run_start"

    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->d(Ljava/lang/String;)V

    return p1

    :cond_2
    iput-boolean v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->r:Z

    if-lez v3, :cond_3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "run_resumed_remaining_rounds"

    invoke-static {p0, v1, p1}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_3
    return v0
.end method

.method public static e(J)V
    .locals 4

    const-wide/16 v0, -0x1

    cmp-long v0, p0, v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->t:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    cmp-long v3, v1, p0

    if-ltz v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v1, v2, p0, p1}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void
.end method

.method public static f(Landroid/content/Context;La/w;La/x;)V
    .locals 6

    invoke-virtual {p1}, La/w;->a()V

    invoke-static {p1, p2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->L(La/w;La/x;)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    const/4 v3, 0x0

    const/16 v1, 0xe

    const/4 v4, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    iget p0, p2, La/x;->a:I

    invoke-static {p0}, La/p;->e(I)Ljava/lang/String;

    move-result-object p0

    iget p1, p2, La/x;->b:I

    invoke-static {p1}, La/p;->d(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "status"

    const-string v1, "reason"

    filled-new-array {p2, p0, v1, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "trial_run_blocked"

    invoke-static {v0, p1, p0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static k(Landroid/content/Context;Z)J
    .locals 10

    :cond_0
    const-string v0, "automation_generation"

    const-wide/16 v1, -0x1

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "reward_helper"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-static {v3}, La/g;->j(Landroid/content/SharedPreferences;)Z

    move-result v4

    if-nez v4, :cond_2

    :catch_0
    :cond_1
    :goto_0
    move-wide v6, v1

    goto :goto_1

    :cond_2
    invoke-static {v3, v0}, La/g;->u(Landroid/content/SharedPreferences;Ljava/lang/String;)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->incrementExact(J)J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v4, v6, v8

    const/4 v8, 0x1

    if-ltz v4, :cond_3

    move v5, v8

    :cond_3
    if-nez v5, :cond_4

    goto :goto_0

    :cond_4
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v0, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "run_requested"

    invoke-interface {v0, v3, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "request_dry_run"

    invoke-interface {v0, v3, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "request_generation"

    invoke-interface {v0, v3, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_1

    :goto_1
    cmp-long v0, v6, v1

    if-nez v0, :cond_5

    return-wide v1

    :cond_5
    sget-object v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->t:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    cmp-long v0, v6, v0

    if-lez v0, :cond_0

    return-wide v6
.end method

.method public static varargs l([Ljava/lang/Object;)Lorg/json/JSONObject;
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
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static s(Landroid/content/Context;)Z
    .locals 6

    const-string v0, "com.dubox.drive"

    instance-of v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    move-object v1, p0

    check-cast v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->q()Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    if-eqz v1, :cond_1

    goto :goto_2

    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, "package"

    if-nez v1, :cond_2

    :try_start_1
    const-string v1, "target_launch_unavailable"

    filled-new-array {v4, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p0, v1, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    return v2

    :catch_0
    move-exception v0

    goto :goto_3

    :cond_2
    const/high16 v5, 0x14200000

    invoke-virtual {v1, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    instance-of v5, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;

    if-eqz v5, :cond_3

    move-object v5, p0

    check-cast v5, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->q()Z

    move-result v5

    if-eqz v5, :cond_3

    move v5, v3

    goto :goto_1

    :cond_3
    move v5, v2

    :goto_1
    if-eqz v5, :cond_4

    :goto_2
    return v2

    :cond_4
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const-string v1, "target_launched"

    filled-new-array {v4, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p0, v1, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    return v3

    :goto_3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "error"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "target_launch_failed"

    invoke-static {p0, v1, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    return v2
.end method

.method public static u(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    :cond_0
    return-void
.end method

.method public static x(Landroid/content/Context;ZLjava/lang/String;)Z
    .locals 8

    # Device license gate for every automation start path (button, schedule,
    # service start request). Unregistered devices are blocked here.
    invoke-static {p0}, Lcom/dualcore/teracookie/License;->isLicensed(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :license_gate_ok

    const/4 v7, 0x0

    const-string v4, "기기 미등록: 앱을 열어 기기 키를 등록하세요."

    const/16 v3, 0xf

    const/4 v6, 0x0

    move-object v2, p0

    move v5, p1

    invoke-static/range {v2 .. v7}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    const-string v0, "source"

    filled-new-array {v0, p2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "license_not_registered_blocked"

    invoke-static {v2, v1, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    const/4 v0, 0x1

    return v0

    :license_gate_ok
    invoke-static {p0}, La/g;->l(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const-wide v0, 0x7fffffffffffffffL

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->e(J)V

    const/4 v7, 0x0

    const-string v4, "Automation is permanently blocked after generation overflow"

    const/16 v3, 0xf

    const/4 v6, 0x0

    move-object v2, p0

    move v5, p1

    invoke-static/range {v2 .. v7}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string p1, "source"

    const-string v0, "terminalBlocked"

    filled-new-array {v0, p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "automation_generation_terminal_blocked"

    invoke-static {v2, p1, p0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    const/4 p0, 0x1

    return p0
.end method

.method public static y(Landroid/content/Context;Z)V
    .locals 8

    const-string v1, "Could not start helper service: "

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    sget-object p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->s:Ljava/lang/Object;

    monitor-enter p0

    :try_start_0
    const-string v0, "request"

    invoke-static {v2, p1, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->x(Landroid/content/Context;ZLjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    goto/16 :goto_2

    :cond_0
    new-instance v0, La/w;

    invoke-direct {v0, v2}, La/w;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, La/w;->b()La/x;

    move-result-object v3

    invoke-virtual {v3}, La/x;->a()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-static {v2, v0, v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->f(Landroid/content/Context;La/w;La/x;)V

    monitor-exit p0

    return-void

    :cond_1
    invoke-static {v2, p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->k(Landroid/content/Context;Z)J

    move-result-wide v3

    const-wide/16 v5, -0x1

    cmp-long v3, v3, v5

    if-nez v3, :cond_2

    invoke-static {v2}, La/g;->f(Landroid/content/Context;)V

    const-string v4, "Could not durably create run request"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v3, 0xf

    move v5, p1

    invoke-static/range {v2 .. v7}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    const-string p1, "run_request_persistence_failed"

    const-string v0, "dryRun"

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v2, p1, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    monitor-exit p0

    return-void

    :cond_2
    move v5, p1

    if-eqz v5, :cond_3

    const-string p1, "Dry run requested"

    :goto_0
    move-object v4, p1

    goto :goto_1

    :cond_3
    const-string p1, "Run requested"

    goto :goto_0

    :goto_1
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v3, 0x2

    invoke-static/range {v2 .. v7}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    new-instance p1, Landroid/content/Intent;

    const-class v3, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-direct {p1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "com.dualcore.teracookie.START_REQUEST"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {v2, p1}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v0}, La/w;->b()La/x;

    move-result-object p1

    invoke-virtual {p1}, La/x;->a()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-static {v2, v0, p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->f(Landroid/content/Context;La/w;La/x;)V

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-void

    :cond_4
    const/4 p1, 0x0

    :try_start_3
    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "reward_helper"

    invoke-virtual {v0, v1, p1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "run_requested"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catch_0
    if-nez p1, :cond_5

    :try_start_4
    const-string p1, "target_launch_cancelled_before_launch"

    const-string v0, "reason"

    const-string v1, "request_cleared"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v2, p1, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    monitor-exit p0

    return-void

    :cond_5
    invoke-static {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->s(Landroid/content/Context;)Z

    monitor-exit p0

    return-void

    :catch_1
    move-exception v0

    move-object p1, v0

    invoke-static {v2}, La/g;->f(Landroid/content/Context;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v3, 0xf

    invoke-static/range {v2 .. v7}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    const-string v0, "service_start_failed"

    const-string v1, "error"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {v2, v0, p1}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    monitor-exit p0

    return-void

    :goto_2
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1
.end method

.method public static z(Landroid/content/Context;)V
    .locals 6

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget-object v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->s:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-static {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->K(Landroid/content/Context;)La/f;

    move-result-object v1

    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "com.dualcore.teracookie.STOP"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "com.dualcore.teracookie.STOP_GENERATION"

    iget-wide v4, v1, La/f;->a:J

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method


# virtual methods
.method public final A()V
    .locals 6

    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->d:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "reward_helper"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "prior_brightness"

    const/4 v3, -0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v3, :cond_0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v1

    goto/16 :goto_2

    :cond_0
    :try_start_1
    invoke-static {p0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v1, "brightness_restore_failed"

    const-string v2, "reason"

    const-string v3, "WRITE_SETTINGS not granted"

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {p0, v1, v2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-void

    :catch_0
    move-exception v1

    goto :goto_0

    :cond_1
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v4, "screen_brightness"

    invoke-static {v2, v4, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    const/16 v3, 0xa

    if-eq v2, v3, :cond_2

    const-string v1, "brightness_restore_skipped"

    const-string v3, "reason"

    const-string v4, "value changed"

    const-string v5, "current"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v3, v4, v5, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {p0, v1, v2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-static {p0}, La/g;->d(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    return-void

    :cond_2
    :try_start_5
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "screen_brightness"

    invoke-static {v2, v3, v1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {p0}, La/g;->d(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-string v2, "brightness_restored"

    const-string v3, "brightness"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {p0, v2, v1}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    return-void

    :cond_3
    :try_start_7
    const-string v1, "brightness_restore_failed"

    const-string v2, "reason"

    const-string v3, "putInt returned false"

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {p0, v1, v2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_1

    :goto_0
    :try_start_8
    const-string v2, "brightness_restore_failed"

    const-string v3, "error"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {p0, v2, v1}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    :goto_1
    monitor-exit v0

    return-void

    :goto_2
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    throw v1
.end method

.method public final B()V
    .locals 1

    :try_start_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->C()V

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->A()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->v()V

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->w()V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->v()V

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->w()V

    throw v0
.end method

.method public final C()V
    .locals 6

    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->d:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "reward_helper"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "prior_screen_timeout"

    const/4 v3, -0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v3, :cond_0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v1

    goto/16 :goto_2

    :cond_0
    :try_start_1
    invoke-static {p0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v1, "screen_timeout_restore_failed"

    const-string v2, "reason"

    const-string v3, "WRITE_SETTINGS not granted"

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {p0, v1, v2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-void

    :catch_0
    move-exception v1

    goto :goto_0

    :cond_1
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v4, "screen_off_timeout"

    invoke-static {v2, v4, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    const v3, 0x1b7740

    if-eq v2, v3, :cond_2

    const-string v1, "screen_timeout_restore_skipped"

    const-string v3, "reason"

    const-string v4, "value changed"

    const-string v5, "current"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v3, v4, v5, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {p0, v1, v2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-static {p0}, La/g;->e(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    return-void

    :cond_2
    :try_start_5
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "screen_off_timeout"

    invoke-static {v2, v3, v1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {p0}, La/g;->e(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    const-string v2, "screen_timeout_restored"

    const-string v3, "timeoutMs"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {p0, v2, v1}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    return-void

    :cond_3
    :try_start_7
    const-string v1, "screen_timeout_restore_failed"

    const-string v2, "reason"

    const-string v3, "putInt returned false"

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {p0, v1, v2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_1

    :goto_0
    :try_start_8
    const-string v2, "screen_timeout_restore_failed"

    const-string v3, "error"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {p0, v2, v1}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    :goto_1
    monitor-exit v0

    return-void

    :goto_2
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    throw v1
.end method

.method public final D(Ljava/lang/String;)V
    .locals 4

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->h()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.dualcore.teracookie.STOP"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x0

    const/high16 v2, 0xc000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    new-instance v1, Landroid/app/Notification$Builder;

    const-string v2, "reward_helper_run"

    invoke-direct {v1, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v2, 0x1080024

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v2, "TeraBox reward helper"

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    if-nez p1, :cond_1

    const-string p1, "Running"

    :cond_1
    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    new-instance v1, Landroid/app/Notification$Action$Builder;

    const v2, 0x1080038

    const-string v3, "Stop"

    invoke-direct {v1, v2, v3, v0}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    const/16 v0, 0xc31

    invoke-virtual {p0, v0, p1}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V

    return-void
.end method


# Collects nodes from a window belonging to another package.
#
# F() deliberately keeps to com.dubox.drive, which is right for ad detection but
# means Google's account picker is invisible to it: the switch step read six
# untexted nodes and concluded the picker was empty. Account switching has to read
# that picker, so this walks the windows and collects the ones whose package
# matches the argument.
.method public final readForeignWindow(Ljava/lang/String;)Ljava/util/List;
    .locals 8

    # Reads the focused window regardless of which app owns it.
    #
    # F() deliberately keeps to com.dubox.drive, which is right for ad detection but
    # hides Google's account picker from it. Matching on package did not work either:
    # the picker window carries no title and its root package never compared equal,
    # while dumpsys shows the window is plainly visible to this service
    # (focused=true, active=true). So select on focus, which is what identifies the
    # screen the user is actually looking at.
    new-instance v0, La/u;
    invoke-direct {v0}, La/u;-><init>()V

    invoke-static {p0}, La/d;->b(Landroid/content/Context;)La/d;
    move-result-object v1

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getWindows()Ljava/util/List;
    move-result-object v3
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :foreign_done

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3

    :foreign_loop
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :foreign_done

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroid/view/accessibility/AccessibilityWindowInfo;
    if-eqz v4, :foreign_loop

    invoke-virtual {v0}, La/u;->a()Z
    move-result v5
    if-nez v5, :foreign_done

    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityWindowInfo;->isFocused()Z
    move-result v5
    if-eqz v5, :foreign_loop

    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRoot()Landroid/view/accessibility/AccessibilityNodeInfo;
    move-result-object v4
    if-eqz v4, :foreign_loop

    :try_start_1
    invoke-static {v4, v0, v2, v1, v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->E(Landroid/view/accessibility/AccessibilityNodeInfo;La/u;ZLa/d;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :foreign_catchall

    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    goto :foreign_loop

    :foreign_catchall
    move-exception v6
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    throw v6

    :catch_0
    move-exception v3

    :foreign_done
    iget-object v3, v0, La/u;->a:Ljava/util/ArrayList;
    iget-object v4, v0, La/u;->b:Ljava/util/ArrayList;

    new-instance v5, Ljava/util/ArrayList;
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I
    move-result v6
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I
    move-result v7
    add-int/2addr v6, v7
    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
    return-object v5
.end method
.method public final F()Ljava/util/List;
    .locals 10

    # Debounce only ad-watch worker tree scans; do not slow UI callbacks.
    invoke-static {}, Lcom/dualcore/teracookie/PerfProfiler;->paceAdWatchScan()V

    # Dedicated v8/v9 monotonic start time; v0-v7 retain their old meanings.
    invoke-static {}, Lcom/dualcore/teracookie/PerfProfiler;->begin()J
    move-result-wide v8

    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-static {v8, v9, v0}, Lcom/dualcore/teracookie/PerfProfiler;->endNodeScan(JLjava/util/List;)V
    return-object v0

    :cond_0
    # Window-state events can be missing when an ad SDK owns the active view.
    # Refresh the foreground package from the live accessibility root.
    const-string v5, "com.dualcore.teracookie"
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;
    move-result-object v6
    if-eqz v6, :root_pkg_sync_done
    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-nez v5, :root_pkg_sync_done
    iput-object v6, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    :root_pkg_sync_done

    invoke-static {p0}, La/d;->b(Landroid/content/Context;)La/d;

    move-result-object v1

    new-instance v2, La/u;

    invoke-direct {v2}, La/u;-><init>()V

    :try_start_0
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getWindowId()I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v0, v2, v4, v1, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->E(Landroid/view/accessibility/AccessibilityNodeInfo;La/u;ZLa/d;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    :try_start_1
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getWindows()Ljava/util/List;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    if-nez v0, :cond_1

    goto :goto_3

    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/accessibility/AccessibilityWindowInfo;

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityWindowInfo;->getId()I

    move-result v6

    if-eq v6, v3, :cond_2

    invoke-virtual {v2}, La/u;->a()Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v5

    if-nez v5, :cond_4

    goto :goto_0

    :cond_4
    :try_start_2
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v6

    if-eqz v6, :cond_5

    const-string v7, "com.dubox.drive"

    invoke-virtual {v7, v6}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-static {v5, v2, v4, v1, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->E(Landroid/view/accessibility/AccessibilityNodeInfo;La/u;ZLa/d;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :cond_5
    :goto_1
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    goto :goto_0

    :goto_2
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    throw v0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "error"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "windows_unavailable"

    invoke-static {p0, v1, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_6
    :goto_3
    iget-object v0, v2, La/u;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    iget-object v2, v2, La/u;->b:Ljava/util/ArrayList;

    if-eqz v1, :cond_7

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_4

    :cond_7
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/2addr v4, v3

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    move-object v0, v1

    :goto_4
    # Latch a real MBridge skip as soon as this snapshot contains it.
    # Recoveries run much later, after the marker might disappear.
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->hasVerifiedMBridgePlayableSkip(Ljava/util/List;)Z
    move-result v1

    invoke-static {v8, v9, v0}, Lcom/dualcore/teracookie/PerfProfiler;->endNodeScan(JLjava/util/List;)V
    return-object v0

    :catchall_1
    move-exception v1

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    throw v1
.end method

.method public final G()V
    .locals 13

    const-string v0, "pending_request"

    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->x(Landroid/content/Context;ZLjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    move-object v7, p0

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->i()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    iget-boolean v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->i:Z

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->h()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v3, "Enable the accessibility service to continue"

    const/4 v6, 0x0

    const/4 v4, 0x0

    const/4 v2, 0x3

    const/4 v5, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    move-object v7, v1

    :goto_1
    return-void

    :cond_3
    move-object v7, p0

    sget-object v2, Lcom/dualcore/teracookie/RewardAccessibilityService;->s:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-object v3, v7, Lcom/dualcore/teracookie/RewardAccessibilityService;->c:Ljava/lang/Object;

    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-boolean v0, v7, Lcom/dualcore/teracookie/RewardAccessibilityService;->j:Z

    if-eqz v0, :cond_4

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    goto/16 :goto_4

    :catchall_1
    move-exception v0

    goto/16 :goto_3

    :cond_4
    :try_start_3
    invoke-static {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->I(Lcom/dualcore/teracookie/RewardAccessibilityService;)J

    move-result-wide v4

    const-string v0, "request_consumption"

    invoke-static {p0, v1, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->x(Landroid/content/Context;ZLjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    return-void

    :cond_5
    :try_start_5
    invoke-static {p0}, La/g;->k(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-static {p0}, La/g;->f(Landroid/content/Context;)V

    const-string v9, "Automation generation state is invalid"

    const/4 v12, 0x0

    const/4 v10, 0x0

    const/16 v8, 0xf

    const/4 v11, 0x0

    invoke-static/range {v7 .. v12}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    const-string v0, "generation_state_invalid"

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p0, v0, v1}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    return-void

    :cond_6
    :try_start_7
    invoke-static {p0}, La/g;->h(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/f;

    move-result-object v0

    if-nez v0, :cond_7

    monitor-exit v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :try_start_8
    monitor-exit v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    return-void

    :cond_7
    :try_start_9
    iget-wide v8, v0, La/f;->a:J

    cmp-long v6, v8, v4

    if-gtz v6, :cond_8

    invoke-static {p0}, La/g;->f(Landroid/content/Context;)V

    const-string v9, "Ignored request superseded by STOP"

    iget-boolean v10, v0, La/f;->b:Z

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v8, 0xd

    invoke-static/range {v7 .. v12}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    const-string v1, "stale_request_rejected"

    const-string v6, "requestGeneration"

    iget-wide v8, v0, La/f;->a:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v8, "latestStopGeneration"

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    filled-new-array {v6, v0, v8, v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p0, v1, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    monitor-exit v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    :try_start_a
    monitor-exit v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    return-void

    :cond_8
    const/4 v4, 0x1

    :try_start_b
    iput-boolean v4, v7, Lcom/dualcore/teracookie/RewardAccessibilityService;->j:Z

    iget-wide v4, v0, La/f;->a:J

    iput-wide v4, v7, Lcom/dualcore/teracookie/RewardAccessibilityService;->q:J

    iput-boolean v1, v7, Lcom/dualcore/teracookie/RewardAccessibilityService;->r:Z

    iget-object v4, v7, Lcom/dualcore/teracookie/RewardAccessibilityService;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v4, v7, Lcom/dualcore/teracookie/RewardAccessibilityService;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    monitor-exit v3
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    :try_start_c
    monitor-exit v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    iget-boolean v1, v0, La/f;->b:Z

    if-eqz v1, :cond_9

    const-string v1, "Dry run in progress"

    goto :goto_2

    :cond_9
    const-string v1, "Reward run in progress"

    :goto_2
    invoke-virtual {p0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->D(Ljava/lang/String;)V

    iget-object v1, v7, Lcom/dualcore/teracookie/RewardAccessibilityService;->a:Ljava/util/concurrent/ExecutorService;

    new-instance v2, La/n;

    invoke-direct {v2, p0, v0}, La/n;-><init>(Lcom/dualcore/teracookie/RewardAccessibilityService;La/f;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, v7, Lcom/dualcore/teracookie/RewardAccessibilityService;->k:Ljava/util/concurrent/Future;

    # workflow_stage {"stage":"run_worker_submitted"} logged here on every dispatch.
    # Pure diagnostics; the dispatch above is what matters.

    return-void

    :goto_3
    :try_start_d
    monitor-exit v3
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    :try_start_e
    throw v0

    :goto_4
    monitor-exit v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    throw v0
.end method

.method public final H(ILjava/lang/String;ZII)V
    .locals 5

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->h()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p3, :cond_1

    const/16 v0, 0xa

    if-ne p1, v0, :cond_1

    iget v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->p:I

    sub-int/2addr v0, p4

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v4, v0

    iget-wide v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->q:J

    const/4 v3, 0x1

    invoke-static {p0, v0, v1, v2, v3}, La/g;->r(Lcom/dualcore/teracookie/RewardAccessibilityService;IJZ)Z

    move-result v0

    if-nez v0, :progress_persisted

    const-string p1, "round_progress"

    invoke-virtual {p0, p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->d(Ljava/lang/String;)V

    return-void

    :progress_persisted
    if-lez v4, :progress_run_finished
    goto :cond_1

    :progress_run_finished
    const/4 v1, 0x0
    iput-boolean v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->r:Z

    :cond_1
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->q()Z

    move-result v0

    if-eqz v0, :cond_2

    :goto_0
    return-void

    :cond_2
    invoke-static/range {p0 .. p5}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    move-object p1, p0

    invoke-virtual {p0, p2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->D(Ljava/lang/String;)V

    return-void
.end method

.method public final J(La/A;)Z
    .locals 4

    invoke-static {}, Lcom/dualcore/teracookie/PerfProfiler;->begin()J
    move-result-wide v2

    if-eqz p1, :cond_1

    iget-boolean v0, p1, La/A;->h:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p1, La/A;->g:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, La/A;->a()I

    move-result v0

    invoke-virtual {p1}, La/A;->b()I

    move-result v1

    iget-object p1, p1, La/A;->a:Ljava/lang/String;

    invoke-virtual {p0, v0, v1, p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->m(IILjava/lang/String;)Z

    move-result p1

    invoke-static {v2, v3, p1}, Lcom/dualcore/teracookie/PerfProfiler;->endGesture(JZ)V
    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    invoke-static {v2, v3, p1}, Lcom/dualcore/teracookie/PerfProfiler;->endGesture(JZ)V
    return p1
.end method

.method public final M()V
    .locals 6

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-static {p0}, Lcom/dualcore/teracookie/WakeActivity;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_1

    :cond_1
    const-class v0, Landroid/app/KeyguardManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isDeviceSecure()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "wake_blocked_by_secure_keyguard"

    invoke-static {p0, v1, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void

    :cond_2
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v0

    if-nez v0, :cond_3

    goto/16 :goto_1

    :cond_3
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/dualcore/teracookie/WakeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v1, 0x10008000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x1f40

    add-long/2addr v0, v2

    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    cmp-long v4, v4, v0

    if-gez v4, :cond_6

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->r()Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {p0}, Lcom/dualcore/teracookie/WakeActivity;->b(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v0, v4

    sub-long/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "waitedMs"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "device_woken"

    invoke-static {p0, v1, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void

    :cond_5
    const-wide/16 v4, 0xfa

    :try_start_1
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    return-void

    :cond_6
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "device_still_asleep"

    invoke-static {p0, v1, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "error"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "wake_activity_failed"

    invoke-static {p0, v1, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    :goto_1
    return-void
.end method

.method public final c()V
    .locals 3

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    const-class v0, Landroid/os/PowerManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->v()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":RewardScreen"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v2, 0x10000006

    invoke-virtual {v0, v2, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->m:Landroid/os/PowerManager$WakeLock;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->m:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v1, 0x2ca1c80

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    const-string v0, "screen_wake_lock_acquired"

    const-string v1, "held"

    iget-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->m:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v2}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {p0, v0, v1}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->m:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "error"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "screen_wake_lock_unavailable"

    invoke-static {p0, v1, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    :goto_0
    return-void
.end method

.method public final d(Ljava/lang/String;)V
    .locals 10

    iget-wide v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->q:J

    iget-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {p0}, La/g;->k(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_1

    sget-object v2, Lcom/dualcore/teracookie/RewardAccessibilityService;->t:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long v2, v0, v2

    if-gtz v2, :cond_1

    :cond_0
    move-object v4, p0

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/4 v9, 0x0

    const-string v6, "Could not durably persist active run"

    const/16 v5, 0xf

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v4, p0

    invoke-static/range {v4 .. v9}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "phase"

    const-string v2, "generation"

    filled-new-array {v1, p1, v2, v0}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "active_run_persistence_failed"

    invoke-static {p0, v0, p1}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    :goto_0
    return-void
.end method

.method public final g()Z
    .locals 1

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->q()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->i()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->q()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final h()Z
    .locals 1

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->q()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final i()Z
    .locals 11

    iget-object v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->e:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->g:La/w;

    if-nez v0, :cond_0

    new-instance v0, La/w;

    invoke-direct {v0, p0}, La/w;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->g:La/w;

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v5, p0

    goto :goto_2

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->g:La/w;

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, La/w;->b()La/x;

    move-result-object v1

    iget-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->e:Ljava/lang/Object;

    monitor-enter v2

    :try_start_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->h:J

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-virtual {v1}, La/x;->a()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    return v3

    :cond_1
    iget-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-virtual {v0}, La/w;->a()V

    iget-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->L(La/w;La/x;)Ljava/lang/String;

    move-result-object v7

    const/4 v10, 0x0

    const/4 v8, 0x0

    const/16 v6, 0xe

    const/4 v9, 0x0

    move-object v5, p0

    invoke-static/range {v5 .. v10}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    const-string v0, "trial_run_blocked"

    const-string v2, "status"

    iget v3, v1, La/x;->a:I

    invoke-static {v3}, La/p;->e(I)Ljava/lang/String;

    move-result-object v3

    const-string v6, "reason"

    iget v1, v1, La/x;->b:I

    invoke-static {v1}, La/p;->d(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v2, v3, v6, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {p0, v0, v1}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    return v4

    :cond_2
    move-object v5, p0

    return v4

    :catchall_1
    move-exception v0

    move-object v5, p0

    :goto_1
    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    throw v0

    :catchall_2
    move-exception v0

    goto :goto_1

    :goto_2
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    throw v0

    :catchall_3
    move-exception v0

    goto :goto_2
.end method

.method public final j(Ljava/lang/String;)Z
    .locals 10

    const-string v0, "resourceId"

    const-string v1, "com.dubox.drive:id/"

    const/4 v2, 0x0

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_5

    :cond_0
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3

    const-string v4, "com.dubox.drive"

    invoke-virtual {p0, v3, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->o(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-static {v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->u(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    return v2

    :cond_1
    :try_start_0
    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByViewId(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/accessibility/AccessibilityNodeInfo;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v6

    if-nez v6, :cond_2

    const-string v6, ""

    goto :goto_1

    :cond_2
    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_1
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v6, :cond_3

    :try_start_2
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    return v2

    :catchall_0
    move-exception p1

    goto :goto_4

    :catch_0
    move-exception v1

    goto :goto_3

    :cond_3
    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v5, v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    invoke-virtual {v7}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v8

    if-nez v8, :resource_marker_done

    invoke-virtual {v7}, Landroid/graphics/Rect;->centerX()I

    move-result v8

    invoke-virtual {v7}, Landroid/graphics/Rect;->centerY()I

    move-result v9

    invoke-static {p0, v8, v9}, Lcom/dualcore/teracookie/TouchMarker;->show(Landroid/content/Context;II)V

    # Visible touch marker for 0.5 s so the user can see exactly where the helper
    # tapped. This was 160 ms (0xa0), which was too brief to follow on screen.
    # 500 ms = 0x1f4.
    const-wide/16 v8, 0x1f4

    invoke-static {v8, v9}, Landroid/os/SystemClock;->sleep(J)V

    :resource_marker_done
    const/16 v6, 0x10

    :try_start_3
    invoke-virtual {v5, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v6

    if-eqz v6, :cond_4

    const-wide/16 v8, 0x96

    invoke-static {v8, v9}, Landroid/os/SystemClock;->sleep(J)V

    invoke-static {}, Lcom/dualcore/teracookie/TouchMarker;->hide()V
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->refreshActiveWindowPackage()V

    const-string v1, "resource_clicked"

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {p0, v1, v4}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    const/4 p1, 0x1

    return p1

    :catchall_1
    move-exception v1

    goto :goto_2

    :cond_4
    invoke-static {}, Lcom/dualcore/teracookie/TouchMarker;->hide()V
    :try_start_5
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    goto :goto_0

    :goto_2
    invoke-static {}, Lcom/dualcore/teracookie/TouchMarker;->hide()V
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    throw v1
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :cond_5
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    return v2

    :goto_3
    :try_start_6
    const-string v4, "resource_click_failed"

    const-string v5, "error"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, p1, v5, v1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p0, v4, p1}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    goto :goto_5

    :goto_4
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    throw p1

    :cond_6
    :goto_5
    return v2
.end method

.method public final refreshActiveWindowPackage()V
    .locals 3

    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;
    move-result-object v0
    if-eqz v0, :active_pkg_refresh_done

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;
    move-result-object v1
    if-eqz v1, :active_pkg_refresh_recycle
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "com.dualcore.teracookie"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :active_pkg_refresh_recycle
    iput-object v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    :active_pkg_refresh_recycle
    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->u(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    :active_pkg_refresh_done
    return-void
.end method

.method public final m(IILjava/lang/String;)Z
    .locals 10

    const/4 v1, 0x0

    if-ltz p1, :cond_3

    if-ltz p2, :cond_3

    invoke-virtual {p0, p3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->p(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    :cond_0
    move v8, p1

    move v9, p2

    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    int-to-float p1, p1

    int-to-float p2, p2

    invoke-virtual {v3, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    new-instance p1, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {p1}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    new-instance v2, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x46

    invoke-direct/range {v2 .. v7}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    invoke-virtual {p1, v2}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object p1

    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p2

    :try_start_0
    invoke-virtual {p0, p2, p3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->o(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->q()Z

    move-result p3

    if-eqz p3, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {p0, v8, v9}, Lcom/dualcore/teracookie/TouchMarker;->show(Landroid/content/Context;II)V

    # 0.5 s marker so the tap position is visible; was 160 ms (0xa0).
    const-wide/16 v8, 0x1f4

    invoke-static {v8, v9}, Landroid/os/SystemClock;->sleep(J)V

    const/4 p3, 0x0

    invoke-virtual {p0, p1, p3, p3}, Landroid/accessibilityservice/AccessibilityService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result p1

    const-wide/16 v8, 0x96

    invoke-static {v8, v9}, Landroid/os/SystemClock;->sleep(J)V

    invoke-static {}, Lcom/dualcore/teracookie/TouchMarker;->hide()V
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->refreshActiveWindowPackage()V

    :gesture_marker_hide_done
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {p2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->u(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    return p1

    :catchall_0
    move-exception v0

    move-object p1, v0

    goto :goto_2

    :catch_0
    move-exception v0

    move-object p1, v0

    goto :goto_1

    :cond_2
    :goto_0
    invoke-static {p2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->u(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    return v1

    :goto_1
    invoke-static {}, Lcom/dualcore/teracookie/TouchMarker;->hide()V
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->refreshActiveWindowPackage()V
    :try_start_1
    const-string p3, "gesture_rejected"

    const-string v0, "error"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p0, p3, p1}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {p2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->u(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    return v1

    :goto_2
    invoke-static {}, Lcom/dualcore/teracookie/TouchMarker;->hide()V
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->refreshActiveWindowPackage()V
    invoke-static {p2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->u(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    throw p1

    :cond_3
    :goto_3
    return v1
.end method

.method public final gestureSwipe(IIIILjava/lang/String;)Z
    .locals 10

    if-ltz p1, :swipe_rejected
    if-ltz p2, :swipe_rejected
    if-ltz p3, :swipe_rejected
    if-ltz p4, :swipe_rejected

    invoke-virtual {p0, p5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->p(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :swipe_rejected
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z
    move-result v0
    if-eqz v0, :swipe_rejected

    move v9, p1
    move v8, p2
    new-instance v3, Landroid/graphics/Path;
    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V
    int-to-float v4, p1
    int-to-float v5, p2
    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V
    int-to-float v4, p3
    int-to-float v5, p4
    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    new-instance v0, Landroid/accessibilityservice/GestureDescription$Builder;
    invoke-direct {v0}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V
    new-instance v2, Landroid/accessibilityservice/GestureDescription$StrokeDescription;
    const-wide/16 v4, 0x0
    const-wide/16 v6, 0x2bc
    invoke-direct/range {v2 .. v7}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V
    invoke-virtual {v0, v2}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;
    move-result-object v0
    invoke-virtual {v0}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;
    move-result-object v1

    const/4 p2, 0x0
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;
    move-result-object p1

    :try_start_swipe
    invoke-virtual {p0, p1, p5}, Lcom/dualcore/teracookie/RewardAccessibilityService;->o(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Z
    move-result p5
    if-eqz p5, :swipe_skip_dispatch
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->q()Z
    move-result p5
    if-eqz p5, :swipe_dispatch_ready
    goto :swipe_skip_dispatch

    :swipe_dispatch_ready
    invoke-static {p0, v9, v8}, Lcom/dualcore/teracookie/TouchMarker;->show(Landroid/content/Context;II)V
    # 0.5 s marker so the swipe start is visible; was 160 ms (0xa0).
    const-wide/16 v2, 0x1f4
    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V
    const/4 p2, 0x0
    invoke-virtual {p0, v1, p2, p2}, Landroid/accessibilityservice/AccessibilityService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z
    move-result p2
    const-wide/16 v2, 0x96
    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V
    invoke-static {}, Lcom/dualcore/teracookie/TouchMarker;->hide()V
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->refreshActiveWindowPackage()V
    goto :swipe_try_end

    :swipe_skip_dispatch

    :swipe_try_end
    .catch Ljava/lang/RuntimeException; {:try_start_swipe .. :swipe_try_end} :swipe_catch_runtime
    .catchall {:try_start_swipe .. :swipe_try_end} :swipe_catch_all

    invoke-static {p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->u(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    if-eqz p2, :swipe_rejected
    const/4 v0, 0x1
    return v0

    :swipe_catch_runtime
    move-exception v0
    invoke-static {}, Lcom/dualcore/teracookie/TouchMarker;->hide()V
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->refreshActiveWindowPackage()V
    :try_start_swipe_log
    const-string v1, "gesture_swipe_rejected"
    const-string v2, "error"
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v3
    filled-new-array {v2, v3}, [Ljava/lang/Object;
    move-result-object v2
    invoke-static {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v2
    invoke-static {p0, v1, v2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_swipe_log
    .catchall {:try_start_swipe_log .. :try_end_swipe_log} :swipe_cleanup_runtime
    invoke-static {p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->u(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    const/4 v0, 0x0
    return v0

    :swipe_cleanup_runtime
    move-exception v0
    invoke-static {}, Lcom/dualcore/teracookie/TouchMarker;->hide()V
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->refreshActiveWindowPackage()V
    invoke-static {p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->u(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    throw v0

    :swipe_catch_all
    move-exception v0
    invoke-static {}, Lcom/dualcore/teracookie/TouchMarker;->hide()V
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->refreshActiveWindowPackage()V
    invoke-static {p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->u(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    throw v0

    :swipe_rejected
    const/4 v0, 0x0
    return v0
.end method

.method public final n(Ljava/lang/String;Ljava/util/List;)V
    .locals 6

    # One summary line instead of the old 20-node dump (node[0..19] with package,
    # class, id, text and bounds, ~20 W lines per call). The call sites in a.t still
    # pass the tree, and the 67 two-minute timeouts on 11-17 left no trace of what was
    # actually on screen - the counts below answer "black screen" vs "ad with no X"
    # in a single line.
    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p2, :snapshot_log

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :snapshot_loop
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :snapshot_log

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :snapshot_loop

    iget-boolean v4, v3, La/A;->h:Z

    if-eqz v4, :snapshot_loop

    add-int/lit8 v1, v1, 0x1

    goto :snapshot_loop

    :snapshot_log
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "event screen_snapshot {\"reason\":\""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\",\"nodes\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",\"visible\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "}"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TBHelper"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final o(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Z
    .locals 1

    if-eqz p1, :cond_2

    invoke-virtual {p0, p2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->p(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object p1

    if-nez p1, :cond_1

    const-string p1, ""

    goto :goto_0

    :cond_1
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-virtual {p0, p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->p(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return p1
.end method

.method public final scheduleTeraboxRewardProgressCapture()V
    .locals 0

    # One pending 500ms capture per live service; coalesce noisy window events.
    invoke-static {p0}, Lcom/dualcore/teracookie/ProgressCaptureScheduler;->schedule(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    return-void
.end method

.method public final captureTeraboxRewardProgress()V
    .locals 10

    iget-boolean v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->j:Z

    if-nez v0, :live_progress_capture_done

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->u:J

    sub-long v4, v0, v2

    const-wide/16 v6, 0x3e8

    cmp-long v4, v4, v6

    if-ltz v4, :live_progress_capture_done

    iput-wide v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->u:J

    move-wide v8, v0

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, La/m;->e(Ljava/util/List;)La/A;

    move-result-object v1

    if-eqz v1, :live_progress_capture_done

    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    const-string v3, "com.dubox.drive:id/watch_process"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :live_progress_check_watch_progress

    goto :live_progress_candidate_ok

    :live_progress_check_watch_progress
    const-string v3, "com.dubox.drive:id/watch_progress"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :live_progress_capture_done

    :live_progress_candidate_ok
    invoke-static {v0}, La/t;->k(Ljava/util/List;)La/s;

    move-result-object v1

    if-eqz v1, :live_progress_capture_done

    iget v2, v1, La/s;->a:I

    if-ltz v2, :live_progress_capture_done

    iget v3, v1, La/s;->b:I

    if-lez v3, :live_progress_capture_done

    if-gt v2, v3, :live_progress_capture_done

    # Convert known stage-local counters into the 200-count cumulative goal.
    const/16 v4, 0xc8
    if-ne v3, v4, :live_progress_stage_check_5
    goto :live_progress_stage_normalized

    :live_progress_stage_check_5
    const/4 v4, 0x5
    if-ne v3, v4, :live_progress_stage_check_10
    const/4 v4, 0x0
    goto :live_progress_stage_apply

    :live_progress_stage_check_10
    const/16 v4, 0xa
    if-ne v3, v4, :live_progress_stage_check_15
    const/4 v4, 0x5
    goto :live_progress_stage_apply

    :live_progress_stage_check_15
    const/16 v4, 0xf
    if-ne v3, v4, :live_progress_stage_check_70
    const/16 v4, 0xf
    goto :live_progress_stage_apply

    :live_progress_stage_check_70
    const/16 v4, 0x46
    if-ne v3, v4, :live_progress_stage_check_100
    const/16 v4, 0x1e
    goto :live_progress_stage_apply

    :live_progress_stage_check_100
    const/16 v4, 0x64
    if-ne v3, v4, :live_progress_stage_normalized
    const/16 v4, 0x64

    :live_progress_stage_apply
    add-int/2addr v2, v4
    const/16 v3, 0xc8

    :live_progress_stage_normalized
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v6, "/"
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4

    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    const-string v6, "reward_progress"

    const-string v7, ""

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v2, "reward_progress"

    invoke-interface {v5, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v2, "reward_progress_at"

    invoke-interface {v5, v2, v8, v9}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz v7, :live_progress_capture_done

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "progress"

    invoke-static {v0, v1, v4}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "source"

    const-string v2, "watch_process"

    invoke-static {v0, v1, v2}, La/g;->t(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "progress_observed"

    invoke-static {p0, v1, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    :live_progress_capture_done
    return-void
.end method

.method public final onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 3

    if-nez p1, :cond_0

    goto :goto_2

    :cond_0
    # Refresh the visible TeraBox reward counter from its stable progress nodes.
    # Limit work to state/content/window changes; never interact with the app.
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :live_progress_event_continue

    const-string v1, "com.dubox.drive"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :live_progress_event_continue

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v1

    const/16 v2, 0x20

    if-eq v1, v2, :live_progress_event_capture

    const/16 v2, 0x800

    if-ne v1, v2, :live_progress_event_check_windows

    goto :live_progress_event_capture

    :live_progress_event_check_windows
    const v2, 0x400000

    if-ne v1, v2, :live_progress_event_continue

    :live_progress_event_capture
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->scheduleTeraboxRewardProgressCapture()V

    :live_progress_event_continue
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityRecord;->getClassName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result p1

    const/16 v2, 0x20

    if-ne p1, v2, :cond_4

    # TouchMarker belongs to this helper and can become the latest window
    # event while TeraBox is still active. Keep the last external package.
    if-eqz v0, :cond_4
    const-string v2, "com.dualcore.teracookie"
    invoke-virtual {v2, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z
    move-result v2
    # Ignore only our own overlay. External window-state events must fall
    # through to the package/class update below; the old branch returned
    # on both outcomes and made the update unreachable.
    if-nez v2, :goto_2

    const-string p1, ""

    if-nez v0, :cond_1

    move-object v2, p1

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    iput-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    if-nez v0, :cond_2

    move-object v0, p1

    :cond_2
    const-string v2, "com.dubox.drive"

    invoke-virtual {v2, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    # TYPE_WINDOW_STATE_CHANGED can report a framework View class, not an
    # Activity. Store unknown rather than letting a FrameLayout/WebView
    # poison the activity-based classifier. Do not keep a stale old class.
    const-string v2, "android.widget."
    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :host_window_class_unknown
    const-string v2, "android.view."
    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :host_window_class_unknown
    const-string v2, "android.webkit."
    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :goto_1
    :host_window_class_unknown
    const-string p1, ""

    :goto_1
    iput-object p1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->n:Ljava/lang/String;

    :cond_4
    :goto_2
    return-void
.end method

.method public final onDestroy()V
    .locals 3

    invoke-static {p0}, Lcom/dualcore/teracookie/Automation;->unregisterService(Ljava/lang/Object;)V

    # Prevent a delayed accessibility event from scanning a destroyed service.
    invoke-static {p0}, Lcom/dualcore/teracookie/ProgressCaptureScheduler;->cancel(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    invoke-static {}, Lcom/dualcore/teracookie/TouchMarker;->hide()V

    const-string v0, "service_destroyed"

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p0, v0, v1}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->k:Ljava/util/concurrent/Future;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    invoke-interface {v2, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    :cond_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->B()V

    invoke-virtual {p0, v1}, Landroid/app/Service;->stopForeground(Z)V

    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->a:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public final onInterrupt()V
    .locals 2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "accessibility_interrupt"

    invoke-static {p0, v1, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public final onServiceConnected()V
    .locals 21

    move-object/from16 v1, p0

    invoke-super {v1}, Landroid/accessibilityservice/AccessibilityService;->onServiceConnected()V

    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/dualcore/teracookie/RewardAccessibilityService;->i:Z

    invoke-static {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->I(Lcom/dualcore/teracookie/RewardAccessibilityService;)J

    const-class v2, Landroid/app/NotificationManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationManager;

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v3, Landroid/app/NotificationChannel;

    const-string v4, "TeraBox reward helper"

    const/4 v5, 0x2

    const-string v6, "reward_helper_run"

    invoke-direct {v3, v6, v4, v5}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const-string v4, "Visible status and Stop action for normal TeraBox reward UI automation."

    invoke-virtual {v3, v4}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :goto_0
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "reward_helper"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "prior_brightness"

    const/4 v5, -0x1

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-eq v2, v5, :cond_1

    move v2, v0

    goto :goto_1

    :cond_1
    move v2, v4

    :goto_1
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v6, "reward_helper"

    invoke-virtual {v3, v6, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v6, "prior_screen_timeout"

    invoke-interface {v3, v6, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-eq v3, v5, :cond_2

    goto :goto_2

    :cond_2
    move v0, v4

    :goto_2
    if-nez v2, :cond_3

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    iget-object v3, v1, Lcom/dualcore/teracookie/RewardAccessibilityService;->c:Ljava/lang/Object;

    monitor-enter v3

    :try_start_0
    iget-boolean v6, v1, Lcom/dualcore/teracookie/RewardAccessibilityService;->j:Z

    if-eqz v6, :cond_4

    monitor-exit v3

    goto :goto_3

    :catchall_0
    move-exception v0

    goto/16 :goto_f

    :cond_4
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, "recovering_display_settings"

    const-string v6, "brightnessPending"

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v7, "screenTimeoutPending"

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {v6, v2, v7, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v1, v3, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->B()V

    :goto_3
    const-string v0, "service_connection"

    invoke-static {v1, v4, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->x(Landroid/content/Context;ZLjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto/16 :goto_e

    :cond_5
    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->i()Z

    move-result v0

    if-nez v0, :cond_6

    goto/16 :goto_e

    :cond_6
    invoke-static {v1}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "round_pause_migration_done"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_18

    invoke-static {v1}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "active_run_remaining"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :round_pause_migration_pending

    invoke-static {v1}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "run_requested"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :round_pause_migration_pending

    invoke-static {v1}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "request_generation"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :round_pause_migration_mark

    :round_pause_migration_pending

    invoke-static {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->z(Landroid/content/Context;)V

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "pending_run_state_cleared_on_first_service_connect"

    invoke-static {v1, v3, v2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    :round_pause_migration_mark
    invoke-static {v1}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "round_pause_migration_done"

    const/4 v6, 0x1

    invoke-interface {v2, v3, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    :cond_18
    const/4 v4, 0x0

    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->G()V

    const-string v0, "\uc2e4\ud589\uc774 3\ud68c \uc911\ub2e8\ub418\uc5b4 \uc790\ub3d9 \uc7ac\uac1c\ub97c \uba48\ucdc4\uc2b5\ub2c8\ub2e4. \ub0a8\uc740 \ud68c\ucc28 "

    const-string v2, "resume"

    invoke-static {v1, v4, v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->x(Landroid/content/Context;ZLjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    goto/16 :goto_e

    :cond_7
    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->q()Z

    move-result v2

    if-nez v2, :cond_17

    invoke-virtual {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->i()Z

    move-result v2

    if-nez v2, :cond_8

    goto/16 :goto_e

    :cond_8
    sget-object v7, Lcom/dualcore/teracookie/RewardAccessibilityService;->s:Ljava/lang/Object;

    monitor-enter v7

    :try_start_1
    invoke-static {v1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->I(Lcom/dualcore/teracookie/RewardAccessibilityService;)J

    move-result-wide v8

    const-string v2, "resume_validation"

    invoke-static {v1, v4, v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->x(Landroid/content/Context;ZLjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9

    monitor-exit v7

    return-void

    :catchall_1
    move-exception v0

    goto/16 :goto_d

    :cond_9
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "reward_helper"

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "active_run_generation"

    invoke-static {v2, v3}, La/g;->u(Landroid/content/SharedPreferences;Ljava/lang/String;)J

    move-result-wide v10

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "reward_helper"

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "automation_generation"

    invoke-static {v2, v3}, La/g;->u(Landroid/content/SharedPreferences;Ljava/lang/String;)J

    move-result-wide v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-static {v1}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    const-string v12, "active_run_remaining"

    invoke-interface {v6, v12, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move v12, v6

    goto :goto_4

    :catch_0
    move v12, v5

    :goto_4
    :try_start_3
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    const-string v13, "reward_helper"

    invoke-virtual {v6, v13, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    const-string v13, "active_run_remaining"

    invoke-interface {v6, v13}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_b

    const-string v13, "active_run_resumes"

    invoke-interface {v6, v13}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_b

    const-string v13, "active_run_generation"

    invoke-interface {v6, v13}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v6
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v6, :cond_a

    goto :goto_5

    :cond_a
    :try_start_4
    monitor-exit v7

    goto/16 :goto_e

    :catch_1
    :cond_b
    :goto_5
    invoke-static {v1}, La/g;->k(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const/16 v13, 0xf

    const/16 v14, 0xd

    if-eqz v6, :cond_14

    if-lez v12, :cond_14

    const-wide/16 v15, -0x1

    cmp-long v6, v10, v15

    if-eqz v6, :cond_14

    cmp-long v2, v10, v2

    if-gtz v2, :cond_14

    cmp-long v2, v10, v8

    if-gtz v2, :cond_c

    goto/16 :goto_a

    :cond_c
    :try_start_5
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "reward_helper"

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "run_requested"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_6

    :catch_2
    move v2, v4

    :goto_6
    if-eqz v2, :cond_d

    :try_start_6
    monitor-exit v7

    goto/16 :goto_e

    :cond_d
    iget-object v2, v1, Lcom/dualcore/teracookie/RewardAccessibilityService;->c:Ljava/lang/Object;

    monitor-enter v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :try_start_7
    iget-boolean v3, v1, Lcom/dualcore/teracookie/RewardAccessibilityService;->j:Z

    if-eqz v3, :cond_e

    monitor-exit v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :try_start_8
    monitor-exit v7
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto/16 :goto_e

    :catchall_2
    move-exception v0

    goto/16 :goto_9

    :cond_e
    :try_start_9
    monitor-exit v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :try_start_a
    const-string v2, "active_run_resumes"
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    :try_start_b
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v6, "reward_helper"

    invoke-virtual {v3, v6, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->incrementExact(I)I

    move-result v6

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v2, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v2
    :try_end_b
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_b} :catch_3
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    if-eqz v2, :cond_f

    move v5, v6

    :catch_3
    :cond_f
    if-gez v5, :cond_10

    :try_start_c
    const-string v3, "Could not durably record resume attempt"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v2, 0xf

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    const-string v0, "resume_attempt_persistence_failed"

    const-string v2, "remaining"

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v1, v0, v2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    monitor-exit v7

    goto/16 :goto_e

    :cond_10
    const/4 v2, 0x3

    if-le v5, v2, :cond_13

    const-string v2, "run_resume_budget_exhausted"

    const-string v3, "remaining"

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v6, "attempts"

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v3, v4, v6, v5}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v1, v2, v3}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-static {v1}, La/g;->c(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_11

    move v13, v14

    :cond_11
    if-eqz v2, :cond_12

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "\ud68c."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_7
    move-object v3, v0

    goto :goto_8

    :cond_12
    const-string v0, "Could not clear exhausted interrupted run"

    goto :goto_7

    :goto_8
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move v2, v13

    invoke-static/range {v1 .. v6}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    monitor-exit v7

    goto :goto_e

    :cond_13
    const-string v0, "run_resuming_after_interruption"

    const-string v2, "remaining"

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v6, "attempt"

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v2, v3, v6, v5}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v1, v0, v2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-static {v1, v4}, Lcom/dualcore/teracookie/RewardAccessibilityService;->y(Landroid/content/Context;Z)V

    monitor-exit v7
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    goto :goto_e

    :goto_9
    :try_start_d
    monitor-exit v2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    :try_start_e
    throw v0

    :cond_14
    :goto_a
    invoke-static {v1}, La/g;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_15

    move v2, v14

    goto :goto_b

    :cond_15
    move v2, v13

    :goto_b
    if-eqz v0, :cond_16

    const-string v3, "Interrupted run was stopped or corrupt"

    goto :goto_c

    :cond_16
    const-string v3, "Could not clear stopped or corrupt interrupted run"

    :goto_c
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    const-string v2, "active_run_resume_rejected"

    const-string v13, "remaining"

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const-string v15, "activeGeneration"

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    const-string v17, "latestStopGeneration"

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v18

    const-string v19, "cleared"

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v20

    filled-new-array/range {v13 .. v20}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v1, v2, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    monitor-exit v7

    goto :goto_e

    :goto_d
    monitor-exit v7
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    throw v0

    :cond_17
    :goto_e
    return-void

    :goto_f
    :try_start_f
    monitor-exit v3
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    throw v0
.end method

.method public final onStartCommand(Landroid/content/Intent;II)I
    .locals 15

    move-object/from16 v0, p1

    move/from16 v2, p3

    if-nez v0, :cond_0

    const-string v3, ""

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    :goto_0
    const-string v4, "com.dualcore.teracookie.STOP"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v7, 0x2

    const/4 v5, 0x0

    const/4 v8, 0x1

    if-eqz v4, :cond_a

    const-wide/16 v2, -0x1

    if-eqz v0, :cond_5

    const-string v4, "com.dualcore.teracookie.STOP_GENERATION"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    const-string v4, "com.dualcore.teracookie.STOP_GENERATION"

    invoke-virtual {v0, v4, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v9

    invoke-static {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->I(Lcom/dualcore/teracookie/RewardAccessibilityService;)J

    move-result-wide v11

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v4, "reward_helper"

    invoke-virtual {v0, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v4, "latest_stop_generation"

    invoke-static {v0, v4}, La/g;->u(Landroid/content/SharedPreferences;Ljava/lang/String;)J

    move-result-wide v13

    invoke-static {p0}, La/g;->k(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    invoke-static {p0}, La/g;->l(Landroid/content/Context;)Z

    move-result v4

    if-eqz v0, :cond_1

    cmp-long v6, v9, v2

    if-eqz v6, :cond_1

    cmp-long v6, v9, v13

    if-gtz v6, :cond_1

    invoke-static {v9, v10}, Lcom/dualcore/teracookie/RewardAccessibilityService;->e(J)V

    sget-object v6, Lcom/dualcore/teracookie/RewardAccessibilityService;->t:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v11

    :cond_1
    if-nez v4, :cond_3

    if-eqz v0, :cond_2

    cmp-long v0, v13, v2

    if-eqz v0, :cond_2

    cmp-long v0, v11, v13

    if-gtz v0, :cond_2

    goto :goto_1

    :cond_2
    move v0, v5

    goto :goto_2

    :cond_3
    :goto_1
    move v0, v8

    :goto_2
    if-nez v0, :cond_4

    cmp-long v4, v11, v2

    if-nez v4, :cond_4

    const-string v0, "non_durable_stop_ignored_after_restart"

    const-string v2, "taggedStopGeneration"

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {p0, v0, v2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    return v7

    :cond_4
    new-instance v4, La/f;

    invoke-direct {v4, v11, v12, v0}, La/f;-><init>(JZ)V

    goto :goto_3

    :cond_5
    sget-object v4, Lcom/dualcore/teracookie/RewardAccessibilityService;->s:Ljava/lang/Object;

    monitor-enter v4

    :try_start_0
    invoke-static {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->K(Landroid/content/Context;)La/f;

    move-result-object v0

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v4, v0

    :goto_3
    const-string v10, "Stopped by user"

    iget-wide v11, v4, La/f;->a:J

    iget-boolean v0, v4, La/f;->b:Z

    if-eqz v0, :cond_6

    invoke-static {p0}, La/g;->l(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_6

    move v5, v8

    :cond_6
    iget-object v6, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->c:Ljava/lang/Object;

    monitor-enter v6

    if-nez v5, :cond_7

    :try_start_1
    iget-wide v4, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->q:J

    cmp-long v4, v4, v2

    if-eqz v4, :cond_7

    cmp-long v2, v11, v2

    if-eqz v2, :cond_7

    iget-wide v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->q:J

    cmp-long v2, v2, v11

    if-ltz v2, :cond_7

    const-string v0, "stale_stop_ignored"

    const-string v2, "stopGeneration"

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const-string v4, "activeWorkerGeneration"

    iget-wide v8, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->q:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {p0, v0, v2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    monitor-exit v6

    return v7

    :catchall_0
    move-exception v0

    goto :goto_6

    :cond_7
    iget-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    monitor-exit v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_8

    const/16 v2, 0xd

    goto :goto_4

    :cond_8
    const/16 v2, 0xf

    :goto_4
    if-eqz v0, :cond_9

    move-object v3, v10

    goto :goto_5

    :cond_9
    const-string v3, "Live run stopped; STOP persistence failed"

    :goto_5
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    const-string v2, "run_stopped"

    const-string v9, "reason"

    move-wide v3, v11

    const-string v11, "stopGeneration"

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    const-string v13, "durable"

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    filled-new-array/range {v9 .. v14}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p0, v2, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->B()V

    invoke-virtual {p0, v8}, Landroid/app/Service;->stopForeground(Z)V

    return v7

    :goto_6
    :try_start_2
    monitor-exit v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    :cond_a
    const-string v0, "com.dualcore.teracookie.START_REQUEST"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const-string v0, "service_start_request"

    invoke-static {p0, v5, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->x(Landroid/content/Context;ZLjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p0, v8}, Landroid/app/Service;->stopForeground(Z)V

    invoke-virtual {p0, v2}, Landroid/app/Service;->stopSelfResult(I)Z

    return v7

    :cond_b
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->i()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {p0, v8}, Landroid/app/Service;->stopForeground(Z)V

    invoke-virtual {p0, v2}, Landroid/app/Service;->stopSelfResult(I)Z

    return v7

    :cond_c
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-nez v0, :cond_d

    goto :goto_7

    :cond_d
    new-instance v2, Landroid/app/NotificationChannel;

    const-string v3, "TeraBox reward helper"

    const-string v4, "reward_helper_run"

    invoke-direct {v2, v4, v3, v7}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const-string v3, "Visible status and Stop action for normal TeraBox reward UI automation."

    invoke-virtual {v2, v3}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :goto_7
    const-string v0, "Run requested; waiting for accessibility service"

    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->D(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->G()V

    :cond_e
    return v7
.end method


# Dispatches a plain tap without checking the active window's node tree.
#
# m() verifies the tap target against the foreground node tree, which is the right
# thing for TeraBox. It cannot work for Google's account picker: that window is
# hidden from accessibility (the service sees only TeraBox's window while the
# picker is up), so the check always fails and the tap is dropped. Account
# switching needs to tap a picker row, and position is the only handle available.
.method public final tapBlind(II)Z
    .locals 9

    const/4 v0, 0x0

    if-ltz p1, :blind_reject
    if-ltz p2, :blind_reject

    # No g() check here. g() refuses while a stop has been requested, and an
    # account switch runs exactly then - the worker is winding down when the
    # allowance turns out to be spent. The switch still has to drive the UI,
    # and this method is only reachable from that path.
    # No gating here at all. Both g() and i() refuse once a stop is pending or
    # while the licence check is mid-flight, and an account switch runs in
    # exactly that window - the worker is already winding down when the
    # allowance turns out to be spent. This method is private to the switch
    # path, which the caller only enters after its own checks.

    # Show where this tap lands. The coordinate taps are the ones a user cannot
    # follow otherwise - there is no node to highlight - so the marker matters most
    # here. x/y are p1/p2 in this method.
    invoke-static {p0, p1, p2}, Lcom/dualcore/teracookie/TouchMarker;->show(Landroid/content/Context;II)V

    new-instance v1, Landroid/graphics/Path;
    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V
    int-to-float v2, p1
    int-to-float v3, p2
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    new-instance v2, Landroid/accessibilityservice/GestureDescription$Builder;
    invoke-direct {v2}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    new-instance v3, Landroid/accessibilityservice/GestureDescription$StrokeDescription;
    const-wide/16 v5, 0x0
    move-object v4, v1
    const-wide/16 v7, 0x32
    # Range form: the plain form allows at most five registers.
    invoke-direct/range {v3 .. v8}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    invoke-virtual {v2, v3}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;
    invoke-virtual {v2}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;
    move-result-object v1

    invoke-virtual {p0, v1, v0, v0}, Landroid/accessibilityservice/AccessibilityService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z
    move-result v0

    # Schedule the marker to disappear after 0.5 s. This method returns immediately,
    # so without the delayed hide the mark would stay until something else cleared it.
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->hideTouchMarkerAfterDelay()V

    return v0

    :blind_reject
    const/4 v0, 0x0
    return v0
.end method
.method public final p(Ljava/lang/String;)Z
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "com.android.systemui"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final q()Z
    .locals 6

    iget-wide v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->q:J

    iget-object v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :q_check_interrupted
    goto :cond_2

    :q_check_interrupted

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v2

    if-eqz v2, :q_check_generation_state
    goto :cond_2

    :q_check_generation_state

    invoke-static {p0}, La/g;->k(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v2

    if-eqz v2, :q_cancel_generation_state_invalid

    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    sget-object v2, Lcom/dualcore/teracookie/RewardAccessibilityService;->t:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long v2, v0, v2

    if-lez v2, :q_cancel_stale_generation

    :cond_0
    iget-boolean v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->r:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v4, "reward_helper"

    invoke-virtual {v2, v4, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, "active_run_generation"

    invoke-static {v2, v4}, La/g;->u(Landroid/content/SharedPreferences;Ljava/lang/String;)J

    move-result-wide v4

    cmp-long v0, v4, v0

    if-nez v0, :q_cancel_active_generation_mismatch

    :cond_1
    return v3

    :q_cancel_generation_state_invalid
    goto :cond_2

    :q_cancel_stale_generation
    goto :cond_2

    :q_cancel_active_generation_mismatch
    :cond_2
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public final r()Z
    .locals 8

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->q()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->e:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v4, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->h:J

    cmp-long v6, v2, v4

    if-ltz v6, :cond_2

    sub-long v4, v2, v4

    const-wide/16 v6, 0x1388

    cmp-long v4, v4, v6

    if-ltz v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    move v4, v1

    :goto_1
    if-eqz v4, :cond_3

    iput-wide v2, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->h:J

    goto :goto_2

    :catchall_0
    move-exception v1

    goto :goto_3

    :cond_3
    :goto_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_4

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->i()Z

    move-result v0

    if-nez v0, :cond_4

    return v1

    :cond_4
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->q()Z

    move-result v0

    return v0

    :goto_3
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public final t(I)Z
    .locals 3

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    if-eqz v0, :cond_4

    :try_start_0
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v2

    if-nez v2, :cond_1

    const-string v2, ""

    goto :goto_0

    :cond_1
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {p0, v2}, Lcom/dualcore/teracookie/RewardAccessibilityService;->p(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_3

    :cond_2
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p0, p1}, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_3

    const/4 v1, 0x1

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_3
    :goto_1
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    return v1

    :goto_2
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    throw p1

    :cond_4
    :goto_3
    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->u(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    return v1
.end method

.method public final closeStoreIfForeground()Z
    .locals 6

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->g()Z
    move-result v0
    const/4 v1, 0x0
    if-eqz v0, :close_store_no_root

    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;
    move-result-object v0
    if-eqz v0, :close_store_no_root

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;
    move-result-object v1
    if-eqz v1, :close_store_false
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v1

    const-string v2, "com.android.vending"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :close_store_check_samsung
    const/4 v2, 0x1
    goto :close_store_confirmed

    :close_store_check_samsung
    const-string v2, "com.sec.android.app.samsungapps"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :close_store_check_browser
    goto :close_store_confirmed

    # Ad creatives also open a plain browser tab ("Shop Now" landing pages). On
    # 11-08 a Samsung Internet page stayed in front for 80s and the round timed
    # out even though the ad itself was already closed. Treat the stock browsers
    # like a store: kill it and pull TeraBox back to the front.
    :close_store_check_browser
    const-string v2, "com.sec.android.app.sbrowser"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :close_store_check_chrome
    goto :close_store_confirmed

    :close_store_check_chrome
    const-string v2, "com.android.chrome"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :close_store_false

    :close_store_confirmed
    # Terminate the foreground store process (Google Play / Samsung Store)
    # instead of dispatching Back, then bring TeraBox back to the foreground.
    #
    # ActivityManager.killBackgroundProcesses is a no-op for other packages since
    # Android 14, so this call logged killed:"true" while the store stayed in front. The
    # ad only reveals its X after the store is gone, which is why rounds that landed on
    # the store had no control and timed out (run1-5: 25 store entries, 35 timeouts).
    # Settings' force-stop is the mechanism that actually works, and it is already used
    # for TeraBox itself. Pass the package that is actually in front: this path also
    # handles the stock browsers, and killing only com.android.vending left the browser
    # up (1113-run8 round 1).
    invoke-static {p0, v1}, Lcom/dualcore/teracookie/Automation;->forceStopPackage(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v2

    const-string v3, "storePackage"
    const-string v4, "forceStopped"
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v5
    filled-new-array {v3, v1, v4, v5}, [Ljava/lang/Object;
    move-result-object v3
    invoke-static {v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v3
    const-string v4, "store_close_kill_attempt"
    invoke-static {p0, v4, v3}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-static {p0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->s(Landroid/content/Context;)Z

    # Debug event: TeraBox return dispatched. The foreground package is sampled
    # right after dispatch, before the window change arrives, so it is usually
    # still the store; the actual return is confirmed later by progress checks.
    const-string v3, "storePackage"
    const-string v4, "foregroundPackageAtDispatch"
    iget-object v5, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;
    filled-new-array {v3, v1, v4, v5}, [Ljava/lang/Object;
    move-result-object v3
    invoke-static {v3}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v3
    const-string v4, "store_close_returned"
    invoke-static {p0, v4, v3}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    # Report the real outcome. This used to be an unconditional `const/4 v1, 0x1`,
    # so a force stop that failed still looked like success and requestExternalStoreReturn
    # never retried. v2 holds forceStopPlayStore's return value (true only when the
    # Settings button actually went disabled).
    move v1, v2
    goto :close_store_cleanup

    :close_store_false
    const/4 v1, 0x0

    :close_store_cleanup
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    return v1

    :close_store_no_root
    const/4 v1, 0x0
    return v1
.end method

.method public final v()V
    .locals 4

    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->m:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->m:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_3

    :catch_0
    move-exception v0

    goto :goto_1

    :cond_1
    :goto_0
    iput-object v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->m:Landroid/os/PowerManager$WakeLock;

    return-void

    :goto_1
    :try_start_1
    const-string v2, "screen_wake_lock_release_failed"

    const-string v3, "error"

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p0, v2, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iput-object v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->m:Landroid/os/PowerManager$WakeLock;

    :goto_2
    return-void

    :goto_3
    iput-object v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->m:Landroid/os/PowerManager$WakeLock;

    throw v0
.end method

.method public final w()V
    .locals 4

    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->l:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->l:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_3

    :catch_0
    move-exception v0

    goto :goto_1

    :cond_1
    :goto_0
    iput-object v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->l:Landroid/os/PowerManager$WakeLock;

    return-void

    :goto_1
    :try_start_1
    const-string v2, "wake_lock_release_failed"

    const-string v3, "error"

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p0, v2, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iput-object v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->l:Landroid/os/PowerManager$WakeLock;

    :goto_2
    return-void

    :goto_3
    iput-object v1, p0, Lcom/dualcore/teracookie/RewardAccessibilityService;->l:Landroid/os/PowerManager$WakeLock;

    throw v0
.end method
