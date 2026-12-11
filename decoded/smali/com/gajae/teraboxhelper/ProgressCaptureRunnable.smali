.class public final Lcom/gajae/teraboxhelper/ProgressCaptureRunnable;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;

# instance fields
.field private final a:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

# direct methods
.method public constructor <init>(Lcom/gajae/teraboxhelper/RewardAccessibilityService;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gajae/teraboxhelper/ProgressCaptureRunnable;->a:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    return-void
.end method

# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/gajae/teraboxhelper/ProgressCaptureRunnable;->a:Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->captureTeraboxRewardProgress()V

    return-void
.end method
