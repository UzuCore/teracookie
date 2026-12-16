.class Lcom/dualcore/teracookie/Automation$19$1;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dualcore/teracookie/Automation$19;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dualcore/teracookie/Automation$19;

.field final synthetic val$a:Lcom/dualcore/teracookie/MainActivity;


# direct methods
.method constructor <init>(Lcom/dualcore/teracookie/Automation$19;Lcom/dualcore/teracookie/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 12906
    iput-object p2, p0, Lcom/dualcore/teracookie/Automation$19$1;->val$a:Lcom/dualcore/teracookie/MainActivity;

    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$19$1;->this$0:Lcom/dualcore/teracookie/Automation$19;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 12909
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19$1;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->clearExcludedAccounts(Landroid/content/Context;)V

    .line 12910
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19$1;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$1400(Lcom/dualcore/teracookie/MainActivity;)V

    .line 12911
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19$1;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$1500(Lcom/dualcore/teracookie/MainActivity;)V

    .line 12912
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19$1;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$1600(Lcom/dualcore/teracookie/MainActivity;)V

    .line 12913
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19$1;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$1700(Lcom/dualcore/teracookie/MainActivity;)V

    .line 12914
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19$1;->val$a:Lcom/dualcore/teracookie/MainActivity;

    const-string p2, "\uc81c\uc678 \uacc4\uc815\uc774 \ucd08\uae30\ud654\ub418\uc5c8\uc2b5\ub2c8\ub2e4."

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 12915
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
