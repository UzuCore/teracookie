.class Lcom/gajae/teraboxhelper/VunglePixelGate$1;
.super Ljava/lang/Object;
.source "VunglePixelGate.java"

# interfaces
.implements Landroid/accessibilityservice/AccessibilityService$TakeScreenshotCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gajae/teraboxhelper/VunglePixelGate;->screenshotPixelStats(Lcom/gajae/teraboxhelper/RewardAccessibilityService;II)[I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$complete:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$failed:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic val$got:Ljava/util/concurrent/atomic/AtomicReference;

.field final synthetic val$timedOut:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/util/concurrent/atomic/AtomicReference;Ljava/util/concurrent/CountDownLatch;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 128
    iput-object p1, p0, Lcom/gajae/teraboxhelper/VunglePixelGate$1;->val$timedOut:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lcom/gajae/teraboxhelper/VunglePixelGate$1;->val$got:Ljava/util/concurrent/atomic/AtomicReference;

    iput-object p3, p0, Lcom/gajae/teraboxhelper/VunglePixelGate$1;->val$complete:Ljava/util/concurrent/CountDownLatch;

    iput-object p4, p0, Lcom/gajae/teraboxhelper/VunglePixelGate$1;->val$failed:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .locals 1

    .line 141
    iget-object p1, p0, Lcom/gajae/teraboxhelper/VunglePixelGate$1;->val$failed:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 142
    iget-object p1, p0, Lcom/gajae/teraboxhelper/VunglePixelGate$1;->val$complete:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onSuccess(Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;)V
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/gajae/teraboxhelper/VunglePixelGate$1;->val$timedOut:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 132
    :try_start_0
    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/hardware/HardwareBuffer;->close()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 135
    :cond_0
    iget-object v0, p0, Lcom/gajae/teraboxhelper/VunglePixelGate$1;->val$got:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 137
    :catch_0
    :goto_0
    iget-object p1, p0, Lcom/gajae/teraboxhelper/VunglePixelGate$1;->val$complete:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
