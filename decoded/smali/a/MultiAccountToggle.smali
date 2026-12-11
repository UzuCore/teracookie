.class public final La/MultiAccountToggle;
.super Ljava/lang/Object;
.source "SourceFile"

# Persists the "use multiple accounts" checkbox. Kept as its own listener class
# so the existing schedule toggle (La/k) is untouched.

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final a:Lcom/gajae/teraboxhelper/MainActivity;


# direct methods
.method public constructor <init>(Lcom/gajae/teraboxhelper/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/MultiAccountToggle;->a:Lcom/gajae/teraboxhelper/MainActivity;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    iget-object v0, p0, La/MultiAccountToggle;->a:Lcom/gajae/teraboxhelper/MainActivity;

    invoke-static {v0, p2}, Lcom/gajae/teraboxhelper/Automation;->setMultiAccountEnabled(Landroid/content/Context;Z)V

    return-void
.end method
