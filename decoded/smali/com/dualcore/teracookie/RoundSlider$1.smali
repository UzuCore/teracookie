.class Lcom/dualcore/teracookie/RoundSlider$1;
.super Ljava/lang/Object;
.source "RoundSlider.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dualcore/teracookie/RoundSlider;->bind(Lcom/dualcore/teracookie/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$slider:Lcom/dualcore/teracookie/RoundSlider;


# direct methods
.method constructor <init>(Lcom/dualcore/teracookie/RoundSlider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 36
    iput-object p1, p0, Lcom/dualcore/teracookie/RoundSlider$1;->val$slider:Lcom/dualcore/teracookie/RoundSlider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 37
    iget-object p1, p0, Lcom/dualcore/teracookie/RoundSlider$1;->val$slider:Lcom/dualcore/teracookie/RoundSlider;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Lcom/dualcore/teracookie/RoundSlider;->access$000(Lcom/dualcore/teracookie/RoundSlider;I)V

    return-void
.end method
