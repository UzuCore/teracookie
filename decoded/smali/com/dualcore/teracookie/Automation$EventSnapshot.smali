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
.field final gold:Ljava/lang/String;

.field final progress:Ljava/lang/String;

.field final raw:Ljava/lang/String;

.field final round:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 10585
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10586
    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$EventSnapshot;->raw:Ljava/lang/String;

    .line 10587
    iput-object p2, p0, Lcom/dualcore/teracookie/Automation$EventSnapshot;->gold:Ljava/lang/String;

    .line 10588
    iput-object p3, p0, Lcom/dualcore/teracookie/Automation$EventSnapshot;->progress:Ljava/lang/String;

    .line 10589
    iput p4, p0, Lcom/dualcore/teracookie/Automation$EventSnapshot;->round:I

    return-void
.end method
