.class public final Lcom/gajae/teraboxhelper/AliCheckinToggle;
.super Ljava/lang/Object;
.source "AliCheckinToggle.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final a:Lcom/gajae/teraboxhelper/MainActivity;


# direct methods
.method public constructor <init>(Lcom/gajae/teraboxhelper/MainActivity;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/gajae/teraboxhelper/AliCheckinToggle;->a:Lcom/gajae/teraboxhelper/MainActivity;

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 19
    iget-object p1, p0, Lcom/gajae/teraboxhelper/AliCheckinToggle;->a:Lcom/gajae/teraboxhelper/MainActivity;

    invoke-static {p1, p2}, Lcom/gajae/teraboxhelper/Automation;->setAliCheckinEnabled(Landroid/content/Context;Z)V

    return-void
.end method
