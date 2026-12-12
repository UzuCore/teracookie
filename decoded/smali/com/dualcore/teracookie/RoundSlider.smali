.class public final Lcom/dualcore/teracookie/RoundSlider;
.super Landroid/widget/SeekBar;
.source "RoundSlider.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# instance fields
.field private dragging:Z

.field private drop:Landroid/graphics/Shader;

.field private fill:Landroid/graphics/Shader;

.field private final ink:Landroid/graphics/Paint;

.field private lens:Landroid/graphics/Shader;

.field private prefs:Landroid/content/SharedPreferences;

.field private rim:Landroid/graphics/Shader;

.field private trough:Landroid/graphics/Shader;

.field private final unit:F

.field private value:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 23
    invoke-direct {p0, p1, p2}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 16
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    .line 17
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RoundSlider;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/dualcore/teracookie/RoundSlider;->unit:F

    .line 24
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 25
    invoke-virtual {p0, p2}, Lcom/dualcore/teracookie/RoundSlider;->setKeyProgressIncrement(I)V

    return-void
.end method

.method static synthetic access$000(Lcom/dualcore/teracookie/RoundSlider;I)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Lcom/dualcore/teracookie/RoundSlider;->step(I)V

    return-void
.end method

.method public static bind(Lcom/dualcore/teracookie/MainActivity;)V
    .locals 4

    .line 29
    const-string v0, "roundSlider"

    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/dualcore/teracookie/RoundSlider;

    .line 30
    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, v0, Lcom/dualcore/teracookie/RoundSlider;->prefs:Landroid/content/SharedPreferences;

    .line 31
    const-string v1, "roundValue"

    invoke-virtual {p0, v1}, Lcom/dualcore/teracookie/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/dualcore/teracookie/RoundSlider;->value:Landroid/widget/TextView;

    .line 32
    iget-object v1, v0, Lcom/dualcore/teracookie/RoundSlider;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "rounds"

    invoke-virtual {v0}, Lcom/dualcore/teracookie/RoundSlider;->getMax()I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dualcore/teracookie/RoundSlider;->setProgress(I)V

    .line 33
    invoke-direct {v0}, Lcom/dualcore/teracookie/RoundSlider;->updateLabel()V

    .line 34
    invoke-direct {v0}, Lcom/dualcore/teracookie/RoundSlider;->save()V

    .line 35
    invoke-virtual {v0, v0}, Lcom/dualcore/teracookie/RoundSlider;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 36
    const-string v1, "roundLess"

    invoke-virtual {p0, v1}, Lcom/dualcore/teracookie/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/dualcore/teracookie/RoundSlider$1;

    invoke-direct {v2, v0}, Lcom/dualcore/teracookie/RoundSlider$1;-><init>(Lcom/dualcore/teracookie/RoundSlider;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 39
    const-string v1, "roundMore"

    invoke-virtual {p0, v1}, Lcom/dualcore/teracookie/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    new-instance v1, Lcom/dualcore/teracookie/RoundSlider$2;

    invoke-direct {v1, v0}, Lcom/dualcore/teracookie/RoundSlider$2;-><init>(Lcom/dualcore/teracookie/RoundSlider;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private save()V
    .locals 3

    .line 50
    iget-object v0, p0, Lcom/dualcore/teracookie/RoundSlider;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "rounds"

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RoundSlider;->getProgress()I

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private step(I)V
    .locals 1

    .line 45
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RoundSlider;->getProgress()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RoundSlider;->setProgress(I)V

    .line 46
    invoke-direct {p0}, Lcom/dualcore/teracookie/RoundSlider;->save()V

    return-void
.end method

.method private updateLabel()V
    .locals 3

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/dualcore/teracookie/RoundSlider;->getProgress()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\ud68c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 55
    iget-object v1, p0, Lcom/dualcore/teracookie/RoundSlider;->value:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 56
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RoundSlider;->setStateDescription(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected declared-synchronized onDraw(Landroid/graphics/Canvas;)V
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    monitor-enter p0

    .line 87
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/RoundSlider;->getPaddingLeft()I

    move-result v2

    int-to-float v2, v2

    iget v3, v1, Lcom/dualcore/teracookie/RoundSlider;->unit:F

    div-float v10, v2, v3

    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/RoundSlider;->getWidth()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/RoundSlider;->getPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, v1, Lcom/dualcore/teracookie/RoundSlider;->unit:F

    div-float v11, v2, v3

    cmpg-float v2, v11, v10

    if-lez v2, :cond_5

    .line 88
    iget-object v2, v1, Lcom/dualcore/teracookie/RoundSlider;->lens:Landroid/graphics/Shader;

    if-nez v2, :cond_0

    goto/16 :goto_1

    .line 89
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/RoundSlider;->getProgress()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/RoundSlider;->getMin()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/RoundSlider;->getMax()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/RoundSlider;->getMin()I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 90
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v12

    .line 91
    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/RoundSlider;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v3, v13

    const/4 v14, 0x0

    invoke-virtual {v0, v14, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 92
    iget v3, v1, Lcom/dualcore/teracookie/RoundSlider;->unit:F

    invoke-virtual {v0, v3, v3}, Landroid/graphics/Canvas;->scale(FF)V

    .line 93
    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/RoundSlider;->getLayoutDirection()I

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v15, 0x1

    if-ne v3, v15, :cond_1

    .line 94
    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/RoundSlider;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iget v5, v1, Lcom/dualcore/teracookie/RoundSlider;->unit:F

    div-float/2addr v3, v5

    invoke-virtual {v0, v3, v14}, Landroid/graphics/Canvas;->translate(FF)V

    const/high16 v3, -0x40800000    # -1.0f

    .line 95
    invoke-virtual {v0, v3, v4}, Landroid/graphics/Canvas;->scale(FF)V

    :cond_1
    sub-float v3, v11, v10

    mul-float/2addr v3, v2

    add-float v9, v10, v3

    .line 98
    iget-object v2, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 99
    iget-object v2, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    const v3, -0x42000001    # -0.12499999f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v3, v10, v4

    add-float v5, v11, v4

    .line 100
    iget-object v8, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    const/high16 v4, -0x3fe00000    # -2.5f

    const/high16 v6, 0x40600000    # 3.5f

    const/high16 v7, 0x40400000    # 3.0f

    const/high16 v16, 0x40400000    # 3.0f

    move-object/from16 v2, p1

    move-object/from16 v17, v8

    move/from16 v8, v16

    move v15, v9

    move-object/from16 v9, v17

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 101
    iget-object v2, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    const/4 v9, -0x1

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 102
    iget-object v2, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    iget-object v3, v1, Lcom/dualcore/teracookie/RoundSlider;->trough:Landroid/graphics/Shader;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 103
    iget-object v8, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    const/high16 v4, -0x3fe00000    # -2.5f

    const/high16 v6, 0x40200000    # 2.5f

    const/high16 v7, 0x40400000    # 3.0f

    const/high16 v17, 0x40400000    # 3.0f

    move-object/from16 v2, p1

    move v3, v10

    move v5, v11

    move-object v11, v8

    move/from16 v8, v17

    move/from16 v17, v9

    move-object v9, v11

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 104
    iget-object v2, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    iget-object v3, v1, Lcom/dualcore/teracookie/RoundSlider;->fill:Landroid/graphics/Shader;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v2, 0x40800000    # 4.0f

    add-float/2addr v2, v10

    .line 105
    invoke-static {v2, v15}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iget-object v9, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    const/high16 v4, -0x3fe00000    # -2.5f

    const/high16 v6, 0x40200000    # 2.5f

    const/high16 v7, 0x40400000    # 3.0f

    const/high16 v8, 0x40400000    # 3.0f

    move-object/from16 v2, p1

    move v3, v10

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 106
    invoke-virtual {v0, v15, v14}, Landroid/graphics/Canvas;->translate(FF)V

    .line 107
    iget-boolean v2, v1, Lcom/dualcore/teracookie/RoundSlider;->dragging:Z

    if-nez v2, :cond_2

    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/RoundSlider;->isPressed()Z

    move-result v2

    if-eqz v2, :cond_3

    :cond_2
    const v2, 0x3f8ccccd    # 1.1f

    invoke-virtual {v0, v2, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 108
    :cond_3
    iget-object v2, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    iget-object v3, v1, Lcom/dualcore/teracookie/RoundSlider;->drop:Landroid/graphics/Shader;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 109
    iget-object v2, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    const/high16 v3, 0x41980000    # 19.0f

    invoke-virtual {v0, v14, v13, v3, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 110
    iget-object v2, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    iget-object v3, v1, Lcom/dualcore/teracookie/RoundSlider;->lens:Landroid/graphics/Shader;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 111
    iget-object v2, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    const v3, 0x4149999a    # 12.6f

    invoke-virtual {v0, v14, v14, v3, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 112
    iget-object v2, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 113
    iget-object v2, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    iget-object v4, v1, Lcom/dualcore/teracookie/RoundSlider;->rim:Landroid/graphics/Shader;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 114
    iget-object v2, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    const v4, 0x3fb33333    # 1.4f

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 115
    iget-object v2, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    invoke-virtual {v0, v14, v14, v3, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 116
    iget-object v2, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 117
    iget-object v2, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    const v3, -0x4fc8cac2

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 118
    iget-object v2, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    move/from16 v9, v17

    const/4 v8, 0x1

    :goto_0
    if-gt v9, v8, :cond_4

    mul-int/lit8 v2, v9, 0x3

    int-to-float v5, v2

    .line 119
    iget-object v7, v1, Lcom/dualcore/teracookie/RoundSlider;->ink:Landroid/graphics/Paint;

    const v4, -0x3f99999a    # -3.6f

    const v6, 0x40666666    # 3.6f

    move-object/from16 v2, p1

    move v3, v5

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 120
    :cond_4
    invoke-virtual {v0, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 121
    monitor-exit p0

    return-void

    .line 88
    :cond_5
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/dualcore/teracookie/RoundSlider;->updateLabel()V

    if-eqz p3, :cond_0

    .line 66
    iget-boolean p1, p0, Lcom/dualcore/teracookie/RoundSlider;->dragging:Z

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/dualcore/teracookie/RoundSlider;->save()V

    .line 67
    :cond_0
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RoundSlider;->invalidate()V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 19

    move-object/from16 v0, p0

    .line 73
    invoke-super/range {p0 .. p4}, Landroid/widget/SeekBar;->onSizeChanged(IIII)V

    .line 74
    new-instance v9, Landroid/graphics/LinearGradient;

    const v7, 0x18656471

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/high16 v3, -0x3fc00000    # -3.0f

    const/4 v4, 0x0

    const/high16 v5, 0x40400000    # 3.0f

    const v6, 0x42524c61

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v9, v0, Lcom/dualcore/teracookie/RoundSlider;->trough:Landroid/graphics/Shader;

    .line 76
    new-instance v1, Landroid/graphics/LinearGradient;

    const v16, -0xacaea7

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v11, 0x0

    const/high16 v12, -0x3fc00000    # -3.0f

    const/4 v13, 0x0

    const/high16 v14, 0x40400000    # 3.0f

    const v15, -0xd8d9d4

    move-object v10, v1

    invoke-direct/range {v10 .. v17}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v1, v0, Lcom/dualcore/teracookie/RoundSlider;->fill:Landroid/graphics/Shader;

    .line 78
    new-instance v1, Landroid/graphics/LinearGradient;

    const v2, -0x161712

    const v3, -0x20201

    const/4 v10, -0x1

    filled-new-array {v10, v2, v3}, [I

    move-result-object v7

    const/4 v8, 0x0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v3, -0x3f600000    # -5.0f

    const/high16 v4, -0x3eb00000    # -13.0f

    const/high16 v5, 0x40a00000    # 5.0f

    const/high16 v6, 0x41500000    # 13.0f

    move-object v2, v1

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v1, v0, Lcom/dualcore/teracookie/RoundSlider;->lens:Landroid/graphics/Shader;

    .line 80
    new-instance v1, Landroid/graphics/LinearGradient;

    const v2, 0x55ffffff    # 3.518437E13f

    const v3, -0x11000001

    filled-new-array {v10, v2, v3}, [I

    move-result-object v16

    const/16 v17, 0x0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v12, -0x3ec00000    # -12.0f

    const/high16 v13, -0x3ec00000    # -12.0f

    const/high16 v14, 0x41400000    # 12.0f

    const/high16 v15, 0x41400000    # 12.0f

    move-object v11, v1

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v1, v0, Lcom/dualcore/teracookie/RoundSlider;->rim:Landroid/graphics/Shader;

    .line 82
    new-instance v1, Landroid/graphics/RadialGradient;

    const v2, 0x280c0a26

    const v3, 0xc0a26

    const v4, 0x400c0a26

    filled-new-array {v4, v2, v3}, [I

    move-result-object v6

    const/4 v2, 0x3

    new-array v7, v2, [F

    fill-array-data v7, :array_0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/high16 v4, 0x40000000    # 2.0f

    const/high16 v5, 0x41980000    # 19.0f

    move-object v2, v1

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v1, v0, Lcom/dualcore/teracookie/RoundSlider;->drop:Landroid/graphics/Shader;

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    const/4 p1, 0x1

    .line 59
    iput-boolean p1, p0, Lcom/dualcore/teracookie/RoundSlider;->dragging:Z

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    const/4 p1, 0x0

    .line 61
    iput-boolean p1, p0, Lcom/dualcore/teracookie/RoundSlider;->dragging:Z

    .line 62
    invoke-direct {p0}, Lcom/dualcore/teracookie/RoundSlider;->save()V

    return-void
.end method
