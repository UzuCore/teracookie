.class public final La/D;
.super Landroid/app/KeyguardManager$KeyguardDismissCallback;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lcom/dualcore/teracookie/WakeActivity;


# direct methods
.method public constructor <init>(Lcom/dualcore/teracookie/WakeActivity;)V
    .locals 0

    iput-object p1, p0, La/D;->a:Lcom/dualcore/teracookie/WakeActivity;

    invoke-direct {p0}, Landroid/app/KeyguardManager$KeyguardDismissCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDismissCancelled()V
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-object v1, p0, La/D;->a:Lcom/dualcore/teracookie/WakeActivity;

    const-string v2, "keyguard_dismiss_cancelled"

    invoke-static {v1, v2, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public final onDismissError()V
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-object v1, p0, La/D;->a:Lcom/dualcore/teracookie/WakeActivity;

    const-string v2, "keyguard_dismiss_error"

    invoke-static {v1, v2, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public final onDismissSucceeded()V
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-object v1, p0, La/D;->a:Lcom/dualcore/teracookie/WakeActivity;

    const-string v2, "keyguard_dismissed"

    invoke-static {v1, v2, v0}, La/g;->v(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method
