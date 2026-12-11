.class Lcom/gajae/teraboxhelper/License$3;
.super Ljava/lang/Object;
.source "License.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gajae/teraboxhelper/License;->showDialog(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$d:Landroid/app/AlertDialog;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/AlertDialog;Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 195
    iput-object p1, p0, Lcom/gajae/teraboxhelper/License$3;->val$d:Landroid/app/AlertDialog;

    iput-object p2, p0, Lcom/gajae/teraboxhelper/License$3;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/gajae/teraboxhelper/License$3;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .locals 3

    .line 198
    iget-object p1, p0, Lcom/gajae/teraboxhelper/License$3;->val$d:Landroid/app/AlertDialog;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    .line 199
    new-instance v0, Lcom/gajae/teraboxhelper/License$3$1;

    iget-object v1, p0, Lcom/gajae/teraboxhelper/License$3;->val$a:Landroid/app/Activity;

    invoke-direct {v0, p0, p1, v1}, Lcom/gajae/teraboxhelper/License$3$1;-><init>(Lcom/gajae/teraboxhelper/License$3;Landroid/widget/Button;Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 224
    iget-object p1, p0, Lcom/gajae/teraboxhelper/License$3;->val$d:Landroid/app/AlertDialog;

    const/4 v0, -0x3

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    new-instance v0, Lcom/gajae/teraboxhelper/License$3$2;

    iget-object v1, p0, Lcom/gajae/teraboxhelper/License$3;->val$a:Landroid/app/Activity;

    iget-object v2, p0, Lcom/gajae/teraboxhelper/License$3;->val$key:Ljava/lang/String;

    invoke-direct {v0, p0, v1, v2}, Lcom/gajae/teraboxhelper/License$3$2;-><init>(Lcom/gajae/teraboxhelper/License$3;Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 237
    iget-object p1, p0, Lcom/gajae/teraboxhelper/License$3;->val$d:Landroid/app/AlertDialog;

    const/4 v0, -0x2

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    new-instance v0, Lcom/gajae/teraboxhelper/License$3$3;

    iget-object v1, p0, Lcom/gajae/teraboxhelper/License$3;->val$a:Landroid/app/Activity;

    invoke-direct {v0, p0, v1}, Lcom/gajae/teraboxhelper/License$3$3;-><init>(Lcom/gajae/teraboxhelper/License$3;Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
