.class Lcom/gajae/teraboxhelper/Automation$8;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Lcom/gajae/teraboxhelper/Automation$Condition;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gajae/teraboxhelper/Automation;->forceStopPackage(Ljava/lang/Object;Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$svc:Lcom/gajae/teraboxhelper/RewardAccessibilityService;


# direct methods
.method constructor <init>(Lcom/gajae/teraboxhelper/RewardAccessibilityService;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 5030
    iput-object p1, p0, Lcom/gajae/teraboxhelper/Automation$8;->val$svc:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public holds()Z
    .locals 1

    .line 5032
    iget-object v0, p0, Lcom/gajae/teraboxhelper/Automation$8;->val$svc:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-static {v0}, Lcom/gajae/teraboxhelper/Automation;->access$700(Lcom/gajae/teraboxhelper/RewardAccessibilityService;)La/A;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 5033
    iget-boolean v0, v0, La/A;->g:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
