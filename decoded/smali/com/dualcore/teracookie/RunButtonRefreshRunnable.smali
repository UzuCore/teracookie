.class public final Lcom/dualcore/teracookie/RunButtonRefreshRunnable;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;

# instance fields
.field private final activity:Lcom/dualcore/teracookie/MainActivity;

# direct methods
.method public constructor <init>(Lcom/dualcore/teracookie/MainActivity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/dualcore/teracookie/RunButtonRefreshRunnable;->activity:Lcom/dualcore/teracookie/MainActivity;
    return-void
.end method

# virtual methods
.method public final run()V
    .locals 1
    iget-object v0, p0, Lcom/dualcore/teracookie/RunButtonRefreshRunnable;->activity:Lcom/dualcore/teracookie/MainActivity;
    invoke-virtual {v0}, Lcom/dualcore/teracookie/MainActivity;->updateRunButton()V
    return-void
.end method
