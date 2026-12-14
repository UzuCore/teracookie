.class Lcom/dualcore/teracookie/Automation$23;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dualcore/teracookie/Automation;->maybeShowOverlayStopPrompt(Lcom/dualcore/teracookie/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dialog:Landroid/app/Dialog;

.field final synthetic val$resumeHost:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 13538
    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$23;->val$dialog:Landroid/app/Dialog;

    iput-object p2, p0, Lcom/dualcore/teracookie/Automation$23;->val$resumeHost:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    const/4 p1, 0x0

    .line 13540
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$2102(Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 13541
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x7d0

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Lcom/dualcore/teracookie/Automation;->access$2202(J)J

    const/4 p1, 0x0

    .line 13542
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$2002(Z)Z

    .line 13543
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$23;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 13544
    const-string p1, "TBHelper"

    const-string v0, "event ad_overlay_pause_cancelled {}"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 13545
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$23;->val$resumeHost:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
