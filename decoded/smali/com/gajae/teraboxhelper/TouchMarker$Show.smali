.class final Lcom/gajae/teraboxhelper/TouchMarker$Show;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;


.field private final a:Landroid/content/Context;
.field private final b:I
.field private final c:I


.method public constructor <init>(Landroid/content/Context;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gajae/teraboxhelper/TouchMarker$Show;->a:Landroid/content/Context;

    iput p2, p0, Lcom/gajae/teraboxhelper/TouchMarker$Show;->b:I

    iput p3, p0, Lcom/gajae/teraboxhelper/TouchMarker$Show;->c:I

    return-void
.end method


.method public final run()V
    .locals 16

    move-object/from16 v0, p0

    invoke-static {}, Lcom/gajae/teraboxhelper/TouchMarker;->clear()V

    iget-object v1, v0, Lcom/gajae/teraboxhelper/TouchMarker$Show;->a:Landroid/content/Context;

    :try_start_0
    const-string v15, "window"

    invoke-virtual {v1, v15}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/WindowManager;

    if-eqz v2, :return_0

    iget v3, v0, Lcom/gajae/teraboxhelper/TouchMarker$Show;->b:I

    iget v4, v0, Lcom/gajae/teraboxhelper/TouchMarker$Show;->c:I

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    const/high16 v6, 0x42000000    # 32.0f

    mul-float v6, v6, v5

    float-to-int v6, v6

    new-instance v7, Lcom/gajae/teraboxhelper/TouchMarkView;

    invoke-direct {v7, v1}, Lcom/gajae/teraboxhelper/TouchMarkView;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x2

    invoke-virtual {v7, v15}, Landroid/view/View;->setImportantForAccessibility(I)V

    new-instance v9, Landroid/view/WindowManager$LayoutParams;

    move v10, v6

    move v11, v6

    const/16 v12, 0x7f0

    const/16 v13, 0x118

    const/4 v14, -0x3

    invoke-direct/range {v9 .. v14}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v15, 0x33

    iput v15, v9, Landroid/view/WindowManager$LayoutParams;->gravity:I

    div-int/lit8 v15, v6, 0x2

    sub-int v15, v3, v15

    iput v15, v9, Landroid/view/WindowManager$LayoutParams;->x:I

    div-int/lit8 v15, v6, 0x2

    sub-int v15, v4, v15

    iput v15, v9, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-interface {v2, v7, v9}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sput-object v2, Lcom/gajae/teraboxhelper/TouchMarker;->a:Landroid/view/WindowManager;

    sput-object v7, Lcom/gajae/teraboxhelper/TouchMarker;->b:Landroid/view/View;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :return_0
    return-void

    :catch_0
    move-exception v15

    const-string v10, "TouchMarker"

    const-string v11, "Unable to display click point"

    invoke-static {v10, v11, v15}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method