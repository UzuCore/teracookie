.class Lcom/dualcore/teracookie/Automation$23;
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

    .line 12645
    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$23;->val$dialog:Landroid/app/Dialog;

    iput-object p2, p0, Lcom/dualcore/teracookie/Automation$23;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const/4 p1, 0x0

    .line 12647
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$1602(Landroid/app/Dialog;)Landroid/app/Dialog;

    const/4 p1, 0x0

    .line 12648
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$1502(Z)Z

    const-wide/16 v0, 0x0

    .line 12649
    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->access$1702(J)J

    .line 12650
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$23;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 12651
    const-string p1, "TBHelper"

    const-string v0, "event ad_overlay_pause_confirmed {}"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 12653
    :try_start_0
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$23;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/RewardAccessibilityService;->z(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 12657
    :catch_0
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$23;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->updateHome(Ljava/lang/Object;)V

    return-void
.end method
