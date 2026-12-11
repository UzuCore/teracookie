.class Lcom/gajae/teraboxhelper/License$3$1$1;
.super Ljava/lang/Object;
.source "License.java"

# interfaces
.implements Lcom/gajae/teraboxhelper/License$Result;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gajae/teraboxhelper/License$3$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gajae/teraboxhelper/License$3$1;

.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$check:Landroid/widget/Button;


# direct methods
.method constructor <init>(Lcom/gajae/teraboxhelper/License$3$1;Landroid/widget/Button;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 204
    iput-object p2, p0, Lcom/gajae/teraboxhelper/License$3$1$1;->val$check:Landroid/widget/Button;

    iput-object p3, p0, Lcom/gajae/teraboxhelper/License$3$1$1;->val$a:Landroid/app/Activity;

    iput-object p1, p0, Lcom/gajae/teraboxhelper/License$3$1$1;->this$1:Lcom/gajae/teraboxhelper/License$3$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(ZLjava/lang/String;)V
    .locals 3

    .line 207
    iget-object v0, p0, Lcom/gajae/teraboxhelper/License$3$1$1;->val$check:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 208
    iget-object v0, p0, Lcom/gajae/teraboxhelper/License$3$1$1;->val$check:Landroid/widget/Button;

    const-string v2, "\ub4f1\ub85d \ud655\uc778"

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    if-eqz p1, :cond_0

    .line 210
    invoke-static {}, Lcom/gajae/teraboxhelper/License;->access$200()V

    .line 211
    iget-object p1, p0, Lcom/gajae/teraboxhelper/License$3$1$1;->val$a:Landroid/app/Activity;

    const-string p2, "\ub4f1\ub85d\uc774 \ud655\uc778\ub418\uc5c8\uc2b5\ub2c8\ub2e4."

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 212
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 214
    iget-object p1, p0, Lcom/gajae/teraboxhelper/License$3$1$1;->val$a:Landroid/app/Activity;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\uc11c\ubc84\uc5d0 \uc5f0\uacb0\ud560 \uc218 \uc5c6\uc2b5\ub2c8\ub2e4 ("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 215
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 217
    :cond_1
    iget-object p1, p0, Lcom/gajae/teraboxhelper/License$3$1$1;->val$a:Landroid/app/Activity;

    const-string p2, "\uc544\uc9c1 \ub4f1\ub85d\ub418\uc9c0 \uc54a\uc740 \ud0a4\uc785\ub2c8\ub2e4."

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 218
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method
