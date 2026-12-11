.class public final Lcom/gajae/teraboxhelper/TouchMarkView;
.super Landroid/view/View;
.source "TouchMarkView.java"


# instance fields
.field private final red:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 32
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 29
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gajae/teraboxhelper/TouchMarkView;->red:Landroid/graphics/Paint;

    .line 33
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 34
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const v0, -0xcfe0

    .line 35
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 40
    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/TouchMarkView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 41
    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/TouchMarkView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 42
    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/TouchMarkView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    const/high16 v4, 0x40800000    # 4.0f

    mul-float/2addr v0, v4

    .line 44
    iget-object v4, p0, Lcom/gajae/teraboxhelper/TouchMarkView;->red:Landroid/graphics/Paint;

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 47
    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/TouchMarkView;->getWidth()I

    move-result v4

    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/TouchMarkView;->getHeight()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v2

    div-float/2addr v0, v2

    sub-float/2addr v4, v0

    .line 48
    iget-object v0, p0, Lcom/gajae/teraboxhelper/TouchMarkView;->red:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v0, 0x3f3504f3

    mul-float/2addr v4, v0

    sub-float v0, v1, v4

    sub-float v2, v3, v4

    add-float/2addr v1, v4

    add-float/2addr v3, v4

    .line 53
    iget-object v10, p0, Lcom/gajae/teraboxhelper/TouchMarkView;->red:Landroid/graphics/Paint;

    move-object v5, p1

    move v6, v0

    move v7, v2

    move v8, v1

    move v9, v3

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 54
    iget-object v10, p0, Lcom/gajae/teraboxhelper/TouchMarkView;->red:Landroid/graphics/Paint;

    move v7, v3

    move v9, v2

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method
