.class Lcom/dualcore/teracookie/Automation$4;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dualcore/teracookie/Automation;->startAdFamilyLabelLifetime(Landroid/view/WindowManager;Landroid/view/View;Landroid/widget/TextView;Lcom/dualcore/teracookie/RewardAccessibilityService;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Lcom/dualcore/teracookie/RewardAccessibilityService;

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$labelText:Landroid/widget/TextView;

.field final synthetic val$lastSecond:[I

.field final synthetic val$shownAt:J

.field final synthetic val$view:Landroid/view/View;

.field final synthetic val$wm:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/view/View;Lcom/dualcore/teracookie/RewardAccessibilityService;JLandroid/view/WindowManager;[ILandroid/widget/TextView;Landroid/os/Handler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3371
    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$4;->val$view:Landroid/view/View;

    iput-object p2, p0, Lcom/dualcore/teracookie/Automation$4;->val$ctx:Lcom/dualcore/teracookie/RewardAccessibilityService;

    iput-wide p3, p0, Lcom/dualcore/teracookie/Automation$4;->val$shownAt:J

    iput-object p5, p0, Lcom/dualcore/teracookie/Automation$4;->val$wm:Landroid/view/WindowManager;

    iput-object p6, p0, Lcom/dualcore/teracookie/Automation$4;->val$lastSecond:[I

    iput-object p7, p0, Lcom/dualcore/teracookie/Automation$4;->val$labelText:Landroid/widget/TextView;

    iput-object p8, p0, Lcom/dualcore/teracookie/Automation$4;->val$handler:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, "event ad_family_label_tick {\"seconds\":"

    .line 3374
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->access$300()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/dualcore/teracookie/Automation$4;->val$view:Landroid/view/View;

    if-eq v1, v2, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 3379
    :try_start_0
    iget-object v2, p0, Lcom/dualcore/teracookie/Automation$4;->val$ctx:Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->access$400()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/dualcore/teracookie/Automation;->access$500(Lcom/dualcore/teracookie/RewardAccessibilityService;Ljava/lang/String;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    xor-int/2addr v1, v2

    .line 3383
    :catch_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/dualcore/teracookie/Automation$4;->val$shownAt:J

    sub-long/2addr v2, v4

    if-nez v1, :cond_3

    const-wide/32 v4, 0x493e0

    cmp-long v4, v2, v4

    if-ltz v4, :cond_1

    goto :goto_0

    .line 3388
    :cond_1
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->access$000()I

    move-result v1

    .line 3389
    iget-object v2, p0, Lcom/dualcore/teracookie/Automation$4;->val$lastSecond:[I

    const/4 v3, 0x0

    aget v4, v2, v3

    if-eq v1, v4, :cond_2

    iget-object v4, p0, Lcom/dualcore/teracookie/Automation$4;->val$labelText:Landroid/widget/TextView;

    if-eqz v4, :cond_2

    .line 3390
    aput v1, v2, v3

    .line 3393
    :try_start_1
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->access$400()Ljava/lang/String;

    move-result-object v2

    .line 3394
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->access$700()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/dualcore/teracookie/Automation;->access$800()Ljava/lang/String;

    move-result-object v5

    .line 3393
    invoke-static {v2, v3, v1, v5}, Lcom/dualcore/teracookie/Automation;->adFamilyChipText(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3392
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-lez v1, :cond_2

    .line 3395
    rem-int/lit8 v2, v1, 0xa

    if-nez v2, :cond_2

    .line 3396
    const-string v2, "TBHelper"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    .line 3403
    :catch_1
    :cond_2
    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$4;->val$handler:Landroid/os/Handler;

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 3385
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$4;->val$wm:Landroid/view/WindowManager;

    iget-object v4, p0, Lcom/dualcore/teracookie/Automation$4;->val$view:Landroid/view/View;

    invoke-static {v0, v4, v1, v2, v3}, Lcom/dualcore/teracookie/Automation;->access$600(Landroid/view/WindowManager;Landroid/view/View;ZJ)V

    return-void
.end method
