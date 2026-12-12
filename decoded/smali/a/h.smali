.class public final synthetic La/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/dualcore/teracookie/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dualcore/teracookie/MainActivity;I)V
    .locals 0

    iput p2, p0, La/h;->a:I

    iput-object p1, p0, La/h;->b:Lcom/dualcore/teracookie/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 9

    const/4 p1, 0x1

    iget-object v0, p0, La/h;->b:Lcom/dualcore/teracookie/MainActivity;

    iget v1, p0, La/h;->a:I

    packed-switch v1, :pswitch_data_0

    sget p1, Lcom/dualcore/teracookie/MainActivity;->i:I

    invoke-virtual {v0}, Lcom/dualcore/teracookie/MainActivity;->d()V

    return-void


    :pswitch_1
    const-string v2, "startRun"
    invoke-virtual {v0, v2}, Lcom/dualcore/teracookie/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :primary_button_check_saved_state
    check-cast v2, Landroid/widget/TextView;
    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v2
    if-eqz v2, :primary_button_check_saved_state
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "\uc2dc\uccad \uc911\uc9c0"
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :primary_button_check_saved_state
    goto :primary_button_stop_run

    :primary_button_check_saved_state
    invoke-static {v0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v2
    const-string v3, "run_requested"
    const/4 v4, 0x0
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v5
    if-eqz v5, :primary_button_check_active_count
    goto :primary_button_stop_run

    :primary_button_check_active_count
    const-string v3, "active_run_remaining"
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v5
    if-lez v5, :primary_button_start_run

    :primary_button_stop_run
    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->z(Landroid/content/Context;)V
    invoke-virtual {v0}, Lcom/dualcore/teracookie/MainActivity;->scheduleRunButtonRefresh()V
    return-void

    :primary_button_start_run
    # Device license gate: an unregistered device gets the registration
    # dialog instead of the start confirmation.
    invoke-static {v0}, Lcom/dualcore/teracookie/License;->gate(Landroid/app/Activity;)Z
    move-result v1
    if-nez v1, :primary_button_license_ok
    return-void

    :primary_button_license_ok
    sget v1, Lcom/dualcore/teracookie/MainActivity;->i:I

    invoke-static {v0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "rounds"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/16 v2, 0x12c

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    new-instance v2, La/i;

    invoke-direct {v2, v0, p1}, La/i;-><init>(Lcom/dualcore/teracookie/MainActivity;I)V

    invoke-static {v0, v1, v2}, Lcom/dualcore/teracookie/Automation;->showStartPrompt(Lcom/dualcore/teracookie/MainActivity;ILandroid/content/DialogInterface$OnClickListener;)V

    return-void

    :pswitch_2
    sget v1, Lcom/dualcore/teracookie/MainActivity;->i:I

    invoke-virtual {v0, p1}, Lcom/dualcore/teracookie/MainActivity;->g(Z)V

    return-void

    :pswitch_3
    sget p1, Lcom/dualcore/teracookie/MainActivity;->i:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.settings.action.MANAGE_WRITE_SETTINGS"

    invoke-direct {p1, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void

    :pswitch_4
    sget p1, Lcom/dualcore/teracookie/MainActivity;->i:I

    const-string p1, "android.permission.POST_NOTIFICATIONS"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x21

    invoke-virtual {v0, p1, v1}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    return-void

    :pswitch_5
    sget p1, Lcom/dualcore/teracookie/MainActivity;->i:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.settings.ACCESSIBILITY_SETTINGS"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void

    :pswitch_6
    return-void

    :pswitch_7
    sget p1, Lcom/dualcore/teracookie/MainActivity;->i:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->z(Landroid/content/Context;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_6
    .end packed-switch
.end method
