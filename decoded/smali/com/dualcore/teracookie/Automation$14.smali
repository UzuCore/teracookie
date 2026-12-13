.class Lcom/dualcore/teracookie/Automation$14;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Lcom/dualcore/teracookie/Automation$Condition;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dualcore/teracookie/Automation;->awaitSettingsOpen(Lcom/dualcore/teracookie/RewardAccessibilityService;J)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$s:Lcom/dualcore/teracookie/RewardAccessibilityService;


# direct methods
.method constructor <init>(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 5747
    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$14;->val$s:Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public holds()Z
    .locals 1

    .line 5749
    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$14;->val$s:Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->access$1000(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$14;->val$s:Lcom/dualcore/teracookie/RewardAccessibilityService;

    iget-object v0, v0, Lcom/dualcore/teracookie/RewardAccessibilityService;->o:Ljava/lang/String;

    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->isSettingsPackage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$14;->val$s:Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->access$800(Lcom/dualcore/teracookie/RewardAccessibilityService;)La/A;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method
