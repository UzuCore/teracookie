.class public final La/ThemeToggle;
.super Ljava/lang/Object;
.source "SourceFile"

# Cycles the theme choice and updates the row's own label.
#
# The activity is recreated by the system when the night mode changes, so this only
# has to store the choice and apply it; the new colours arrive with the rebuilt
# view. The label is still set here so the row reads correctly on platforms below
# API 31, where applying the mode does nothing and no recreate happens.

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final a:Lcom/gajae/teraboxhelper/MainActivity;


# direct methods
.method public constructor <init>(Lcom/gajae/teraboxhelper/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/ThemeToggle;->a:Lcom/gajae/teraboxhelper/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, La/ThemeToggle;->a:Lcom/gajae/teraboxhelper/MainActivity;

    invoke-static {v0}, Lcom/gajae/teraboxhelper/Automation;->cycleThemeMode(Landroid/content/Context;)I

    const-string v1, "themeValue"

    invoke-virtual {v0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :theme_no_label

    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :theme_no_label

    check-cast v1, Landroid/widget/TextView;

    invoke-static {v0}, Lcom/gajae/teraboxhelper/Automation;->themeLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :theme_no_label
    return-void
.end method
