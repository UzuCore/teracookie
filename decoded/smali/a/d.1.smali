.class public final La/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:I

.field public final d:Ljava/lang/String;

.field public final e:I

.field public final f:I

.field public final g:F

.field public final h:I

.field public final i:F

.field public final j:F

.field public final k:F

.field public final l:F

.field public final m:F

.field public final n:Ljava/lang/String;


# direct methods
.method public constructor <init>(IIIFIII)V
    .locals 5

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v3, ""

    if-nez v0, :cond_0

    move-object v0, v3

    :cond_0
    iput-object v0, p0, La/d;->a:Ljava/lang/String;

    if-nez v1, :cond_1

    move-object v1, v3

    :cond_1
    iput-object v1, p0, La/d;->b:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, La/d;->c:I

    if-nez v2, :cond_2

    move-object v2, v3

    :cond_2
    iput-object v2, p0, La/d;->d:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, La/d;->e:I

    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    iput p3, p0, La/d;->f:I

    const/4 v1, 0x0

    cmpl-float v2, p4, v1

    const/high16 v3, 0x3f800000    # 1.0f

    if-lez v2, :cond_3

    goto :goto_0

    :cond_3
    move p4, v3

    :goto_0
    iput p4, p0, La/d;->g:F

    const/4 v2, 0x2

    if-ne p5, v2, :cond_4

    :goto_1
    move p5, v2

    goto :goto_2

    :cond_4
    if-ne p5, p1, :cond_6

    :cond_5
    move p5, p1

    goto :goto_2

    :cond_6
    if-le p2, p3, :cond_5

    goto :goto_1

    :goto_2
    iput p5, p0, La/d;->h:I

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v4, p6}, Ljava/lang/Math;->min(II)I

    move-result p6

    invoke-static {v0, p6}, Ljava/lang/Math;->max(II)I

    move-result p6

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v4, p7}, Ljava/lang/Math;->min(II)I

    move-result p7

    invoke-static {v0, p7}, Ljava/lang/Math;->max(II)I

    move-result p7

    if-ne p5, v2, :cond_7

    move v0, p1

    :cond_7
    const p1, 0x3dcccccd    # 0.1f

    if-eqz v0, :cond_8

    iput p1, p0, La/d;->i:F

    const p1, 0x3f65e354    # 0.898f

    iput p1, p0, La/d;->j:F

    const p1, 0x3f739c0f    # 0.9516f

    iput p1, p0, La/d;->k:F

    const p1, 0x3ee29c78    # 0.4426f

    iput p1, p0, La/d;->l:F

    const p1, 0x3f733333    # 0.95f

    iput p1, p0, La/d;->m:F

    const-string p1, "Landscape TeraBox 3.12.1 baseline calibrated from the home tab and treasure chest."

    iput-object p1, p0, La/d;->n:Ljava/lang/String;

    return-void

    :cond_8
    const/high16 p5, 0x42400000    # 48.0f

    mul-float/2addr p5, p4

    int-to-float v0, p3

    const v2, 0x3d851eb8    # 0.065f

    mul-float/2addr v2, v0

    invoke-static {p5, v2}, Ljava/lang/Math;->max(FF)F

    move-result p5

    int-to-float p6, p6

    sub-int/2addr p3, p7

    int-to-float p3, p3

    sub-float/2addr p3, p5

    invoke-static {p6, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    const p7, 0x3f0ccccd    # 0.55f

    mul-float/2addr p5, p7

    add-float/2addr p5, p3

    const/high16 p7, 0x42000000    # 32.0f

    mul-float/2addr p4, p7

    int-to-float p2, p2

    div-float/2addr p4, p2

    const p2, 0x3d3851ec    # 0.045f

    const p7, 0x3e051eb8    # 0.13f

    invoke-static {p4, p2, p7}, La/d;->a(FFF)F

    move-result p2

    sub-float/2addr p3, p6

    invoke-static {v3, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    iput p1, p0, La/d;->i:F

    div-float/2addr p5, v0

    invoke-static {p5, v1, v3}, La/d;->a(FFF)F

    move-result p1

    iput p1, p0, La/d;->j:F

    sub-float p1, v3, p2

    invoke-static {p1, v1, v3}, La/d;->a(FFF)F

    move-result p1

    iput p1, p0, La/d;->k:F

    const p1, 0x3ee66666    # 0.45f

    mul-float/2addr p3, p1

    add-float/2addr p3, p6

    div-float/2addr p3, v0

    invoke-static {p3, v1, v3}, La/d;->a(FFF)F

    move-result p2

    iput p2, p0, La/d;->l:F

    iput p1, p0, La/d;->m:F

    const-string p1, "Portrait fallback inferred from safe insets and bottom-navigation geometry; verify the visible home tab and chest before use."

    iput-object p1, p0, La/d;->n:Ljava/lang/String;

    return-void
.end method

.method public static a(FFF)F
    .locals 0

    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method public static b(Landroid/content/Context;)La/d;
    .locals 14

    const/4 v0, 0x1

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    if-eqz v4, :cond_1

    iget v5, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    iget v6, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v0, v6}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    const/4 v6, 0x0

    cmpl-float v6, v4, v6

    if-lez v6, :cond_0

    move v1, v4

    :cond_0
    move v4, v1

    move v1, v0

    move v0, v5

    goto :goto_0

    :cond_1
    move v4, v1

    move v1, v0

    :goto_0
    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    if-eqz v5, :cond_2

    iget v5, v5, Landroid/content/res/Configuration;->orientation:I

    goto :goto_1

    :cond_2
    move v5, v2

    :goto_1
    const-string v6, "status_bar_height"

    const-string v7, "dimen"

    const-string v8, "android"

    invoke-virtual {v3, v6, v7, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    if-nez v6, :cond_3

    move v6, v2

    goto :goto_2

    :cond_3
    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    :goto_2
    const-string v9, "navigation_bar_height"

    invoke-virtual {v3, v9, v7, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-nez v7, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    :goto_3
    move v3, v2

    move v2, v6

    goto :goto_4

    :cond_5
    move v4, v1

    move v3, v2

    move v5, v3

    move v1, v0

    :goto_4
    const-class v6, Landroid/view/WindowManager;

    invoke-virtual {p0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    if-eqz p0, :cond_7

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1e

    if-lt v6, v7, :cond_8

    :try_start_0
    invoke-static {p0}, La/b;->e(Landroid/view/WindowManager;)Landroid/view/WindowMetrics;

    move-result-object v6

    invoke-static {v6}, La/b;->c(Landroid/view/WindowMetrics;)Landroid/graphics/Rect;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v7

    if-lez v7, :cond_6

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v7

    if-lez v7, :cond_6

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v1

    :cond_6
    invoke-static {p0}, La/b;->e(Landroid/view/WindowManager;)Landroid/view/WindowMetrics;

    move-result-object p0

    invoke-static {p0}, La/b;->d(Landroid/view/WindowMetrics;)Landroid/view/WindowInsets;

    move-result-object p0

    invoke-static {}, La/b;->a()I

    move-result v6

    invoke-static {}, La/b;->f()I

    move-result v7

    or-int/2addr v6, v7

    invoke-static {p0, v6}, La/b;->b(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    move-result-object p0

    invoke-static {p0}, La/c;->a(Landroid/graphics/Insets;)I

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {p0}, La/c;->b(Landroid/graphics/Insets;)I

    move-result p0

    invoke-static {v3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    move v13, p0

    move v8, v0

    move v9, v1

    move v12, v2

    :goto_5
    move v10, v4

    move v11, v5

    goto :goto_7

    :catch_0
    :cond_7
    :goto_6
    move v8, v0

    move v9, v1

    move v12, v2

    move v13, v3

    goto :goto_5

    :cond_8
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_7

    new-instance v6, Landroid/graphics/Point;

    invoke-direct {v6}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {p0, v6}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    iget p0, v6, Landroid/graphics/Point;->x:I

    if-lez p0, :cond_7

    iget v6, v6, Landroid/graphics/Point;->y:I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-lez v6, :cond_7

    move v0, p0

    move v1, v6

    goto :goto_6

    :cond_9
    move v8, v0

    move v9, v8

    move v10, v1

    move v11, v2

    move v12, v11

    move v13, v12

    :goto_7
    new-instance v6, La/d;

    sget-object p0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget-object p0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    sget-object p0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-direct/range {v6 .. v13}, La/d;-><init>(IIIFIII)V

    return-object v6
.end method
