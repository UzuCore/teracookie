.class Lcom/gajae/teraboxhelper/Automation$15;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gajae/teraboxhelper/Automation;->fillAccountBarIn(Landroid/view/View;IIZLcom/gajae/teraboxhelper/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$fill:Landroid/view/View;

.field final synthetic val$ratio:F

.field final synthetic val$track:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Landroid/view/ViewGroup;Landroid/view/View;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 11374
    iput-object p1, p0, Lcom/gajae/teraboxhelper/Automation$15;->val$track:Landroid/view/ViewGroup;

    iput-object p2, p0, Lcom/gajae/teraboxhelper/Automation$15;->val$fill:Landroid/view/View;

    iput p3, p0, Lcom/gajae/teraboxhelper/Automation$15;->val$ratio:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 11377
    iget-object v0, p0, Lcom/gajae/teraboxhelper/Automation$15;->val$track:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    if-gtz v0, :cond_0

    return-void

    .line 11381
    :cond_0
    iget-object v1, p0, Lcom/gajae/teraboxhelper/Automation$15;->val$fill:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 11382
    iget v2, p0, Lcom/gajae/teraboxhelper/Automation$15;->val$ratio:F

    const/4 v3, 0x0

    cmpl-float v3, v2, v3

    if-lez v3, :cond_1

    const/4 v3, 0x2

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    int-to-float v0, v0

    mul-float/2addr v0, v2

    float-to-int v0, v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 11383
    iget-object v0, p0, Lcom/gajae/teraboxhelper/Automation$15;->val$fill:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
