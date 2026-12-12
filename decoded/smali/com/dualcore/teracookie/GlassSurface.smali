.class public final Lcom/dualcore/teracookie/GlassSurface;
.super Landroid/graphics/drawable/Drawable;
.source "GlassSurface.java"


# instance fields
.field private final box:Landroid/graphics/RectF;

.field private final button:Z

.field private final current:Z

.field private final dark:Z

.field private edge:Landroid/graphics/Shader;

.field private final face:Landroid/graphics/Path;

.field private inside:Landroid/graphics/Shader;

.field private opacity:I

.field private final paint:Landroid/graphics/Paint;

.field private final pill:Z

.field private pressed:Z

.field private reflection:Landroid/graphics/Shader;

.field private tint:Landroid/graphics/Shader;

.field private final unit:F


# direct methods
.method private constructor <init>(Landroid/view/View;Ljava/lang/String;)V
    .locals 2

    .line 19
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 12
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/dualcore/teracookie/GlassSurface;->paint:Landroid/graphics/Paint;

    .line 13
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/dualcore/teracookie/GlassSurface;->face:Landroid/graphics/Path;

    .line 14
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/dualcore/teracookie/GlassSurface;->box:Landroid/graphics/RectF;

    const/16 v0, 0xff

    .line 17
    iput v0, p0, Lcom/dualcore/teracookie/GlassSurface;->opacity:I

    .line 20
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/dualcore/teracookie/GlassSurface;->unit:F

    .line 21
    const-string p1, "glassDark"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/dualcore/teracookie/GlassSurface;->dark:Z

    .line 22
    const-string p1, "glassStep"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/dualcore/teracookie/GlassSurface;->button:Z

    if-nez p1, :cond_1

    .line 23
    const-string p1, "glassPill"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    iput-boolean v1, p0, Lcom/dualcore/teracookie/GlassSurface;->pill:Z

    .line 24
    const-string p1, "glassCurrent"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/dualcore/teracookie/GlassSurface;->current:Z

    return-void
.end method

