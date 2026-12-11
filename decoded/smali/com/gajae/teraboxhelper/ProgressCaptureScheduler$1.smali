.class Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$1;
.super Ljava/lang/Object;
.source "ProgressCaptureScheduler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gajae/teraboxhelper/ProgressCaptureScheduler;->schedule(Lcom/gajae/teraboxhelper/RewardAccessibilityService;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ref:Ljava/lang/ref/WeakReference;

.field final synthetic val$reserved:Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;

.field final synthetic val$token:J


# direct methods
.method constructor <init>(Ljava/lang/ref/WeakReference;Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 45
    iput-object p1, p0, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$1;->val$ref:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$1;->val$reserved:Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;

    iput-wide p3, p0, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$1;->val$token:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 47
    iget-object v0, p0, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$1;->val$ref:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    .line 48
    invoke-static {}, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler;->access$100()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 49
    :try_start_0
    iget-object v2, p0, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$1;->val$reserved:Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;

    iget-object v2, v2, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;->gate:Lcom/gajae/teraboxhelper/CaptureRequestGate;

    iget-wide v3, p0, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$1;->val$token:J

    invoke-virtual {v2, v3, v4}, Lcom/gajae/teraboxhelper/CaptureRequestGate;->complete(J)Z

    move-result v2

    if-nez v2, :cond_0

    monitor-exit v1

    return-void

    .line 50
    :cond_0
    iget-object v2, p0, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$1;->val$reserved:Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;

    const/4 v3, 0x0

    iput-object v3, v2, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;->task:Ljava/lang/Runnable;

    .line 51
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    .line 52
    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->captureTeraboxRewardProgress()V

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    .line 51
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
