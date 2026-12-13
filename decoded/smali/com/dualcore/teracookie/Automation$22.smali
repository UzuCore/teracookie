.class Lcom/dualcore/teracookie/Automation$22;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dualcore/teracookie/Automation;->maybeShowOverlayStopPrompt(Lcom/dualcore/teracookie/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$resumeHost:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 12591
    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$22;->val$resumeHost:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    const/4 p1, 0x0

    .line 12594
    invoke-static {p1}, Lcom/dualcore/teracookie/Automation;->access$1202(Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 12595
    const-string p1, "TBHelper"

    const-string v0, "event ad_overlay_pause_cancelled {}"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 12596
    iget-object p1, p0, Lcom/dualcore/teracookie/Automation$22;->val$resumeHost:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
