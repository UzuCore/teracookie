.class Lcom/gajae/teraboxhelper/License$3$1;
.super Ljava/lang/Object;
.source "License.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gajae/teraboxhelper/License$3;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gajae/teraboxhelper/License$3;

.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$check:Landroid/widget/Button;


# direct methods
.method constructor <init>(Lcom/gajae/teraboxhelper/License$3;Landroid/widget/Button;Landroid/app/Activity;)V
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

    .line 199
    iput-object p2, p0, Lcom/gajae/teraboxhelper/License$3$1;->val$check:Landroid/widget/Button;

    iput-object p3, p0, Lcom/gajae/teraboxhelper/License$3$1;->val$a:Landroid/app/Activity;

    iput-object p1, p0, Lcom/gajae/teraboxhelper/License$3$1;->this$0:Lcom/gajae/teraboxhelper/License$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 202
    iget-object p1, p0, Lcom/gajae/teraboxhelper/License$3$1;->val$check:Landroid/widget/Button;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 203
    iget-object p1, p0, Lcom/gajae/teraboxhelper/License$3$1;->val$check:Landroid/widget/Button;

    const-string v0, "\ud655\uc778 \uc911..."

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 204
    iget-object p1, p0, Lcom/gajae/teraboxhelper/License$3$1;->val$a:Landroid/app/Activity;

    new-instance v0, Lcom/gajae/teraboxhelper/License$3$1$1;

    iget-object v1, p0, Lcom/gajae/teraboxhelper/License$3$1;->val$check:Landroid/widget/Button;

    invoke-direct {v0, p0, v1, p1}, Lcom/gajae/teraboxhelper/License$3$1$1;-><init>(Lcom/gajae/teraboxhelper/License$3$1;Landroid/widget/Button;Landroid/app/Activity;)V

    invoke-static {p1, v0}, Lcom/gajae/teraboxhelper/License;->checkOnline(Landroid/content/Context;Lcom/gajae/teraboxhelper/License$Result;)V

    return-void
.end method
