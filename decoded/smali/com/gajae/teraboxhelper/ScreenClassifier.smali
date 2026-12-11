.class final Lcom/gajae/teraboxhelper/ScreenClassifier;
.super Ljava/lang/Object;
.source "ScreenClassifier.java"


# static fields
.field private static final HOST_PACKAGE:Ljava/lang/String; = "com.dubox.drive"

.field private static final SELF_PACKAGE:Ljava/lang/String; = "com.gajae.teraboxhelper"

.field static final STOP_DEAD_WEBVIEW:Ljava/lang/String; = "dead_webview"

.field static final STOP_FOREIGN_APP:Ljava/lang/String; = "foreign_app"

.field static final STOP_GOLD_CENTRE:Ljava/lang/String; = "gold_centre"

.field static final STOP_HOST_LOADING:Ljava/lang/String; = "host_loading"

.field static final STOP_REWARD_PANEL:Ljava/lang/String; = "reward_panel"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blankWebView(Ljava/util/List;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_a

    .line 160
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0xe

    if-le v1, v2, :cond_0

    goto/16 :goto_3

    .line 162
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v1, v0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-eqz v2, :cond_1

    .line 163
    iget-boolean v3, v2, La/A;->h:Z

    if-nez v3, :cond_2

    goto :goto_0

    .line 164
    :cond_2
    iget-boolean v3, v2, La/A;->f:Z

    if-eqz v3, :cond_3

    return v0

    .line 165
    :cond_3
    iget-object v3, v2, La/A;->c:Ljava/lang/String;

    const-string v4, ""

    if-nez v3, :cond_4

    move-object v3, v4

    goto :goto_1

    :cond_4
    iget-object v3, v2, La/A;->c:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 166
    :goto_1
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    return v0

    .line 167
    :cond_5
    invoke-static {v2}, Lcom/gajae/teraboxhelper/ScreenClassifier;->label(La/A;)Ljava/lang/String;

    move-result-object v3

    .line 168
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6

    return v0

    .line 169
    :cond_6
    iget-object v3, v2, La/A;->b:Ljava/lang/String;

    if-nez v3, :cond_7

    goto :goto_2

    :cond_7
    iget-object v4, v2, La/A;->b:Ljava/lang/String;

    .line 170
    :goto_2
    const-string v2, "WebView"

    invoke-virtual {v4, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    const/4 v1, 0x1

    goto :goto_0

    .line 171
    :cond_8
    const-string v2, "android.widget."

    invoke-virtual {v4, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "android.view."

    .line 172
    invoke-virtual {v4, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "android.webkit."

    .line 173
    invoke-virtual {v4, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    return v0

    :cond_9
    return v1

    :cond_a
    :goto_3
    return v0
.end method

.method static bonusBagStopReason(Ljava/util/List;Z)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;Z)",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_a

    .line 223
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 227
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-eqz v2, :cond_1

    .line 228
    iget-boolean v3, v2, La/A;->h:Z

    if-nez v3, :cond_2

    goto :goto_0

    .line 231
    :cond_2
    iget-object v2, v2, La/A;->a:Ljava/lang/String;

    if-eqz v2, :cond_3

    .line 237
    const-string v3, "com.gajae.teraboxhelper"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_0

    .line 240
    :cond_3
    const-string v3, "com.dubox.drive"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 241
    const-string p0, "foreign_app"

    return-object p0

    .line 244
    :cond_4
    invoke-static {p0}, Lcom/gajae/teraboxhelper/ScreenClassifier;->goldCentreCheckIn(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 245
    const-string p0, "gold_centre"

    return-object p0

    .line 247
    :cond_5
    invoke-static {p0}, Lcom/gajae/teraboxhelper/ScreenClassifier;->rewardPanelFlags(Ljava/util/List;)I

    move-result v1

    const/4 v2, 0x3

    and-int/2addr v1, v2

    if-ne v1, v2, :cond_6

    .line 248
    const-string p0, "reward_panel"

    return-object p0

    .line 259
    :cond_6
    invoke-static {p0}, Lcom/gajae/teraboxhelper/ScreenClassifier;->blankWebView(Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_9

    invoke-static {p0}, Lcom/gajae/teraboxhelper/ScreenClassifier;->untaggedSurface(Ljava/util/List;)Z

    move-result p0

    if-eqz p0, :cond_7

    goto :goto_1

    :cond_7
    if-eqz p1, :cond_8

    .line 263
    const-string p0, "host_loading"

    return-object p0

    :cond_8
    return-object v0

    .line 260
    :cond_9
    :goto_1
    const-string p0, "dead_webview"

    return-object p0

    :cond_a
    :goto_2
    return-object v0
.end method

.method static giftCardFallbackReady(JIZZ)Z
    .locals 0

    if-eqz p3, :cond_0

    if-nez p4, :cond_0

    const-wide/16 p3, 0x1f40

    cmp-long p0, p0, p3

    if-ltz p0, :cond_0

    const/4 p0, 0x2

    if-lt p2, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static goldCentreCheckIn(Ljava/util/List;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    .line 66
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 69
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v1, v0

    move v2, v1

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_1

    .line 70
    iget-boolean v5, v3, La/A;->h:Z

    if-nez v5, :cond_2

    goto :goto_0

    .line 71
    :cond_2
    invoke-static {v3}, Lcom/gajae/teraboxhelper/ScreenClassifier;->label(La/A;)Ljava/lang/String;

    move-result-object v3

    .line 72
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_0

    .line 73
    :cond_3
    const-string v5, "\ucd9c\uc11d\uccb4\ud06c"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    move v1, v4

    .line 74
    :cond_4
    const-string v5, "\uc77c\uc77c \ud61c\ud0dd"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "\uc601\uc0c1\uc744 \uc2dc\uccad\ud558\uc2dc\uba74"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_5
    move v2, v4

    goto :goto_0

    :cond_6
    if-eqz v1, :cond_7

    if-nez v2, :cond_7

    move v0, v4

    :cond_7
    :goto_1
    return v0
.end method

.method static hostLoadingDialog(Ljava/util/List;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_9

    .line 42
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 45
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v1, v0

    move v2, v1

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_1

    .line 46
    iget-boolean v5, v3, La/A;->h:Z

    if-nez v5, :cond_2

    goto :goto_0

    .line 47
    :cond_2
    iget-object v5, v3, La/A;->c:Ljava/lang/String;

    if-eqz v5, :cond_4

    iget-object v5, v3, La/A;->c:Ljava/lang/String;

    const-string v6, "tt_full_reward_video_loading"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    iget-object v5, v3, La/A;->c:Ljava/lang/String;

    const-string v6, "tt_loading_progressbar"

    .line 48
    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    iget-object v5, v3, La/A;->c:Ljava/lang/String;

    const-string v6, "tt_loading_icon"

    .line 49
    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    :cond_3
    move v2, v4

    .line 50
    :cond_4
    const-string v5, "com.dubox.drive"

    iget-object v6, v3, La/A;->a:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    return v0

    .line 51
    :cond_5
    iget-object v5, v3, La/A;->d:Ljava/lang/String;

    invoke-static {v5}, Lcom/gajae/teraboxhelper/ScreenClassifier;->loadingLabel(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_6

    iget-object v3, v3, La/A;->e:Ljava/lang/String;

    invoke-static {v3}, Lcom/gajae/teraboxhelper/ScreenClassifier;->loadingLabel(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_6
    move v1, v4

    goto :goto_0

    :cond_7
    if-nez v1, :cond_8

    if-eqz v2, :cond_9

    :cond_8
    move v0, v4

    :cond_9
    :goto_1
    return v0
.end method

.method private static label(La/A;)Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, La/A;->d:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, La/A;->d:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, La/A;->d:Ljava/lang/String;

    return-object p0

    .line 25
    :cond_0
    iget-object v0, p0, La/A;->e:Ljava/lang/String;

    if-nez v0, :cond_1

    const-string p0, ""

    goto :goto_0

    :cond_1
    iget-object p0, p0, La/A;->e:Ljava/lang/String;

    :goto_0
    return-object p0
.end method

.method private static loadingLabel(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 58
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 59
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x20

    if-le v1, v2, :cond_1

    goto :goto_0

    .line 60
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 61
    const-string v2, "\ub85c\ub529\uc911"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "\ub85c\ub529 \uc911"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    const-string p0, "loading"

    .line 62
    invoke-virtual {v1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    const/4 v0, 0x1

    :cond_3
    :goto_0
    return v0
.end method

.method static noCloseAdSurface(Ljava/util/List;II)Z
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;II)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_9

    .line 184
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x18

    if-le v1, v2, :cond_0

    goto/16 :goto_3

    :cond_0
    if-lez p1, :cond_9

    if-gtz p2, :cond_1

    goto/16 :goto_3

    .line 187
    :cond_1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x1

    move v2, v1

    :cond_2
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_2

    .line 188
    iget-boolean v4, v3, La/A;->h:Z

    if-nez v4, :cond_3

    goto :goto_0

    .line 189
    :cond_3
    iget-object v4, v3, La/A;->c:Ljava/lang/String;

    if-nez v4, :cond_4

    const-string v4, ""

    goto :goto_1

    :cond_4
    iget-object v4, v3, La/A;->c:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 190
    :goto_1
    invoke-static {v3}, Lcom/gajae/teraboxhelper/ScreenClassifier;->label(La/A;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    .line 191
    const-string v6, "close"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, "skip"

    invoke-virtual {v4, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_7

    const-string v8, "dismiss"

    invoke-virtual {v4, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_7

    const-string v8, "tt_video_ad_close"

    .line 192
    invoke-virtual {v4, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7

    .line 193
    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, "\ub2eb\uae30"

    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, "\uac74\ub108\ub6f0\uae30"

    .line 194
    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_2

    .line 195
    :cond_5
    iget v4, v3, La/A;->k:I

    iget v5, v3, La/A;->i:I

    sub-int/2addr v4, v5

    .line 196
    iget v5, v3, La/A;->l:I

    iget v3, v3, La/A;->j:I

    sub-int/2addr v5, v3

    mul-int/lit8 v3, p1, 0x5a

    .line 197
    div-int/lit8 v3, v3, 0x64

    if-lt v4, v3, :cond_6

    mul-int/lit8 v3, p2, 0x5a

    div-int/lit8 v3, v3, 0x64

    if-ge v5, v3, :cond_2

    :cond_6
    move v2, v0

    goto :goto_0

    :cond_7
    :goto_2
    return v0

    :cond_8
    xor-int/lit8 p0, v2, 0x1

    return p0

    :cond_9
    :goto_3
    return v0
.end method

.method static pangleLoading(Ljava/util/List;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 29
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 30
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_1

    .line 31
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    if-nez v2, :cond_2

    goto :goto_0

    .line 32
    :cond_2
    iget-object v1, v1, La/A;->c:Ljava/lang/String;

    .line 33
    const-string v2, "tt_full_reward_video_loading"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "tt_loading_progressbar"

    .line 34
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "tt_loading_icon"

    .line 35
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "tt_loading_appname"

    .line 36
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_3
    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_1
    return v0
.end method

.method static rewardConfirmed(Ljava/util/List;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    .line 134
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 137
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v1, v0

    move v2, v1

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La/A;

    if-eqz v3, :cond_1

    .line 138
    iget-boolean v4, v3, La/A;->h:Z

    if-eqz v4, :cond_1

    iget-object v4, v3, La/A;->c:Ljava/lang/String;

    if-nez v4, :cond_2

    goto :goto_0

    .line 139
    :cond_2
    iget-object v4, v3, La/A;->c:Ljava/lang/String;

    const-string v5, "/tv_get_success"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_3

    move v1, v5

    goto :goto_1

    .line 140
    :cond_3
    iget-object v3, v3, La/A;->c:Ljava/lang/String;

    const-string v4, "/tv_gold_count"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    move v2, v5

    :cond_4
    :goto_1
    if-eqz v1, :cond_1

    if-eqz v2, :cond_1

    return v5

    :cond_5
    :goto_2
    return v0
.end method

.method static rewardPanelFlags(Ljava/util/List;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 85
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 86
    instance-of v2, v1, La/A;

    if-nez v2, :cond_2

    goto :goto_0

    .line 87
    :cond_2
    check-cast v1, La/A;

    .line 88
    iget-boolean v2, v1, La/A;->h:Z

    if-eqz v2, :cond_1

    const-string v2, "com.dubox.drive"

    iget-object v3, v1, La/A;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    if-nez v2, :cond_3

    goto :goto_0

    .line 89
    :cond_3
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    const-string v3, "/tv_get_success"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    or-int/lit8 v0, v0, 0x1

    .line 90
    :cond_4
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    const-string v3, "/tv_gold_count"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    or-int/lit8 v0, v0, 0x2

    .line 91
    :cond_5
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    const-string v3, "/fl_continue"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-boolean v1, v1, La/A;->f:Z

    if-eqz v1, :cond_6

    const/16 v1, 0xc

    goto :goto_1

    :cond_6
    const/4 v1, 0x4

    :goto_1
    or-int/2addr v0, v1

    goto :goto_0

    :cond_7
    return v0
.end method

.method static safeGiftCardFallbackVisible(Ljava/util/List;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 114
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_1

    .line 115
    iget-boolean v2, v1, La/A;->h:Z

    if-eqz v2, :cond_1

    iget-boolean v2, v1, La/A;->g:Z

    if-eqz v2, :cond_1

    const-string v2, "com.dubox.drive"

    iget-object v3, v1, La/A;->a:Ljava/lang/String;

    .line 116
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    .line 117
    :cond_2
    invoke-static {v1}, Lcom/gajae/teraboxhelper/ScreenClassifier;->label(La/A;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 118
    const-string v3, "\uae30\ud504\ud2b8\uce74\ub4dc"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "gift card"

    .line 119
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "gold \uc13c\ud130"

    .line 120
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 121
    :cond_3
    invoke-virtual {v1}, La/A;->a()I

    move-result p0

    if-lez p0, :cond_4

    invoke-virtual {v1}, La/A;->b()I

    move-result p0

    if-lez p0, :cond_4

    const/4 v0, 0x1

    :cond_4
    return v0
.end method

.method static skipHomeBonusBagSearch(Ljava/util/List;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    .line 102
    invoke-static {p0}, Lcom/gajae/teraboxhelper/ScreenClassifier;->rewardPanelFlags(Ljava/util/List;)I

    move-result v0

    const/4 v1, 0x3

    and-int/2addr v0, v1

    if-eq v0, v1, :cond_1

    invoke-static {p0}, Lcom/gajae/teraboxhelper/ScreenClassifier;->goldCentreCheckIn(Ljava/util/List;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static untaggedSurface(Ljava/util/List;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    .line 147
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 149
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v1, v0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-eqz v2, :cond_1

    .line 150
    iget-boolean v3, v2, La/A;->h:Z

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    .line 152
    iget-boolean v3, v2, La/A;->f:Z

    if-eqz v3, :cond_3

    return v0

    .line 153
    :cond_3
    iget-object v3, v2, La/A;->c:Ljava/lang/String;

    if-nez v3, :cond_4

    const-string v2, ""

    goto :goto_1

    :cond_4
    iget-object v2, v2, La/A;->c:Ljava/lang/String;

    .line 154
    :goto_1
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    return v0

    :cond_5
    if-lez v1, :cond_6

    const/4 v0, 0x1

    :cond_6
    :goto_2
    return v0
.end method
