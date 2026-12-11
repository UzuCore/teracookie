.class public final synthetic La/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/gajae/teraboxhelper/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/gajae/teraboxhelper/MainActivity;I)V
    .locals 0

    iput p2, p0, La/h;->a:I

    iput-object p1, p0, La/h;->b:Lcom/gajae/teraboxhelper/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 9

    const/4 p1, 0x1

    iget-object v0, p0, La/h;->b:Lcom/gajae/teraboxhelper/MainActivity;

    iget v1, p0, La/h;->a:I

    packed-switch v1, :pswitch_data_0

    sget p1, Lcom/gajae/teraboxhelper/MainActivity;->i:I

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/MainActivity;->d()V

    return-void


    :pswitch_1
    const-string v2, "startRun"
    invoke-virtual {v0, v2}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;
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
    invoke-static {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->z(Landroid/content/Context;)V
    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/MainActivity;->scheduleRunButtonRefresh()V
    return-void

    :primary_button_start_run
    # Device license gate: an unregistered device gets the registration
    # dialog instead of the start confirmation.
    invoke-static {v0}, Lcom/gajae/teraboxhelper/License;->gate(Landroid/app/Activity;)Z
    move-result v1
    if-nez v1, :primary_button_license_ok
    return-void

    :primary_button_license_ok
    sget v1, Lcom/gajae/teraboxhelper/MainActivity;->i:I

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

    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\uc790\ub3d9\ud654\ub97c \uc2dc\uc791\ud560\uae4c\uc694?"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "TeraBox\ub97c \uc5f4\uc5b4 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "\uac1c\uc758 \ubcf4\uc0c1\uc744 \ubc1b\uc744 \ub54c\uae4c\uc9c0 \uad11\uace0\ub97c \uc2dc\uccad\ud569\ub2c8\ub2e4.\n\n\u00b7 \uad11\uace0\ub97c \ub05d\uae4c\uc9c0 \ubcf4\uace0 \ub2eb\uae30 \ubc84\ud2bc\uc73c\ub85c \uc885\ub8cc\ud569\ub2c8\ub2e4\n\u00b7 \ub2eb\uae30\ub97c \ubabb \ucc3e\uc73c\uba74 \ucd5c\ub300 2\ubd84 \ub4a4 \ub2e4\uc74c \ud68c\ucc28\ub85c \ub118\uc5b4\uac11\ub2c8\ub2e4\n\u00b7 \ubcf4\uc0c1\uc740 TeraBox \uc9c4\ud589\ub3c4\uac00 \uc624\ub974\ub294 \uac83\uc73c\ub85c \ud655\uc778\ud569\ub2c8\ub2e4\n\u00b7 \uc2a4\ud1a0\uc5b4\uac00 \uc5f4\ub824\ub3c4 \uc124\uce58\ub294 \ud558\uc9c0 \uc54a\uc2b5\ub2c8\ub2e4\n\n\ucd1d "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "\uac1c \uae30\uc900 \uc57d "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    int-to-double v5, v1

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    mul-double/2addr v5, v7

    const-wide/high16 v7, 0x404e000000000000L    # 60.0

    div-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v5, "%.1f"

    invoke-static {v4, v5, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uc2dc\uac04 \uac78\ub9bd\ub2c8\ub2e4.\n\ucda9\uc804\uae30\ub97c \uc5f0\uacb0\ud574 \ub450\uc138\uc694. \uc911\uc9c0\ub294 \uc54c\ub9bc\uc5d0\uc11c \uc5b8\uc81c\ub4e0 \uac00\ub2a5\ud569\ub2c8\ub2e4."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\ucde8\uc18c"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, La/i;

    invoke-direct {v2, v0, p1}, La/i;-><init>(Lcom/gajae/teraboxhelper/MainActivity;I)V

    const-string p1, "\uc2dc\uc791"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :pswitch_2
    sget v1, Lcom/gajae/teraboxhelper/MainActivity;->i:I

    invoke-virtual {v0, p1}, Lcom/gajae/teraboxhelper/MainActivity;->g(Z)V

    return-void

    :pswitch_3
    sget p1, Lcom/gajae/teraboxhelper/MainActivity;->i:I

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
    sget p1, Lcom/gajae/teraboxhelper/MainActivity;->i:I

    const-string p1, "android.permission.POST_NOTIFICATIONS"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x21

    invoke-virtual {v0, p1, v1}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    return-void

    :pswitch_5
    sget p1, Lcom/gajae/teraboxhelper/MainActivity;->i:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.settings.ACCESSIBILITY_SETTINGS"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void

    :pswitch_6
    return-void

    :pswitch_7
    sget p1, Lcom/gajae/teraboxhelper/MainActivity;->i:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->z(Landroid/content/Context;)V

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
