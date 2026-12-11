.class Lcom/gajae/teraboxhelper/Automation$14;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gajae/teraboxhelper/Automation;->applyBottomNavigationInsets(Lcom/gajae/teraboxhelper/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$baseBottom:I

.field final synthetic val$baseLeft:I

.field final synthetic val$baseRight:I

.field final synthetic val$baseTop:I


# direct methods
.method constructor <init>(IIII)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 10973
    iput p1, p0, Lcom/gajae/teraboxhelper/Automation$14;->val$baseLeft:I

    iput p2, p0, Lcom/gajae/teraboxhelper/Automation$14;->val$baseTop:I

    iput p3, p0, Lcom/gajae/teraboxhelper/Automation$14;->val$baseRight:I

    iput p4, p0, Lcom/gajae/teraboxhelper/Automation$14;->val$baseBottom:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 5

    if-eqz p2, :cond_1

    .line 10979
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 10981
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v0

    .line 10980
    invoke-virtual {p2, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    goto :goto_0

    .line 10983
    :cond_0
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 10986
    :goto_0
    iget v1, p0, Lcom/gajae/teraboxhelper/Automation$14;->val$baseLeft:I

    iget v2, p0, Lcom/gajae/teraboxhelper/Automation$14;->val$baseTop:I

    iget v3, p0, Lcom/gajae/teraboxhelper/Automation$14;->val$baseRight:I

    iget v4, p0, Lcom/gajae/teraboxhelper/Automation$14;->val$baseBottom:I

    add-int/2addr v4, v0

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    return-object p2
.end method
