.class Lcom/dualcore/teracookie/Automation$3;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dualcore/teracookie/Automation;->addAdFamilyLabelOnMain(Landroid/view/WindowManager;Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Lcom/dualcore/teracookie/RewardAccessibilityService;


# direct methods
.method constructor <init>(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2962
    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$3;->val$ctx:Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 2965
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$3;->val$ctx:Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$200(Lcom/dualcore/teracookie/RewardAccessibilityService;)V

    return-void
.end method
