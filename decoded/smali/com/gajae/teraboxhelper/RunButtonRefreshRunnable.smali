.class public final Lcom/gajae/teraboxhelper/RunButtonRefreshRunnable;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;

# instance fields
.field private final activity:Lcom/gajae/teraboxhelper/MainActivity;

# direct methods
.method public constructor <init>(Lcom/gajae/teraboxhelper/MainActivity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/gajae/teraboxhelper/RunButtonRefreshRunnable;->activity:Lcom/gajae/teraboxhelper/MainActivity;
    return-void
.end method

# virtual methods
.method public final run()V
    .locals 1
    iget-object v0, p0, Lcom/gajae/teraboxhelper/RunButtonRefreshRunnable;->activity:Lcom/gajae/teraboxhelper/MainActivity;
    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/MainActivity;->updateRunButton()V
    return-void
.end method