.method static apply(Landroid/view/View;Ljava/lang/String;)V
    .locals 1

    .line 56
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v0, v0, Lcom/dualcore/teracookie/GlassSurface;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 57
    :cond_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 58
    new-instance v0, Lcom/dualcore/teracookie/GlassSurface;

    invoke-direct {v0, p0, p1}, Lcom/dualcore/teracookie/GlassSurface;-><init>(Landroid/view/View;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public static install(Landroid/view/View;)V
    .locals 2

    .line 28
    instance-of v0, p0, Landroid/widget/CheckBox;

    if-eqz v0, :cond_0

    .line 29
    move-object v0, p0

    check-cast v0, Landroid/widget/CheckBox;

    invoke-static {v0}, Lcom/dualcore/teracookie/GlassSurface;->styleOption(Landroid/widget/CheckBox;)V

    .line 31
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 32
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_1

    check-cast v0, Ljava/lang/String;

    const-string v1, "glass"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 33
    invoke-static {p0, v0}, Lcom/dualcore/teracookie/GlassSurface;->apply(Landroid/view/View;Ljava/lang/String;)V

    .line 35
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 36
    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 37
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/dualcore/teracookie/GlassSurface;->install(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private layer(Landroid/graphics/Canvas;Landroid/graphics/Shader;FI)V
    .locals 2

    .line 104
    iget-object v0, p0, Lcom/dualcore/teracookie/GlassSurface;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    cmpl-float v1, p3, v1

    if-nez v1, :cond_0

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    goto :goto_0

    :cond_0
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    :goto_0
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 105
    iget-object v0, p0, Lcom/dualcore/teracookie/GlassSurface;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/dualcore/teracookie/GlassSurface;->unit:F

    mul-float/2addr p3, v1

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 106
    iget-object p3, p0, Lcom/dualcore/teracookie/GlassSurface;->paint:Landroid/graphics/Paint;

    invoke-virtual {p3, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 107
    iget-object p2, p0, Lcom/dualcore/teracookie/GlassSurface;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 108
    iget-object p2, p0, Lcom/dualcore/teracookie/GlassSurface;->paint:Landroid/graphics/Paint;

    invoke-static {p4}, Landroid/graphics/Color;->alpha(I)I

    move-result p3

    iget p4, p0, Lcom/dualcore/teracookie/GlassSurface;->opacity:I

    mul-int/2addr p3, p4

    div-int/lit16 p3, p3, 0xff

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 109
    iget-object p2, p0, Lcom/dualcore/teracookie/GlassSurface;->face:Landroid/graphics/Path;

    iget-object p3, p0, Lcom/dualcore/teracookie/GlassSurface;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private static styleOption(Landroid/widget/CheckBox;)V
    .locals 7

    .line 43
    invoke-virtual {p0}, Landroid/widget/CheckBox;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    .line 44
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_0

    return-void

    .line 46
    :cond_0
    new-instance v2, Landroid/text/SpannableString;

    invoke-direct {v2, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 48
    new-instance v3, Landroid/text/style/StyleSpan;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/text/style/StyleSpan;-><init>(I)V

    const/4 v5, 0x0

    const/16 v6, 0x21

    invoke-virtual {v2, v3, v5, v1, v6}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 49
    new-instance v3, Landroid/text/style/RelativeSizeSpan;

    const v5, 0x3f51eb85    # 0.82f

    invoke-direct {v3, v5}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    add-int/2addr v1, v4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2, v3, v1, v4, v6}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 50
    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {p0}, Landroid/widget/CheckBox;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/dualcore/teracookie/Automation;->dim(Landroid/content/Context;)I

    move-result v4

    invoke-direct {v3, v4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 51
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    .line 50
    invoke-virtual {v2, v3, v1, v0, v6}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 52
    invoke-virtual {p0, v2}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 113
    iget-object v0, p0, Lcom/dualcore/teracookie/GlassSurface;->face:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 114
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 115
    iget-boolean v1, p0, Lcom/dualcore/teracookie/GlassSurface;->pressed:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/dualcore/teracookie/GlassSurface;->unit:F

    invoke-virtual {p1, v2, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 117
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 118
    iget-object v3, p0, Lcom/dualcore/teracookie/GlassSurface;->face:Landroid/graphics/Path;

    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    .line 119
    iget-boolean v3, p0, Lcom/dualcore/teracookie/GlassSurface;->pressed:Z

    if-eqz v3, :cond_2

    const v3, 0x3e4ccccd    # 0.2f

    goto :goto_0

    :cond_2
    const v3, 0x3f333333    # 0.7f

    :goto_0
    iget v4, p0, Lcom/dualcore/teracookie/GlassSurface;->unit:F

    mul-float/2addr v4, v3

    invoke-virtual {p1, v2, v4}, Landroid/graphics/Canvas;->translate(FF)V

    const v3, 0x402ccccd    # 2.7f

    const v4, 0x6514761

    const/4 v5, 0x0

    .line 120
    invoke-direct {p0, p1, v5, v3, v4}, Lcom/dualcore/teracookie/GlassSurface;->layer(Landroid/graphics/Canvas;Landroid/graphics/Shader;FI)V

    const v3, 0x3fb33333    # 1.4f

    const v4, 0x9554767

    .line 121
    invoke-direct {p0, p1, v5, v3, v4}, Lcom/dualcore/teracookie/GlassSurface;->layer(Landroid/graphics/Canvas;Landroid/graphics/Shader;FI)V

    .line 122
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 123
    iget-boolean v1, p0, Lcom/dualcore/teracookie/GlassSurface;->dark:Z

    if-eqz v1, :cond_3

    move-object v3, v5

    goto :goto_1

    :cond_3
    iget-object v3, p0, Lcom/dualcore/teracookie/GlassSurface;->tint:Landroid/graphics/Shader;

    :goto_1
    const/4 v4, -0x1

    if-eqz v1, :cond_4

    const v1, -0xdfdedc

    goto :goto_2

    :cond_4
    move v1, v4

    :goto_2
    invoke-direct {p0, p1, v3, v2, v1}, Lcom/dualcore/teracookie/GlassSurface;->layer(Landroid/graphics/Canvas;Landroid/graphics/Shader;FI)V

    .line 124
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 125
    iget-object v3, p0, Lcom/dualcore/teracookie/GlassSurface;->face:Landroid/graphics/Path;

    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 126
    iget-object v3, p0, Lcom/dualcore/teracookie/GlassSurface;->inside:Landroid/graphics/Shader;

    const/high16 v6, 0x40e00000    # 7.0f

    const v7, 0x4cffffff    # 1.3421772E8f

    invoke-direct {p0, p1, v3, v6, v7}, Lcom/dualcore/teracookie/GlassSurface;->layer(Landroid/graphics/Canvas;Landroid/graphics/Shader;FI)V

    .line 127
    iget-object v3, p0, Lcom/dualcore/teracookie/GlassSurface;->inside:Landroid/graphics/Shader;

    const v6, 0x40733333    # 3.8f

    const v7, -0x7c000001

    invoke-direct {p0, p1, v3, v6, v7}, Lcom/dualcore/teracookie/GlassSurface;->layer(Landroid/graphics/Canvas;Landroid/graphics/Shader;FI)V

    .line 128
    iget-object v3, p0, Lcom/dualcore/teracookie/GlassSurface;->reflection:Landroid/graphics/Shader;

    invoke-direct {p0, p1, v3, v2, v4}, Lcom/dualcore/teracookie/GlassSurface;->layer(Landroid/graphics/Canvas;Landroid/graphics/Shader;FI)V

    .line 129
    iget-boolean v3, p0, Lcom/dualcore/teracookie/GlassSurface;->pressed:Z

    if-eqz v3, :cond_5

    const v3, 0x16ffffff

    invoke-direct {p0, p1, v5, v2, v3}, Lcom/dualcore/teracookie/GlassSurface;->layer(Landroid/graphics/Canvas;Landroid/graphics/Shader;FI)V

    .line 130
    :cond_5
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 131
    iget-object v1, p0, Lcom/dualcore/teracookie/GlassSurface;->edge:Landroid/graphics/Shader;

    const v2, 0x3f866666    # 1.05f

    invoke-direct {p0, p1, v1, v2, v4}, Lcom/dualcore/teracookie/GlassSurface;->layer(Landroid/graphics/Canvas;Landroid/graphics/Shader;FI)V

    .line 132
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public isStateful()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 21

    move-object/from16 v0, p0

    .line 62
    invoke-super/range {p0 .. p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 63
    iget-object v1, v0, Lcom/dualcore/teracookie/GlassSurface;->face:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 64
    iget-boolean v1, v0, Lcom/dualcore/teracookie/GlassSurface;->button:Z

    if-eqz v1, :cond_0

    const/high16 v1, 0x40900000    # 4.5f

    goto :goto_0

    :cond_0
    const v1, 0x3fd9999a    # 1.7f

    :goto_0
    iget v2, v0, Lcom/dualcore/teracookie/GlassSurface;->unit:F

    mul-float/2addr v1, v2

    .line 65
    iget-object v2, v0, Lcom/dualcore/teracookie/GlassSurface;->box:Landroid/graphics/RectF;

    move-object/from16 v3, p1

    invoke-virtual {v2, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 66
    iget-object v2, v0, Lcom/dualcore/teracookie/GlassSurface;->box:Landroid/graphics/RectF;

    invoke-virtual {v2, v1, v1}, Landroid/graphics/RectF;->inset(FF)V

    .line 67
    iget-object v1, v0, Lcom/dualcore/teracookie/GlassSurface;->box:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 68
    :cond_1
    iget-object v1, v0, Lcom/dualcore/teracookie/GlassSurface;->box:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, v0, Lcom/dualcore/teracookie/GlassSurface;->box:Landroid/graphics/RectF;

    iget v10, v2, Landroid/graphics/RectF;->right:F

    iget-object v2, v0, Lcom/dualcore/teracookie/GlassSurface;->box:Landroid/graphics/RectF;

    iget v15, v2, Landroid/graphics/RectF;->top:F

    iget-object v2, v0, Lcom/dualcore/teracookie/GlassSurface;->box:Landroid/graphics/RectF;

    iget v14, v2, Landroid/graphics/RectF;->bottom:F

    const/high16 v2, 0x41d80000    # 27.0f

    .line 69
    iget v3, v0, Lcom/dualcore/teracookie/GlassSurface;->unit:F

    mul-float/2addr v3, v2

    iget-object v2, v0, Lcom/dualcore/teracookie/GlassSurface;->box:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    iget-object v4, v0, Lcom/dualcore/teracookie/GlassSurface;->box:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v4, 0x3ec28f5c    # 0.38f

    mul-float/2addr v2, v4

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 70
    iget-boolean v3, v0, Lcom/dualcore/teracookie/GlassSurface;->pill:Z

    if-eqz v3, :cond_2

    .line 71
    iget-object v2, v0, Lcom/dualcore/teracookie/GlassSurface;->face:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/dualcore/teracookie/GlassSurface;->box:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    iget-object v6, v0, Lcom/dualcore/teracookie/GlassSurface;->box:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float/2addr v6, v5

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v3, v4, v6, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    goto/16 :goto_1

    :cond_2
    const v3, 0x3e9eb852    # 0.31f

    mul-float v11, v2, v3

    .line 75
    iget-object v3, v0, Lcom/dualcore/teracookie/GlassSurface;->face:Landroid/graphics/Path;

    add-float v12, v1, v2

    invoke-virtual {v3, v12, v15}, Landroid/graphics/Path;->moveTo(FF)V

    .line 76
    iget-object v3, v0, Lcom/dualcore/teracookie/GlassSurface;->face:Landroid/graphics/Path;

    sub-float v13, v10, v2

    invoke-virtual {v3, v13, v15}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v3, v0, Lcom/dualcore/teracookie/GlassSurface;->face:Landroid/graphics/Path;

    sub-float v16, v10, v11

    add-float v17, v15, v11

    add-float v9, v15, v2

    move/from16 v4, v16

    move v5, v15

    move v6, v10

    move/from16 v7, v17

    move v8, v10

    move/from16 p1, v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 77
    iget-object v3, v0, Lcom/dualcore/teracookie/GlassSurface;->face:Landroid/graphics/Path;

    sub-float v2, v14, v2

    invoke-virtual {v3, v10, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v3, v0, Lcom/dualcore/teracookie/GlassSurface;->face:Landroid/graphics/Path;

    sub-float v18, v14, v11

    move v4, v10

    move/from16 v5, v18

    move/from16 v6, v16

    move v7, v14

    move v8, v13

    move v9, v14

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 78
    iget-object v3, v0, Lcom/dualcore/teracookie/GlassSurface;->face:Landroid/graphics/Path;

    invoke-virtual {v3, v12, v14}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v3, v0, Lcom/dualcore/teracookie/GlassSurface;->face:Landroid/graphics/Path;

    add-float v9, v1, v11

    move v8, v2

    move-object v2, v3

    move v3, v9

    move v4, v14

    move v5, v1

    move/from16 v6, v18

    move v7, v1

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 79
    iget-object v2, v0, Lcom/dualcore/teracookie/GlassSurface;->face:Landroid/graphics/Path;

    move/from16 v3, p1

    invoke-virtual {v2, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lcom/dualcore/teracookie/GlassSurface;->face:Landroid/graphics/Path;

    move v3, v1

    move/from16 v4, v17

    move v5, v9

    move v6, v15

    move v7, v12

    move v8, v15

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 80
    iget-object v2, v0, Lcom/dualcore/teracookie/GlassSurface;->face:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 85
    :goto_1
    iget-boolean v2, v0, Lcom/dualcore/teracookie/GlassSurface;->button:Z

    if-nez v2, :cond_4

    iget-boolean v2, v0, Lcom/dualcore/teracookie/GlassSurface;->current:Z

    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    const v2, 0x3dffffff    # 0.12499999f

    const v3, 0x5affffff

    const v4, 0x76ffffff

    goto :goto_3

    :cond_4
    :goto_2
    const v2, -0x7b000001

    const v3, -0x69000001

    const v4, -0x4f000001

    .line 90
    :goto_3
    new-instance v5, Landroid/graphics/LinearGradient;

    filled-new-array {v2, v3, v3, v4}, [I

    move-result-object v16

    const/4 v9, 0x4

    new-array v2, v9, [F

    fill-array-data v2, :array_0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/4 v3, 0x0

    move-object v11, v5

    move v13, v15

    move/from16 v19, v14

    move v14, v3

    move/from16 v20, v15

    move/from16 v15, v19

    move-object/from16 v17, v2

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v5, v0, Lcom/dualcore/teracookie/GlassSurface;->tint:Landroid/graphics/Shader;

    .line 93
    new-instance v11, Landroid/graphics/LinearGradient;

    const v2, 0x20ffffff

    const v3, -0x12000001

    const v4, -0x5000001

    const v5, 0x40ffffff    # 7.9999995f

    const v6, -0x5a000001

    filled-new-array {v4, v5, v6, v2, v3}, [I

    move-result-object v7

    const/4 v2, 0x5

    new-array v8, v2, [F

    fill-array-data v8, :array_1

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v2, v11

    move v3, v1

    move/from16 v4, v20

    move v5, v10

    move/from16 v6, v19

    move v1, v9

    move-object v9, v12

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v11, v0, Lcom/dualcore/teracookie/GlassSurface;->edge:Landroid/graphics/Shader;

    .line 95
    new-instance v2, Landroid/graphics/LinearGradient;

    const v3, 0x4c5360

    const v4, 0x4dffffff    # 5.3687088E8f

    const v5, 0x134e4756

    const v6, 0xffffff

    filled-new-array {v5, v3, v6, v4}, [I

    move-result-object v16

    new-array v3, v1, [F

    fill-array-data v3, :array_2

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/4 v14, 0x0

    move-object v11, v2

    move/from16 v13, v20

    move-object/from16 v17, v3

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v2, v0, Lcom/dualcore/teracookie/GlassSurface;->inside:Landroid/graphics/Shader;

    .line 98
    new-instance v2, Landroid/graphics/LinearGradient;

    const/high16 v3, 0x41200000    # 10.0f

    iget v4, v0, Lcom/dualcore/teracookie/GlassSurface;->unit:F

    mul-float/2addr v4, v3

    iget-object v3, v0, Lcom/dualcore/teracookie/GlassSurface;->box:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    const v5, 0x3eb33333    # 0.35f

    mul-float/2addr v3, v5

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    add-float v15, v20, v3

    const v3, 0x2affffff

    filled-new-array {v6, v6, v3, v6}, [I

    move-result-object v16

    new-array v1, v1, [F

    fill-array-data v1, :array_3

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v11, v2

    move-object/from16 v17, v1

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v2, v0, Lcom/dualcore/teracookie/GlassSurface;->reflection:Landroid/graphics/Shader;

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3e3851ec    # 0.18f
        0x3f3ae148    # 0.73f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3e6b851f    # 0.23f
        0x3f051eb8    # 0.52f
        0x3f47ae14    # 0.78f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3e851eb8    # 0.26f
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x3e6147ae    # 0.22f
        0x3ebd70a4    # 0.37f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method protected onStateChange([I)Z
    .locals 7

    .line 138
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    const/4 v4, 0x1

    if-ge v2, v0, :cond_1

    aget v5, p1, v2

    const v6, 0x10100a7

    if-ne v5, v6, :cond_0

    move v3, v4

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 139
    :cond_1
    iget-boolean p1, p0, Lcom/dualcore/teracookie/GlassSurface;->pressed:Z

    if-ne v3, p1, :cond_2

    return v1

    .line 140
    :cond_2
    iput-boolean v3, p0, Lcom/dualcore/teracookie/GlassSurface;->pressed:Z

    .line 141
    invoke-virtual {p0}, Lcom/dualcore/teracookie/GlassSurface;->invalidateSelf()V

    return v4
.end method

.method public setAlpha(I)V
    .locals 0

    .line 145
    iput p1, p0, Lcom/dualcore/teracookie/GlassSurface;->opacity:I

    invoke-virtual {p0}, Lcom/dualcore/teracookie/GlassSurface;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/dualcore/teracookie/GlassSurface;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, Lcom/dualcore/teracookie/GlassSurface;->invalidateSelf()V

    return-void
.end method
