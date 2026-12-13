.class Lcom/dualcore/teracookie/Automation$25$1;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dualcore/teracookie/Automation$25;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dualcore/teracookie/Automation$25;

.field final synthetic val$a:Lcom/dualcore/teracookie/MainActivity;


# direct methods
.method constructor <init>(Lcom/dualcore/teracookie/Automation$25;Lcom/dualcore/teracookie/MainActivity;)V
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

    .line 13148
    iput-object p2, p0, Lcom/dualcore/teracookie/Automation$25$1;->val$a:Lcom/dualcore/teracookie/MainActivity;

    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$25$1;->this$0:Lcom/dualcore/teracookie/Automation$25;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 13151
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->hideAdFamilyLabel()V

    .line 13152
    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$25$1;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-virtual {v0}, Lcom/dualcore/teracookie/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 13153
    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$25$1;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-virtual {v0}, Lcom/dualcore/teracookie/MainActivity;->updateRunButton()V

    .line 13154
    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$25$1;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->updateHome(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
