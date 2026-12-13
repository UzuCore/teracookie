.class Lcom/dualcore/teracookie/Automation$25;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dualcore/teracookie/Automation;->maybeShowOverlayStopPrompt(Lcom/dualcore/teracookie/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 13395
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 13398
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->access$2100()Landroid/app/Dialog;

    move-result-object v0

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    .line 13399
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$2102(Landroid/app/Dialog;)Landroid/app/Dialog;

    :cond_0
    const/4 p1, 0x0

    .line 13401
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$2002(Z)Z

    return-void
.end method
