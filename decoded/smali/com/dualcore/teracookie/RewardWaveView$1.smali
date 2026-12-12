.class Lcom/dualcore/teracookie/RewardWaveView$1;
.super Ljava/lang/Object;
.source "RewardWaveView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dualcore/teracookie/RewardWaveView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dualcore/teracookie/RewardWaveView;


# direct methods
.method constructor <init>(Lcom/dualcore/teracookie/RewardWaveView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 41
    iput-object p1, p0, Lcom/dualcore/teracookie/RewardWaveView$1;->this$0:Lcom/dualcore/teracookie/RewardWaveView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/dualcore/teracookie/RewardWaveView$1;->this$0:Lcom/dualcore/teracookie/RewardWaveView;

    invoke-static {v0}, Lcom/dualcore/teracookie/RewardWaveView;->access$000(Lcom/dualcore/teracookie/RewardWaveView;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dualcore/teracookie/RewardWaveView$1;->this$0:Lcom/dualcore/teracookie/RewardWaveView;

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RewardWaveView;->invalidate()V

    :cond_0
    return-void
.end method
