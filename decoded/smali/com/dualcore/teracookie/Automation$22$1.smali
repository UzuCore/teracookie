.class Lcom/dualcore/teracookie/Automation$22$1;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dualcore/teracookie/Automation$22;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dualcore/teracookie/Automation$22;

.field final synthetic val$fam:Ljava/lang/String;

.field final synthetic val$svc:Lcom/dualcore/teracookie/RewardAccessibilityService;

.field final synthetic val$typ:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/dualcore/teracookie/Automation$22;Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 13523
    iput-object p2, p0, Lcom/dualcore/teracookie/Automation$22$1;->val$svc:Lcom/dualcore/teracookie/RewardAccessibilityService;

    iput-object p3, p0, Lcom/dualcore/teracookie/Automation$22$1;->val$fam:Ljava/lang/String;

    iput-object p4, p0, Lcom/dualcore/teracookie/Automation$22$1;->val$typ:Ljava/lang/String;

    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$22$1;->this$0:Lcom/dualcore/teracookie/Automation$22;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 13526
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->access$2000()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$22$1;->val$svc:Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-static {v0}, Lcom/dualcore/teracookie/Automation;->access$1100(Lcom/dualcore/teracookie/RewardAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$22$1;->val$svc:Lcom/dualcore/teracookie/RewardAccessibilityService;

    iget-object v1, p0, Lcom/dualcore/teracookie/Automation$22$1;->val$fam:Ljava/lang/String;

    .line 13527
    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->access$500(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 13528
    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$22$1;->val$svc:Lcom/dualcore/teracookie/RewardAccessibilityService;

    iget-object v1, p0, Lcom/dualcore/teracookie/Automation$22$1;->val$fam:Ljava/lang/String;

    iget-object v2, p0, Lcom/dualcore/teracookie/Automation$22$1;->val$typ:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/dualcore/teracookie/Automation;->showAdFamilyLabel(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
