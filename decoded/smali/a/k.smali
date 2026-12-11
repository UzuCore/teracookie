.class public final synthetic La/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic a:Lcom/gajae/teraboxhelper/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/gajae/teraboxhelper/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/k;->a:Lcom/gajae/teraboxhelper/MainActivity;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 4

    const/4 v0, 0x1

    sget v1, Lcom/gajae/teraboxhelper/MainActivity;->i:I

    iget-object v1, p0, La/k;->a:Lcom/gajae/teraboxhelper/MainActivity;

    const/4 v2, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {v1}, Lcom/gajae/teraboxhelper/MainActivity;->b()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {p1, v2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    return-void

    :cond_0
    if-nez p2, :cond_1

    invoke-static {v1, v2}, La/g;->x(Landroid/content/Context;Z)V

    invoke-static {v1}, La/g;->b(Landroid/content/Context;)V

    return-void

    :cond_1
    invoke-static {v1}, La/g;->a(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {v1, v0}, La/g;->x(Landroid/content/Context;Z)V

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "reward_helper"

    invoke-virtual {p1, p2, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string p2, "schedule_enabled"

    invoke-interface {p1, p2, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-static {v1}, La/g;->a(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p1, 0x2

    if-ge v2, p1, :cond_4

    invoke-static {v1, v2}, La/g;->w(Landroid/content/Context;I)V

    add-int/2addr v2, v0

    goto :goto_0

    :cond_4
    :goto_1
    return-void
.end method
