.class public final Lcom/dualcore/teracookie/ProgressCaptureRunnable;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;

# instance fields
.field private final a:Lcom/dualcore/teracookie/RewardAccessibilityService;

# direct methods
.method public constructor <init>(Lcom/dualcore/teracookie/RewardAccessibilityService;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dualcore/teracookie/ProgressCaptureRunnable;->a:Lcom/dualcore/teracookie/RewardAccessibilityService;

    return-void
.end method

# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/dualcore/teracookie/ProgressCaptureRunnable;->a:Lcom/dualcore/teracookie/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardAccessibilityService;->captureTeraboxRewardProgress()V

    return-void
.end method
