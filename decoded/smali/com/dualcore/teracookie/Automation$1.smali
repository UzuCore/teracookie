.class Lcom/dualcore/teracookie/Automation$1;
.super Ljava/lang/Object;
.source "Automation.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dualcore/teracookie/Automation;->showAdFamilyLabel(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$color:I

.field final synthetic val$existing:Landroid/widget/TextView;

.field final synthetic val$existingCard:Landroid/view/View;

.field final synthetic val$family:Ljava/lang/String;

.field final synthetic val$hint:Ljava/lang/String;

.field final synthetic val$safeType:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3076
    iput-object p1, p0, Lcom/dualcore/teracookie/Automation$1;->val$existing:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/dualcore/teracookie/Automation$1;->val$family:Ljava/lang/String;

    iput-object p3, p0, Lcom/dualcore/teracookie/Automation$1;->val$safeType:Ljava/lang/String;

    iput-object p4, p0, Lcom/dualcore/teracookie/Automation$1;->val$hint:Ljava/lang/String;

    iput-object p5, p0, Lcom/dualcore/teracookie/Automation$1;->val$existingCard:Landroid/view/View;

    iput p6, p0, Lcom/dualcore/teracookie/Automation$1;->val$color:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, "event ad_family_label_updated {\"family\":\""

    .line 3080
    :try_start_0
    iget-object v1, p0, Lcom/dualcore/teracookie/Automation$1;->val$existing:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/dualcore/teracookie/Automation$1;->val$family:Ljava/lang/String;

    iget-object v3, p0, Lcom/dualcore/teracookie/Automation$1;->val$safeType:Ljava/lang/String;

    .line 3082
    invoke-static {}, Lcom/dualcore/teracookie/Automation;->access$000()I

    move-result v4

    iget-object v5, p0, Lcom/dualcore/teracookie/Automation$1;->val$hint:Ljava/lang/String;

    .line 3081
    invoke-static {v2, v3, v4, v5}, Lcom/dualcore/teracookie/Automation;->adFamilyChipText(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3080
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3083
    iget-object v1, p0, Lcom/dualcore/teracookie/Automation$1;->val$existingCard:Landroid/view/View;

    if-eqz v1, :cond_1

    .line 3084
    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 3085
    instance-of v2, v1, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v2, :cond_0

    .line 3086
    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/dualcore/teracookie/Automation$1;->val$color:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto :goto_0

    .line 3088
    :cond_0
    iget-object v1, p0, Lcom/dualcore/teracookie/Automation$1;->val$existingCard:Landroid/view/View;

    iget v2, p0, Lcom/dualcore/teracookie/Automation$1;->val$color:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 3091
    :cond_1
    :goto_0
    const-string v1, "TBHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$1;->val$family:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\",\"type\":\""

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/dualcore/teracookie/Automation$1;->val$safeType:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\"}"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
