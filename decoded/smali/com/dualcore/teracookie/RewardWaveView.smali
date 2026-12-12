.class public final Lcom/dualcore/teracookie/RewardWaveView;
.super Landroid/view/View;
.source "RewardWaveView.java"


# static fields
.field private static final BANDS:I = 0x6

.field private static final BASE:[F

.field private static final PALETTES:[[I

.field private static final PHASE:[F

.field private static final RISE_MS:J = 0x384L

.field private static final ROWS:I = 0x10


# instance fields
.field private changedAt:J

.field private columns:I

.field private crest:[F

.field private dots:[F

.field private final dp:F

.field private drift:[F

.field private elapsed:J

.field private finishAt:J

.field private fold:[F

.field private final frame:Ljava/lang/Runnable;

.field private from:F

.field private final ink:Landroid/graphics/Paint;

.field private lastCount:I

.field private lastFrame:J

.field private lastGoal:I

.field private light:[I

.field private number:Landroid/widget/TextView;

.field private numberScale:F

.field private final sheets:[Landroid/graphics/Bitmap;

.field private to:F

.field private visible:Z


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const/4 v0, 0x6

    .line 16
    new-array v1, v0, [I

    fill-array-data v1, :array_0

    new-array v2, v0, [I

    fill-array-data v2, :array_1

    new-array v3, v0, [I

    fill-array-data v3, :array_2

    new-array v4, v0, [I

    fill-array-data v4, :array_3

    new-array v5, v0, [I

    fill-array-data v5, :array_4

    new-array v6, v0, [I

    fill-array-data v6, :array_5

    filled-new-array/range {v1 .. v6}, [[I

    move-result-object v1

    sput-object v1, Lcom/dualcore/teracookie/RewardWaveView;->PALETTES:[[I

    .line 24
    new-array v1, v0, [F

    fill-array-data v1, :array_6

    sput-object v1, Lcom/dualcore/teracookie/RewardWaveView;->BASE:[F

    .line 25
    new-array v0, v0, [F

    fill-array-data v0, :array_7

    sput-object v0, Lcom/dualcore/teracookie/RewardWaveView;->PHASE:[F

    return-void

    :array_0
    .array-data 4
        0x62ffffff
        -0x4f000001
        -0x61241201
        -0x3b000001    # -2047.9999f
        -0x7052341a
        -0x75000001
    .end array-data

    :array_1
    .array-data 4
        -0x2f794001
        -0x43000001    # -0.031249998f
        -0x3f22120b
        -0x63543a1e
        -0x1f000001
        0x75f7fcff
    .end array-data

    :array_2
    .array-data 4
        -0xc6a401
        -0xfb4901
        -0xca2914
        -0x7b1045
        -0x3299
        -0x8740
    .end array-data

    :array_3
    .array-data 4
        -0xa7ce01
        -0x7caa01
        -0x898501
        -0x963512
        -0x4ab6
        -0x9f71
    .end array-data

    :array_4
    .array-data 4
        -0x6c9b01
        -0x4ed201
        -0x4c750
        -0x3cb74
        -0x7d87
        -0x46538
    .end array-data

    :array_5
    .array-data 4
        -0x5d8b02
        -0x2ccc15
        -0x8ff78
        -0x11ed87
        -0x12ab4a
        -0x558404
    .end array-data

    :array_6
    .array-data 4
        0x3e6b851f    # 0.23f
        0x3ec7ae14    # 0.39f
        0x3e75c28f    # 0.24f
        0x3ecccccd    # 0.4f
        0x3f0f5c29    # 0.56f
        0x3f3851ec    # 0.72f
    .end array-data

    :array_7
    .array-data 4
        0x3e99999a    # 0.3f
        0x406ccccd    # 3.7f
        0x3f8ccccd    # 1.1f
        0x3e4ccccd    # 0.2f
        -0x40cccccd    # -0.7f
        -0x40533333    # -1.35f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 29
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardWaveView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/dualcore/teracookie/RewardWaveView;->dp:F

    .line 30
    sget-object p1, Lcom/dualcore/teracookie/RewardWaveView;->PALETTES:[[I

    array-length p1, p1

    new-array p1, p1, [Landroid/graphics/Bitmap;

    iput-object p1, p0, Lcom/dualcore/teracookie/RewardWaveView;->sheets:[Landroid/graphics/Bitmap;

    .line 31
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/dualcore/teracookie/RewardWaveView;->ink:Landroid/graphics/Paint;

    const/4 p2, -0x1

    .line 35
    iput p2, p0, Lcom/dualcore/teracookie/RewardWaveView;->lastCount:I

    const/high16 p2, 0x3f800000    # 1.0f

    .line 40
    iput p2, p0, Lcom/dualcore/teracookie/RewardWaveView;->numberScale:F

    .line 41
    new-instance p2, Lcom/dualcore/teracookie/RewardWaveView$1;

    invoke-direct {p2, p0}, Lcom/dualcore/teracookie/RewardWaveView$1;-><init>(Lcom/dualcore/teracookie/RewardWaveView;)V

    iput-object p2, p0, Lcom/dualcore/teracookie/RewardWaveView;->frame:Ljava/lang/Runnable;

    .line 47
    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    return-void
.end method

.method static synthetic access$000(Lcom/dualcore/teracookie/RewardWaveView;)Z
    .locals 0

    .line 15
    iget-boolean p0, p0, Lcom/dualcore/teracookie/RewardWaveView;->visible:Z

    return p0
.end method

.method private level(J)F
    .locals 2

    .line 68
    iget-wide v0, p0, Lcom/dualcore/teracookie/RewardWaveView;->changedAt:J

    sub-long/2addr p1, v0

    long-to-float p1, p1

    const/high16 p2, 0x44610000    # 900.0f

    div-float/2addr p1, p2

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 69
    iget p2, p0, Lcom/dualcore/teracookie/RewardWaveView;->from:F

    iget v0, p0, Lcom/dualcore/teracookie/RewardWaveView;->to:F

    sub-float/2addr v0, p2

    mul-float/2addr v0, p1

    mul-float/2addr v0, p1

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p1, v1

    const/high16 v1, 0x40400000    # 3.0f

    sub-float/2addr v1, p1

    mul-float/2addr v0, v1

    add-float/2addr p2, v0

    return p2
.end method

.method private static pulse(JJ)F
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-lez v0, :cond_1

    cmp-long v0, p0, p2

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    const-wide v0, 0x400921fb54442d18L    # Math.PI

    long-to-double p0, p0

    mul-double/2addr p0, v0

    long-to-double p2, p2

    div-double/2addr p0, p2

    .line 176
    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    double-to-float p0, p0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    :goto_1
    return p0
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .locals 1

    const/4 v0, 0x0

    .line 81
    iput-boolean v0, p0, Lcom/dualcore/teracookie/RewardWaveView;->visible:Z

    .line 82
    iget-object v0, p0, Lcom/dualcore/teracookie/RewardWaveView;->frame:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardWaveView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 83
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 35

    move-object/from16 v0, p0

    .line 116
    iget-object v1, v0, Lcom/dualcore/teracookie/RewardWaveView;->dots:[F

    if-nez v1, :cond_0

    return-void

    .line 117
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 120
    iget-wide v3, v0, Lcom/dualcore/teracookie/RewardWaveView;->lastFrame:J

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-eqz v7, :cond_1

    iget-wide v7, v0, Lcom/dualcore/teracookie/RewardWaveView;->elapsed:J

    const-wide/16 v9, 0x50

    sub-long v3, v1, v3

    invoke-static {v9, v10, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    add-long/2addr v7, v3

    iput-wide v7, v0, Lcom/dualcore/teracookie/RewardWaveView;->elapsed:J

    .line 121
    :cond_1
    iput-wide v1, v0, Lcom/dualcore/teracookie/RewardWaveView;->lastFrame:J

    .line 122
    invoke-direct {v0, v1, v2}, Lcom/dualcore/teracookie/RewardWaveView;->level(J)F

    move-result v3

    .line 123
    iget-wide v7, v0, Lcom/dualcore/teracookie/RewardWaveView;->elapsed:J

    long-to-float v4, v7

    const v7, 0x39b24207    # 3.4E-4f

    mul-float/2addr v4, v7

    .line 124
    iget v7, v0, Lcom/dualcore/teracookie/RewardWaveView;->from:F

    iget v8, v0, Lcom/dualcore/teracookie/RewardWaveView;->to:F

    cmpg-float v7, v7, v8

    if-gez v7, :cond_2

    iget-wide v9, v0, Lcom/dualcore/teracookie/RewardWaveView;->changedAt:J

    sub-long v9, v1, v9

    const-wide/16 v11, 0x384

    invoke-static {v9, v10, v11, v12}, Lcom/dualcore/teracookie/RewardWaveView;->pulse(JJ)F

    move-result v7

    goto :goto_0

    :cond_2
    const/4 v7, 0x0

    .line 125
    :goto_0
    iget-wide v9, v0, Lcom/dualcore/teracookie/RewardWaveView;->finishAt:J

    cmp-long v5, v9, v5

    if-lez v5, :cond_3

    sub-long/2addr v1, v9

    const-wide/16 v5, 0x640

    invoke-static {v1, v2, v5, v6}, Lcom/dualcore/teracookie/RewardWaveView;->pulse(JJ)F

    move-result v1

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    const v2, 0x3d9fbe77    # 0.078f

    mul-float/2addr v2, v7

    const/high16 v5, 0x3f800000    # 1.0f

    add-float/2addr v2, v5

    const v6, 0x3d23d70a    # 0.04f

    mul-float/2addr v6, v1

    add-float/2addr v2, v6

    .line 127
    iget-object v6, v0, Lcom/dualcore/teracookie/RewardWaveView;->number:Landroid/widget/TextView;

    if-eqz v6, :cond_4

    iget v9, v0, Lcom/dualcore/teracookie/RewardWaveView;->numberScale:F

    cmpl-float v9, v2, v9

    if-eqz v9, :cond_4

    .line 128
    iput v2, v0, Lcom/dualcore/teracookie/RewardWaveView;->numberScale:F

    .line 129
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setScaleX(F)V

    .line 130
    iget-object v6, v0, Lcom/dualcore/teracookie/RewardWaveView;->number:Landroid/widget/TextView;

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setScaleY(F)V

    .line 132
    :cond_4
    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/RewardWaveView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual/range {p0 .. p0}, Lcom/dualcore/teracookie/RewardWaveView;->getHeight()I

    move-result v6

    int-to-float v6, v6

    .line 133
    iget v9, v0, Lcom/dualcore/teracookie/RewardWaveView;->columns:I

    int-to-float v9, v9

    div-float v9, v2, v9

    const/4 v11, 0x0

    .line 135
    :goto_2
    sget-object v12, Lcom/dualcore/teracookie/RewardWaveView;->PALETTES:[[I

    array-length v12, v12

    if-ge v11, v12, :cond_e

    const/4 v12, 0x2

    if-ge v11, v12, :cond_5

    const/4 v12, 0x1

    goto :goto_3

    :cond_5
    const/4 v12, 0x0

    :goto_3
    if-eqz v12, :cond_6

    const v13, 0x3e6147ae    # 0.22f

    mul-float/2addr v13, v3

    const v14, 0x3f47ae14    # 0.78f

    goto :goto_4

    :cond_6
    const v13, 0x3f35c28f    # 0.71f

    mul-float/2addr v13, v3

    const v14, 0x3e947ae1    # 0.29f

    :goto_4
    add-float/2addr v13, v14

    if-eqz v12, :cond_7

    const v14, 0x3eae147b    # 0.34f

    mul-float/2addr v14, v3

    const v15, 0x3f0f5c29    # 0.56f

    sub-float/2addr v15, v14

    goto :goto_5

    :cond_7
    const v14, 0x40133333    # 2.3f

    mul-float/2addr v14, v3

    .line 139
    invoke-static {v5, v14}, Ljava/lang/Math;->min(FF)F

    move-result v14

    const v15, 0x3efae148    # 0.49f

    mul-float/2addr v14, v15

    const v15, 0x3f028f5c    # 0.51f

    add-float/2addr v15, v14

    :goto_5
    if-eqz v12, :cond_8

    const v14, 0x3e23d70a    # 0.16f

    goto :goto_6

    :cond_8
    add-int/lit8 v14, v11, -0x2

    int-to-float v14, v14

    const v16, 0x3c75c28f    # 0.015f

    mul-float v14, v14, v16

    const v16, 0x3e3d70a4    # 0.185f

    sub-float v14, v16, v14

    :goto_6
    const v16, 0x3ca3d70a    # 0.02f

    mul-float v16, v16, v7

    add-float v14, v14, v16

    .line 141
    sget-object v16, Lcom/dualcore/teracookie/RewardWaveView;->BASE:[F

    aget v16, v16, v11

    const v17, 0x3f63d70a    # 0.89f

    sub-float v16, v17, v16

    mul-float v16, v16, v13

    sub-float v17, v17, v16

    .line 142
    sget-object v16, Lcom/dualcore/teracookie/RewardWaveView;->PHASE:[F

    aget v16, v16, v11

    rem-int/lit8 v18, v11, 0x2

    if-nez v18, :cond_9

    move/from16 v18, v5

    goto :goto_7

    :cond_9
    const v18, -0x40ae147b    # -0.82f

    :goto_7
    mul-float v18, v18, v4

    add-float v10, v16, v18

    const/4 v8, 0x0

    .line 144
    :goto_8
    iget v5, v0, Lcom/dualcore/teracookie/RewardWaveView;->columns:I

    if-gt v8, v5, :cond_a

    move/from16 v19, v3

    int-to-float v3, v8

    int-to-float v5, v5

    div-float/2addr v3, v5

    .line 146
    iget-object v5, v0, Lcom/dualcore/teracookie/RewardWaveView;->crest:[F

    move/from16 v20, v1

    move/from16 v21, v2

    float-to-double v1, v3

    const-wide v22, 0x4019333333333333L    # 6.3

    mul-double v22, v22, v1

    move/from16 v25, v6

    move/from16 v24, v7

    float-to-double v6, v10

    add-double v22, v22, v6

    move/from16 v26, v12

    move/from16 v27, v13

    invoke-static/range {v22 .. v23}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v12, v12

    const/high16 v13, 0x41300000    # 11.0f

    mul-float/2addr v13, v3

    move/from16 v22, v14

    float-to-double v13, v13

    const-wide v28, 0x3fe6666666666666L    # 0.7

    move/from16 v23, v9

    move/from16 v30, v10

    float-to-double v9, v4

    mul-double v9, v9, v28

    sub-double/2addr v13, v9

    int-to-double v9, v11

    add-double/2addr v13, v9

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v9, v9

    const v10, 0x3e8f5c29    # 0.28f

    mul-float/2addr v9, v10

    add-float/2addr v12, v9

    aput v12, v5, v8

    .line 147
    iget-object v5, v0, Lcom/dualcore/teracookie/RewardWaveView;->fold:[F

    const-wide v9, 0x401b333333333333L    # 6.8

    mul-double/2addr v1, v9

    add-double/2addr v1, v6

    const-wide v6, 0x3ffa666660000000L    # 1.649999976158142

    add-double/2addr v1, v6

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v2, v3

    add-float/2addr v2, v4

    float-to-double v6, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v2, v6

    const v6, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v6

    add-float/2addr v1, v2

    aput v1, v5, v8

    .line 148
    iget-object v1, v0, Lcom/dualcore/teracookie/RewardWaveView;->drift:[F

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float/2addr v3, v2

    add-float v3, v3, v30

    float-to-double v2, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    aput v2, v1, v8

    add-int/lit8 v8, v8, 0x1

    move/from16 v3, v19

    move/from16 v1, v20

    move/from16 v2, v21

    move/from16 v14, v22

    move/from16 v9, v23

    move/from16 v7, v24

    move/from16 v6, v25

    move/from16 v12, v26

    move/from16 v13, v27

    move/from16 v10, v30

    goto/16 :goto_8

    :cond_a
    move/from16 v20, v1

    move/from16 v21, v2

    move/from16 v19, v3

    move/from16 v25, v6

    move/from16 v24, v7

    move/from16 v23, v9

    move/from16 v26, v12

    move/from16 v27, v13

    move/from16 v22, v14

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_9
    const/4 v3, 0x6

    if-gt v1, v3, :cond_d

    int-to-float v3, v1

    const/high16 v6, 0x40c00000    # 6.0f

    div-float/2addr v3, v6

    mul-float v6, v3, v3

    const/high16 v7, 0x40000000    # 2.0f

    mul-float/2addr v7, v3

    const/high16 v8, 0x40400000    # 3.0f

    sub-float/2addr v8, v7

    mul-float/2addr v6, v8

    mul-float v13, v27, v22

    mul-float v7, v3, v27

    if-eqz v26, :cond_b

    const v8, 0x3ecccccd    # 0.4f

    goto :goto_a

    :cond_b
    const v8, 0x3ec7ae14    # 0.39f

    :goto_a
    mul-float/2addr v7, v8

    add-float v7, v17, v7

    const/4 v8, 0x0

    .line 156
    :goto_b
    iget v9, v0, Lcom/dualcore/teracookie/RewardWaveView;->columns:I

    if-gt v8, v9, :cond_c

    int-to-float v9, v8

    const/high16 v10, 0x3f000000    # 0.5f

    sub-float v12, v3, v10

    const v14, 0x3f866666    # 1.05f

    mul-float/2addr v12, v14

    .line 157
    iget-object v14, v0, Lcom/dualcore/teracookie/RewardWaveView;->drift:[F

    aget v14, v14, v8

    mul-float/2addr v12, v14

    add-float/2addr v9, v12

    mul-float v9, v9, v23

    .line 158
    iget-object v12, v0, Lcom/dualcore/teracookie/RewardWaveView;->crest:[F

    aget v12, v12, v8

    iget-object v14, v0, Lcom/dualcore/teracookie/RewardWaveView;->fold:[F

    aget v14, v14, v8

    sub-float/2addr v14, v12

    mul-float/2addr v14, v6

    add-float/2addr v12, v14

    mul-float/2addr v12, v13

    sub-float v12, v7, v12

    const v14, 0x3cd4fdf4    # 0.026f

    mul-float v14, v14, v24

    const v28, 0x3d6978d5    # 0.057f

    mul-float v28, v28, v20

    add-float v14, v14, v28

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v18, v5, v3

    mul-float v14, v14, v18

    sub-float/2addr v12, v14

    mul-float v10, v10, v21

    sub-float v10, v9, v10

    mul-float v10, v10, v20

    const v14, 0x3db851ec    # 0.09f

    mul-float/2addr v10, v14

    add-float/2addr v9, v10

    div-float v10, v12, v14

    sub-float v14, v5, v12

    const v18, 0x3e2e147b    # 0.17f

    div-float v14, v14, v18

    .line 161
    invoke-static {v10, v14}, Ljava/lang/Math;->min(FF)F

    move-result v10

    const/4 v14, 0x0

    invoke-static {v14, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    invoke-static {v5, v10}, Ljava/lang/Math;->min(FF)F

    move-result v10

    .line 162
    iget-object v5, v0, Lcom/dualcore/teracookie/RewardWaveView;->light:[I

    div-int/lit8 v16, v2, 0x2

    const/high16 v28, 0x437f0000    # 255.0f

    mul-float v10, v10, v28

    float-to-int v10, v10

    shl-int/lit8 v10, v10, 0x18

    const v29, 0xffffff

    or-int v10, v10, v29

    aput v10, v5, v16

    .line 163
    iget-object v5, v0, Lcom/dualcore/teracookie/RewardWaveView;->dots:[F

    add-int/lit8 v10, v2, 0x1

    aput v9, v5, v2

    add-int/lit8 v2, v2, 0x2

    mul-float v9, v25, v12

    .line 164
    aput v9, v5, v10

    add-int/lit8 v8, v8, 0x1

    goto :goto_b

    :cond_c
    const/4 v14, 0x0

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_9

    :cond_d
    const/4 v14, 0x0

    .line 167
    iget-object v1, v0, Lcom/dualcore/teracookie/RewardWaveView;->ink:Landroid/graphics/Paint;

    const v2, 0x3df5c28f    # 0.12f

    mul-float v2, v2, v20

    add-float/2addr v15, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v15}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v5, 0x437f0000    # 255.0f

    mul-float/2addr v3, v5

    float-to-int v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 168
    iget-object v1, v0, Lcom/dualcore/teracookie/RewardWaveView;->sheets:[Landroid/graphics/Bitmap;

    aget-object v27, v1, v11

    iget v1, v0, Lcom/dualcore/teracookie/RewardWaveView;->columns:I

    iget-object v3, v0, Lcom/dualcore/teracookie/RewardWaveView;->dots:[F

    iget-object v5, v0, Lcom/dualcore/teracookie/RewardWaveView;->light:[I

    const/16 v33, 0x0

    iget-object v6, v0, Lcom/dualcore/teracookie/RewardWaveView;->ink:Landroid/graphics/Paint;

    const/16 v29, 0x6

    const/16 v31, 0x0

    move-object/from16 v26, p1

    move/from16 v28, v1

    move-object/from16 v30, v3

    move-object/from16 v32, v5

    move-object/from16 v34, v6

    invoke-virtual/range {v26 .. v34}, Landroid/graphics/Canvas;->drawBitmapMesh(Landroid/graphics/Bitmap;II[FI[IILandroid/graphics/Paint;)V

    add-int/lit8 v11, v11, 0x1

    move v5, v2

    move/from16 v3, v19

    move/from16 v1, v20

    move/from16 v2, v21

    move/from16 v9, v23

    move/from16 v7, v24

    move/from16 v6, v25

    goto/16 :goto_2

    .line 171
    :cond_e
    iget-object v1, v0, Lcom/dualcore/teracookie/RewardWaveView;->frame:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/dualcore/teracookie/RewardWaveView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 172
    iget-boolean v1, v0, Lcom/dualcore/teracookie/RewardWaveView;->visible:Z

    if-eqz v1, :cond_f

    iget-object v1, v0, Lcom/dualcore/teracookie/RewardWaveView;->frame:Ljava/lang/Runnable;

    const-wide/16 v2, 0x18

    invoke-virtual {v0, v1, v2, v3}, Lcom/dualcore/teracookie/RewardWaveView;->postOnAnimationDelayed(Ljava/lang/Runnable;J)V

    :cond_f
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x1

    if-lt v1, v2, :cond_5

    move/from16 v3, p2

    if-ge v3, v2, :cond_0

    goto/16 :goto_4

    :cond_0
    int-to-float v1, v1

    const v3, 0x40666666    # 3.6f

    .line 90
    iget v4, v0, Lcom/dualcore/teracookie/RewardWaveView;->dp:F

    mul-float/2addr v4, v3

    div-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v3, 0xa8

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/16 v3, 0x48

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/16 v3, 0x1c

    .line 91
    iput v3, v0, Lcom/dualcore/teracookie/RewardWaveView;->columns:I

    add-int/2addr v3, v2

    mul-int/lit8 v3, v3, 0xe

    .line 92
    new-array v3, v3, [F

    iput-object v3, v0, Lcom/dualcore/teracookie/RewardWaveView;->dots:[F

    const/16 v3, 0x1c

    add-int/2addr v3, v2

    mul-int/lit8 v3, v3, 0x7

    .line 93
    new-array v3, v3, [I

    iput-object v3, v0, Lcom/dualcore/teracookie/RewardWaveView;->light:[I

    const/16 v3, 0x1c

    add-int/2addr v3, v2

    .line 94
    new-array v3, v3, [F

    iput-object v3, v0, Lcom/dualcore/teracookie/RewardWaveView;->crest:[F

    const/16 v3, 0x1c

    add-int/2addr v3, v2

    .line 95
    new-array v3, v3, [F

    iput-object v3, v0, Lcom/dualcore/teracookie/RewardWaveView;->fold:[F

    const/16 v3, 0x1c

    add-int/2addr v3, v2

    .line 96
    new-array v2, v3, [F

    iput-object v2, v0, Lcom/dualcore/teracookie/RewardWaveView;->drift:[F

    const/4 v3, 0x0

    .line 97
    :goto_0
    iget-object v4, v0, Lcom/dualcore/teracookie/RewardWaveView;->sheets:[Landroid/graphics/Bitmap;

    array-length v4, v4

    if-ge v3, v4, :cond_4

    mul-int/lit8 v4, v1, 0xa

    const/16 v5, 0xa0

    .line 99
    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 100
    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 101
    iget-object v7, v0, Lcom/dualcore/teracookie/RewardWaveView;->ink:Landroid/graphics/Paint;

    new-instance v15, Landroid/graphics/LinearGradient;

    int-to-float v11, v4

    sget-object v4, Lcom/dualcore/teracookie/RewardWaveView;->PALETTES:[[I

    aget-object v13, v4, v3

    const/4 v14, 0x0

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object v8, v15

    move-object v2, v15

    move-object v15, v4

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v7, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v2, 0x0

    :goto_1
    const/16 v4, 0x10

    if-ge v2, v4, :cond_3

    int-to-float v4, v2

    const/high16 v7, 0x41800000    # 16.0f

    div-float/2addr v4, v7

    .line 104
    iget-object v7, v0, Lcom/dualcore/teracookie/RewardWaveView;->ink:Landroid/graphics/Paint;

    const/high16 v8, 0x3f800000    # 1.0f

    mul-float v9, v4, v4

    sub-float/2addr v8, v9

    const/high16 v9, 0x437f0000    # 255.0f

    mul-float/2addr v8, v9

    float-to-int v8, v8

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v7, 0x0

    :goto_2
    if-ge v7, v1, :cond_2

    mul-int/lit8 v8, v7, 0xa

    add-int/lit8 v8, v8, 0x5

    int-to-float v8, v8

    mul-int/lit8 v9, v2, 0xa

    add-int/lit8 v9, v9, 0x5

    int-to-float v9, v9

    const/4 v10, 0x2

    if-ge v3, v10, :cond_1

    const v10, 0x4019999a    # 2.4f

    goto :goto_3

    :cond_1
    const v10, 0x406ccccd    # 3.7f

    sub-float/2addr v10, v4

    .line 106
    :goto_3
    iget-object v11, v0, Lcom/dualcore/teracookie/RewardWaveView;->ink:Landroid/graphics/Paint;

    invoke-virtual {v6, v8, v9, v10, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 109
    :cond_3
    iget-object v2, v0, Lcom/dualcore/teracookie/RewardWaveView;->sheets:[Landroid/graphics/Bitmap;

    aput-object v5, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 111
    :cond_4
    iget-object v1, v0, Lcom/dualcore/teracookie/RewardWaveView;->ink:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 112
    iget-object v1, v0, Lcom/dualcore/teracookie/RewardWaveView;->ink:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    :cond_5
    :goto_4
    return-void
.end method

.method public onVisibilityAggregated(Z)V
    .locals 2

    .line 73
    invoke-super {p0, p1}, Landroid/view/View;->onVisibilityAggregated(Z)V

    .line 74
    iput-boolean p1, p0, Lcom/dualcore/teracookie/RewardWaveView;->visible:Z

    const-wide/16 v0, 0x0

    .line 75
    iput-wide v0, p0, Lcom/dualcore/teracookie/RewardWaveView;->lastFrame:J

    .line 76
    iget-object v0, p0, Lcom/dualcore/teracookie/RewardWaveView;->frame:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/dualcore/teracookie/RewardWaveView;->removeCallbacks(Ljava/lang/Runnable;)Z

    if-eqz p1, :cond_0

    .line 77
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardWaveView;->invalidate()V

    :cond_0
    return-void
.end method

.method public setProgress(IILandroid/widget/TextView;)V
    .locals 5

    if-gtz p2, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 52
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 53
    iget v1, p0, Lcom/dualcore/teracookie/RewardWaveView;->lastCount:I

    if-ne p1, v1, :cond_1

    iget v1, p0, Lcom/dualcore/teracookie/RewardWaveView;->lastGoal:I

    if-ne p2, v1, :cond_1

    return-void

    .line 54
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 55
    iget v3, p0, Lcom/dualcore/teracookie/RewardWaveView;->lastCount:I

    if-ltz v3, :cond_2

    iget v4, p0, Lcom/dualcore/teracookie/RewardWaveView;->lastGoal:I

    if-ne v4, p2, :cond_2

    if-le p1, v3, :cond_2

    const/4 v0, 0x1

    .line 56
    :cond_2
    iput-object p3, p0, Lcom/dualcore/teracookie/RewardWaveView;->number:Landroid/widget/TextView;

    int-to-float p3, p1

    int-to-float v3, p2

    div-float/2addr p3, v3

    if-eqz v0, :cond_3

    .line 58
    iget-boolean v3, p0, Lcom/dualcore/teracookie/RewardWaveView;->visible:Z

    if-eqz v3, :cond_3

    invoke-direct {p0, v1, v2}, Lcom/dualcore/teracookie/RewardWaveView;->level(J)F

    move-result v3

    goto :goto_0

    :cond_3
    move v3, p3

    :goto_0
    iput v3, p0, Lcom/dualcore/teracookie/RewardWaveView;->from:F

    .line 59
    iput p3, p0, Lcom/dualcore/teracookie/RewardWaveView;->to:F

    .line 60
    iput-wide v1, p0, Lcom/dualcore/teracookie/RewardWaveView;->changedAt:J

    if-eqz v0, :cond_4

    if-ne p1, p2, :cond_4

    const-wide/16 v3, 0x17c

    add-long/2addr v1, v3

    goto :goto_1

    :cond_4
    const-wide/16 v1, 0x0

    .line 61
    :goto_1
    iput-wide v1, p0, Lcom/dualcore/teracookie/RewardWaveView;->finishAt:J

    .line 62
    iput p1, p0, Lcom/dualcore/teracookie/RewardWaveView;->lastCount:I

    .line 63
    iput p2, p0, Lcom/dualcore/teracookie/RewardWaveView;->lastGoal:I

    .line 64
    invoke-virtual {p0}, Lcom/dualcore/teracookie/RewardWaveView;->invalidate()V

    return-void
.end method
