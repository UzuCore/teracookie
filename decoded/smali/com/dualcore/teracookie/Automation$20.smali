.class Lcom/dualcore/teracookie/Automation$20;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dualcore/teracookie/Automation;->maybeShowOverlayStopPrompt(Lcom/dualcore/teracookie/MainActivity;)V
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

    .line 12568
    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$20;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 12572
    :try_start_0
    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$20;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-virtual {v0}, Lcom/dualcore/teracookie/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "com.dubox.drive"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    const/high16 v1, 0x10020000

    .line 12574
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 12576
    iget-object v1, p0, Lcom/dualcore/teracookie/Automation$20;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-virtual {v1, v0}, Lcom/dualcore/teracookie/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
