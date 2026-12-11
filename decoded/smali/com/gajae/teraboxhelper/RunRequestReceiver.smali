.class public final Lcom/gajae/teraboxhelper/RunRequestReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 13

    const/4 v0, -0x1

    if-nez p2, :cond_0

    :goto_0
    move p2, v0

    goto :goto_1

    :cond_0
    const-string v1, "slot"

    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    goto :goto_0

    :goto_1
    # Only slot 0 (01:11) is active. An old slot-1 (05:20) alarm left over
    # from a previous version is ignored and not rescheduled.
    const/4 v0, 0x1

    if-lt p2, v0, :slot_active

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    :try_start_slot
    const-string v0, "reason"

    const-string v1, "retired_schedule_slot"

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_slot
    .catch Ljava/lang/Exception; {:try_start_slot .. :try_end_slot} :catch_slot

    :catch_slot
    const-string v0, "scheduled_run_skipped"

    invoke-static {p1, v0, p2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void

    :slot_active
    new-instance v0, La/w;

    invoke-direct {v0, p1}, La/w;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, La/w;->b()La/x;

    move-result-object v1

    invoke-virtual {v1}, La/x;->a()Z

    move-result v2

    const-string v3, "scheduled_run_skipped"

    const-string v4, "reason"

    if-nez v2, :cond_1

    invoke-virtual {v0}, La/w;->a()V

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v0, "trial_policy_blocked"

    invoke-virtual {p2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "status"

    iget v2, v1, La/x;->a:I

    invoke-static {v2}, La/p;->e(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {p1, v3, p2}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-static {v1}, La/w;->d(La/x;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "\uc608\uc57d \uc2e4\ud589\uc744 \uac74\ub108\ub700: "

    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x0

    const/4 v4, 0x0

    const/16 v2, 0xd

    const/4 v5, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v6}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    return-void

    :cond_1
    move-object v1, p1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "reward_helper"

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    # Was a bare schedule_enabled check, which threw away the alarm that account
    # cycling books for itself whenever the daily 01:11 checkbox was off. The
    # helper accepts either the daily schedule or a one-shot cycle run.
    invoke-static {v1}, Lcom/gajae/teraboxhelper/Automation;->mayStartScheduledRun(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    sget-object p1, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->s:Ljava/lang/Object;

    invoke-static {v1}, La/g;->m(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_3

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :try_start_1
    const-string v0, "\uc811\uadfc\uc131 \uc11c\ube44\uc2a4\uac00 \uaebc\uc838 \uc788\uc2b5\ub2c8\ub2e4"

    invoke-virtual {p1, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    invoke-static {v1, v3, p1}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v9, "\uc608\uc57d \uc2e4\ud589\uc744 \uac74\ub108\ub700: \uc811\uadfc\uc131 \uc11c\ube44\uc2a4\ub97c \ucf1c\uc2ed\uc2dc\uc624."

    const/4 v10, 0x0

    const/4 v8, 0x3

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v7, v1

    invoke-static/range {v7 .. v12}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    invoke-static {v1, p2}, La/g;->w(Landroid/content/Context;I)V

    return-void

    :cond_3
    :try_start_2
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string v0, "com.dubox.drive"

    invoke-virtual {p1, v0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    # A scheduled run aims at the remaining daily target instead of the round
    # count the user picked for manual runs.
    invoke-static {v1}, Lcom/gajae/teraboxhelper/Automation;->applyScheduledRounds(Landroid/content/Context;)I

    invoke-static {v1, v2}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->y(Landroid/content/Context;Z)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-static {v1, p2}, La/g;->w(Landroid/content/Context;I)V

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    goto :goto_3

    :catch_2
    :try_start_3
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    const-string v0, "TeraBox 3.12.1 is not installed"

    invoke-virtual {p1, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catch_3
    :try_start_5
    invoke-static {v1, v3, p1}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    invoke-static {v1, p2}, La/g;->w(Landroid/content/Context;I)V

    :goto_2
    return-void

    :goto_3
    invoke-static {v1, p2}, La/g;->w(Landroid/content/Context;I)V

    throw p1
.end method
