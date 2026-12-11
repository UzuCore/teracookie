.class Lcom/gajae/teraboxhelper/License$3$3;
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


# direct methods
.method constructor <init>(Lcom/gajae/teraboxhelper/License$3;Landroid/app/Activity;)V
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

    .line 238
    iput-object p2, p0, Lcom/gajae/teraboxhelper/License$3$3;->val$a:Landroid/app/Activity;

    iput-object p1, p0, Lcom/gajae/teraboxhelper/License$3$3;->this$0:Lcom/gajae/teraboxhelper/License$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 241
    invoke-static {}, Lcom/gajae/teraboxhelper/License;->access$200()V

    .line 242
    iget-object p1, p0, Lcom/gajae/teraboxhelper/License$3$3;->val$a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    return-void
.end method
