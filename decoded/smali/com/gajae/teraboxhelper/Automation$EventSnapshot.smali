.class final Lcom/gajae/teraboxhelper/Automation$EventSnapshot;
.super Ljava/lang/Object;
.source "Automation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gajae/teraboxhelper/Automation;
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

    .line 10609
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10610
    iput-object p1, p0, Lcom/gajae/teraboxhelper/Automation$EventSnapshot;->raw:Ljava/lang/String;

    .line 10611
    iput-object p2, p0, Lcom/gajae/teraboxhelper/Automation$EventSnapshot;->gold:Ljava/lang/String;

    .line 10612
    iput-object p3, p0, Lcom/gajae/teraboxhelper/Automation$EventSnapshot;->progress:Ljava/lang/String;

    .line 10613
    iput p4, p0, Lcom/gajae/teraboxhelper/Automation$EventSnapshot;->round:I

    return-void
.end method
