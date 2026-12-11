.class Lcom/gajae/teraboxhelper/License$1$1;
.super Ljava/lang/Object;
.source "License.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gajae/teraboxhelper/License$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gajae/teraboxhelper/License$1;

.field final synthetic val$cb:Lcom/gajae/teraboxhelper/License$Result;

.field final synthetic val$fErr:Ljava/lang/String;

.field final synthetic val$fOk:Z


# direct methods
.method constructor <init>(Lcom/gajae/teraboxhelper/License$1;Lcom/gajae/teraboxhelper/License$Result;ZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 125
    iput-object p2, p0, Lcom/gajae/teraboxhelper/License$1$1;->val$cb:Lcom/gajae/teraboxhelper/License$Result;

    iput-boolean p3, p0, Lcom/gajae/teraboxhelper/License$1$1;->val$fOk:Z

    iput-object p4, p0, Lcom/gajae/teraboxhelper/License$1$1;->val$fErr:Ljava/lang/String;

    iput-object p1, p0, Lcom/gajae/teraboxhelper/License$1$1;->this$0:Lcom/gajae/teraboxhelper/License$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 128
    iget-object v0, p0, Lcom/gajae/teraboxhelper/License$1$1;->val$cb:Lcom/gajae/teraboxhelper/License$Result;

    iget-boolean v1, p0, Lcom/gajae/teraboxhelper/License$1$1;->val$fOk:Z

    iget-object v2, p0, Lcom/gajae/teraboxhelper/License$1$1;->val$fErr:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/gajae/teraboxhelper/License$Result;->onResult(ZLjava/lang/String;)V

    return-void
.end method
