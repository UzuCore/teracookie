.class public final Lcom/gajae/teraboxhelper/ProgressCaptureScheduler;
.super Ljava/lang/Object;
.source "ProgressCaptureScheduler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;
    }
.end annotation


# static fields
.field private static final DELAY_MS:J = 0x1f4L

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field private static final PENDING:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/gajae/teraboxhelper/RewardAccessibilityService;",
            "Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 21
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler;->LOCK:Ljava/lang/Object;

    .line 22
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler;->MAIN:Landroid/os/Handler;

    .line 23
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler;->PENDING:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/Object;
    .locals 1

    .line 19
    sget-object v0, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method public static cancel(Lcom/gajae/teraboxhelper/RewardAccessibilityService;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    .line 66
    :cond_0
    sget-object v0, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 67
    :try_start_0
    sget-object v1, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler;->PENDING:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;

    if-nez p0, :cond_1

    .line 68
    monitor-exit v0

    return-void

    .line 69
    :cond_1
    iget-object v1, p0, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;->gate:Lcom/gajae/teraboxhelper/CaptureRequestGate;

    invoke-virtual {v1}, Lcom/gajae/teraboxhelper/CaptureRequestGate;->cancel()V

    .line 70
    iget-object v1, p0, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;->task:Ljava/lang/Runnable;

    if-eqz v1, :cond_2

    sget-object v1, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler;->MAIN:Landroid/os/Handler;

    iget-object v2, p0, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;->task:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_2
    const/4 v1, 0x0

    .line 71
    iput-object v1, p0, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;->task:Ljava/lang/Runnable;

    .line 72
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static schedule(Lcom/gajae/teraboxhelper/RewardAccessibilityService;)V
    .locals 8

    if-nez p0, :cond_0

    return-void

    .line 35
    :cond_0
    sget-object v0, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 36
    :try_start_0
    sget-object v1, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler;->PENDING:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;

    const/4 v3, 0x0

    if-nez v2, :cond_1

    .line 38
    new-instance v2, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;

    invoke-direct {v2, v3}, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;-><init>(Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$1;)V

    .line 39
    invoke-interface {v1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    :cond_1
    iget-object v4, v2, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;->gate:Lcom/gajae/teraboxhelper/CaptureRequestGate;

    invoke-virtual {v4}, Lcom/gajae/teraboxhelper/CaptureRequestGate;->reserve()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-nez v6, :cond_2

    .line 42
    monitor-exit v0

    return-void

    .line 44
    :cond_2
    new-instance v6, Ljava/lang/ref/WeakReference;

    invoke-direct {v6, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 45
    new-instance v7, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$1;

    invoke-direct {v7, v6, v2, v4, v5}, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$1;-><init>(Ljava/lang/ref/WeakReference;Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;J)V

    .line 55
    iput-object v7, v2, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;->task:Ljava/lang/Runnable;

    .line 56
    sget-object v4, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler;->MAIN:Landroid/os/Handler;

    const-wide/16 v5, 0x1f4

    invoke-virtual {v4, v7, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v4

    if-nez v4, :cond_3

    .line 57
    iget-object v4, v2, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;->gate:Lcom/gajae/teraboxhelper/CaptureRequestGate;

    invoke-virtual {v4}, Lcom/gajae/teraboxhelper/CaptureRequestGate;->cancel()V

    .line 58
    iput-object v3, v2, Lcom/gajae/teraboxhelper/ProgressCaptureScheduler$Pending;->task:Ljava/lang/Runnable;

    .line 59
    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    :cond_3
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
