.class public final synthetic La/C;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/gajae/teraboxhelper/WakeActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/gajae/teraboxhelper/WakeActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/C;->a:Lcom/gajae/teraboxhelper/WakeActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, La/C;->a:Lcom/gajae/teraboxhelper/WakeActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    return-void
.end method
