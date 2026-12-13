.class Lcom/dualcore/teracookie/Automation$24;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dualcore/teracookie/Automation;->maybeShowOverlayStopPrompt(Lcom/dualcore/teracookie/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Lcom/dualcore/teracookie/MainActivity;

.field final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Lcom/dualcore/teracookie/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 12721
    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$24;->val$dialog:Landroid/app/Dialog;

    iput-object p2, p0, Lcom/dualcore/teracookie/Automation$24;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    const/4 p1, 0x0

    .line 12723
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$1702(Landroid/app/Dialog;)Landroid/app/Dialog;

    const/4 v0, 0x0

    .line 12724
    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->access$1602(Z)Z

    const-wide/16 v0, 0x0

    .line 12725
    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->access$1802(J)J

    .line 12726
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$1302(Lcom/dualcore/teracookie/RewardAccessibilityService;)Lcom/dualcore/teracookie/RewardAccessibilityService;

    .line 12727
    const-string p1, ""

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$1402(Ljava/lang/String;)Ljava/lang/String;

    .line 12728
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$1502(Ljava/lang/String;)Ljava/lang/String;

    .line 12729
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$24;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 12730
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->hideAdFamilyLabel()V

    .line 12731
    const-string p1, "TBHelper"

    const-string v0, "event ad_overlay_pause_confirmed {}"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 12733
    :try_start_0
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->interruptPreparation()V

    .line 12734
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$24;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->z(Landroid/content/Context;)V

    .line 12735
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$24;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$1900(Landroid/content/Context;)V

    .line 12736
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$24;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$2000(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 12740
    :catch_0
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$24;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-virtual {p1}, Lcom/dualcore/teracookie/MainActivity;->updateRunButton()V

    .line 12741
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$24;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->updateHome(Ljava/lang/Object;)V

    .line 12742
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/dualcore/teracookie/Automation$24$1;

    iget-object v1, p0, Lcom/dualcore/teracookie/Automation$24;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-direct {v0, p0, v1}, Lcom/dualcore/teracookie/Automation$24$1;-><init>(Lcom/dualcore/teracookie/Automation$24;Lcom/dualcore/teracookie/MainActivity;)V

    const-wide/16 v1, 0x15e

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
