.class Lcom/gajae/teraboxhelper/Automation$12;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Lcom/gajae/teraboxhelper/Automation$Condition;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gajae/teraboxhelper/Automation;->forceStopHost(Ljava/lang/Object;)Z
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

    .line 5134
    iput-object p1, p0, Lcom/gajae/teraboxhelper/Automation$12;->val$svc:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public holds()Z
    .locals 1

    .line 5136
    iget-object v0, p0, Lcom/gajae/teraboxhelper/Automation$12;->val$svc:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->F()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/gajae/teraboxhelper/Automation;->accountIdFromNodes(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
