.class Lcom/dualcore/teracookie/Automation$19;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dualcore/teracookie/Automation;->showAccountDetails(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)V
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

    .line 12806
    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$19;->val$a:Lcom/dualcore/teracookie/MainActivity;

    iput-object p2, p0, Lcom/dualcore/teracookie/Automation$19;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 12809
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19;->val$a:Lcom/dualcore/teracookie/MainActivity;

    iget-object p2, p0, Lcom/dualcore/teracookie/Automation$19;->val$id:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/dualcore/teracookie/Automation;->excludeAccount(Landroid/content/Context;Ljava/lang/String;)V

    .line 12810
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$1400(Lcom/dualcore/teracookie/MainActivity;)V

    .line 12811
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$1500(Lcom/dualcore/teracookie/MainActivity;)V

    .line 12812
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$19;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$1600(Lcom/dualcore/teracookie/MainActivity;)V

    return-void
.end method
