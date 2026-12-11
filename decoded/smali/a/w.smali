.class public final La/w;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public d:I

.field public e:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    iput-object p1, p0, La/w;->a:Landroid/content/Context;

    return-void
.end method

.method public static d(La/x;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, La/x;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    iget p0, p0, La/x;->a:I

    invoke-static {p0}, La/p;->f(I)I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const-string p0, "\uc0ac\uc6a9 \uae30\uac04\uc744 \ud655\uc778\ud560 \uc218 \uc5c6\uc2b5\ub2c8\ub2e4. \uae30\uae30 \ub0a0\uc9dc\uc640 \uc2dc\uac04\uc744 \ud655\uc778\ud55c \ub4a4 \uc571\uc744 \ub2e4\uc2dc \uc2e4\ud589\ud558\uc2ed\uc2dc\uc624."

    return-object p0

    :cond_1
    const-string p0, "\uae30\uae30 \ub0a0\uc9dc\uc640 \uc2dc\uac04\uc744 \ud655\uc778\ud55c \ub4a4 \uc571\uc744 \ub2e4\uc2dc \uc2e4\ud589\ud558\uc2ed\uc2dc\uc624."

    return-object p0

    :cond_2
    const-string p0, "\uc0ac\uc6a9 \uae30\uac04\uc774 \ub9cc\ub8cc\ub418\uc5c8\uc2b5\ub2c8\ub2e4."

    return-object p0
.end method


# virtual methods
.method public final declared-synchronized a()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, La/w;->a:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    :try_start_1
    invoke-static {v0}, La/g;->f(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    iget-object v0, p0, La/w;->a:Landroid/content/Context;

    invoke-static {v0}, La/g;->c(Landroid/content/Context;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    iget-object v0, p0, La/w;->a:Landroid/content/Context;

    invoke-static {v0, v1}, La/g;->x(Landroid/content/Context;Z)V

    invoke-static {v0}, La/g;->b(Landroid/content/Context;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    iget-object v2, p0, La/w;->a:Landroid/content/Context;

    invoke-static {v2, v1}, La/g;->x(Landroid/content/Context;Z)V

    invoke-static {v2}, La/g;->b(Landroid/content/Context;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_2
    move-exception v0

    :try_start_5
    iget-object v2, p0, La/w;->a:Landroid/content/Context;

    invoke-static {v2}, La/g;->c(Landroid/content/Context;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :try_start_6
    iget-object v2, p0, La/w;->a:Landroid/content/Context;

    invoke-static {v2, v1}, La/g;->x(Landroid/content/Context;Z)V

    invoke-static {v2}, La/g;->b(Landroid/content/Context;)V

    throw v0

    :catchall_3
    move-exception v0

    iget-object v2, p0, La/w;->a:Landroid/content/Context;

    invoke-static {v2, v1}, La/g;->x(Landroid/content/Context;Z)V

    invoke-static {v2}, La/g;->b(Landroid/content/Context;)V

    throw v0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "blockAutomation requires a production context"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_0
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw v0
.end method

.method public final b()La/x;
    .locals 2

    new-instance v0, La/x;
    const/4 v1, 0x1
    invoke-direct {v0, v1, v1}, La/x;-><init>(II)V
    invoke-virtual {p0, v0}, La/w;->c(La/x;)V
    return-object v0
.end method

.method public final c(La/x;)V
    .locals 3

    iget v0, p0, La/w;->d:I

    iget v1, p1, La/x;->a:I

    iget p1, p1, La/x;->b:I

    if-ne v1, v0, :cond_0

    iget v0, p0, La/w;->e:I

    if-eq p1, v0, :cond_1

    :cond_0
    iput v1, p0, La/w;->d:I

    iput p1, p0, La/w;->e:I

    iget-object v0, p0, La/w;->a:Landroid/content/Context;

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "trial_policy status="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, La/p;->e(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, La/p;->d(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TBHelper"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method
