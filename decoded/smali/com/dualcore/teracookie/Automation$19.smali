.class Lcom/dualcore/teracookie/Automation$19;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dualcore/teracookie/Automation;->bindExcludedAccountsResetRow(Lcom/dualcore/teracookie/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Lcom/dualcore/teracookie/MainActivity;


# direct methods
.method constructor <init>(Lcom/dualcore/teracookie/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 12889
    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$19;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 12892
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->excludedAccountLabels(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    .line 12893
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 12894
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19;->val$a:Lcom/dualcore/teracookie/MainActivity;

    const-string v1, "\uc81c\uc678\ub41c \uacc4\uc815\uc774 \uc5c6\uc2b5\ub2c8\ub2e4."

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 12895
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 12898
    :cond_0
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->clearExcludedAccounts(Landroid/content/Context;)V

    .line 12899
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$1400(Lcom/dualcore/teracookie/MainActivity;)V

    .line 12900
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$1500(Lcom/dualcore/teracookie/MainActivity;)V

    .line 12901
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$1600(Lcom/dualcore/teracookie/MainActivity;)V

    .line 12902
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$1700(Lcom/dualcore/teracookie/MainActivity;)V

    .line 12903
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19;->val$a:Lcom/dualcore/teracookie/MainActivity;

    const-string v1, "\uc81c\uc678 \uacc4\uc815\uc774 \ucd08\uae30\ud654\ub418\uc5c8\uc2b5\ub2c8\ub2e4."

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 12904
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
