.class Lcom/gajae/teraboxhelper/License$2;
.super Ljava/lang/Object;
.source "License.java"

# interfaces
.implements Lcom/gajae/teraboxhelper/License$Result;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gajae/teraboxhelper/License;->gate(Landroid/app/Activity;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 145
    iput-object p1, p0, Lcom/gajae/teraboxhelper/License$2;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(ZLjava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 149
    invoke-static {}, Lcom/gajae/teraboxhelper/License;->access$200()V

    .line 150
    iget-object p1, p0, Lcom/gajae/teraboxhelper/License$2;->val$a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_0

    .line 151
    iget-object p1, p0, Lcom/gajae/teraboxhelper/License$2;->val$a:Landroid/app/Activity;

    const-string p2, "\ub4f1\ub85d\uc774 \ud655\uc778\ub418\uc5c8\uc2b5\ub2c8\ub2e4."

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method
