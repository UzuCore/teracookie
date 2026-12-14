.class Lcom/dualcore/teracookie/Automation$22;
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

    .line 13383
    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$22;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 13390
    :try_start_0
    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$22;->val$a:Lcom/dualcore/teracookie/MainActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dualcore/teracookie/MainActivity;->moveTaskToBack(Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 13392
    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$22;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-virtual {v0}, Lcom/dualcore/teracookie/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "com.dubox.drive"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    const/high16 v1, 0x10020000

    .line 13394
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 13396
    iget-object v1, p0, Lcom/dualcore/teracookie/Automation$22;->val$a:Lcom/dualcore/teracookie/MainActivity;

    invoke-virtual {v1, v0}, Lcom/dualcore/teracookie/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 13399
    :cond_0
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->access$1700()Lcom/dualcore/teracookie/RewardAccessibilityService;

    move-result-object v0

    .line 13400
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->access$1800()Ljava/lang/String;

    move-result-object v1

    .line 13401
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->access$1900()Ljava/lang/String;

    move-result-object v2

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    .line 13402
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 13403
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v4, Lcom/dualcore/teracookie/Automation$22$1;

    invoke-direct {v4, p0, v0, v1, v2}, Lcom/dualcore/teracookie/Automation$22$1;-><init>(Lcom/dualcore/teracookie/Automation$22;Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v0, 0x1f4

    invoke-virtual {v3, v4, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method
