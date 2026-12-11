.class Lcom/gajae/teraboxhelper/Automation$13;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Lcom/gajae/teraboxhelper/Automation$Condition;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gajae/teraboxhelper/Automation;->awaitSettingsOpen(Lcom/gajae/teraboxhelper/RewardAccessibilityService;J)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$s:Lcom/gajae/teraboxhelper/RewardAccessibilityService;


# direct methods
.method constructor <init>(Lcom/gajae/teraboxhelper/RewardAccessibilityService;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 5192
    iput-object p1, p0, Lcom/gajae/teraboxhelper/Automation$13;->val$s:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public holds()Z
    .locals 1

    .line 5194
    iget-object v0, p0, Lcom/gajae/teraboxhelper/Automation$13;->val$s:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    iget-object v0, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->o:Ljava/lang/String;

    invoke-static {v0}, Lcom/gajae/teraboxhelper/Automation;->isSettingsPackage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/gajae/teraboxhelper/Automation$13;->val$s:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-static {v0}, Lcom/gajae/teraboxhelper/Automation;->access$700(Lcom/gajae/teraboxhelper/RewardAccessibilityService;)La/A;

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
