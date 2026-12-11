.class public final Lcom/gajae/teraboxhelper/MainActivity;
.super Landroid/app/Activity;
.source "SourceFile"


# static fields
.field public static final i:I

.field public static final k:I


# instance fields
.field public a:Landroid/widget/TextView;

.field public b:Landroid/widget/TextView;

.field public c:Landroid/widget/TextView;

.field public d:Landroid/widget/TextView;

.field public f:Landroid/widget/CheckBox;

.field public g:La/w;

.field public h:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x23

    const/16 v1, 0x40

    const/16 v2, 0x14

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/gajae/teraboxhelper/MainActivity;->i:I

    const/16 v0, 0x70

    const/16 v1, 0x84

    const/16 v2, 0x63

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/gajae/teraboxhelper/MainActivity;->k:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public static applyCard(Landroid/content/Context;Landroid/view/View;)V
    .locals 5

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v1, -0xe4ddd0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v1, 0x14

    invoke-static {p0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->dp(Landroid/content/Context;I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->dp(Landroid/content/Context;I)I

    move-result v1

    const v2, -0xcfc6b5

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x10

    invoke-static {p0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v2, 0xc

    invoke-static {p0, v2}, Lcom/gajae/teraboxhelper/MainActivity;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {p1, v1, v2, v1, v2}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method public static applyMidnight(Landroid/content/Context;Landroid/view/View;)V
    .locals 13

    # v12 keeps the Context: p0 is cast to Activity below, and the colour
    # lookups need a Context after that point.
    move-object v12, p0

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    # Was -0xeee9de; from resources so light/dark applies.
    invoke-static {v12}, Lcom/gajae/teraboxhelper/Automation;->bg(Landroid/content/Context;)I
    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    # Was -0xeee9de; from resources so light/dark applies.
    invoke-static {v12}, Lcom/gajae/teraboxhelper/Automation;->bg(Landroid/content/Context;)I
    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    :cond_0
    instance-of v0, p1, Landroid/widget/ScrollView;

    if-eqz v0, :cond_1

    # Was -0xeee9de; from resources so light/dark applies.
    invoke-static {v12}, Lcom/gajae/teraboxhelper/Automation;->bg(Landroid/content/Context;)I
    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_1
    instance-of v0, p1, Landroid/widget/Button;

    if-eqz v0, :cond_9

    check-cast p1, Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v10, v1

    const-string v2, "\uc2dc\uc791"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    # Was -0x1; from resources so light/dark applies.
    invoke-static {v12}, Lcom/gajae/teraboxhelper/Automation;->onAccent(Landroid/content/Context;)I
    move-result v3

    # Was -0x815f18; from resources so light/dark applies.
    invoke-static {v12}, Lcom/gajae/teraboxhelper/Automation;->accent(Landroid/content/Context;)I
    move-result v4

    const/4 v5, 0x2

    new-array v5, v5, [I

    # Was -0x657901; from resources so light/dark applies.
    invoke-static {v12}, Lcom/gajae/teraboxhelper/Automation;->accent(Landroid/content/Context;)I
    move-result v6

    const/4 v7, 0x0

    aput v6, v5, v7

    # Was -0x815f18; from resources so light/dark applies.
    invoke-static {v12}, Lcom/gajae/teraboxhelper/Automation;->accent(Landroid/content/Context;)I
    move-result v6

    const/4 v7, 0x1

    aput v6, v5, v7

    const v8, 0x44ffffff    # 2047.9999f

    goto :goto_0

    :cond_2
    const-string v2, "\uc911\uc9c0"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    # Was -0x7f69; from resources so light/dark applies.
    invoke-static {v12}, Lcom/gajae/teraboxhelper/Automation;->warn(Landroid/content/Context;)I
    move-result v3

    # Was -0xcde4d7; from resources so light/dark applies.
    invoke-static {v12}, Lcom/gajae/teraboxhelper/Automation;->stopBg(Landroid/content/Context;)I
    move-result v4

    const/4 v5, 0x0

    const v8, 0x66ff8097

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "reward_helper"

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    const-string v7, "rounds"

    # Default to the full 300-round preset. A fresh install or a cleared
    # preference used to default to 1, which looked like the run stopping after
    # one ad. The user's rule is to keep going until the daily target.
    const/16 v8, 0x12c

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    const-string v9, "\ud68c"

    invoke-virtual {v1, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    const-string v9, "\ud68c"

    const-string v11, ""

    invoke-virtual {v1, v9, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    :cond_4
    # The MAX chip carries text, not a number: match it against 300.
    const-string v9, "MAX"
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :preset_max_text_done
    const-string v1, "300"
    :preset_max_text_done
    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    # Was -0x1; from resources so light/dark applies.
    invoke-static {v12}, Lcom/gajae/teraboxhelper/Automation;->onAccent(Landroid/content/Context;)I
    move-result v3

    # Was -0x657901; from resources so light/dark applies.
    invoke-static {v12}, Lcom/gajae/teraboxhelper/Automation;->accent(Landroid/content/Context;)I
    move-result v4

    const/4 v5, 0x0

    const v8, 0x559a86ff

    goto :goto_0

    :cond_5
    # Was -0xe0c09; from resources so light/dark applies.
    invoke-static {v12}, Lcom/gajae/teraboxhelper/Automation;->text(Landroid/content/Context;)I
    move-result v3

    # Was -0xd8cebd; from resources so light/dark applies.
    invoke-static {v12}, Lcom/gajae/teraboxhelper/Automation;->track(Landroid/content/Context;)I
    move-result v4

    const/4 v5, 0x0

    const v8, 0x559a86ff

    :goto_0
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setAllCaps(Z)V

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    if-eqz v5, :cond_6

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setOrientation(Landroid/graphics/drawable/GradientDrawable$Orientation;)V

    invoke-virtual {v2, v5}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    goto :goto_1

    :cond_6
    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :goto_1
    const/16 v3, 0x10

    const-string v9, "\ud68c"

    invoke-virtual {v10, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_7

    const/16 v3, 0x9

    :cond_7
    invoke-static {p0, v3}, Lcom/gajae/teraboxhelper/MainActivity;->dp(Landroid/content/Context;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v3, 0x1

    invoke-static {p0, v3}, Lcom/gajae/teraboxhelper/MainActivity;->dp(Landroid/content/Context;I)I

    move-result v3

    # Was -0xcfc6b5; from resources so light/dark applies.
    invoke-static {v12}, Lcom/gajae/teraboxhelper/Automation;->line(Landroid/content/Context;)I
    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    new-instance v4, Landroid/graphics/drawable/RippleDrawable;

    const/4 v5, 0x0

    invoke-virtual {p1, v5}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    invoke-direct {v4, v3, v2, v5}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const-string v9, "\ud68c"

    invoke-virtual {v10, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_8

    const/4 v3, 0x1

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v3, 0x4

    const/16 v4, 0x8

    goto :goto_2

    :cond_8
    const/16 v3, 0x12

    const/16 v4, 0xa

    :goto_2
    invoke-static {p0, v3}, Lcom/gajae/teraboxhelper/MainActivity;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v4}, Lcom/gajae/teraboxhelper/MainActivity;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {p1, v3, v4, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    return-void

    :cond_9
    instance-of v0, p1, Landroid/widget/CheckBox;

    if-eqz v0, :cond_a

    check-cast p1, Landroid/widget/CheckBox;

    # Was -0xe0c09; from resources so light/dark applies.
    invoke-static {v12}, Lcom/gajae/teraboxhelper/Automation;->text(Landroid/content/Context;)I
    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {p0, p1}, Lcom/gajae/teraboxhelper/MainActivity;->applyCard(Landroid/content/Context;Landroid/view/View;)V

    # Was -0x657901; from resources so light/dark applies.
    invoke-static {v12}, Lcom/gajae/teraboxhelper/Automation;->accent(Landroid/content/Context;)I
    move-result v0

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/CompoundButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    return-void

    :cond_a
    goto :goto_3

    :goto_3
    instance-of v0, p1, Landroid/widget/ProgressBar;

    if-eqz v0, :cond_b

    check-cast p1, Landroid/widget/ProgressBar;

    # Was -0x657901; from resources so light/dark applies.
    invoke-static {v12}, Lcom/gajae/teraboxhelper/Automation;->accent(Landroid/content/Context;)I
    move-result v0

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    # Was -0xd8cebd; from resources so light/dark applies.
    invoke-static {v12}, Lcom/gajae/teraboxhelper/Automation;->track(Landroid/content/Context;)I
    move-result v0

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    instance-of v0, p1, Landroid/widget/SeekBar;

    if-eqz v0, :cond_b

    # Was -0x657901; from resources so light/dark applies.
    invoke-static {v12}, Lcom/gajae/teraboxhelper/Automation;->accent(Landroid/content/Context;)I
    move-result v0

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    check-cast p1, Landroid/widget/SeekBar;

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    :cond_b
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_c

    check-cast p1, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    :goto_4
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_c

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/gajae/teraboxhelper/MainActivity;->applyMidnight(Landroid/content/Context;Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_c
    return-void
.end method

.method public static dp(Landroid/content/Context;I)I
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float v1, p1

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public static h(Landroid/widget/Button;)V
    .locals 3

    const/16 v0, 0x30

    const/16 v1, 0xaa

    const/16 v2, 0x20

    invoke-static {v1, v2, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 v0, 0xeb

    const/16 v1, 0xff

    const/16 v2, 0xe8

    invoke-static {v1, v2, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Landroid/widget/Button;
    .locals 3

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setAllCaps(Z)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public final b()Z
    .locals 7

    iget-object v0, p0, Lcom/gajae/teraboxhelper/MainActivity;->g:La/w;

    invoke-virtual {v0}, La/w;->b()La/x;

    move-result-object v0

    invoke-virtual {v0}, La/x;->a()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    return v2

    :cond_0
    iget-object v1, p0, Lcom/gajae/teraboxhelper/MainActivity;->g:La/w;

    invoke-virtual {v1}, La/w;->a()V

    iput-boolean v2, p0, Lcom/gajae/teraboxhelper/MainActivity;->h:Z

    const-string v1, "\uc790\ub3d9\ud654 \uc885\ub8cc"

    invoke-virtual {p0, v1}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/16 v3, 0xf4

    const/16 v4, 0xf7

    const/16 v5, 0xfc

    invoke-static {v3, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x14

    invoke-virtual {p0, v4}, Lcom/gajae/teraboxhelper/MainActivity;->c(I)I

    move-result v5

    const/16 v6, 0x24

    invoke-virtual {p0, v6}, Lcom/gajae/teraboxhelper/MainActivity;->c(I)I

    move-result v6

    invoke-virtual {v3, v5, v5, v5, v6}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    const-string v5, "\uc790\ub3d9\ud654\uac00 \uc885\ub8cc\ub418\uc5c8\uc2b5\ub2c8\ub2e4"

    const/16 v6, 0x1c

    invoke-virtual {p0, v5, v6, v2}, Lcom/gajae/teraboxhelper/MainActivity;->j(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v5

    sget v6, Lcom/gajae/teraboxhelper/MainActivity;->i:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v5, p0, Lcom/gajae/teraboxhelper/MainActivity;->g:La/w;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, La/w;->d(La/x;)Ljava/lang/String;

    move-result-object v5

    iget v0, v0, La/x;->a:I

    invoke-static {v0}, La/p;->f(I)I

    move-result v0

    if-eq v0, v2, :cond_3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    const/4 v2, 0x3

    if-eq v0, v2, :cond_1

    const-string v0, "\uc0ac\uc6a9 \uae30\uac04 \uc0c1\ud0dc\ub97c \ud655\uc778\ud560 \uc218 \uc5c6\uc5b4 \uc790\ub3d9\ud654\ub97c \uc885\ub8cc\ud588\uc2b5\ub2c8\ub2e4.\n"

    invoke-virtual {v0, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, "\uc0ac\uc6a9 \uae30\uac04 \uc815\ubcf4\uac00 \uc62c\ubc14\ub974\uc9c0 \uc54a\uc544 \uc790\ub3d9\ud654\ub97c \uc885\ub8cc\ud588\uc2b5\ub2c8\ub2e4.\n"

    invoke-virtual {v0, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    const-string v0, "\uae30\uae30 \uc2dc\uac04\uc774 \uc774\uc804\uc73c\ub85c \ubcc0\uacbd\ub418\uc5b4 \uc790\ub3d9\ud654\ub97c \uc885\ub8cc\ud588\uc2b5\ub2c8\ub2e4.\n"

    invoke-virtual {v0, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n\ubaa8\ub4e0 \uc124\uce58\ubcf8\uc740 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/gajae/teraboxhelper/MainActivity;->g:La/w;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Ljava/time/format/DateTimeFormatter;->ISO_INSTANT:Ljava/time/format/DateTimeFormatter;

    const-wide v5, 0x1a0c9a18180L

    invoke-static {v5, v6}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\uc5d0 \ub3d9\uc2dc\uc5d0 \uc911\uc9c0\ub429\ub2c8\ub2e4."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    const/16 v2, 0x10

    const/4 v5, 0x0

    invoke-virtual {p0, v0, v2, v5}, Lcom/gajae/teraboxhelper/MainActivity;->j(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    sget v2, Lcom/gajae/teraboxhelper/MainActivity;->k:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v2, 0xc

    invoke-virtual {p0, v2}, Lcom/gajae/teraboxhelper/MainActivity;->c(I)I

    move-result v2

    invoke-virtual {p0, v4}, Lcom/gajae/teraboxhelper/MainActivity;->c(I)I

    move-result v4

    invoke-virtual {v0, v5, v2, v5, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string v0, "\uc2e4\ud589 \uc911\uc9c0 \ubc0f \uc815\ub9ac"

    invoke-virtual {p0, v0}, Lcom/gajae/teraboxhelper/MainActivity;->a(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    invoke-static {v0}, Lcom/gajae/teraboxhelper/MainActivity;->h(Landroid/widget/Button;)V

    new-instance v2, La/h;

    const/4 v4, 0x0

    invoke-direct {v2, p0, v4}, La/h;-><init>(Lcom/gajae/teraboxhelper/MainActivity;I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-static {p0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->applyMidnight(Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {p0, v1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    return v5
.end method

.method public final bindAction(Ljava/lang/String;I)V
    .locals 2

    invoke-virtual {p0, p1}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, La/h;

    invoke-direct {v1, p0, p2}, La/h;-><init>(Lcom/gajae/teraboxhelper/MainActivity;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public final bindPreset(Ljava/lang/String;I)V
    .locals 2

    invoke-virtual {p0, p1}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, La/j;

    invoke-direct {v1, p0, p2}, La/j;-><init>(Lcom/gajae/teraboxhelper/MainActivity;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public final buildMidnightDashboard()V
    .locals 16

    move-object/from16 v0, p0

    const-string v1, "activity_midnight"

    const-string v2, "layout"

    invoke-virtual {v0, v1, v2}, Lcom/gajae/teraboxhelper/MainActivity;->resourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setContentView(I)V

    const-string v1, "mainRoot"

    invoke-virtual {v0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "status_bar_height"

    const-string v4, "dimen"

    const-string v5, "android"

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_0

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    if-lez v3, :cond_0

    goto :goto_0

    :cond_0
    const/16 v3, 0x18

    invoke-virtual {v0, v3}, Lcom/gajae/teraboxhelper/MainActivity;->c(I)I

    move-result v3

    :goto_0
    const/4 v4, 0x0

    invoke-virtual {v1, v4, v3, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    const-string v1, "deviceStatus"

    invoke-virtual {v0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/gajae/teraboxhelper/MainActivity;->a:Landroid/widget/TextView;

    const-string v1, "teraboxStatus"

    invoke-virtual {v0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/gajae/teraboxhelper/MainActivity;->b:Landroid/widget/TextView;

    const-string v1, "accessStatus"

    invoke-virtual {v0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/gajae/teraboxhelper/MainActivity;->c:Landroid/widget/TextView;

    const-string v1, "eventLog"

    invoke-virtual {v0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/gajae/teraboxhelper/MainActivity;->d:Landroid/widget/TextView;

    const-string v1, "round1"

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3}, Lcom/gajae/teraboxhelper/MainActivity;->bindPreset(Ljava/lang/String;I)V

    const-string v1, "round5"

    const/16 v3, 0xa

    invoke-virtual {v0, v1, v3}, Lcom/gajae/teraboxhelper/MainActivity;->bindPreset(Ljava/lang/String;I)V

    # The 20-round preset was dropped; 1 / 10 / 100 / 200 remain.
    const-string v1, "round100"

    const/16 v3, 0x64

    invoke-virtual {v0, v1, v3}, Lcom/gajae/teraboxhelper/MainActivity;->bindPreset(Ljava/lang/String;I)V

    const-string v1, "round300"

    const/16 v3, 0x12c

    invoke-virtual {v0, v1, v3}, Lcom/gajae/teraboxhelper/MainActivity;->bindPreset(Ljava/lang/String;I)V

    const-string v1, "dailySchedule"

    invoke-virtual {v0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    iput-object v2, v0, Lcom/gajae/teraboxhelper/MainActivity;->f:Landroid/widget/CheckBox;

    invoke-static {v0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "schedule_enabled"

    const/4 v5, 0x0

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/CompoundButton;->setChecked(Z)V

    new-instance v3, La/k;

    invoke-direct {v3, v0}, La/k;-><init>(Lcom/gajae/teraboxhelper/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    # Multi-account toggle. Wired the same way as the schedule checkbox above.
    const-string v1, "multiAccount"

    invoke-virtual {v0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    if-eqz v2, :multi_account_missing

    invoke-static {v0}, Lcom/gajae/teraboxhelper/Automation;->isMultiAccountEnabled(Landroid/content/Context;)Z

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/CompoundButton;->setChecked(Z)V

    new-instance v3, La/MultiAccountToggle;

    invoke-direct {v3, v0}, La/MultiAccountToggle;-><init>(Lcom/gajae/teraboxhelper/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    :multi_account_missing
    # AliExpress check-in toggle. Wired the same way as the multi-account one.
    const-string v1, "aliCheckin"

    invoke-virtual {v0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    if-eqz v2, :ali_checkin_missing

    invoke-static {v0}, Lcom/gajae/teraboxhelper/Automation;->isAliCheckinEnabled(Landroid/content/Context;)Z

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/CompoundButton;->setChecked(Z)V

    new-instance v3, Lcom/gajae/teraboxhelper/AliCheckinToggle;

    invoke-direct {v3, v0}, Lcom/gajae/teraboxhelper/AliCheckinToggle;-><init>(Lcom/gajae/teraboxhelper/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    :ali_checkin_missing
    # Theme row: shows the current choice and cycles it when tapped.
    const-string v1, "themeRow"

    invoke-virtual {v0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :theme_row_missing

    new-instance v3, La/ThemeToggle;

    invoke-direct {v3, v0}, La/ThemeToggle;-><init>(Lcom/gajae/teraboxhelper/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v1, "themeValue"

    invoke-virtual {v0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :theme_row_missing

    check-cast v2, Landroid/widget/TextView;

    invoke-static {v0}, Lcom/gajae/teraboxhelper/Automation;->themeLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :theme_row_missing
    const-string v1, "accessibilitySettings"

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/gajae/teraboxhelper/MainActivity;->bindAction(Ljava/lang/String;I)V

    const-string v1, "notificationSettings"

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lcom/gajae/teraboxhelper/MainActivity;->bindAction(Ljava/lang/String;I)V

    const-string v1, "brightnessSettings"

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lcom/gajae/teraboxhelper/MainActivity;->bindAction(Ljava/lang/String;I)V

    const-string v1, "startRun"

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Lcom/gajae/teraboxhelper/MainActivity;->bindAction(Ljava/lang/String;I)V

    const-string v1, "refreshStatus"

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2}, Lcom/gajae/teraboxhelper/MainActivity;->bindAction(Ljava/lang/String;I)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_1

    const-string v1, "notificationSettings"

    invoke-virtual {v0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    const-string v3, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {v0, v3}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    invoke-static {v0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "brightnessSettings"

    invoke-virtual {v0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    const-string v1, "pagesContainer"

    invoke-virtual {v0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->applyMidnight(Landroid/content/Context;Landroid/view/View;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/gajae/teraboxhelper/MainActivity;->setNavigationSelection(I)V

    const-string v1, "rewardProgressBar"

    invoke-virtual {v0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ProgressBar;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/MainActivity;->updateRewardProgress()V

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/MainActivity;->updateAccountInfo()V

    # Fills the ring, the run-state pill, the timeline and the account rows.
    invoke-static {v0}, Lcom/gajae/teraboxhelper/Automation;->updateHome(Ljava/lang/Object;)V

    return-void
.end method

.method public final c(I)I
    .locals 1

    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method public final d()V
    .locals 18

    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/gajae/teraboxhelper/MainActivity;->h:Z

    if-nez v1, :cond_e

    iget-object v1, v0, Lcom/gajae/teraboxhelper/MainActivity;->a:Landroid/widget/TextView;

    if-eqz v1, :cond_e

    iget-object v1, v0, Lcom/gajae/teraboxhelper/MainActivity;->b:Landroid/widget/TextView;

    if-eqz v1, :cond_e

    iget-object v1, v0, Lcom/gajae/teraboxhelper/MainActivity;->c:Landroid/widget/TextView;

    if-eqz v1, :cond_e

    iget-object v1, v0, Lcom/gajae/teraboxhelper/MainActivity;->d:Landroid/widget/TextView;

    if-nez v1, :cond_0

    goto/16 :goto_d

    :cond_0
    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/MainActivity;->b()Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_d

    :cond_1
    invoke-static {v0}, La/d;->b(Landroid/content/Context;)La/d;

    move-result-object v1

    iget v2, v1, La/d;->h:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2

    const-string v2, "\uac00\ub85c"

    :goto_0
    move-object v10, v2

    goto :goto_1

    :cond_2
    const-string v2, "\uc138\ub85c"

    goto :goto_0

    :goto_1
    iget-object v2, v0, Lcom/gajae/teraboxhelper/MainActivity;->a:Landroid/widget/TextView;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget v4, v1, La/d;->c:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget v4, v1, La/d;->e:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v5, v1, La/d;->f:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget v9, v1, La/d;->g:F

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    const/high16 v11, 0x42c80000    # 100.0f

    iget v12, v1, La/d;->m:F

    mul-float/2addr v12, v11

    invoke-static {v12}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    iget v11, v1, La/d;->i:F

    const/4 v13, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v11, v13, v14}, La/d;->a(FFF)F

    move-result v11

    int-to-float v15, v4

    mul-float/2addr v11, v15

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iget v15, v1, La/d;->j:F

    invoke-static {v15, v13, v14}, La/d;->a(FFF)F

    move-result v15

    int-to-float v13, v5

    mul-float/2addr v15, v13

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    iget v15, v1, La/d;->k:F

    move-object/from16 v17, v3

    const/4 v3, 0x0

    invoke-static {v15, v3, v14}, La/d;->a(FFF)F

    move-result v15

    int-to-float v4, v4

    mul-float/2addr v15, v4

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    iget v4, v1, La/d;->l:F

    invoke-static {v4, v3, v14}, La/d;->a(FFF)F

    move-result v3

    int-to-float v4, v5

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    iget-object v3, v1, La/d;->a:Ljava/lang/String;

    iget-object v4, v1, La/d;->b:Ljava/lang/String;

    iget-object v5, v1, La/d;->d:Ljava/lang/String;

    iget-object v1, v1, La/d;->n:Ljava/lang/String;

    move-object v14, v13

    move-object v13, v11

    move-object v11, v1

    move-object/from16 v1, v17

    filled-new-array/range {v3 .. v16}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%s %s \u00b7 Android %s (API %d)\n%d\u00d7%d \u00b7 %.1fdpi \ubc30\uc728 \u00b7 %s\n\uc801\uc751 \ud504\ub85c\ud544: %s (\uc2e0\ub8b0\ub3c4 %.0f%%)\n\ud648 (%d,%d), \ud61c\ud0dd (%d,%d)"

    invoke-static {v1, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-string v3, "com.dubox.drive"

    invoke-virtual {v2, v3, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-nez v2, :cond_3

    const-string v2, "\uc54c \uc218 \uc5c6\uc74c"
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    const-string v2, "\uc124\uce58\ub418\uc9c0 \uc54a\uc74c"

    :cond_3
    :goto_2
    iget-object v3, v0, Lcom/gajae/teraboxhelper/MainActivity;->b:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, ""

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "3.12.1"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, ""

    goto :goto_3

    :cond_4
    const-string v2, ""

    :goto_3
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "3.12.1"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v5, :cond_5

    invoke-static {v0}, Lcom/gajae/teraboxhelper/Automation;->ok(Landroid/content/Context;)I
    move-result v5

    goto :goto_4

    :cond_5
    invoke-static {v0}, Lcom/gajae/teraboxhelper/Automation;->warn(Landroid/content/Context;)I
    move-result v5

    :goto_4
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {v0}, La/g;->m(Landroid/content/Context;)Z

    move-result v2

    iget-object v3, v0, Lcom/gajae/teraboxhelper/MainActivity;->c:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u25cf "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v2, :cond_6

    const-string v5, "\ucf1c\uc9d0"

    goto :goto_5

    :cond_6
    const-string v5, "\uaebc\uc9d0 \u2014 \uc2e4\ud589 \uc804\uc5d0 \ud65c\uc131\ud654 \ud544\uc694"

    :goto_5
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, La/g;->o(Landroid/content/Context;)Z

    move-result v5

    invoke-static {v0}, La/g;->n(Landroid/content/Context;)Z

    move-result v6

    if-eqz v5, :cond_7

    if-eqz v6, :cond_7

    const-string v5, "enabled"

    goto :goto_6

    :cond_7
    if-eqz v5, :cond_8

    const-string v5, "enabled (settings only; manager list did not report it)"

    goto :goto_6

    :cond_8
    if-eqz v6, :cond_9

    const-string v5, "enabled (manager list only)"

    goto :goto_6

    :cond_9
    const-string v5, "disabled"

    :goto_6
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    if-eqz v2, :cond_a

    const-string v4, "\u25cf \ucf1c\uc9d0"

    goto :goto_7

    :cond_a
    const-string v4, "\u25cf \uaebc\uc9d0 \u00b7 \uc124\uc815 \ud544\uc694"

    :goto_7
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, v0, Lcom/gajae/teraboxhelper/MainActivity;->c:Landroid/widget/TextView;

    if-eqz v2, :cond_b

    invoke-static {v0}, Lcom/gajae/teraboxhelper/Automation;->ok(Landroid/content/Context;)I
    move-result v2

    goto :goto_8

    :cond_b
    invoke-static {v0}, Lcom/gajae/teraboxhelper/Automation;->warn(Landroid/content/Context;)I
    move-result v2

    :goto_8
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "reward_helper"

    invoke-virtual {v2, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, "status"

    const-string v5, "{}"

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :try_start_1
    new-instance v4, Lorg/json/JSONObject;

    if-nez v2, :cond_c

    goto :goto_9

    :cond_c
    move-object v5, v2

    :goto_9
    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_a

    :catch_1
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    :goto_a
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v5, "events"

    const-string v6, "[]"

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :try_start_2
    new-instance v5, Lorg/json/JSONArray;

    if-nez v2, :cond_d

    goto :goto_b

    :cond_d
    move-object v6, v2

    :goto_b
    invoke-direct {v5, v6}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_c

    :catch_2
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    :goto_c
    invoke-virtual {v0, v4, v5}, Lcom/gajae/teraboxhelper/MainActivity;->formatEventHistory(Lorg/json/JSONObject;Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object v2

    iget-object v4, v0, Lcom/gajae/teraboxhelper/MainActivity;->d:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    # Day audit trail (spent snapshots, calibrations): appended after the event
    # history so verdicts survive log rotation. No-op when empty. v0 and v4 are
    # the activity and the history view, both live here.
    invoke-static {v0, v4}, Lcom/gajae/teraboxhelper/Automation;->appendDayAudit(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/MainActivity;->updateRewardProgress()V

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/MainActivity;->updateAccountInfo()V

    # Fills the ring, the run-state pill, the timeline and the account rows.
    invoke-static {v0}, Lcom/gajae/teraboxhelper/Automation;->updateHome(Ljava/lang/Object;)V

    iget-object v2, v0, Lcom/gajae/teraboxhelper/MainActivity;->f:Landroid/widget/CheckBox;

    if-eqz v2, :cond_e

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "schedule_enabled"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    :cond_e
    :goto_d
    return-void
.end method

.method public final findViewByName(Ljava/lang/String;)Landroid/view/View;
    .locals 2

    const-string v0, "id"

    invoke-virtual {p0, p1, v0}, Lcom/gajae/teraboxhelper/MainActivity;->resourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public final formatEventHistory(Lorg/json/JSONObject;Lorg/json/JSONArray;)Ljava/lang/String;
    .locals 8

    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v0

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    if-lez v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "\uc544\uc9c1 \uc2e4\ud589 \uae30\ub85d\uc774 \uc5c6\uc2b5\ub2c8\ub2e4."

    return-object v0

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\ub9c8\uc9c0\ub9c9 \uc2e4\ud589 \uc0c1\ud0dc"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "state"

    const-string v2, "UNKNOWN"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "STOPPED"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v1, "\uc911\uc9c0\ub428"

    goto :goto_1

    :cond_2
    const-string v2, "RUNNING"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v1, "\uc2e4\ud589 \uc911"

    goto :goto_1

    :cond_3
    const-string v2, "COMPLETED"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v1, "\uc644\ub8cc"

    :cond_4
    :goto_1
    const-string v2, "\n\uc0c1\ud0dc: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "detail"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_6

    const-string v2, "Stopped by user"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v1, "\uc0ac\uc6a9\uc790\uac00 \uc911\uc9c0\ud588\uc2b5\ub2c8\ub2e4."

    :cond_5
    const-string v2, "\n\uc548\ub0b4: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    const-string v1, "completedRounds"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "\n\uc644\ub8cc \ud68c\ucc28: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\ud68c"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lez v5, :cond_10

    const-string v2, "\n\n\ucd5c\uadfc \uc774\ubca4\ud2b8"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v5, -0x8

    const/4 v3, 0x0

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    :goto_2
    if-ge v4, v5, :cond_10

    invoke-virtual {p2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_f

    const-string v3, "type"

    const-string v6, "event"

    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "ad_started"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    const-string v1, "\uad11\uace0 \uc2dc\uccad \uc2dc\uc791"

    goto :goto_3

    :cond_7
    const-string v3, "ad_external_package_waiting"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    const-string v1, "TeraBox \ud654\uba74 \ub300\uae30"

    goto :goto_3

    :cond_8
    const-string v3, "round_timeout_detected"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    const-string v1, "\ud68c\ucc28 \uc2dc\uac04 \ucd08\uacfc \uac10\uc9c0"

    goto :goto_3

    :cond_9
    const-string v3, "round_timeout_ad_left_open"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    const-string v1, "\uad11\uace0\uac00 \ub2eb\ud788\uc9c0 \uc54a\uc544 \uc911\ub2e8"

    goto :goto_3

    :cond_a
    const-string v3, "run_stopped"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b

    const-string v1, "\uc790\ub3d9 \uc2e4\ud589 \uc911\uc9c0"

    goto :goto_3

    :cond_b
    const-string v3, "run_cancelled"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c

    const-string v1, "\uc2e4\ud589 \ucde8\uc18c"

    goto :goto_3

    :cond_c
    const-string v3, "workflow_stage"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    const-string v1, "\uc790\ub3d9\ud654 \uc9c4\ud589 \ub2e8\uacc4"

    goto :goto_3

    :cond_d
    const-string v3, "progress_after"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e

    const-string v1, "\ubcf4\uc0c1 \uc9c4\ud589\ub3c4 \ud655\uc778"

    goto :goto_3

    :cond_e
    const-string v3, "_"

    const-string v6, " "

    invoke-virtual {v1, v3, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    :goto_3
    const-string v3, "\n\u2022 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "details"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_f

    const-string v3, "round"

    const/4 v6, 0x0

    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    if-lez v6, :cond_f

    const-string v3, " \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "\ud68c\ucc28"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_f
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_2

    :cond_10
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final g(Z)V
    .locals 4

    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/MainActivity;->b()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, La/g;->m(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "\uc811\uadfc\uc131 \uc11c\ube44\uc2a4\uac00 \uaebc\uc838 \uc788\uc2b5\ub2c8\ub2e4"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\ud14c\ub77c\ucac0\ucfe0\ub97c \ucf20 \ub4a4 \ub2e4\uc2dc \uc2e4\ud589\ud558\uc2ed\uc2dc\uc624."

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\ucde8\uc18c"

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, La/i;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, La/i;-><init>(Lcom/gajae/teraboxhelper/MainActivity;I)V

    const-string v1, "\uc124\uc815 \uc5f4\uae30"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v2, "com.dubox.drive"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-nez v0, :cond_2

    const-string v0, "\uc54c \uc218 \uc5c6\uc74c"
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "\uc124\uce58\ub418\uc9c0 \uc54a\uc74c"

    :cond_2
    :goto_0
    const-string v2, "3.12.1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "TeraBox \ubc84\uc804 \ubd88\uc77c\uce58"

    invoke-virtual {p1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v2, "3.12.1 \uc804\uc6a9\uc785\ub2c8\ub2e4. \uc124\uce58\ub41c \ubc84\uc804: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\ud655\uc778"

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :cond_3
    invoke-static {p0}, La/g;->resetAfterTerminal(Landroid/content/Context;)V

    invoke-static {p0, p1}, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->y(Landroid/content/Context;Z)V

    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/MainActivity;->d()V

    return-void
.end method

.method public final j(Ljava/lang/String;IZ)Landroid/widget/TextView;
    .locals 2

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p1, 0x44

    const/16 p2, 0x2a

    const/16 v1, 0x33

    invoke-static {p2, v1, p1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/gajae/teraboxhelper/MainActivity;->c(I)I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 p1, 0x1

    if-eqz p3, :cond_0

    sget-object p2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    return-object v0
.end method

.method public final navigateTo(I)V
    .locals 3

    invoke-virtual {p0, p1}, Lcom/gajae/teraboxhelper/MainActivity;->setNavigationSelection(I)V

    const-string v0, "mainScroll"

    invoke-virtual {p0, v0}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-nez p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const-string v0, "historyPage"

    invoke-virtual {p0, v0}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const-string v0, "settingsPage"

    invoke-virtual {p0, v0}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    const/4 v1, 0x0

    goto :goto_2

    :cond_2
    const/16 v1, 0x8

    :goto_2
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-static {p0, p1}, Lcom/gajae/teraboxhelper/Automation;->updateCtaBar(Ljava/lang/Object;I)V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 1

    move-object v0, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    # Apply the saved theme before any view is built, so the right colours are
    # picked up without a visible reload. A no-op when the choice is "system".
    invoke-static {v0}, Lcom/gajae/teraboxhelper/Automation;->applyThemeMode(Landroid/content/Context;)V

    new-instance p0, La/w;

    invoke-direct {p0, v0}, La/w;-><init>(Landroid/content/Context;)V

    iput-object p0, v0, Lcom/gajae/teraboxhelper/MainActivity;->g:La/w;

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/MainActivity;->b()Z

    move-result p0

    if-eqz p0, :cond_0

    const p0, 0x7f020001

    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/MainActivity;->buildMidnightDashboard()V

    :cond_0
    invoke-static {v0}, Lcom/gajae/teraboxhelper/License;->gate(Landroid/app/Activity;)Z

    return-void
.end method

.method public final onResume()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/MainActivity;->updateRewardProgress()V

    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/MainActivity;->updateAccountInfo()V

    # Fills the ring, the run-state pill, the timeline and the account rows.
    invoke-static {p0}, Lcom/gajae/teraboxhelper/Automation;->updateHome(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/MainActivity;->updateRunButton()V

    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/MainActivity;->b()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/gajae/teraboxhelper/MainActivity;->h:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/gajae/teraboxhelper/MainActivity;->d()V

    :cond_1
    :goto_0
    # Missed-schedule catch-up: a dead 01:11 (phone off, dropped alarm) books a
    # run 60s out unless today already produced. All guards live inside.
    invoke-static {p0}, Lcom/gajae/teraboxhelper/Automation;->catchMissedSchedule(Landroid/content/Context;)Z
    move-result v0
    return-void
.end method

.method public final resourceId(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public final scheduleRunButtonRefresh()V
    .locals 5

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v4, Lcom/gajae/teraboxhelper/RunButtonRefreshRunnable;

    invoke-direct {v4, p0}, Lcom/gajae/teraboxhelper/RunButtonRefreshRunnable;-><init>(Lcom/gajae/teraboxhelper/MainActivity;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v1, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final setNavigationSelection(I)V
    .locals 3

    const-string v0, "navHome"

    invoke-virtual {p0, v0}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-nez p1, :cond_0

    const v2, -0x657901

    goto :goto_0

    :cond_0
    const v2, -0x675d4c

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v0, "navHistory"

    invoke-virtual {p0, v0}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    const v2, -0x657901

    goto :goto_1

    :cond_1
    const v2, -0x675d4c

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v0, "navSettings"

    invoke-virtual {p0, v0}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    const v2, -0x657901

    goto :goto_2

    :cond_2
    const v2, -0x675d4c

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method public showHistory(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/gajae/teraboxhelper/MainActivity;->navigateTo(I)V

    return-void
.end method

.method public showHome(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/gajae/teraboxhelper/MainActivity;->navigateTo(I)V

    return-void
.end method

.method public showSettings(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/gajae/teraboxhelper/MainActivity;->navigateTo(I)V

    return-void
.end method

.method public final updateRewardProgress()V
    .locals 15

    const-string v0, "rewardProgressCurrent"

    invoke-virtual {p0, v0}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v1, :cond_c

    const-string v0, "rewardProgressTotal"

    invoke-virtual {p0, v0}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    if-eqz v2, :cond_c

    const-string v0, "rewardProgressSource"

    invoke-virtual {p0, v0}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-eqz v3, :cond_c

    const-string v0, "rewardProgressRemaining"

    invoke-virtual {p0, v0}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    if-eqz v4, :cond_c

    const-string v0, "rewardProgressBar"

    invoke-virtual {p0, v0}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ProgressBar;

    if-eqz v5, :cond_c

    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    const-string v7, "reward_progress"

    const-string v8, ""

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_2

    const-string v8, "events"

    const-string v9, "[]"

    invoke-interface {v6, v8, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :try_start_0
    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8, v9}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v9

    add-int/lit8 v9, v9, -0x1

    :goto_0
    if-ltz v9, :cond_b

    invoke-virtual {v8, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    if-eqz v10, :cond_1

    const-string v11, "type"

    const-string v12, ""

    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v14, "progress_before"

    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_0

    const-string v14, "progress_after"

    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1

    :cond_0
    const-string v14, "details"

    invoke-virtual {v10, v14}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    if-eqz v11, :cond_1

    const-string v12, "progress"

    const-string v14, ""

    invoke-virtual {v11, v12, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    sget-object v13, La/t;->l:Ljava/util/regex/Pattern;

    invoke-virtual {v13, v12}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v13

    invoke-virtual {v13}, Ljava/util/regex/Matcher;->find()Z

    move-result v14

    if-eqz v14, :cond_1

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v12, 0x1

    invoke-virtual {v13, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "/"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const/4 v12, 0x2

    invoke-virtual {v13, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v12, "timestampMs"

    const-wide/16 v13, -0x1

    invoke-virtual {v10, v12, v13, v14}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    const-string v11, "reward_progress"

    invoke-interface {v10, v11, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    const-string v11, "reward_progress_at"

    invoke-interface {v10, v11, v13, v14}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    invoke-interface {v10}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    :cond_1
    add-int/lit8 v9, v9, -0x1

    goto :goto_0

    :cond_2
    :goto_1
    const-string v8, "reward_progress_at"

    const-wide/16 v9, -0x1

    invoke-interface {v6, v8, v9, v10}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmp-long v8, v9, v11

    if-lez v8, :cond_b

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sub-long/2addr v11, v9

    const-wide/32 v13, 0x5265c00

    cmp-long v8, v11, v13

    if-lez v8, :cond_3

    goto/16 :goto_4

    :cond_3
    sget-object v8, La/t;->l:Ljava/util/regex/Pattern;

    invoke-virtual {v8, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    if-eqz v9, :cond_b

    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    const/4 v10, 0x2

    invoke-virtual {v8, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    if-lez v10, :cond_b

    const/16 v11, 0xc8

    if-ne v10, v11, :cond_4

    goto :goto_3

    :cond_4
    const/4 v11, 0x5

    if-ne v10, v11, :cond_5

    const/4 v11, 0x0

    goto :goto_2

    :cond_5
    const/16 v11, 0xa

    if-ne v10, v11, :cond_6

    const/4 v11, 0x5

    goto :goto_2

    :cond_6
    const/16 v11, 0xf

    if-ne v10, v11, :cond_7

    const/16 v11, 0xf

    goto :goto_2

    :cond_7
    const/16 v11, 0x46

    if-ne v10, v11, :cond_8

    const/16 v11, 0x1e

    goto :goto_2

    :cond_8
    const/16 v11, 0x64

    if-ne v10, v11, :cond_9

    const/16 v11, 0x64

    :goto_2
    add-int/2addr v9, v11

    const/16 v10, 0xc8

    :cond_9
    :goto_3
    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "/ "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v11, "TeraBox\uc5d0\uc11c \ud655\uc778\ud55c \uc9c4\ud589\ub3c4"

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v5, v10}, Landroid/widget/ProgressBar;->setMax(I)V

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v11

    invoke-virtual {v5, v11}, Landroid/widget/ProgressBar;->setProgress(I)V

    if-lt v9, v10, :cond_a

    const-string v11, "\ubcf4\uc0c1 \uc9c4\ud589 \uc644\ub8cc"

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5

    :cond_a
    sub-int v11, v10, v9

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "\uc804\uccb4 \ubaa9\ud45c\uae4c\uc9c0 "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "\ud68c"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5

    :cond_b
    :goto_4
    const-string v7, "\u2014"

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v7, "/ \u2014"

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v7, "TeraBox \uc9c4\ud589\ub3c4 \ud655\uc778 \uc804"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v7, "\ub2e4\uc74c \ubcf4\uc0c1\uae4c\uc9c0 \u2014"

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v7, 0x64

    invoke-virtual {v5, v7}, Landroid/widget/ProgressBar;->setMax(I)V

    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_c
    :goto_5
    return-void

    :catch_0
    goto :goto_4
.end method

.method public final updateAccountInfo()V
    .locals 9

    # Shows which TeraBox account the runs are hitting. The Gold balance is used
    # as the marker because the helper already reads it every round (it rides
    # along in progress_before) and it differs sharply between accounts, so no
    # extra screen has to be opened to collect it.
    const-string v0, "accountInfo"

    invoke-virtual {p0, v0}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v1, :account_done

    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "events"

    const-string v4, "[]"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :try_start_account
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_account

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    :account_loop
    if-ltz v5, :account_unknown

    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :account_next

    const-string v7, "details"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :account_next

    const-string v7, "gold"

    const-string v8, ""

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :account_next

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\uacc4\uc815 Gold "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :account_done

    :account_next
    add-int/lit8 v5, v5, -0x1

    goto :account_loop

    :account_unknown
    const-string v0, "\uacc4\uc815 \u2014"

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :account_done
    return-void

    :catch_account
    goto :account_unknown

    .catch Lorg/json/JSONException; {:try_start_account .. :try_end_account} :catch_account
.end method

.method public final updateRunButton()V
    .locals 5

    const-string v0, "startRun"

    invoke-virtual {p0, v0}, Lcom/gajae/teraboxhelper/MainActivity;->findViewByName(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    if-eqz v1, :cond_2

    invoke-static {p0}, La/g;->s(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "run_requested"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    const-string v3, "active_run_remaining"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-lez v3, :cond_1

    :goto_0
    const-string v2, "\u25a0  \uc2dc\uccad \uc911\uc9c0"

    goto :goto_1

    :cond_1
    const-string v2, "\u25b6  \uc2dc\uccad \uc2dc\uc791"

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {p0, v1}, Lcom/gajae/teraboxhelper/MainActivity;->applyMidnight(Landroid/content/Context;Landroid/view/View;)V

    :cond_2
    return-void
.end method
