.class final Lcom/dualcore/teracookie/ProgressCaptureScheduler$Pending;
.super Ljava/lang/Object;
.source "ProgressCaptureScheduler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dualcore/teracookie/ProgressCaptureScheduler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Pending"
.end annotation


# instance fields
.field final gate:Lcom/dualcore/teracookie/CaptureRequestGate;

.field task:Ljava/lang/Runnable;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Lcom/dualcore/teracookie/CaptureRequestGate;

    invoke-direct {v0}, Lcom/dualcore/teracookie/CaptureRequestGate;-><init>()V

    iput-object v0, p0, Lcom/dualcore/teracookie/ProgressCaptureScheduler$Pending;->gate:Lcom/dualcore/teracookie/CaptureRequestGate;

    return-void
.end method

.method synthetic constructor <init>(Lcom/dualcore/teracookie/ProgressCaptureScheduler$1;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/dualcore/teracookie/ProgressCaptureScheduler$Pending;-><init>()V

    return-void
.end method
