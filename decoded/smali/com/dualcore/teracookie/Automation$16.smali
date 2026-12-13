.class Lcom/dualcore/teracookie/Automation$16;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dualcore/teracookie/Automation;->fillAccounts(Lcom/dualcore/teracookie/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Lcom/dualcore/teracookie/MainActivity;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 11772
    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$16;->val$a:Lcom/dualcore/teracookie/MainActivity;

    iput-object p2, p0, Lcom/dualcore/teracookie/Automation$16;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 11774
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$16;->val$a:Lcom/dualcore/teracookie/MainActivity;

    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$16;->val$id:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/dualcore/teracookie/Automation;->access$1100(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)V

    return-void
.end method
