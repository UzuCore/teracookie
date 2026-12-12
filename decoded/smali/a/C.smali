.class public final synthetic La/C;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/dualcore/teracookie/WakeActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dualcore/teracookie/WakeActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/C;->a:Lcom/dualcore/teracookie/WakeActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, La/C;->a:Lcom/dualcore/teracookie/WakeActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    return-void
.end method
