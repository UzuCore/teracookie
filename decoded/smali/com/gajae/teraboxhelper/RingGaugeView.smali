.class public Lcom/gajae/teraboxhelper/RingGaugeView;
.super Landroid/view/View;
.source "RingGaugeView.java"


# static fields
.field private static final STROKE_DP:F = 11.0f


# instance fields
.field private accentColor:I

.field private accentEndColor:I

.field private final arc:Landroid/graphics/Paint;

.field private final box:Landroid/graphics/RectF;

.field private current:I

.field private gradient:Landroid/graphics/LinearGradient;

.field private gradientBottom:F

.field private gradientLeft:F

.field private gradientRight:F

.field private gradientTop:F

.field private paletteUiMode:I

.field private target:I

.field private final track:Landroid/graphics/Paint;

.field private trackColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 49
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 28
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->track:Landroid/graphics/Paint;

    .line 29
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->arc:Landroid/graphics/Paint;

    .line 30
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    const/16 p1, 0xc8

    .line 33
    iput p1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->target:I

    const/4 p1, -0x1

    .line 38
    iput p1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->paletteUiMode:I

    .line 50
    invoke-direct {p0}, Lcom/gajae/teraboxhelper/RingGaugeView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 28
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->track:Landroid/graphics/Paint;

    .line 29
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->arc:Landroid/graphics/Paint;

    .line 30
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    const/16 p1, 0xc8

    .line 33
    iput p1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->target:I

    const/4 p1, -0x1

    .line 38
    iput p1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->paletteUiMode:I

    .line 55
    invoke-direct {p0}, Lcom/gajae/teraboxhelper/RingGaugeView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 59
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 28
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->track:Landroid/graphics/Paint;

    .line 29
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->arc:Landroid/graphics/Paint;

    .line 30
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    const/16 p1, 0xc8

    .line 33
    iput p1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->target:I

    const/4 p1, -0x1

    .line 38
    iput p1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->paletteUiMode:I

    .line 60
    invoke-direct {p0}, Lcom/gajae/teraboxhelper/RingGaugeView;->init()V

    return-void
.end method

.method private init()V
    .locals 3

    .line 64
    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/RingGaugeView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41300000    # 11.0f

    mul-float/2addr v0, v1

    .line 65
    iget-object v1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->track:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 66
    iget-object v1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->track:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 67
    iget-object v1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->arc:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 68
    iget-object v1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->arc:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 69
    iget-object v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->arc:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    return-void
.end method

.method private refreshPalette()V
    .locals 3

    .line 123
    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/RingGaugeView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    .line 125
    iget v1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->paletteUiMode:I

    if-ne v0, v1, :cond_0

    return-void

    .line 128
    :cond_0
    iput v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->paletteUiMode:I

    .line 129
    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/RingGaugeView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 130
    invoke-static {v0}, Lcom/gajae/teraboxhelper/Automation;->track(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->trackColor:I

    .line 131
    invoke-static {v0}, Lcom/gajae/teraboxhelper/Automation;->accent(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->accentColor:I

    .line 132
    const-string v1, "tj_accent_end"

    invoke-static {v0}, Lcom/gajae/teraboxhelper/Automation;->ok(Landroid/content/Context;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/gajae/teraboxhelper/Automation;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->accentEndColor:I

    const/4 v0, 0x0

    .line 133
    iput-object v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->gradient:Landroid/graphics/LinearGradient;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 89
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 91
    iget-object v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->track:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v0, v1

    .line 93
    iget-object v1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/RingGaugeView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v0

    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/RingGaugeView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v0

    invoke-virtual {v1, v0, v0, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 94
    iget-object v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-lez v0, :cond_4

    iget-object v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    goto/16 :goto_0

    .line 98
    :cond_0
    invoke-direct {p0}, Lcom/gajae/teraboxhelper/RingGaugeView;->refreshPalette()V

    .line 99
    iget-object v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->track:Landroid/graphics/Paint;

    iget v1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->trackColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 100
    iget-object v3, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->track:Landroid/graphics/Paint;

    const/4 v4, 0x0

    const/high16 v5, 0x43b40000    # 360.0f

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 102
    iget v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->current:I

    if-gtz v0, :cond_1

    return-void

    .line 106
    :cond_1
    iget-object v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->gradient:Landroid/graphics/LinearGradient;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget v1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->gradientLeft:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget v1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->gradientTop:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget v1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->gradientRight:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    iget v1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->gradientBottom:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_3

    .line 109
    :cond_2
    new-instance v0, Landroid/graphics/LinearGradient;

    iget-object v1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->right:F

    iget-object v1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    iget v6, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->accentColor:I

    iget v7, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->accentEndColor:I

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->gradient:Landroid/graphics/LinearGradient;

    .line 112
    iget-object v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iput v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->gradientLeft:F

    .line 113
    iget-object v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iput v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->gradientTop:F

    .line 114
    iget-object v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iput v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->gradientRight:F

    .line 115
    iget-object v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    iput v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->gradientBottom:F

    .line 117
    :cond_3
    iget-object v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->arc:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->gradient:Landroid/graphics/LinearGradient;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 118
    iget v0, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->current:I

    int-to-float v0, v0

    const/high16 v1, 0x43b40000    # 360.0f

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->target:I

    int-to-float v1, v1

    div-float v5, v0, v1

    .line 119
    iget-object v3, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->box:Landroid/graphics/RectF;

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->arc:Landroid/graphics/Paint;

    const/high16 v4, -0x3d4c0000    # -90.0f

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public setProgress(II)V
    .locals 0

    if-lez p2, :cond_0

    .line 81
    iput p2, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->target:I

    .line 83
    :cond_0
    iget p2, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->target:I

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/gajae/teraboxhelper/RingGaugeView;->current:I

    .line 84
    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/RingGaugeView;->invalidate()V

    return-void
.end method
