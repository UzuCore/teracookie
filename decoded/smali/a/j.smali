.class public final synthetic La/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lcom/gajae/teraboxhelper/MainActivity;

.field public final synthetic b:I



# direct methods
.method public synthetic constructor <init>(Lcom/gajae/teraboxhelper/MainActivity;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/j;->a:Lcom/gajae/teraboxhelper/MainActivity;

    iput p2, p0, La/j;->b:I


    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    move-object v5, p1
    sget p1, Lcom/gajae/teraboxhelper/MainActivity;->i:I

    iget-object p1, p0, La/j;->a:Lcom/gajae/teraboxhelper/MainActivity;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "reward_helper"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/16 v1, 0x12c

    iget v2, p0, La/j;->b:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v3, 0x1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const-string v4, "rounds"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V


    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    instance-of v1, v0, Landroid/view/View;
    if-eqz v1, :cond_style_done
    check-cast v0, Landroid/view/View;
    iget-object v1, p0, La/j;->a:Lcom/gajae/teraboxhelper/MainActivity;
    invoke-static {v1, v0}, Lcom/gajae/teraboxhelper/MainActivity;->applyMidnight(Landroid/content/Context;Landroid/view/View;)V
    :cond_style_done
    return-void
.end method
