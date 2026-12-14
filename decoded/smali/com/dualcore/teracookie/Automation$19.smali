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

    .line 12883
    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$19;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 12886
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->excludedAccountLabels(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    .line 12887
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 12888
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19;->val$a:Lcom/dualcore/teracookie/MainActivity;

    const-string v0, "\uc81c\uc678\ub41c \uacc4\uc815\uc774 \uc5c6\uc2b5\ub2c8\ub2e4."

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 12889
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 12892
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\uc544\ub798 \uacc4\uc815\uc758 \uc790\ub3d9 \uc804\ud658 \uc81c\uc678\ub97c \ud574\uc81c\ud560\uae4c\uc694?\n\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 12893
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 12894
    const-string v2, "\u2022 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 12896
    :cond_1
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/dualcore/teracookie/Automation$19;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-direct {p1, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\uc81c\uc678 \uacc4\uc815 \ucd08\uae30\ud654"

    .line 12897
    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 12898
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\ucde8\uc18c"

    const/4 v1, 0x0

    .line 12899
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/dualcore/teracookie/Automation$19$1;

    iget-object v1, p0, Lcom/dualcore/teracookie/Automation$19;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-direct {v0, p0, v1}, Lcom/dualcore/teracookie/Automation$19$1;-><init>(Lcom/dualcore/teracookie/Automation$19;Lcom/dualcore/teracookie/MainActivity;)V

    .line 12900
    const-string v1, "\ucd08\uae30\ud654"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 12912
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
