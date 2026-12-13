.class Lcom/dualcore/teracookie/AdCloseController$1;
.super Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;
.source "AdCloseController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dualcore/teracookie/AdCloseController;->dispatchVerifiedLateGesture(Lcom/dualcore/teracookie/RewardAccessibilityService;La/A;IIZZ)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$control:Ljava/lang/String;

.field final synthetic val$generation:I

.field final synthetic val$lateRetry:Z

.field final synthetic val$phase:Ljava/lang/String;

.field final synthetic val$postSecondary:Z

.field final synthetic val$secondary:Z


# direct methods
.method constructor <init>(ZZZILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 998
    iput-boolean p1, p0, Lcom/dualcore/teracookie/AdCloseController$1;->val$postSecondary:Z

    iput-boolean p2, p0, Lcom/dualcore/teracookie/AdCloseController$1;->val$lateRetry:Z

    iput-boolean p3, p0, Lcom/dualcore/teracookie/AdCloseController$1;->val$secondary:Z

    iput p4, p0, Lcom/dualcore/teracookie/AdCloseController$1;->val$generation:I

    iput-object p5, p0, Lcom/dualcore/teracookie/AdCloseController$1;->val$control:Ljava/lang/String;

    iput-object p6, p0, Lcom/dualcore/teracookie/AdCloseController$1;->val$phase:Ljava/lang/String;

    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelled(Landroid/accessibilityservice/GestureDescription;)V
    .locals 3

    .line 1013
    iget-boolean p1, p0, Lcom/dualcore/teracookie/AdCloseController$1;->val$postSecondary:Z

    if-eqz p1, :cond_1

    .line 1014
    const-class p1, Lcom/dualcore/teracookie/AdCloseController;

    monitor-enter p1

    .line 1015
    :try_start_0
    iget v0, p0, Lcom/dualcore/teracookie/AdCloseController$1;->val$generation:I

    invoke-static {}, Lcom/dualcore/teracookie/AdCloseController;->access$100()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    .line 1016
    invoke-static {v0}, Lcom/dualcore/teracookie/AdCloseController;->access$202(Z)Z

    .line 1018
    :cond_0
    monitor-exit p1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 1020
    :cond_1
    iget-boolean p1, p0, Lcom/dualcore/teracookie/AdCloseController$1;->val$lateRetry:Z

    iget-boolean v0, p0, Lcom/dualcore/teracookie/AdCloseController$1;->val$secondary:Z

    iget v1, p0, Lcom/dualcore/teracookie/AdCloseController$1;->val$generation:I

    const/4 v2, 0x0

    invoke-static {v2, p1, v0, v1}, Lcom/dualcore/teracookie/AdCloseController;->access$000(ZZZI)V

    .line 1022
    :goto_0
    const-string p1, "TBHelper"

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "event vungle_touch_delivery {\"result\":\"cancelled\",\"control\":\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/dualcore/teracookie/AdCloseController$1;->val$control:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\",\"phase\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/dualcore/teracookie/AdCloseController$1;->val$phase:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\",\"sdkDismissalConfirmed\":false}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onCompleted(Landroid/accessibilityservice/GestureDescription;)V
    .locals 3

    .line 1001
    iget-boolean p1, p0, Lcom/dualcore/teracookie/AdCloseController$1;->val$postSecondary:Z

    if-nez p1, :cond_0

    .line 1002
    iget-boolean p1, p0, Lcom/dualcore/teracookie/AdCloseController$1;->val$lateRetry:Z

    iget-boolean v0, p0, Lcom/dualcore/teracookie/AdCloseController$1;->val$secondary:Z

    iget v1, p0, Lcom/dualcore/teracookie/AdCloseController$1;->val$generation:I

    const/4 v2, 0x1

    invoke-static {v2, p1, v0, v1}, Lcom/dualcore/teracookie/AdCloseController;->access$000(ZZZI)V

    .line 1004
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "event vungle_touch_delivery {\"result\":\"completed\",\"control\":\""

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dualcore/teracookie/AdCloseController$1;->val$control:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\",\"phase\":\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/dualcore/teracookie/AdCloseController$1;->val$phase:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\",\"sdkDismissalConfirmed\":false}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TBHelper"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
