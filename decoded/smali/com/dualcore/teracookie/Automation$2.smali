.class Lcom/dualcore/teracookie/Automation$2;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dualcore/teracookie/Automation;->showAdFamilyLabel(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$color:I

.field final synthetic val$display:Ljava/lang/String;

.field final synthetic val$family:Ljava/lang/String;

.field final synthetic val$s:Lcom/dualcore/teracookie/RewardAccessibilityService;

.field final synthetic val$safeType:Ljava/lang/String;

.field final synthetic val$wm:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/view/WindowManager;Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2841
    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$2;->val$wm:Landroid/view/WindowManager;

    iput-object p2, p0, Lcom/dualcore/teracookie/Automation$2;->val$s:Lcom/dualcore/teracookie/RewardAccessibilityService;

    iput-object p3, p0, Lcom/dualcore/teracookie/Automation$2;->val$family:Ljava/lang/String;

    iput-object p4, p0, Lcom/dualcore/teracookie/Automation$2;->val$safeType:Ljava/lang/String;

    iput-object p5, p0, Lcom/dualcore/teracookie/Automation$2;->val$display:Ljava/lang/String;

    iput p6, p0, Lcom/dualcore/teracookie/Automation$2;->val$color:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 2844
    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$2;->val$wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/dualcore/teracookie/Automation$2;->val$s:Lcom/dualcore/teracookie/RewardAccessibilityService;

    iget-object v2, p0, Lcom/dualcore/teracookie/Automation$2;->val$family:Ljava/lang/String;

    iget-object v3, p0, Lcom/dualcore/teracookie/Automation$2;->val$safeType:Ljava/lang/String;

    iget-object v4, p0, Lcom/dualcore/teracookie/Automation$2;->val$display:Ljava/lang/String;

    iget v5, p0, Lcom/dualcore/teracookie/Automation$2;->val$color:I

    invoke-static/range {v0 .. v5}, Lcom/dualcore/teracookie/Automation;->access$100(Landroid/view/WindowManager;Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
