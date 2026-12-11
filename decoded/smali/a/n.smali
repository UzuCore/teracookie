.class public final La/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/f;

.field public final synthetic b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;


# direct methods
.method public constructor <init>(Lcom/gajae/teraboxhelper/RewardAccessibilityService;La/f;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-object p2, p0, La/n;->a:La/f;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 14

    const-string v1, "Workflow error: "

    const/4 v2, 0x1

    const-wide/16 v3, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x0
    :try_start_0
    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    sget-object v7, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->s:Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->q()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-eqz v0, :cond_0
    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->B()V

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iget-object v7, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->c:Ljava/lang/Object;

    monitor-enter v7

    :try_start_1
    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-boolean v6, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->j:Z

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-object v5, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->k:Ljava/util/concurrent/Future;

    iput-wide v3, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->q:J

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-boolean v6, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->r:Z

    monitor-exit v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0, v2}, Landroid/app/Service;->stopForeground(Z)V

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->G()V

    return-void

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :cond_0
    :try_start_3
    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iget-object v7, p0, La/n;->a:La/f;

    iget-boolean v7, v7, La/f;->b:Z

    invoke-static {v0, v7}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->b(Lcom/gajae/teraboxhelper/RewardAccessibilityService;Z)I

    move-result v0

    if-lez v0, :cond_5

    iget-object v7, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v7}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->q()Z

    move-result v7

    if-eqz v7, :cond_1
    goto/16 :goto_1

    :cond_1
    iget-object v7, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iget-object v8, p0, La/n;->a:La/f;

    iget-boolean v8, v8, La/f;->b:Z

    invoke-static {v7, v8}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->a(Lcom/gajae/teraboxhelper/RewardAccessibilityService;Z)Z

    move-result v7
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    if-nez v7, :cond_2
    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->B()V

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iget-object v7, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->c:Ljava/lang/Object;

    monitor-enter v7

    :try_start_4
    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-boolean v6, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->j:Z

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-object v5, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->k:Ljava/util/concurrent/Future;

    iput-wide v3, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->q:J

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-boolean v6, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->r:Z

    monitor-exit v7
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0, v2}, Landroid/app/Service;->stopForeground(Z)V

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->G()V

    return-void

    :catchall_1
    move-exception v0

    :try_start_5
    monitor-exit v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v0

    :cond_2
    :try_start_6
    iget-object v7, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v7}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->g()Z

    move-result v7
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    if-nez v7, :cond_3
    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->B()V

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iget-object v7, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->c:Ljava/lang/Object;

    monitor-enter v7

    :try_start_7
    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-boolean v6, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->j:Z

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-object v5, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->k:Ljava/util/concurrent/Future;

    iput-wide v3, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->q:J

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-boolean v6, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->r:Z

    monitor-exit v7
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0, v2}, Landroid/app/Service;->stopForeground(Z)V

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->G()V

    return-void

    :catchall_2
    move-exception v0

    :try_start_8
    monitor-exit v7
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    throw v0

    :cond_3
    :try_start_9
    new-instance v7, La/t;

    iget-object v8, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iget-object v9, p0, La/n;->a:La/f;

    iget-boolean v9, v9, La/f;->b:Z

    invoke-direct {v7, v8, v9, v0}, La/t;-><init>(La/r;ZI)V
    invoke-virtual {v7}, La/t;->l()V

    # A run that earned nothing (for example before the daily reset) books one
    # more scheduled attempt an hour later; earning something clears the retry
    # counter. No-op when the daily schedule is off.
    iget-object v8, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;
    iget v9, v7, La/t;->e:I
    invoke-static {v8, v9}, Lcom/gajae/teraboxhelper/Automation;->onRunFinished(Landroid/content/Context;I)Z

    iget-object v0, p0, La/n;->a:La/f;

    iget-boolean v0, v0, La/f;->b:Z

    if-nez v0, :cond_4

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-static {v0}, La/g;->c(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->q()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    const-string v7, "completion"

    invoke-virtual {v0, v7}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->d(Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_0

    :catchall_3
    move-exception v0

    iget-object v7, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v11

    const-string v8, "error"

    const-string v10, "message"

    const-string v12, "stacktrace"

    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v13

    filled-new-array/range {v8 .. v13}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v9

    const-string v10, "workflow_fatal_error"

    invoke-static {v7, v10, v9}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    goto/16 :goto_3

    :catch_0
    move-exception v0

    goto :goto_2

    :cond_4
    :goto_0
    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->B()V

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iget-object v1, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->c:Ljava/lang/Object;

    monitor-enter v1

    :try_start_a
    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-boolean v6, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->j:Z

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-object v5, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->k:Ljava/util/concurrent/Future;

    iput-wide v3, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->q:J

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-boolean v6, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->r:Z

    monitor-exit v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0, v2}, Landroid/app/Service;->stopForeground(Z)V

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->G()V

    return-void

    :catchall_4
    move-exception v0

    :try_start_b
    monitor-exit v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    throw v0

    :cond_5
    :goto_1
    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->B()V

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iget-object v1, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->c:Ljava/lang/Object;

    monitor-enter v1

    :try_start_c
    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-boolean v6, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->j:Z

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-object v5, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->k:Ljava/util/concurrent/Future;

    iput-wide v3, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->q:J

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-boolean v6, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->r:Z

    monitor-exit v1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0, v2}, Landroid/app/Service;->stopForeground(Z)V

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->G()V

    return-void

    :catchall_5
    move-exception v0

    :try_start_d
    monitor-exit v1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    throw v0

    :goto_2
    :try_start_e
    iget-object v7, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    sget-object v8, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->s:Ljava/lang/Object;

    invoke-virtual {v7}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->h()Z

    move-result v7

    if-eqz v7, :cond_6

    iget-object v8, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iget-object v1, p0, La/n;->a:La/f;

    iget-boolean v11, v1, La/f;->b:Z

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v9, 0xf

    invoke-static/range {v8 .. v13}, La/g;->y(Landroid/content/Context;ILjava/lang/String;ZII)V

    :cond_6
    iget-object v1, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    const-string v7, "workflow_error"

    const-string v8, "error"

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v8, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->l([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v1, v7, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->B()V

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iget-object v1, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->c:Ljava/lang/Object;

    monitor-enter v1

    :try_start_f
    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-boolean v6, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->j:Z

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-object v5, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->k:Ljava/util/concurrent/Future;

    iput-wide v3, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->q:J

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-boolean v6, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->r:Z

    monitor-exit v1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0, v2}, Landroid/app/Service;->stopForeground(Z)V

    iget-object v0, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->G()V

    return-void

    :catchall_6
    move-exception v0

    :try_start_10
    monitor-exit v1
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    throw v0

    :goto_3
    iget-object v1, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    sget-object v7, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->s:Ljava/lang/Object;

    invoke-virtual {v1}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->B()V

    iget-object v1, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iget-object v1, v1, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->c:Ljava/lang/Object;

    monitor-enter v1

    :try_start_11
    iget-object v7, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-boolean v6, v7, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->j:Z

    iget-object v7, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-object v5, v7, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->k:Ljava/util/concurrent/Future;

    iput-wide v3, v7, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->q:J

    iget-object v3, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iput-boolean v6, v3, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->r:Z

    monitor-exit v1
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    iget-object v1, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v1, v2}, Landroid/app/Service;->stopForeground(Z)V

    iget-object v1, p0, La/n;->b:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v1}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->G()V

    throw v0

    :catchall_7
    move-exception v0

    :try_start_12
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_7

    throw v0
.end method
