.class public final synthetic La/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/dualcore/teracookie/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dualcore/teracookie/MainActivity;I)V
    .locals 0

    iput p2, p0, La/i;->a:I

    iput-object p1, p0, La/i;->b:Lcom/dualcore/teracookie/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    iget-object p1, p0, La/i;->b:Lcom/dualcore/teracookie/MainActivity;

    iget p2, p0, La/i;->a:I

    packed-switch p2, :pswitch_data_0

    sget p2, Lcom/dualcore/teracookie/MainActivity;->i:I

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/dualcore/teracookie/MainActivity;->g(Z)V
    invoke-virtual {p1}, Lcom/dualcore/teracookie/MainActivity;->updateRunButton()V

    return-void

    :pswitch_0
    sget p2, Lcom/dualcore/teracookie/MainActivity;->i:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.settings.ACCESSIBILITY_SETTINGS"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
