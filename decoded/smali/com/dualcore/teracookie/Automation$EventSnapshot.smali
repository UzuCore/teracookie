.class final Lcom/dualcore/teracookie/Automation$EventSnapshot;
.super Ljava/lang/Object;
.source "Automation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dualcore/teracookie/Automation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EventSnapshot"
.end annotation


# instance fields
.field final progress:Ljava/lang/String;

.field final raw:Ljava/lang/String;

.field final round:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 11698
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11699
    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$EventSnapshot;->raw:Ljava/lang/String;

    .line 11700
    iput-object p2, p0, Lcom/dualcore/teracookie/Automation$EventSnapshot;->progress:Ljava/lang/String;

    .line 11701
    iput p3, p0, Lcom/dualcore/teracookie/Automation$EventSnapshot;->round:I

    return-void
.end method
