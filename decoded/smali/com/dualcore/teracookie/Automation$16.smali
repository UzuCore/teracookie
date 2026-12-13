.class Lcom/dualcore/teracookie/Automation$16;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dualcore/teracookie/Automation;->fillAccounts(Lcom/dualcore/teracookie/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$act:Lcom/dualcore/teracookie/MainActivity;

.field final synthetic val$current:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/dualcore/teracookie/MainActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 11974
    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$16;->val$act:Lcom/dualcore/teracookie/MainActivity;

    iput-object p2, p0, Lcom/dualcore/teracookie/Automation$16;->val$current:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 11974
    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/dualcore/teracookie/Automation$16;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public compare(Ljava/lang/String;Ljava/lang/String;)I
    .locals 3

    .line 11977
    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$16;->val$act:Lcom/dualcore/teracookie/MainActivity;

    iget-object v1, p0, Lcom/dualcore/teracookie/Automation$16;->val$current:Ljava/lang/String;

    invoke-static {v0, p1, v1}, Lcom/dualcore/teracookie/Automation;->access$1100(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 11978
    iget-object v1, p0, Lcom/dualcore/teracookie/Automation$16;->val$act:Lcom/dualcore/teracookie/MainActivity;

    iget-object v2, p0, Lcom/dualcore/teracookie/Automation$16;->val$current:Ljava/lang/String;

    invoke-static {v1, p2, v2}, Lcom/dualcore/teracookie/Automation;->access$1100(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eq v0, v1, :cond_0

    sub-int/2addr v0, v1

    return v0

    .line 11980
    :cond_0
    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$16;->val$act:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {v0, p2}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result p2

    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$16;->val$act:Lcom/dualcore/teracookie/MainActivity;

    invoke-static {v0, p1}, Lcom/dualcore/teracookie/Automation;->accountRounds(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    sub-int/2addr p2, p1

    return p2
.end method
