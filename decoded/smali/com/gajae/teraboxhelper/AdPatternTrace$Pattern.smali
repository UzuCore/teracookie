.class final Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;
.super Ljava/lang/Object;
.source "AdPatternTrace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gajae/teraboxhelper/AdPatternTrace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pattern"
.end annotation


# instance fields
.field final control:Ljava/lang/String;

.field final family:Ljava/lang/String;

.field final id:Ljava/lang/String;

.field final nodes:I

.field final type:Ljava/lang/String;

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->family:Ljava/lang/String;

    .line 52
    iput-object p2, p0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->type:Ljava/lang/String;

    .line 53
    iput-object p3, p0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->control:Ljava/lang/String;

    .line 54
    iput-object p4, p0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->id:Ljava/lang/String;

    .line 55
    iput p5, p0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->x:I

    .line 56
    iput p6, p0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->y:I

    .line 57
    iput p7, p0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->nodes:I

    return-void
.end method


# virtual methods
.method signature()Ljava/lang/String;
    .locals 3

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->family:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->control:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
