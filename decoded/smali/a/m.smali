.class public abstract La/m;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final A:Ljava/util/regex/Pattern;

.field public static final a:[Ljava/lang/String;

.field public static final b:[Ljava/lang/String;

.field public static final c:[Ljava/lang/String;

.field public static final d:[Ljava/lang/String;

.field public static final e:[Ljava/lang/String;

.field public static final f:[Ljava/lang/String;

.field public static final g:[Ljava/lang/String;

.field public static final h:[Ljava/lang/String;

.field public static final i:[Ljava/lang/String;

.field public static final j:[Ljava/lang/String;

.field public static final k:[Ljava/lang/String;

.field public static final l:[Ljava/lang/String;

.field public static final m:[Ljava/lang/String;

.field public static final n:[Ljava/lang/String;

.field public static final o:[Ljava/lang/String;

.field public static final p:[Ljava/lang/String;

.field public static final q:[Ljava/lang/String;

.field public static final r:Ljava/util/regex/Pattern;

.field public static final s:[Ljava/lang/String;

.field public static final t:[Ljava/lang/String;

.field public static final u:[Ljava/lang/String;

.field public static final v:[Ljava/lang/String;

.field public static final w:[Ljava/lang/String;

.field public static final x:[Ljava/lang/String;

.field public static final y:[Ljava/lang/String;

.field public static final z:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 35

    const-string v0, "watch"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, La/m;->a:[Ljava/lang/String;

    const-string v1, "\uc2dc\uccad"

    const-string v2, "\u89c2\u770b"

    const-string v3, "\uad11\uace0 \ubcf4\uae30"

    const-string v4, "\uc601\uc0c1 \uc2dc\uccad"

    filled-new-array {v0, v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->b:[Ljava/lang/String;

    const-string v0, "watch_process"

    const-string v1, "watch_progress"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->c:[Ljava/lang/String;

    const-string v0, "gold_count"

    const-string v1, "tv_gold_count"

    const-string v2, "my_gold_num"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->d:[Ljava/lang/String;

    const-string v0, "\uace8\ub4dc"

    const-string v1, "\u91d1\u5e01"

    const-string v2, "gold"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->e:[Ljava/lang/String;

    const-string v0, "claim"

    const-string v1, "receive"

    const-string v2, "tv_get_success"

    const-string v3, "fl_continue"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->f:[Ljava/lang/String;

    const-string v8, "\uacc4\uc18d"

    const-string v9, "\u9886\u53d6"

    const-string v1, "claim"

    const-string v2, "collect"

    const-string v3, "receive"

    const-string v4, "get reward"

    const-string v5, "continue"

    const-string v6, "\ubc1b\uae30"

    const-string v7, "\uc218\ub839"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->g:[Ljava/lang/String;

    const-string v0, "gold \uc13c\ud130"

    const-string v1, "gift card"

    const-string v2, "\uae30\ud504\ud2b8\uce74\ub4dc"

    # Order is priority: La/m;->f() and La/m;->h() keep the LOWEST array index
    # when several labels match.
    #
    # 2026-12-08: the "gift card" entries were REMOVED from this list. Measured
    # live on the Motorola Edge 30 by tapping each entry and reading the resulting
    # window:
    #
    #   기프트카드 -> com.dubox.drive.module.sharelink.ChainVerifyActivity
    #                 ("클릭하여 인증 완료" / "건너뛰기")   <- NOT the benefits page
    #   Gold 센터  -> the daily-benefits page (동영상 시청 / Claimed tier rows)
    #
    # The earlier comment claimed the gift-card tap reached the benefits page and
    # that the following benefit_entry_not_visible lines were only a chest-anchor
    # mismatch. That held for an older build; this one routes the tap to the share
    # link verifier, so every round opened the wrong page:
    #
    #   12:32:28  bonus_bag_search_timeout {"elapsedMs":12369}
    #   12:32:28  web_benefit_entry_tapped {"label":"기프트카드"}
    #   12:32:30  benefit_entry_not_visible {"step":1,
    #              "windowClass":"com.dubox.drive.ui.MainActivity"}
    #
    # "gold 센터" is the entry that actually reaches the page, so it is now the only
    # candidate. The gift-card label is dropped rather than kept as a fallback that
    # can never be right; v1/v2 stay defined so the DEX field layout is unchanged.
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->h:[Ljava/lang/String;

    const-string v5, "\ucde8\uc18c"

    const-string v6, "\ub2eb\uae30"

    const-string v1, "\ud3ec\uae30\ud558\uae30"

    const-string v2, "\ub098\uc911\uc5d0"

    const-string v3, "\ub2e4\uc74c\uc5d0"

    const-string v4, "\ub2e4\uc74c\uc5d0 \ud558\uae30"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->i:[Ljava/lang/String;

    const-string v0, "close"

    const-string v1, "dialog_close"

    const-string v2, "iv_close"

    const-string v3, "ivClose"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v4

    sput-object v4, La/m;->j:[Ljava/lang/String;

    filled-new-array {v3, v2, v0, v1}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, La/m;->k:[Ljava/lang/String;

    const-string v15, "no thanks"

    const-string v16, "\uad1c\ucc2e\uc544\uc694"

    const-string v2, "close"

    const-string v3, "\ub2eb\uae30"

    const-string v4, "skip"

    const-string v5, "\uac74\ub108\ub6f0\uae30"

    const-string v6, "dismiss"

    const-string v7, "\u2715"

    const-string v8, "\u00d7"

    const-string v9, "\u2716"

    const-string v10, "\u5173\u95ed"

    const-string v11, "\u8df3\u8fc7"

    const-string v12, "close ad"

    const-string v13, "\uad11\uace0 \ub2eb\uae30"

    const-string v14, "skip ad"

    filled-new-array/range {v2 .. v16}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, La/m;->l:[Ljava/lang/String;

    const-string v1, "dismiss"

    const-string v2, "exit"

    const-string v3, "skip"

    filled-new-array {v0, v3, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->m:[Ljava/lang/String;

    const-string v0, "closed_caption"

    const-string v1, "skip_offer"

    const-string v2, "closeup"

    const-string v3, "disclose"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->n:[Ljava/lang/String;

    const-string v29, "\ubc29\ubb38"

    const-string v30, "visit"

    # TeraBox navigation controls are not ad close buttons. Keep them out of
    # both the generic close fallback and the app-open ad close scan.
    const-string v31, "rb_trans_btn"
    const-string v32, "file_list_title_right_one"
    const-string v33, "file_list_title_back"
    const-string v34, "edit_right_button"

    const-string v1, "\uc5f4\uae30"

    const-string v2, "install"

    const-string v3, "\uc124\uce58"

    const-string v4, "\ub2e4\uc6b4\ub85c\ub4dc"

    const-string v5, "download"

    const-string v6, "\uc9c0\uae08 \uc1fc\ud551"

    const-string v7, "shop"

    const-string v8, "\uad6c\ub9e4"

    const-string v9, "purchase"

    const-string v10, "privacy"

    const-string v11, "\ud53c\ub4dc\ubc31"

    const-string v12, "feedback"

    const-string v13, "report"

    const-string v14, "\uc2e0\uace0"

    const-string v15, "\uc790\uc138\ud788"

    const-string v16, "\ub354\ubcf4\uae30"

    const-string v17, "learn"

    const-string v18, "\ubb34\ub8cc"

    const-string v19, "\u043f\u043e\u043b\u0443\u0447\u0438\u0442\u044c"

    const-string v20, "\ud83d\udd0a"

    const-string v21, "\ud83d\udd08"

    const-string v22, "\ud83d\udd07"

    const-string v23, "sound"

    const-string v24, "volume"

    const-string v25, "mute"

    const-string v26, "\uc74c\uc18c\uac70"

    const-string v27, "play now"

    const-string v28, "\uc9c0\uae08 \ud50c\ub808\uc774"

    filled-new-array/range {v1 .. v34}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->o:[Ljava/lang/String;

    const-string v0, "com.samsung.android.cellbroadcastreceiver"

    const-string v1, "android"

    const-string v2, "com.google.android.cellbroadcastreceiver"

    const-string v3, "com.android.cellbroadcastreceiver"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->p:[Ljava/lang/String;

    const-string v9, "later"

    const-string v10, "\uc54c\uaca0\uc2b5\ub2c8\ub2e4"

    const-string v1, "\ud655\uc778"

    const-string v2, "ok"

    const-string v3, "\ub2eb\uae30"

    const-string v4, "close"

    const-string v5, "dismiss"

    const-string v6, "\ucde8\uc18c"

    const-string v7, "cancel"

    const-string v8, "\ub098\uc911\uc5d0"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->q:[Ljava/lang/String;

    const-string v0, "\\(\\s*\\d+\\s*/\\s*\\d+\\s*\\)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, La/m;->r:Ljava/util/regex/Pattern;

    const-string v0, "mbridge_video_common_alertview_titleview"

    const-string v1, "mbridge_video_common_alertview_contentview"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->s:[Ljava/lang/String;

    const-string v9, "\ubcf4\uc0c1\uc744 \ubc1b\uc744 \uc218 \uc5c6"

    const-string v10, "\ubcf4\uc0c1\uc774 \uc9c0\uae09\ub418\uc9c0"

    const-string v1, "not be rewarded"

    const-string v2, "will not get your reward"

    const-string v3, "will not receive the reward"

    const-string v4, "lose your reward"

    const-string v5, "watch the entire video to claim your reward"

    const-string v6, "finish playing to get rewards"

    const-string v7, "\uc804\uccb4 \ub3d9\uc601\uc0c1\uc744 \uc2dc\uccad\ud558\uace0 \ub9ac\uc6cc\ub4dc\ub97c \ubc1b\uc73c\uc138\uc694"

    const-string v8, "\ub9ac\uc6cc\ub4dc\ub294 \uac8c\uc784 \ud50c\ub808\uc774 \uc774\ud6c4\uc5d0 \uc9c0\uae09\ub429\ub2c8\ub2e4"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->t:[Ljava/lang/String;

    const-string v0, "\ubcf4\uc0c1"

    const-string v1, "\ub9ac\uc6cc\ub4dc"

    const-string v2, "reward"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->u:[Ljava/lang/String;

    const-string v10, "\ud3ec\uae30"

    const-string v11, "\uac74\ub108"

    const-string v1, "close"

    const-string v2, "closing"

    const-string v3, "exit"

    const-string v4, "quit"

    const-string v5, "skip"

    const-string v6, "leave"

    const-string v7, "\ub2eb"

    const-string v8, "\uc885\ub8cc"

    const-string v9, "\ub098\uac00"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->v:[Ljava/lang/String;

    const-string v0, "tt_positive"

    const-string v1, "tt_video_traffic_continue_play_btn"

    const-string v2, "mbridge_video_common_alertview_cancel_button"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->w:[Ljava/lang/String;

    const-string v16, "\u7ee7\u7eed"

    const-string v17, "\u7ee7\u7eed\u89c2\u770b"

    const-string v1, "continue"

    const-string v2, "continue watching"

    const-string v3, "continue playing"

    const-string v4, "keep watching"

    const-string v5, "resume"

    const-string v6, "watch again"

    const-string v7, "\uacc4\uc18d"

    const-string v8, "\uacc4\uc18d\ud558\ub2e4"

    const-string v9, "\uacc4\uc18d \ubcf4\uae30"

    const-string v10, "\uacc4\uc18d \uc2dc\uccad"

    const-string v11, "\uc601\uc0c1 \uacc4\uc18d \ubcf4\uae30"

    const-string v12, "\ub2e4\uc2dc \uc2dc\uc791"

    const-string v13, "\uc774\uc5b4\ubcf4\uae30"

    const-string v14, "\ucde8\uc18c"

    const-string v15, "cancel"

    filled-new-array/range {v1 .. v17}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->x:[Ljava/lang/String;

    const-string v0, "mbridge_video_common_alertview_confirm_button"

    const-string v1, "tt_negtive"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->y:[Ljava/lang/String;

    const-string v19, "\u5173\u95ed"

    const-string v20, "\u9000\u51fa"

    const-string v1, "close it"

    const-string v2, "close"

    const-string v3, "close ad"

    const-string v4, "close video"

    const-string v5, "leave"

    const-string v6, "exit"

    const-string v7, "quit"

    const-string v8, "give up"

    const-string v9, "skip"

    const-string v10, "\ub2eb\uae30"

    const-string v11, "\ub2eb\uc2b5\ub2c8\ub2e4"

    const-string v12, "\ub098\uac00\uae30"

    const-string v13, "\uc885\ub8cc"

    const-string v14, "\ud3ec\uae30"

    const-string v15, "\ud3ec\uae30\ud558\uae30"

    const-string v16, "\uac74\ub108\ub6f0\uae30"

    const-string v17, "\ud655\uc778"

    const-string v18, "ok"

    filled-new-array/range {v1 .. v20}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/m;->z:[Ljava/lang/String;

    const-string v0, "\\d+\\s*(s\\b|sec|second|\ucd08)"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, La/m;->A:Ljava/util/regex/Pattern;

    return-void
.end method

.method public static a(La/A;La/A;)I
    .locals 2

    iget v0, p0, La/A;->j:I

    iget v1, p1, La/A;->j:I

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    :cond_0
    iget v0, p0, La/A;->i:I

    iget v1, p1, La/A;->i:I

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_1

    return v0

    :cond_1
    iget v0, p0, La/A;->l:I

    iget v1, p1, La/A;->l:I

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_2

    return v0

    :cond_2
    iget p0, p0, La/A;->k:I

    iget p1, p1, La/A;->k:I

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public static b(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 4

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    invoke-static {v3}, La/m;->p(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static c(La/A;[Ljava/lang/String;)I
    .locals 4

    iget-object v0, p0, La/A;->d:Ljava/lang/String;

    invoke-static {v0}, La/m;->p(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, La/A;->e:Ljava/lang/String;

    invoke-static {p0}, La/m;->p(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_2

    aget-object v2, p1, v1

    invoke-static {v2}, La/m;->p(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v1

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method public static d(Ljava/util/List;La/d;)La/A;
    .locals 11

    const/4 v0, 0x0

    if-eqz p0, :cond_15

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_6

    :cond_0
    const/4 v1, 0x1

    if-nez p1, :cond_2

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v3, v1

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/A;

    if-eqz v4, :cond_1

    iget v4, v4, La/A;->k:I

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    goto :goto_0

    :cond_2
    iget v3, p1, La/d;->e:I

    :cond_3
    if-nez p1, :cond_5

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-eqz v2, :cond_4

    iget v2, v2, La/A;->l:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_1

    :cond_5
    iget v1, p1, La/d;->f:I

    :cond_6
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move-object p1, v0

    move-object v2, p1

    :cond_7
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_12

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La/A;

    if-eqz v4, :cond_7

    # Only clickable nodes can close an ad. Pangle renders the real X as a
    # clickable tt_video_ad_close_layout parent and a non-clickable image
    # inside it; the fallback used to spend its two attempts on that child.
    iget-boolean v5, v4, La/A;->f:Z

    if-eqz v5, :cond_7

    iget-boolean v5, v4, La/A;->g:Z

    if-eqz v5, :cond_7

    iget-boolean v5, v4, La/A;->h:Z

    if-eqz v5, :cond_7

    sget-object v5, La/m;->o:[Ljava/lang/String;

    invoke-static {v4, v5}, La/m;->o(La/A;[Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :cond_8

    goto :goto_2

    :cond_8
    invoke-virtual {v4}, La/A;->e()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, La/m;->p(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    const v7, 0x3e19999a    # 0.15f

    if-eqz v6, :cond_9

    goto :goto_5

    :cond_9
    sget-object v6, La/m;->n:[Ljava/lang/String;

    const/4 v8, 0x0

    move v9, v8

    :goto_3
    const/4 v10, 0x4

    if-ge v9, v10, :cond_b

    aget-object v10, v6, v9

    invoke-virtual {v5, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_a

    goto :goto_5

    :cond_a
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    :cond_b
    sget-object v6, La/m;->m:[Ljava/lang/String;

    :goto_4
    if-ge v8, v10, :cond_d

    aget-object v9, v6, v8

    invoke-virtual {v5, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_c

    invoke-static {v4, v3, v1, v7}, La/m;->n(La/A;IIF)Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-virtual {v4}, La/A;->b()I

    move-result v5

    int-to-float v5, v5

    int-to-float v6, v1

    const v7, 0x3ecccccd    # 0.4f

    mul-float/2addr v6, v7

    cmpg-float v5, v5, v6

    if-gtz v5, :cond_7

    invoke-static {v4, v0, v3}, La/m;->i(La/A;La/A;I)Z

    move-result v5

    if-eqz v5, :cond_7

    move-object v0, v4

    goto :goto_2

    :cond_c
    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    :cond_d
    :goto_5
    invoke-static {v4}, La/m;->g(La/A;)Z

    move-result v5

    if-nez v5, :cond_e

    goto :goto_2

    :cond_e
    sget-object v5, La/m;->l:[Ljava/lang/String;

    invoke-static {v4, v5}, La/m;->o(La/A;[Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :cond_f

    invoke-static {v4, v3, v1, v7}, La/m;->n(La/A;IIF)Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-static {v4, p1, v3}, La/m;->i(La/A;La/A;I)Z

    move-result v5

    if-eqz v5, :cond_7

    move-object p1, v4

    goto/16 :goto_2

    :cond_f
    iget-object v5, v4, La/A;->d:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_7

    iget-object v5, v4, La/A;->e:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_10

    goto/16 :goto_2

    :cond_10
    iget-object v5, v4, La/A;->b:Ljava/lang/String;

    const-string v6, "Button"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_7

    const v5, 0x3df5c28f    # 0.12f

    invoke-static {v4, v3, v1, v5}, La/m;->n(La/A;IIF)Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-static {v4, v3, v1}, La/m;->k(La/A;II)Z

    move-result v5

    if-nez v5, :cond_11

    goto/16 :goto_2

    :cond_11
    invoke-static {v4, v2, v3}, La/m;->i(La/A;La/A;I)Z

    move-result v5

    if-eqz v5, :cond_7

    move-object v2, v4

    goto/16 :goto_2

    :cond_12
    if-eqz v0, :cond_13

    return-object v0

    :cond_13
    if-eqz p1, :cond_14

    return-object p1

    :cond_14
    return-object v2

    :cond_15
    :goto_6
    return-object v0
.end method

# Package-filtered variant used by the app-open ad fallback. The generic scan
# above deliberately has no package filter; when the ad has opened Play Store
# or another app, that scan can land on an unrelated control (observed:
# com.alibaba.aliexpresshd:id/menu_settings). Callers that know the ad is
# rendered inside TeraBox must use this variant.
.method public static d(Ljava/util/List;La/d;Ljava/lang/String;)La/A;
    .locals 4

    if-eqz p0, :empty

    if-eqz p2, :empty

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :done

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    if-eqz v2, :goto_0

    iget-object v3, v2, La/A;->a:Ljava/lang/String;

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :goto_0

    # An empty resource id is a container/preview node, not a close control.
    # Tapping it did nothing and made the helper look like it had tried.
    iget-object v3, v2, La/A;->c:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :goto_0

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :done
    invoke-static {v0, p1}, La/m;->d(Ljava/util/List;La/d;)La/A;

    move-result-object v0

    return-object v0

    :empty
    const/4 v0, 0x0

    return-object v0
.end method

.method public static e(Ljava/util/List;)La/A;
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const v1, 0x7fffffff

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    invoke-static {v2}, La/m;->j(La/A;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    sget-object v3, La/m;->c:[Ljava/lang/String;

    invoke-static {v2, v3}, La/m;->q(La/A;[Ljava/lang/String;)I

    move-result v3

    if-ltz v3, :cond_3

    goto :goto_2

    :cond_3
    iget-object v3, v2, La/A;->d:Ljava/lang/String;

    sget-object v4, La/m;->r:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-nez v3, :cond_5

    iget-object v3, v2, La/A;->e:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_1

    :cond_4
    const/4 v3, -0x1

    goto :goto_2

    :cond_5
    :goto_1
    const/16 v3, 0x64

    :goto_2
    if-ltz v3, :cond_1

    invoke-static {v2, v3, v0, v1}, La/m;->h(La/A;ILa/A;I)Z

    move-result v4

    if-eqz v4, :cond_1

    move-object v0, v2

    move v1, v3

    goto :goto_0

    :cond_6
    return-object v0
.end method

.method public static f(Ljava/util/List;[Ljava/lang/String;[Ljava/lang/String;)La/A;
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const v1, 0x7fffffff

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/A;

    invoke-static {v2}, La/m;->j(La/A;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v2, p1}, La/m;->q(La/A;[Ljava/lang/String;)I

    move-result v3

    if-ltz v3, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {v2, p2}, La/m;->o(La/A;[Ljava/lang/String;)I

    move-result v3

    :goto_1
    if-ltz v3, :cond_1

    invoke-static {v2, v3, v0, v1}, La/m;->h(La/A;ILa/A;I)Z

    move-result v4

    if-eqz v4, :cond_1

    move-object v0, v2

    move v1, v3

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public static g(La/A;)Z
    .locals 3

    if-eqz p0, :close_not_eligible

    iget-boolean v0, p0, La/A;->g:Z
    if-eqz v0, :close_not_eligible
    iget-boolean v0, p0, La/A;->h:Z
    if-eqz v0, :close_not_eligible

    iget-boolean v0, p0, La/A;->f:Z
    if-eqz v0, :close_nonclickable_candidate
    const/4 p0, 0x1
    return p0

    :close_nonclickable_candidate
    sget-object v0, La/m;->j:[Ljava/lang/String;
    invoke-static {p0, v0}, La/m;->q(La/A;[Ljava/lang/String;)I
    move-result v0
    if-ltz v0, :close_image_candidate
    const/4 p0, 0x1
    return p0

    :close_image_candidate
    # AppLovin exposes its final X as an unlabeled, non-clickable Image in a WebView.
    # Admit only a small image in the upper-right; callers still apply close geometry checks.
    const-string v0, "android.widget.Image"
    iget-object v1, p0, La/A;->b:Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :close_not_eligible

    iget v0, p0, La/A;->i:I
    const/16 v1, 0x320
    if-lt v0, v1, :close_not_eligible

    iget v0, p0, La/A;->j:I
    const/16 v1, 0x1c2
    if-ge v0, v1, :close_not_eligible

    invoke-virtual {p0}, La/A;->f()I
    move-result v0
    if-lez v0, :close_not_eligible
    const/16 v1, 0x96
    if-gt v0, v1, :close_not_eligible

    invoke-virtual {p0}, La/A;->c()I
    move-result v0
    if-lez v0, :close_not_eligible
    const/16 v1, 0x96
    if-gt v0, v1, :close_not_eligible

    const/4 p0, 0x1
    return p0

    :close_not_eligible
    const/4 p0, 0x0
    return p0
.end method

.method public static h(La/A;ILa/A;I)Z
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p2, :cond_2

    if-eq p1, p3, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0, p2}, La/m;->a(La/A;La/A;)I

    move-result p0

    if-gez p0, :cond_1

    return v1

    :cond_1
    return v0

    :cond_2
    :goto_0
    if-eqz p2, :cond_4

    if-ge p1, p3, :cond_3

    goto :goto_1

    :cond_3
    return v0

    :cond_4
    :goto_1
    return v1
.end method

.method public static i(La/A;La/A;I)Z
    .locals 8

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, La/A;->a()I

    move-result v0

    sub-int v0, p2, v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-long v2, v0

    invoke-virtual {p0}, La/A;->b()I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-long v4, v0

    mul-long/2addr v2, v2

    mul-long/2addr v4, v4

    add-long/2addr v4, v2

    invoke-virtual {p1}, La/A;->a()I

    move-result v0

    sub-int/2addr p2, v0

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-long v2, p2

    invoke-virtual {p1}, La/A;->b()I

    move-result p2

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-long v6, p2

    mul-long/2addr v2, v2

    mul-long/2addr v6, v6

    add-long/2addr v6, v2

    cmp-long p2, v4, v6

    if-eqz p2, :cond_1

    if-gez p2, :cond_2

    goto :goto_0

    :cond_1
    invoke-static {p0, p1}, La/m;->a(La/A;La/A;)I

    move-result p0

    if-gez p0, :cond_2

    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method public static j(La/A;)Z
    .locals 2

    if-eqz p0, :cond_1

    iget-boolean v0, p0, La/A;->g:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, La/A;->h:Z

    if-eqz v0, :cond_1

    const-string v0, "com.dubox.drive"

    iget-object v1, p0, La/A;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "com.dubox.drive:id/"

    iget-object p0, p0, La/A;->c:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static k(La/A;II)Z
    .locals 2

    invoke-virtual {p0}, La/A;->a()I

    move-result v0

    int-to-float v0, v0

    int-to-float p1, p1

    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr p1, v1

    cmpl-float p1, v0, p1

    if-ltz p1, :cond_0

    invoke-virtual {p0}, La/A;->b()I

    move-result p0

    int-to-float p0, p0

    int-to-float p1, p2

    const p2, 0x3ecccccd    # 0.4f

    mul-float/2addr p1, p2

    cmpg-float p0, p0, p1

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static l(Ljava/util/List;)Z
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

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

    check-cast v1, La/A;

    if-eqz v1, :cond_1

    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    sget-object v2, La/m;->s:[Ljava/lang/String;

    invoke-static {v1, v2}, La/m;->q(La/A;[Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    if-ltz v2, :cond_3

    return v3

    :cond_3
    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, La/m;->p(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_0

    :cond_4
    sget-object v2, La/m;->t:[Ljava/lang/String;

    array-length v4, v2

    move v5, v0

    :goto_1
    if-ge v5, v4, :cond_6

    aget-object v6, v2, v5

    invoke-static {v6}, La/m;->p(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_5

    return v3

    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_6
    sget-object v2, La/m;->u:[Ljava/lang/String;

    invoke-static {v1, v2}, La/m;->b(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, La/m;->v:[Ljava/lang/String;

    invoke-static {v1, v2}, La/m;->b(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v3

    :cond_7
    return v0
.end method

.method public static m(Ljava/util/List;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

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

    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    :cond_3
    invoke-static {v1}, La/m;->p(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, La/m;->u:[Ljava/lang/String;

    invoke-static {v2, v3}, La/m;->b(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, La/m;->A:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_4
    return v0
.end method

.method public static n(La/A;IIF)Z
    .locals 1

    invoke-virtual {p0}, La/A;->f()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, La/A;->c()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, La/A;->f()I

    move-result v0

    int-to-float p1, p1

    mul-float/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 p3, 0x1

    invoke-static {p3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    if-gt v0, p1, :cond_0

    invoke-virtual {p0}, La/A;->c()I

    move-result p0

    int-to-float p1, p2

    const p2, 0x3e4ccccd    # 0.2f

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    if-gt p0, p1, :cond_0

    return p3

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static o(La/A;[Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_2

    aget-object v1, p1, v0

    invoke-static {v1}, La/m;->p(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    # The matched vocabulary also needs to cover resource IDs. Text and
    # content-description checks alone miss unlabeled TeraBox navigation icons.
    invoke-virtual {p0}, La/A;->e()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, La/m;->p(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, La/A;->d:Ljava/lang/String;

    invoke-static {v2}, La/m;->p(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, La/A;->e:Ljava/lang/String;

    invoke-static {v2}, La/m;->p(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x64

    return v0

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method public static p(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static q(La/A;[Ljava/lang/String;)I
    .locals 2

    const/4 v0, 0x0

    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    aget-object v1, p1, v0

    invoke-virtual {p0, v1}, La/A;->g(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public static r(Ljava/util/List;)Z
    .locals 4

    if-eqz p0, :cond_2

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    const-string v3, "com.dubox.drive:id/middle_title_text"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :goto_0

    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, La/m;->p(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "gold \uc13c\ud130"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "gold\uc13c\ud130"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "gold center"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :goto_0

    :cond_3
    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public static s(Ljava/util/List;)Z
    .locals 4

    if-eqz p0, :cond_2

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    const-string v3, "com.dubox.drive:id/middle_title_text"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :goto_0

    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, La/m;->p(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\ud61c\ud0dd"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "benefits"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "benefit"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :goto_0

    :cond_3
    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public static t(Ljava/util/List;II)La/A;
    .locals 8

    if-eqz p0, :endcard_next_not_found

    # An image-only close X in the upper-right takes priority over a left-side
    # transition icon. The normal accessibility labels may be absent.
    invoke-static {p0, p1, p2}, La/m;->w(Ljava/util/List;II)La/A;
    move-result-object v0
    if-eqz v0, :endcard_next_semantic_close_scan
    goto :endcard_next_not_found

    :endcard_next_semantic_close_scan

    # If the right-side close X is already present, let the normal close path handle it.
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0

    :endcard_close_scan
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :endcard_next_scan_start
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, La/A;
    invoke-static {v1}, La/m;->g(La/A;)Z
    move-result v2
    if-eqz v2, :endcard_close_scan
    invoke-static {v1, p1, p2}, La/m;->k(La/A;II)Z
    move-result v2
    if-eqz v2, :endcard_close_scan
    const v3, 0x3e19999a
    invoke-static {v1, p1, p2, v3}, La/m;->n(La/A;IIF)Z
    move-result v2
    if-eqz v2, :endcard_close_scan
    goto :endcard_next_not_found

    :endcard_next_scan_start
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0

    :endcard_next_scan
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :endcard_next_not_found
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, La/A;
    if-eqz v1, :endcard_next_scan

    iget-boolean v2, v1, La/A;->g:Z
    if-eqz v2, :endcard_next_scan
    iget-boolean v2, v1, La/A;->h:Z
    if-eqz v2, :endcard_next_scan

    iget-object v2, v1, La/A;->a:Ljava/lang/String;
    const-string v3, "com.dubox.drive"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :endcard_next_scan

    iget-object v2, v1, La/A;->b:Ljava/lang/String;
    const-string v3, "android.widget.Image"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :endcard_next_check_image_view
    goto :endcard_next_class_ok

    :endcard_next_check_image_view
    const-string v3, "android.widget.ImageView"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :endcard_next_check_image_button
    goto :endcard_next_class_ok

    :endcard_next_check_image_button
    const-string v3, "android.widget.ImageButton"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :endcard_next_check_button
    goto :endcard_next_class_ok

    :endcard_next_check_button
    const-string v3, "android.widget.Button"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :endcard_next_check_view_group
    goto :endcard_next_class_ok

    :endcard_next_check_view_group
    const-string v3, "android.view.ViewGroup"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :endcard_next_check_view
    goto :endcard_next_class_ok

    :endcard_next_check_view
    const-string v3, "android.view.View"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :endcard_next_scan

    :endcard_next_class_ok
    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-nez v3, :endcard_next_unlabeled_image
    invoke-static {v2}, La/m;->p(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "next"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :endcard_next_geometry
    const-string v3, "continue"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :endcard_next_geometry
    const-string v3, "more"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :endcard_next_geometry
    const-string v3, "proceed"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :endcard_next_geometry
    const-string v3, "skip"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :endcard_next_geometry
    const-string v3, "skip ad"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :endcard_next_unlabeled_image

    :endcard_next_geometry
    invoke-virtual {v1}, La/A;->f()I
    move-result v2
    const/16 v3, 0x14
    if-lt v2, v3, :endcard_next_scan
    int-to-float v3, p1
    const v4, 0x3e19999a
    mul-float/2addr v3, v4
    float-to-int v3, v3
    if-gt v2, v3, :endcard_next_scan

    invoke-virtual {v1}, La/A;->c()I
    move-result v2
    const/16 v3, 0x14
    if-lt v2, v3, :endcard_next_scan
    int-to-float v3, p2
    const v4, 0x3df5c28f
    mul-float/2addr v3, v4
    float-to-int v3, v3
    if-gt v2, v3, :endcard_next_scan

    invoke-virtual {v1}, La/A;->a()I
    move-result v2
    int-to-float v3, p1
    const v4, 0x3df5c28f
    mul-float/2addr v3, v4
    float-to-int v3, v3
    if-gt v2, v3, :endcard_next_scan

    invoke-virtual {v1}, La/A;->b()I
    move-result v2
    int-to-float v3, p2
    const v4, 0x3ca3d70a
    mul-float/2addr v3, v4
    float-to-int v3, v3
    if-lt v2, v3, :endcard_next_scan
    int-to-float v3, p2
    const v4, 0x3e23d70a
    mul-float/2addr v3, v4
    float-to-int v3, v3
    if-gt v2, v3, :endcard_next_scan

    return-object v1

    :endcard_next_unlabeled_image
    # Unlabeled icons are too easy to confuse with an app-store badge.
    goto :endcard_next_scan

    :endcard_next_not_found
    const/4 v0, 0x0
    return-object v0
.end method

# Recognize the specific full-screen TeraBox ad image that exposes no
# accessibility button for its lower-left store badge. Require both the
# full-screen __mimg and the visible handHover marker, and reject the screen
# if a normal upper-right close control is already available.
# Confirm that an AppLovin end card or playable panel is visible before
# considering a left-side transition control. The playable marker appears on
# interactive end cards where AppLovin omits the endcard marker.
.method public static v(Ljava/util/List;)Z
    .locals 5

    if-eqz p0, :app_lovin_endcard_not_found
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0

    :app_lovin_endcard_scan
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :app_lovin_endcard_not_found
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, La/A;
    if-eqz v1, :app_lovin_endcard_scan
    iget-boolean v2, v1, La/A;->g:Z
    if-eqz v2, :app_lovin_endcard_scan
    iget-boolean v2, v1, La/A;->h:Z
    if-eqz v2, :app_lovin_endcard_scan
    iget-object v2, v1, La/A;->a:Ljava/lang/String;
    const-string v3, "com.dubox.drive"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :app_lovin_endcard_scan
    invoke-virtual {v1}, La/A;->e()Ljava/lang/String;
    move-result-object v2
    const-string v3, "endcard"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :app_lovin_playable_check
    const/4 v4, 0x1
    return v4

    :app_lovin_playable_check
    const-string v3, "playable"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :app_lovin_endcard_scan
    const/4 v4, 0x1
    return v4

    :app_lovin_endcard_not_found
    const/4 v4, 0x0
    return v4
.end method

# Identify the full-screen Laya canvas used by the observed playable end card.
# The left navigation arrow is rendered inside this canvas and has no node of
# its own, so callers may use its known side-arrow position after this check.
.method public static x(Ljava/util/List;II)Z
    .locals 5

    if-eqz p0, :laya_canvas_not_found
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0

    :laya_canvas_scan
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :laya_canvas_not_found
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, La/A;
    if-eqz v1, :laya_canvas_scan

    iget-boolean v2, v1, La/A;->g:Z
    if-eqz v2, :laya_canvas_scan
    iget-boolean v2, v1, La/A;->h:Z
    if-eqz v2, :laya_canvas_scan
    iget-object v2, v1, La/A;->a:Ljava/lang/String;
    const-string v3, "com.dubox.drive"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :laya_canvas_scan

    invoke-virtual {v1}, La/A;->e()Ljava/lang/String;
    move-result-object v2
    const-string v3, "layaCanvas"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :laya_canvas_scan

    invoke-virtual {v1}, La/A;->f()I
    move-result v2
    mul-int/lit8 v3, p1, 0x4b
    div-int/lit8 v3, v3, 0x64
    if-lt v2, v3, :laya_canvas_scan

    invoke-virtual {v1}, La/A;->c()I
    move-result v2
    mul-int/lit8 v3, p2, 0x4b
    div-int/lit8 v3, v3, 0x64
    if-lt v2, v3, :laya_canvas_scan

    const/4 v0, 0x1
    return v0

    :laya_canvas_not_found
    const/4 v0, 0x0
    return v0
.end method

# Find the image node used for AppLovin's image-only upper-right close X.
# The activity and endcard checks are performed by the caller; this helper
# only returns a small TeraBox image in the observed close-control region.
.method public static w(Ljava/util/List;II)La/A;
    .locals 8

    if-eqz p0, :image_close_x_not_found

    # The Pangle X is a clickable RelativeLayout wrapper
    # (tt_video_ad_close_layout) whose child ImageView sits ~42px lower. This
    # Image-only scan returned the child, so the helper tapped (982,235) - just
    # below the real hit area - and then had to tap again at (972,184). Walk the
    # list for the wrapper here (no cross-class call) and prefer it.
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0

    :image_close_x_scan_wrapper
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :image_close_x_scan_images
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, La/A;
    if-eqz v1, :image_close_x_scan_wrapper
    iget-object v2, v1, La/A;->c:Ljava/lang/String;
    if-eqz v2, :image_close_x_scan_wrapper
    const-string v3, "tt_video_ad_close_layout"
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :image_close_x_scan_wrapper
    return-object v1

    :image_close_x_scan_images
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0

    :image_close_x_scan
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :image_close_x_not_found
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, La/A;
    if-eqz v1, :image_close_x_scan

    iget-boolean v2, v1, La/A;->g:Z
    if-eqz v2, :image_close_x_scan
    iget-boolean v2, v1, La/A;->h:Z
    if-eqz v2, :image_close_x_scan
    iget-object v2, v1, La/A;->a:Ljava/lang/String;
    const-string v3, "com.dubox.drive"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :image_close_x_scan
    iget-object v2, v1, La/A;->b:Ljava/lang/String;
    const-string v3, "android.widget.Image"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :image_close_x_scan

    invoke-virtual {v1}, La/A;->f()I
    move-result v2
    const/16 v3, 0xc
    if-lt v2, v3, :image_close_x_scan
    int-to-float v3, p1
    const v4, 0x3d4ccccd
    mul-float/2addr v3, v4
    float-to-int v3, v3
    if-gt v2, v3, :image_close_x_scan

    invoke-virtual {v1}, La/A;->c()I
    move-result v2
    const/16 v3, 0xc
    if-lt v2, v3, :image_close_x_scan
    int-to-float v3, p2
    const v4, 0x3d23d70a
    mul-float/2addr v3, v4
    float-to-int v3, v3
    if-gt v2, v3, :image_close_x_scan

    invoke-virtual {v1}, La/A;->a()I
    move-result v2
    int-to-float v3, p1
    const v4, 0x3f6147ae
    mul-float/2addr v3, v4
    float-to-int v3, v3
    if-lt v2, v3, :image_close_x_scan
    invoke-virtual {v1}, La/A;->b()I
    move-result v2
    int-to-float v3, p2
    const v4, 0x3ca3d70a
    mul-float/2addr v3, v4
    float-to-int v3, v3
    if-lt v2, v3, :image_close_x_scan
    int-to-float v3, p2
    const v4, 0x3e0f5c29
    mul-float/2addr v3, v4
    float-to-int v3, v3
    if-le v2, v3, :image_close_x_found
    goto :image_close_x_scan

    :image_close_x_found
    return-object v1

    :image_close_x_not_found
    const/4 v0, 0x0
    return-object v0
.end method

# AppLovin may draw a close X in a clickable, unlabeled FrameLayout rather
# than exposing an Image node. Restrict this fallback to a small top-right
# overlay in the TeraBox AppLovin window.
.method public static y(Ljava/util/List;II)La/A;
    .locals 7

    if-eqz p0, :clickable_close_overlay_not_found
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0

    :clickable_close_overlay_scan
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :clickable_close_overlay_not_found
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, La/A;
    if-eqz v1, :clickable_close_overlay_scan

    iget-boolean v2, v1, La/A;->f:Z
    if-eqz v2, :clickable_close_overlay_scan
    iget-boolean v2, v1, La/A;->g:Z
    if-eqz v2, :clickable_close_overlay_scan
    iget-boolean v2, v1, La/A;->h:Z
    if-eqz v2, :clickable_close_overlay_scan
    iget-object v2, v1, La/A;->a:Ljava/lang/String;
    const-string v3, "com.dubox.drive"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :clickable_close_overlay_scan
    iget-object v2, v1, La/A;->b:Ljava/lang/String;
    const-string v3, "android.widget.FrameLayout"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :clickable_close_overlay_scan

    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-eqz v2, :clickable_close_overlay_scan

    invoke-virtual {v1}, La/A;->f()I
    move-result v2
    const/16 v3, 0x28
    if-lt v2, v3, :clickable_close_overlay_scan
    mul-int/lit8 v3, p1, 0xa
    div-int/lit8 v3, v3, 0x64
    if-gt v2, v3, :clickable_close_overlay_scan

    invoke-virtual {v1}, La/A;->c()I
    move-result v2
    const/16 v3, 0x28
    if-lt v2, v3, :clickable_close_overlay_scan
    mul-int/lit8 v3, p2, 0xa
    div-int/lit8 v3, v3, 0x64
    if-gt v2, v3, :clickable_close_overlay_scan

    invoke-virtual {v1}, La/A;->a()I
    move-result v2
    mul-int/lit8 v3, p1, 0x50
    div-int/lit8 v3, v3, 0x64
    if-lt v2, v3, :clickable_close_overlay_scan
    invoke-virtual {v1}, La/A;->b()I
    move-result v2
    mul-int/lit8 v3, p2, 0x14
    div-int/lit8 v3, v3, 0x64
    if-gt v2, v3, :clickable_close_overlay_scan

    return-object v1

    :clickable_close_overlay_not_found
    const/4 v0, 0x0
    return-object v0
.end method

# Detect the observed Cocos3d playable layout by its full-screen game canvas
# and container markers. This gates the one-shot tutorial joystick swipe.
.method public static z(Ljava/util/List;II)Z
    .locals 10

    if-eqz p0, :cocos_canvas_not_found
    const/4 v5, 0x0
    const/4 v6, 0x0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0

    :cocos_canvas_scan
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :cocos_canvas_scan_done
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, La/A;
    if-eqz v1, :cocos_canvas_scan
    iget-boolean v2, v1, La/A;->g:Z
    if-eqz v2, :cocos_canvas_scan
    iget-boolean v2, v1, La/A;->h:Z
    if-eqz v2, :cocos_canvas_scan
    iget-object v2, v1, La/A;->a:Ljava/lang/String;
    const-string v3, "com.dubox.drive"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :cocos_canvas_scan

    invoke-virtual {v1}, La/A;->e()Ljava/lang/String;
    move-result-object v2
    const-string v3, "GameCanvas"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :cocos_container_check
    invoke-virtual {v1}, La/A;->f()I
    move-result v4
    mul-int/lit8 v7, p1, 0x4b
    div-int/lit8 v7, v7, 0x64
    if-lt v4, v7, :cocos_canvas_scan
    invoke-virtual {v1}, La/A;->c()I
    move-result v4
    mul-int/lit8 v7, p2, 0x4b
    div-int/lit8 v7, v7, 0x64
    if-lt v4, v7, :cocos_canvas_scan
    const/4 v5, 0x1
    goto :cocos_canvas_scan

    :cocos_container_check
    const-string v3, "Cocos3dGameContainer"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :cocos_canvas_scan
    invoke-virtual {v1}, La/A;->f()I
    move-result v4
    mul-int/lit8 v7, p1, 0x4b
    div-int/lit8 v7, v7, 0x64
    if-lt v4, v7, :cocos_canvas_scan
    invoke-virtual {v1}, La/A;->c()I
    move-result v4
    mul-int/lit8 v7, p2, 0x4b
    div-int/lit8 v7, v7, 0x64
    if-lt v4, v7, :cocos_canvas_scan
    const/4 v6, 0x1
    goto :cocos_canvas_scan

    :cocos_canvas_scan_done
    if-eqz v5, :cocos_canvas_not_found
    if-eqz v6, :cocos_canvas_not_found
    const/4 v0, 0x1
    return v0

    :cocos_canvas_not_found
    const/4 v0, 0x0
    return v0
.end method

# Detect the specific AppLovin playable structure seen on the Last Asylum ad.
# Both markers must be visible in TeraBox's accessibility tree, and the canvas
# must occupy most of the display before the known left-side transition is used.
.method public static aa(Ljava/util/List;II)Z
    .locals 6

    if-eqz p0, :applovin_canvas_not_found
    const/4 v4, 0x0
    const/4 v5, 0x0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0

    :applovin_canvas_scan
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :applovin_canvas_scan_done
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, La/A;
    if-eqz v1, :applovin_canvas_scan
    iget-boolean v2, v1, La/A;->g:Z
    if-eqz v2, :applovin_canvas_scan
    iget-boolean v2, v1, La/A;->h:Z
    if-eqz v2, :applovin_canvas_scan
    iget-object v2, v1, La/A;->a:Ljava/lang/String;
    const-string v3, "com.dubox.drive"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :applovin_canvas_scan
    invoke-virtual {v1}, La/A;->e()Ljava/lang/String;
    move-result-object v2
    const-string v3, "playable"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :applovin_canvas_marker_check
    const/4 v4, 0x1
    goto :applovin_canvas_scan

    :applovin_canvas_marker_check
    const-string v3, "application-canvas"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :applovin_canvas_scan
    invoke-virtual {v1}, La/A;->f()I
    move-result v3
    mul-int/lit8 v2, p1, 0x4b
    div-int/lit8 v2, v2, 0x64
    if-lt v3, v2, :applovin_canvas_scan
    invoke-virtual {v1}, La/A;->c()I
    move-result v3
    mul-int/lit8 v2, p2, 0x4b
    div-int/lit8 v2, v2, 0x64
    if-lt v3, v2, :applovin_canvas_scan
    const/4 v5, 0x1
    goto :applovin_canvas_scan

    :applovin_canvas_scan_done
    if-eqz v4, :applovin_canvas_not_found
    if-eqz v5, :applovin_canvas_not_found
    const/4 v0, 0x1
    return v0

    :applovin_canvas_not_found
    const/4 v0, 0x0
    return v0
.end method

# Preserve normal endcard/playable detection and also recognize the AppLovin
# interactive HTML stage for close-X scanning. A separate exact marker and
# bounded control matcher gate the one-shot transition action.
.method public static ab(Ljava/util/List;)Z
    .locals 4

    if-eqz p0, :applovin_html_stage_not_found
    invoke-static {p0}, La/m;->v(Ljava/util/List;)Z
    move-result v0
    if-eqz v0, :applovin_html_stage_scan_start
    const/4 v0, 0x1
    return v0

    :applovin_html_stage_scan_start
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0

    :applovin_html_stage_scan
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :applovin_html_stage_not_found
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, La/A;
    if-eqz v1, :applovin_html_stage_scan
    iget-boolean v2, v1, La/A;->g:Z
    if-eqz v2, :applovin_html_stage_scan
    iget-boolean v2, v1, La/A;->h:Z
    if-eqz v2, :applovin_html_stage_scan
    invoke-virtual {v1}, La/A;->e()Ljava/lang/String;
    move-result-object v2
    const-string v3, "interactive-html-stage"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :applovin_html_stage_found
    invoke-virtual {v1}, La/A;->e()Ljava/lang/String;
    move-result-object v2
    const-string v3, "root"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :applovin_html_stage_scan

    :applovin_html_stage_found
    const/4 v0, 0x1
    return v0

    :applovin_html_stage_not_found
    const/4 v0, 0x0
    return v0
.end method

# Identify the exact AppLovin interactive HTML stage before allowing its
# known left-side transition control to be considered.
.method public static ac(Ljava/util/List;II)Z
    .locals 9

    const/4 v4, 0x0
    const/4 v5, 0x0
    const/4 v6, 0x0
    if-eqz p0, :html_stage_exact_not_found
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0

    :html_stage_exact_scan
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :html_stage_exact_not_found
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, La/A;
    if-eqz v1, :html_stage_exact_scan
    iget-boolean v2, v1, La/A;->g:Z
    if-eqz v2, :html_stage_exact_scan
    iget-boolean v2, v1, La/A;->h:Z
    if-eqz v2, :html_stage_exact_scan
    invoke-virtual {v1}, La/A;->e()Ljava/lang/String;
    move-result-object v2
    const-string v3, "interactive-html-stage"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-eqz v7, :html_stage_root_check
    invoke-virtual {v1}, La/A;->f()I
    move-result v7
    mul-int/lit8 v8, p1, 0x4b
    div-int/lit8 v8, v8, 0x64
    if-lt v7, v8, :html_stage_root_check
    invoke-virtual {v1}, La/A;->c()I
    move-result v7
    mul-int/lit8 v8, p2, 0x4b
    div-int/lit8 v8, v8, 0x64
    if-lt v7, v8, :html_stage_root_check
    const/4 v5, 0x1

    :html_stage_root_check
    const-string v3, "root"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-eqz v7, :html_stage_order_now_check
    invoke-virtual {v1}, La/A;->f()I
    move-result v7
    mul-int/lit8 v8, p1, 0x4b
    div-int/lit8 v8, v8, 0x64
    if-lt v7, v8, :html_stage_order_now_check
    invoke-virtual {v1}, La/A;->c()I
    move-result v7
    mul-int/lit8 v8, p2, 0x4b
    div-int/lit8 v8, v8, 0x64
    if-lt v7, v8, :html_stage_order_now_check
    const/4 v4, 0x1

    :html_stage_order_now_check
    iget-boolean v7, v1, La/A;->f:Z
    if-eqz v7, :html_stage_exact_scan
    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;
    move-result-object v2
    const-string v3, "Order Now"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-eqz v7, :html_stage_exact_scan
    const/4 v6, 0x1
    goto :html_stage_exact_scan

    :html_stage_exact_not_found
    if-nez v5, :html_stage_exact_found
    if-eqz v4, :html_stage_exact_false
    if-eqz v6, :html_stage_exact_false

    :html_stage_exact_found
    const/4 v0, 0x1
    return v0

    :html_stage_exact_false
    const/4 v0, 0x0
    return v0
.end method

# Return only the small, unlabeled upper-left View seen around the Gacha HTML
# transition control. The caller additionally requires the exact HTML marker.
.method public static ad(Ljava/util/List;II)La/A;
    .locals 10

    if-eqz p0, :html_left_button_not_found
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0

    :html_left_button_scan
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :html_left_button_not_found
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, La/A;
    if-eqz v1, :html_left_button_scan
    iget-boolean v2, v1, La/A;->f:Z
    if-nez v2, :html_left_button_scan
    iget-boolean v2, v1, La/A;->g:Z
    if-eqz v2, :html_left_button_scan
    iget-boolean v2, v1, La/A;->h:Z
    if-eqz v2, :html_left_button_scan

    const-string v2, "android.view.View"
    iget-object v3, v1, La/A;->b:Ljava/lang/String;
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :html_left_button_scan
    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-eqz v2, :html_left_button_scan

    invoke-virtual {v1}, La/A;->f()I
    move-result v3
    mul-int/lit8 v4, p1, 0x5
    div-int/lit8 v4, v4, 0x64
    if-lt v3, v4, :html_left_button_scan
    mul-int/lit8 v4, p1, 0xc
    div-int/lit8 v4, v4, 0x64
    if-gt v3, v4, :html_left_button_scan

    invoke-virtual {v1}, La/A;->c()I
    move-result v6
    mul-int/lit8 v4, p2, 0x3
    div-int/lit8 v4, v4, 0x64
    if-lt v6, v4, :html_left_button_scan
    mul-int/lit8 v4, p2, 0xa
    div-int/lit8 v4, v4, 0x64
    if-gt v6, v4, :html_left_button_scan

    invoke-virtual {v1}, La/A;->a()I
    move-result v7
    mul-int/lit8 v4, p1, 0x3
    div-int/lit8 v4, v4, 0x64
    if-lt v7, v4, :html_left_button_scan
    mul-int/lit8 v4, p1, 0xc
    div-int/lit8 v4, v4, 0x64
    if-gt v7, v4, :html_left_button_scan

    invoke-virtual {v1}, La/A;->b()I
    move-result v8
    mul-int/lit8 v4, p2, 0x3
    div-int/lit8 v4, v4, 0x64
    if-lt v8, v4, :html_left_button_scan
    mul-int/lit8 v4, p2, 0xc
    div-int/lit8 v4, v4, 0x64
    if-gt v8, v4, :html_left_button_scan

    return-object v1

    :html_left_button_not_found
    const/4 v0, 0x0
    return-object v0
.end method

# Prefer the small image node inside the known upper-left transition control.
# The outer View includes padding that does not match the visible icon.
.method public static ae(Ljava/util/List;II)La/A;
    .locals 10

    if-eqz p0, :html_left_image_not_found
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0

    :html_left_image_scan
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :html_left_image_not_found
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, La/A;
    if-eqz v1, :html_left_image_scan
    iget-boolean v2, v1, La/A;->f:Z
    if-nez v2, :html_left_image_scan
    iget-boolean v2, v1, La/A;->g:Z
    if-eqz v2, :html_left_image_scan
    iget-boolean v2, v1, La/A;->h:Z
    if-eqz v2, :html_left_image_scan

    const-string v2, "android.widget.Image"
    iget-object v3, v1, La/A;->b:Ljava/lang/String;
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :html_left_image_scan
    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-eqz v2, :html_left_image_scan

    invoke-virtual {v1}, La/A;->f()I
    move-result v3
    mul-int/lit8 v4, p1, 0x1
    div-int/lit8 v4, v4, 0x64
    if-lt v3, v4, :html_left_image_scan
    mul-int/lit8 v4, p1, 0x5
    div-int/lit8 v4, v4, 0x64
    if-gt v3, v4, :html_left_image_scan

    invoke-virtual {v1}, La/A;->c()I
    move-result v6
    mul-int/lit8 v4, p2, 0x1
    div-int/lit8 v4, v4, 0x64
    if-lt v6, v4, :html_left_image_scan
    mul-int/lit8 v4, p2, 0x3
    div-int/lit8 v4, v4, 0x64
    if-gt v6, v4, :html_left_image_scan

    invoke-virtual {v1}, La/A;->a()I
    move-result v7
    mul-int/lit8 v4, p1, 0x4
    div-int/lit8 v4, v4, 0x64
    if-lt v7, v4, :html_left_image_scan
    mul-int/lit8 v4, p1, 0xa
    div-int/lit8 v4, v4, 0x64
    if-gt v7, v4, :html_left_image_scan

    invoke-virtual {v1}, La/A;->b()I
    move-result v8
    mul-int/lit8 v4, p2, 0x6
    div-int/lit8 v4, v4, 0x64
    if-lt v8, v4, :html_left_image_scan
    mul-int/lit8 v4, p2, 0xc
    div-int/lit8 v4, v4, 0x64
    if-gt v8, v4, :html_left_image_scan

    return-object v1

    :html_left_image_not_found
    const/4 v0, 0x0
    return-object v0
.end method

# Recognize a generic full-screen AppLovin playable only when its root is
# explicit and no Google Play / Play Store link is exposed in the tree.
.method public static af(Ljava/util/List;II)Z
    .locals 10

    if-eqz p0, :generic_playable_marker_false
    const/4 v0, 0x0
    const/4 v9, 0x0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1

    :generic_playable_marker_scan
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :generic_playable_marker_done
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, La/A;
    if-eqz v2, :generic_playable_marker_scan
    iget-boolean v3, v2, La/A;->g:Z
    if-eqz v3, :generic_playable_marker_scan
    iget-boolean v3, v2, La/A;->h:Z
    if-eqz v3, :generic_playable_marker_scan

    invoke-virtual {v2}, La/A;->d()Ljava/lang/String;
    move-result-object v3
    const-string v4, "Google Play"
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v4
    if-nez v4, :generic_playable_store_link_found
    const-string v4, "Play Store"
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v4
    if-eqz v4, :generic_playable_marker_check

    :generic_playable_store_link_found
    const/4 v9, 0x1

    :generic_playable_marker_check
    invoke-virtual {v2}, La/A;->e()Ljava/lang/String;
    move-result-object v3
    const-string v4, "playable"
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :generic_playable_marker_scan
    invoke-virtual {v2}, La/A;->f()I
    move-result v4
    mul-int/lit8 v5, p1, 0x4b
    div-int/lit8 v5, v5, 0x64
    if-lt v4, v5, :generic_playable_marker_scan
    invoke-virtual {v2}, La/A;->c()I
    move-result v4
    mul-int/lit8 v5, p2, 0x4b
    div-int/lit8 v5, v5, 0x64
    if-lt v4, v5, :generic_playable_marker_scan
    const/4 v0, 0x1
    goto :generic_playable_marker_scan

    :generic_playable_marker_done
    if-eqz v0, :generic_playable_marker_false
    if-eqz v9, :generic_playable_marker_true

    :generic_playable_marker_false
    const/4 v0, 0x0
    return v0

    :generic_playable_marker_true
    const/4 v0, 0x1
    return v0
.end method

# Return the unlabeled small upper-left Image transition control used by some
# playable creatives outside the known HTML layout. Coordinates are bounded
# relative to the display and callers must pass the generic playable guard.
.method public static ag(Ljava/util/List;II)La/A;
    .locals 10

    if-eqz p0, :generic_left_image_not_found
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0

    :generic_left_image_scan
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :generic_left_image_not_found
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, La/A;
    if-eqz v1, :generic_left_image_scan
    iget-boolean v2, v1, La/A;->f:Z
    if-nez v2, :generic_left_image_scan
    iget-boolean v2, v1, La/A;->g:Z
    if-eqz v2, :generic_left_image_scan
    iget-boolean v2, v1, La/A;->h:Z
    if-eqz v2, :generic_left_image_scan

    const-string v2, "android.widget.Image"
    iget-object v3, v1, La/A;->b:Ljava/lang/String;
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :generic_left_image_scan
    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-eqz v2, :generic_left_image_scan

    iget v3, v1, La/A;->i:I
    mul-int/lit8 v4, p1, 0x4
    div-int/lit8 v4, v4, 0x64
    if-lt v3, v4, :generic_left_image_scan
    mul-int/lit8 v4, p1, 0xa
    div-int/lit8 v4, v4, 0x64
    if-gt v3, v4, :generic_left_image_scan

    iget v5, v1, La/A;->j:I
    mul-int/lit8 v4, p2, 0x6
    div-int/lit8 v4, v4, 0x64
    if-lt v5, v4, :generic_left_image_scan
    mul-int/lit8 v4, p2, 0xb
    div-int/lit8 v4, v4, 0x64
    if-gt v5, v4, :generic_left_image_scan

    iget v6, v1, La/A;->k:I
    sub-int/2addr v6, v3
    mul-int/lit8 v4, p1, 0x1
    div-int/lit8 v4, v4, 0x64
    if-lt v6, v4, :generic_left_image_scan
    mul-int/lit8 v4, p1, 0x7
    div-int/lit8 v4, v4, 0x64
    if-gt v6, v4, :generic_left_image_scan

    iget v6, v1, La/A;->l:I
    sub-int/2addr v6, v5
    mul-int/lit8 v4, p2, 0x1
    div-int/lit8 v4, v4, 0x64
    if-lt v6, v4, :generic_left_image_scan
    mul-int/lit8 v4, p2, 0x5
    div-int/lit8 v4, v4, 0x64
    if-gt v6, v4, :generic_left_image_scan

    invoke-virtual {v1}, La/A;->a()I
    move-result v6
    mul-int/lit8 v4, p1, 0x5
    div-int/lit8 v4, v4, 0x64
    if-lt v6, v4, :generic_left_image_scan
    mul-int/lit8 v4, p1, 0xb
    div-int/lit8 v4, v4, 0x64
    if-gt v6, v4, :generic_left_image_scan

    invoke-virtual {v1}, La/A;->b()I
    move-result v7
    mul-int/lit8 v4, p2, 0x7
    div-int/lit8 v4, v4, 0x64
    if-lt v7, v4, :generic_left_image_scan
    mul-int/lit8 v4, p2, 0xa
    div-int/lit8 v4, v4, 0x64
    if-gt v7, v4, :generic_left_image_scan

    return-object v1

    :generic_left_image_not_found
    const/4 v0, 0x0
    return-object v0
.end method

# Return a small unlabeled top-left image only on a full-screen Cocos3d
# playable. The caller also requires an accepted tutorial swipe; a visible X
# always takes priority.
.method public static ai(Ljava/util/List;II)La/A;
    .locals 8

    if-eqz p0, :kingshot_cocos_left_not_found
    invoke-static {p0, p1, p2}, La/m;->z(Ljava/util/List;II)Z
    move-result v0
    if-eqz v0, :kingshot_cocos_left_not_found
    invoke-static {p0, p1, p2}, La/m;->w(Ljava/util/List;II)La/A;
    move-result-object v0
    if-nez v0, :kingshot_cocos_left_not_found
    invoke-static {p0, p1, p2}, La/m;->y(Ljava/util/List;II)La/A;
    move-result-object v0
    if-eqz v0, :kingshot_cocos_icon_scan_start
    goto :kingshot_cocos_left_not_found

    :kingshot_cocos_icon_scan_start
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0

    :kingshot_cocos_icon_scan
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :kingshot_cocos_left_not_found
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, La/A;
    if-eqz v1, :kingshot_cocos_icon_scan
    iget-boolean v2, v1, La/A;->g:Z
    if-eqz v2, :kingshot_cocos_icon_scan
    iget-boolean v2, v1, La/A;->h:Z
    if-eqz v2, :kingshot_cocos_icon_scan
    iget-object v2, v1, La/A;->a:Ljava/lang/String;
    const-string v3, "com.dubox.drive"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :kingshot_cocos_icon_scan
    iget-object v2, v1, La/A;->b:Ljava/lang/String;
    const-string v3, "android.widget.Image"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :kingshot_cocos_icon_scan
    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-eqz v2, :kingshot_cocos_icon_scan
    invoke-virtual {v1}, La/A;->e()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-nez v2, :kingshot_cocos_icon_geometry
    goto :kingshot_cocos_icon_scan

    :kingshot_cocos_icon_geometry
    iget v2, v1, La/A;->i:I
    mul-int/lit8 v3, p1, 0x4
    div-int/lit8 v3, v3, 0x64
    if-lt v2, v3, :kingshot_cocos_icon_scan
    mul-int/lit8 v3, p1, 0xa
    div-int/lit8 v3, v3, 0x64
    if-gt v2, v3, :kingshot_cocos_icon_scan
    iget v2, v1, La/A;->j:I
    mul-int/lit8 v3, p2, 0x5
    div-int/lit8 v3, v3, 0x64
    if-lt v2, v3, :kingshot_cocos_icon_scan
    mul-int/lit8 v3, p2, 0xa
    div-int/lit8 v3, v3, 0x64
    if-gt v2, v3, :kingshot_cocos_icon_scan
    invoke-virtual {v1}, La/A;->f()I
    move-result v2
    const/16 v3, 0x10
    if-lt v2, v3, :kingshot_cocos_icon_scan
    mul-int/lit8 v3, p1, 0x6
    div-int/lit8 v3, v3, 0x64
    if-gt v2, v3, :kingshot_cocos_icon_scan
    invoke-virtual {v1}, La/A;->c()I
    move-result v2
    const/16 v3, 0x10
    if-lt v2, v3, :kingshot_cocos_icon_scan
    mul-int/lit8 v3, p2, 0x6
    div-int/lit8 v3, v3, 0x64
    if-gt v2, v3, :kingshot_cocos_icon_scan
    return-object v1

    :kingshot_cocos_left_not_found
    const/4 v0, 0x0
    return-object v0
.end method

# Reject visible store/install calls before allowing a bounded playable move.
.method public static aj(Ljava/util/List;)Z
    .locals 4

    if-eqz p0, :store_cta_not_found
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0

    :store_cta_scan
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :store_cta_not_found
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, La/A;
    if-eqz v1, :store_cta_scan
    iget-boolean v2, v1, La/A;->g:Z
    if-eqz v2, :store_cta_scan
    iget-boolean v2, v1, La/A;->h:Z
    if-eqz v2, :store_cta_scan
    iget-object v2, v1, La/A;->a:Ljava/lang/String;
    const-string v3, "com.dubox.drive"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :store_cta_scan

    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;
    move-result-object v2
    invoke-static {v2}, La/m;->ak(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :store_cta_check_id
    const/4 v0, 0x1
    return v0

    :store_cta_check_id
    invoke-virtual {v1}, La/A;->e()Ljava/lang/String;
    move-result-object v2
    invoke-static {v2}, La/m;->ak(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :store_cta_scan
    const/4 v0, 0x1
    return v0

    :store_cta_not_found
    const/4 v0, 0x0
    return v0
.end method

.method public static ak(Ljava/lang/String;)Z
    .locals 1

    invoke-static {p0}, La/m;->p(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0

    const-string v1, "install"
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :store_cta_text_found
    const-string v1, "google play"
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :store_cta_text_found
    const-string v1, "play store"
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :store_cta_text_found
    const-string v1, "download"
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :store_cta_text_found
    const-string v1, "play now"
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :store_cta_text_found
    const-string v1, "get it"
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :store_cta_text_found
    const-string v1, "instalar"
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :store_cta_text_found
    const-string v1, "descargar"
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :store_cta_text_found
    const-string v1, "\uc124\uce58"
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :store_cta_text_found
    const-string v1, "\ub2e4\uc6b4\ub85c\ub4dc"
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :store_cta_text_found
    const-string v1, "\ud50c\ub808\uc774 \uc2a4\ud1a0\uc5b4"
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :store_cta_text_found
    const-string v1, "\uad6c\uae00 \ud50c\ub808\uc774"
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :store_cta_text_found
    const-string v1, "\u5b89\u88c5"
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :store_cta_text_found
    const-string v1, "\u4e0b\u8f7d"
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :store_cta_text_found
    const/4 v0, 0x0
    return v0

    :store_cta_text_found
    const/4 v0, 0x1
    return v0
.end method

# Find one enabled visible store/install CTA. Its text or resource identifier
# must explicitly name a store action; some ad canvases expose the Play Store
# label as non-clickable text even though its bounded center opens the link.
# Callers require a confirmed ad end card, no visible X, and a one-shot guard.
.method public static al(Ljava/util/List;)La/A;
    .locals 5

    if-eqz p0, :store_link_node_not_found
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0

    :store_link_node_scan
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :store_link_node_not_found
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, La/A;
    if-eqz v1, :store_link_node_scan

    iget-boolean v2, v1, La/A;->g:Z
    if-eqz v2, :store_link_node_scan
    iget-boolean v2, v1, La/A;->h:Z
    if-eqz v2, :store_link_node_scan
    iget-object v2, v1, La/A;->a:Ljava/lang/String;
    const-string v3, "com.dubox.drive"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :store_link_node_scan

    invoke-virtual {v1}, La/A;->d()Ljava/lang/String;
    move-result-object v2
    invoke-static {v2}, La/m;->ak(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :store_link_node_scan

    invoke-virtual {v1}, La/A;->f()I
    move-result v2
    const/16 v3, 0xc
    if-lt v2, v3, :store_link_node_scan
    invoke-virtual {v1}, La/A;->c()I
    move-result v2
    if-lt v2, v3, :store_link_node_scan
    return-object v1

    :store_link_node_not_found
    const/4 v0, 0x0
    return-object v0
.end method
