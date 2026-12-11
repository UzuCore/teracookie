.class public final Lcom/gajae/teraboxhelper/TouchMarker;
.super Ljava/lang/Object;


.field static a:Landroid/view/WindowManager;
.field static b:Landroid/view/View;


.method public static show(Landroid/content/Context;II)V
    .locals 3

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/gajae/teraboxhelper/TouchMarker$Show;

    invoke-direct {v2, p0, p1, p2}, Lcom/gajae/teraboxhelper/TouchMarker$Show;-><init>(Landroid/content/Context;II)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


.method public static hide()V
    .locals 2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/gajae/teraboxhelper/TouchMarker$Hide;

    invoke-direct {v0}, Lcom/gajae/teraboxhelper/TouchMarker$Hide;-><init>()V

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


.method public static clear()V
    .locals 3

    sget-object v0, Lcom/gajae/teraboxhelper/TouchMarker;->a:Landroid/view/WindowManager;

    sget-object v1, Lcom/gajae/teraboxhelper/TouchMarker;->b:Landroid/view/View;

    const/4 v2, 0x0

    sput-object v2, Lcom/gajae/teraboxhelper/TouchMarker;->a:Landroid/view/WindowManager;

    sput-object v2, Lcom/gajae/teraboxhelper/TouchMarker;->b:Landroid/view/View;

    if-eqz v0, :return_0

    if-eqz v1, :return_0

    :try_start_0
    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :return_0
    return-void

    :catch_0
    move-exception v0

    return-void
.end method