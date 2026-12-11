.class public final Lcom/gajae/teraboxhelper/AdPatternTrace;
.super Ljava/lang/Object;
.source "AdPatternTrace.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;
    }
.end annotation


# static fields
.field private static final NORMAL_WATCH_POLL_MS:J = 0x4b0L

.field private static final VISIBLE_X_WATCH_POLL_MS:J = 0x226L

.field private static firstCloseVisibleAtAgeMs:J = -0x1L

.field private static firstVisibleCloseId:Ljava/lang/String; = ""

.field private static lastAcceptedTapAgeMs:J = 0x0L

.field private static lastAcceptedTapMs:J = 0x0L

.field private static lastCountdownSampleMs:J = 0x0L

.field private static lastKnownFamily:Ljava/lang/String; = "unknown"

.field private static lastPeriodicLogMs:J = 0x0L

.field private static lastRewardCountdownBucket:I = -0x1

.field private static lastSignature:Ljava/lang/String; = ""

.field private static lastStallCloseAttemptMs:J = 0x0L

.field private static lastTappedId:Ljava/lang/String; = ""

.field private static noCloseStallLogged:Z = false

.field private static observedAttempt:I = -0x1

.field private static observedRound:I = -0x1

.field private static stallCloseBackoffMs:J = 0x7d0L

.field private static stillPresentLogged:Z

.field private static vungleCountdownLogged:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static classify(Ljava/util/List;Ljava/lang/String;)Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;
    .locals 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;"
        }
    .end annotation

    .line 77
    const-string v0, ""

    if-nez p1, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    move-object/from16 v1, p1

    .line 78
    :goto_0
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 80
    const-string v3, "Vungle"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, "pangle"

    const-string v5, "unity"

    const-string v6, "unknown"

    const-string v7, "mbridge"

    const-string v8, "vungle"

    const-string v9, "applovin"

    if-eqz v3, :cond_1

    move-object v1, v8

    goto :goto_3

    .line 81
    :cond_1
    const-string v3, "AppLovin"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    move-object v1, v9

    goto :goto_3

    .line 82
    :cond_2
    const-string v3, "MBReward"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "MBridge"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_2

    .line 83
    :cond_3
    const-string v3, "Unity"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    move-object v1, v5

    goto :goto_3

    .line 84
    :cond_4
    const-string v3, "Pangle"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v3, "TTFull"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_1

    :cond_5
    move-object v1, v6

    goto :goto_3

    :cond_6
    :goto_1
    move-object v1, v4

    goto :goto_3

    :cond_7
    :goto_2
    move-object v1, v7

    .line 88
    :goto_3
    const-string v3, "playable"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    const-string v11, "video"

    if-eqz v10, :cond_8

    move-object v10, v3

    goto :goto_5

    .line 89
    :cond_8
    const-string v10, "interstitial"

    invoke-virtual {v2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_9

    goto :goto_5

    .line 90
    :cond_9
    invoke-virtual {v2, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_b

    const-string v10, "reward"

    invoke-virtual {v2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_b

    const-string v10, "fullscreen"

    .line 91
    invoke-virtual {v2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_b

    .line 92
    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    goto :goto_4

    :cond_a
    move-object v10, v6

    goto :goto_5

    :cond_b
    :goto_4
    move-object v10, v11

    :goto_5
    const/4 v12, 0x0

    .line 97
    const-string v13, "tree_unlabelled"

    if-eqz p0, :cond_30

    .line 98
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_6
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_2f

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, La/A;

    if-eqz v15, :cond_2e

    .line 99
    iget-boolean v2, v15, La/A;->h:Z

    if-nez v2, :cond_c

    goto/16 :goto_19

    .line 100
    :cond_c
    iget-object v2, v15, La/A;->c:Ljava/lang/String;

    if-nez v2, :cond_d

    move-object v2, v0

    move-object/from16 v16, v2

    goto :goto_7

    :cond_d
    iget-object v2, v15, La/A;->c:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v16, v0

    .line 101
    :goto_7
    iget-object v0, v15, La/A;->e:Ljava/lang/String;

    if-nez v0, :cond_e

    move-object/from16 v17, v1

    move-object/from16 v0, v16

    goto :goto_8

    :cond_e
    iget-object v0, v15, La/A;->e:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v17, v1

    .line 102
    :goto_8
    iget-object v1, v15, La/A;->d:Ljava/lang/String;

    if-nez v1, :cond_f

    move-object/from16 v18, v13

    move-object/from16 v1, v16

    goto :goto_9

    :cond_f
    iget-object v1, v15, La/A;->d:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v18, v13

    .line 103
    :goto_9
    iget-object v13, v15, La/A;->b:Ljava/lang/String;

    if-nez v13, :cond_10

    move-object/from16 v19, v14

    move-object/from16 v13, v16

    goto :goto_a

    :cond_10
    iget-object v13, v15, La/A;->b:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v19, v14

    .line 104
    :goto_a
    iget-object v14, v15, La/A;->a:Ljava/lang/String;

    if-nez v14, :cond_11

    move-object/from16 v14, v16

    goto :goto_b

    :cond_11
    iget-object v14, v15, La/A;->a:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v14

    .line 108
    :goto_b
    invoke-virtual {v13, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v20

    if-nez v20, :cond_12

    invoke-virtual {v14, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_13

    :cond_12
    move-object/from16 v17, v9

    .line 111
    :cond_13
    const-string v14, "tt_video_ad_close"

    invoke-virtual {v2, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v20

    if-nez v20, :cond_14

    move-object/from16 v20, v15

    const-string v15, "tt_full_reward"

    invoke-virtual {v2, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v15

    if-eqz v15, :cond_15

    goto :goto_c

    :cond_14
    move-object/from16 v20, v15

    :goto_c
    move-object/from16 v17, v4

    .line 113
    :cond_15
    const-string v15, "close-or-skip-button"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-nez v21, :cond_16

    move-object/from16 v21, v4

    const-string v4, "endcardiframe"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_17

    const-string v4, "lcec"

    .line 114
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_18

    goto :goto_d

    :cond_16
    move-object/from16 v21, v4

    :cond_17
    :goto_d
    move-object/from16 v17, v8

    .line 115
    :cond_18
    invoke-virtual {v2, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    move-object/from16 v22, v7

    const-string v7, "mbridge_vfpv"

    if-nez v4, :cond_19

    invoke-virtual {v2, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1a

    :cond_19
    move-object/from16 v17, v22

    .line 116
    :cond_1a
    invoke-virtual {v2, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1b

    move-object/from16 v17, v9

    .line 119
    :cond_1b
    const-string v4, "adxbox"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    move-object/from16 v23, v9

    const-string v9, "endcard"

    if-nez v4, :cond_20

    const-string v4, "adximage"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_20

    .line 120
    invoke-virtual {v2, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_20

    invoke-virtual {v13, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_20

    const-string v4, "end card"

    .line 121
    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_20

    const-string v4, "\uc5d4\ub4dc\uce74\ub4dc"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1c

    goto :goto_e

    .line 123
    :cond_1c
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1e

    const-string v4, "interactive-html-stage"

    .line 124
    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1d

    .line 125
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1d

    const-string v4, "video-container"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1d

    .line 126
    invoke-virtual {v13, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1e

    :cond_1d
    move-object v10, v3

    goto :goto_f

    .line 128
    :cond_1e
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_21

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_21

    const-string v4, "videoview"

    .line 129
    invoke-virtual {v13, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1f

    invoke-virtual {v13, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1f

    .line 130
    invoke-virtual {v2, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1f

    const-string v4, "tt_video_reward"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1f

    .line 131
    invoke-virtual {v2, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1f

    const-string v4, "reward in"

    .line 132
    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1f

    const-string v4, "\ubcf4\uc0c1"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_21

    :cond_1f
    move-object v10, v11

    goto :goto_f

    :cond_20
    :goto_e
    move-object v10, v9

    .line 137
    :cond_21
    :goto_f
    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2d

    .line 138
    const-string v4, "close"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2d

    const-string v7, ":id/close"

    invoke-virtual {v2, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_2d

    const-string v7, "android-product-view-close-button"

    .line 139
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2d

    const-string v7, ":id/mbridge_rl_playing_close"

    .line 140
    invoke-virtual {v2, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_2d

    const-string v7, "tt_video_ad_close_layout"

    .line 141
    invoke-virtual {v2, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2d

    const-string v7, "closebutton"

    .line 142
    invoke-virtual {v2, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2d

    const-string v7, "close-or-skip"

    invoke-virtual {v2, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2d

    const-string v7, "close button"

    .line 143
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d

    const-string v0, "\ub2eb\uae30"

    .line 144
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    goto/16 :goto_18

    .line 150
    :cond_22
    const-string v0, "skip"

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    const/4 v7, 0x1

    if-nez v4, :cond_24

    const-string v4, "skip ad"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_24

    const-string v4, "\uac74\ub108\ub6f0\uae30"

    .line 151
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_23

    goto :goto_10

    :cond_23
    const/4 v4, 0x0

    goto :goto_11

    :cond_24
    :goto_10
    move v4, v7

    .line 152
    :goto_11
    const-string v9, "next_button"

    invoke-virtual {v2, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_26

    const-string v9, "next-stage"

    invoke-virtual {v2, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_26

    const-string v9, "next"

    .line 153
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_26

    const-string v9, "\ub2e4\uc74c"

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_25

    goto :goto_12

    :cond_25
    const/4 v9, 0x0

    goto :goto_13

    :cond_26
    :goto_12
    move v9, v7

    .line 154
    :goto_13
    const-string v13, "continue"

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_28

    const-string v13, "\uacc4\uc18d"

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    const-string v1, "alertview_cancel"

    .line 155
    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_27

    goto :goto_14

    :cond_27
    const/4 v7, 0x0

    :cond_28
    :goto_14
    if-nez v12, :cond_2c

    if-nez v4, :cond_29

    if-nez v9, :cond_29

    if-eqz v7, :cond_2c

    :cond_29
    if-eqz v4, :cond_2a

    :goto_15
    move-object v13, v0

    goto :goto_16

    :cond_2a
    if-eqz v9, :cond_2b

    .line 158
    const-string v0, "next_stage"

    goto :goto_15

    :cond_2b
    const-string v0, "resume_dialog"

    goto :goto_15

    :goto_16
    move-object/from16 v12, v20

    goto :goto_17

    :cond_2c
    move-object/from16 v13, v18

    :goto_17
    move-object/from16 v0, v16

    move-object/from16 v1, v17

    goto :goto_1a

    .line 148
    :cond_2d
    :goto_18
    const-string v13, "explicit_close"

    move-object/from16 v26, v13

    move-object/from16 v1, v17

    move-object/from16 v12, v20

    goto :goto_1b

    :cond_2e
    :goto_19
    move-object/from16 v16, v0

    move-object/from16 v17, v1

    move-object/from16 v21, v4

    move-object/from16 v22, v7

    move-object/from16 v23, v9

    move-object/from16 v18, v13

    move-object/from16 v19, v14

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    move-object/from16 v13, v18

    :goto_1a
    move-object/from16 v14, v19

    move-object/from16 v4, v21

    move-object/from16 v7, v22

    move-object/from16 v9, v23

    goto/16 :goto_6

    :cond_2f
    move-object/from16 v16, v0

    move-object/from16 v17, v1

    move-object/from16 v21, v4

    move-object/from16 v22, v7

    move-object/from16 v18, v13

    move-object/from16 v26, v18

    goto :goto_1b

    :cond_30
    move-object/from16 v16, v0

    move-object/from16 v21, v4

    move-object/from16 v22, v7

    move-object/from16 v26, v13

    .line 162
    :goto_1b
    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    .line 165
    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31

    move-object/from16 v0, v22

    .line 166
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31

    move-object/from16 v0, v21

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    :cond_31
    move-object/from16 v25, v11

    goto :goto_1c

    :cond_32
    move-object/from16 v25, v10

    .line 170
    :goto_1c
    new-instance v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;

    if-nez v12, :cond_33

    move-object/from16 v27, v16

    goto :goto_1d

    :cond_33
    iget-object v2, v12, La/A;->c:Ljava/lang/String;

    invoke-static {v2}, Lcom/gajae/teraboxhelper/AdPatternTrace;->safeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v27, v2

    :goto_1d
    const/4 v2, -0x1

    if-nez v12, :cond_34

    move/from16 v28, v2

    goto :goto_1e

    .line 171
    :cond_34
    invoke-virtual {v12}, La/A;->a()I

    move-result v3

    move/from16 v28, v3

    :goto_1e
    if-nez v12, :cond_35

    goto :goto_1f

    :cond_35
    invoke-virtual {v12}, La/A;->b()I

    move-result v2

    :goto_1f
    move/from16 v29, v2

    if-nez p0, :cond_36

    const/16 v30, 0x0

    goto :goto_20

    .line 172
    :cond_36
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v2

    move/from16 v30, v2

    :goto_20
    move-object/from16 v23, v0

    move-object/from16 v24, v1

    invoke-direct/range {v23 .. v30}, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    return-object v0
.end method

.method private static clearTrackingFields()V
    .locals 6

    .line 215
    const-string v0, ""

    sput-object v0, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastSignature:Ljava/lang/String;

    .line 216
    const-string v1, "unknown"

    sput-object v1, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastKnownFamily:Ljava/lang/String;

    const/4 v1, 0x0

    .line 217
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdPatternTrace;->noCloseStallLogged:Z

    const-wide/16 v2, 0x0

    .line 218
    sput-wide v2, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastStallCloseAttemptMs:J

    const-wide/16 v4, 0x7d0

    .line 219
    sput-wide v4, Lcom/gajae/teraboxhelper/AdPatternTrace;->stallCloseBackoffMs:J

    .line 220
    sput-wide v2, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastPeriodicLogMs:J

    .line 221
    sput-wide v2, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastAcceptedTapMs:J

    .line 222
    sput-wide v2, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastAcceptedTapAgeMs:J

    .line 223
    sput-object v0, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastTappedId:Ljava/lang/String;

    .line 224
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdPatternTrace;->stillPresentLogged:Z

    const/4 v4, -0x1

    .line 225
    sput v4, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastRewardCountdownBucket:I

    .line 226
    sput-wide v2, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastCountdownSampleMs:J

    .line 227
    sput-boolean v1, Lcom/gajae/teraboxhelper/AdPatternTrace;->vungleCountdownLogged:Z

    const-wide/16 v1, -0x1

    .line 228
    sput-wide v1, Lcom/gajae/teraboxhelper/AdPatternTrace;->firstCloseVisibleAtAgeMs:J

    .line 229
    sput-object v0, Lcom/gajae/teraboxhelper/AdPatternTrace;->firstVisibleCloseId:Ljava/lang/String;

    return-void
.end method

.method static closeAwarePollMs(JJZ)J
    .locals 2

    if-nez p4, :cond_0

    const-wide/16 v0, 0x0

    cmp-long p4, p2, v0

    if-ltz p4, :cond_0

    cmp-long p4, p0, p2

    if-ltz p4, :cond_0

    sub-long p2, p0, p2

    const-wide/16 v0, 0x2710

    cmp-long p2, p2, v0

    if-gtz p2, :cond_0

    const-wide/16 p2, 0x7530

    cmp-long p0, p0, p2

    if-ltz p0, :cond_0

    const-wide/16 p0, 0x226

    goto :goto_0

    :cond_0
    const-wide/16 p0, 0x4b0

    :goto_0
    return-wide p0
.end method

.method private static emit(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string v0, "event "

    .line 177
    :try_start_0
    const-string v1, "TBHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " {"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static mainFields(II)Ljava/lang/String;
    .locals 2

    .line 182
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\"round\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ",\"attempt\":"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized observe(Ljava/util/List;Ljava/lang/Object;II)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;",
            "Ljava/lang/Object;",
            "II)V"
        }
    .end annotation

    move-object/from16 v0, p1

    const-class v1, Lcom/gajae/teraboxhelper/AdPatternTrace;

    monitor-enter v1

    .line 242
    :try_start_0
    instance-of v2, v0, Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    if-eqz v2, :cond_13

    if-gtz p2, :cond_0

    goto/16 :goto_4

    .line 243
    :cond_0
    move-object v2, v0

    check-cast v2, Lcom/gajae/teraboxhelper/RewardAccessibilityService;

    .line 247
    invoke-static/range {p1 .. p1}, Lcom/gajae/teraboxhelper/Automation;->rememberService(Ljava/lang/Object;)V

    .line 248
    invoke-static/range {p2 .. p3}, Lcom/gajae/teraboxhelper/AdPatternTrace;->reset(II)V

    .line 249
    iget-object v0, v2, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->n:Ljava/lang/String;

    move-object/from16 v3, p0

    invoke-static {v3, v0}, Lcom/gajae/teraboxhelper/AdPatternTrace;->classify(Ljava/util/List;Ljava/lang/String;)Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;

    move-result-object v0

    .line 250
    const-string v4, "unknown"

    iget-object v5, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->family:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 251
    iget-object v4, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->family:Ljava/lang/String;

    sput-object v4, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastKnownFamily:Ljava/lang/String;

    goto :goto_0

    .line 252
    :cond_1
    const-string v4, "unknown"

    sget-object v5, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastKnownFamily:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 253
    new-instance v4, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;

    sget-object v6, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastKnownFamily:Ljava/lang/String;

    iget-object v7, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->type:Ljava/lang/String;

    iget-object v8, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->control:Ljava/lang/String;

    iget-object v9, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->id:Ljava/lang/String;

    iget v10, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->x:I

    iget v11, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->y:I

    iget v12, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->nodes:I

    move-object v5, v4

    invoke-direct/range {v5 .. v12}, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    move-object v0, v4

    .line 257
    :cond_2
    :goto_0
    iget-object v4, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->family:Ljava/lang/String;

    iget-object v5, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->type:Ljava/lang/String;

    invoke-static {v2, v4, v5}, Lcom/gajae/teraboxhelper/Automation;->showAdFamilyLabel(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    sget-wide v4, Lcom/gajae/teraboxhelper/AdPatternTrace;->firstCloseVisibleAtAgeMs:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-gez v4, :cond_3

    const-string v4, "explicit_close"

    iget-object v5, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->control:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v4, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->id:Ljava/lang/String;

    .line 259
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    .line 260
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->currentAdElapsedMs()J

    move-result-wide v4

    sput-wide v4, Lcom/gajae/teraboxhelper/AdPatternTrace;->firstCloseVisibleAtAgeMs:J

    .line 261
    iget-object v4, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->id:Ljava/lang/String;

    sput-object v4, Lcom/gajae/teraboxhelper/AdPatternTrace;->firstVisibleCloseId:Ljava/lang/String;

    .line 262
    const-string v4, "ad_visible_close_first_seen"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p2 .. p3}, Lcom/gajae/teraboxhelper/AdPatternTrace;->mainFields(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ",\"ageMs\":"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v8, Lcom/gajae/teraboxhelper/AdPatternTrace;->firstCloseVisibleAtAgeMs:J

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, ",\"family\":\""

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->family:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\",\"resourceId\":\""

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->id:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\""

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/gajae/teraboxhelper/AdPatternTrace;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    :cond_3
    invoke-static {v2}, Lcom/gajae/teraboxhelper/Automation;->isHostedStorePage(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 271
    invoke-static {v2}, Lcom/gajae/teraboxhelper/Automation;->escapeHostedStorePage(Ljava/lang/Object;)Z

    .line 281
    :cond_4
    invoke-static {v2}, Lcom/gajae/teraboxhelper/Automation;->tryTapTopRightAdvance(Ljava/lang/Object;)Z

    .line 282
    const-string v4, "vungle"

    iget-object v5, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->family:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    const-string v4, "com.dubox.drive"

    iget-object v5, v2, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->o:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 287
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->markVungleAdSeen()V

    .line 288
    const-string v4, "close-or-skip-button"

    iget-object v5, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->id:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    const-string v4, "explicit_close"

    iget-object v5, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->control:Ljava/lang/String;

    .line 289
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 290
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->markVungleCloseSeen()V

    .line 293
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 294
    sget-wide v8, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastCountdownSampleMs:J

    cmp-long v10, v8, v6

    const/4 v11, 0x1

    if-eqz v10, :cond_6

    sub-long v8, v4, v8

    const-wide/16 v12, 0x5dc

    cmp-long v8, v8, v12

    if-ltz v8, :cond_9

    .line 295
    :cond_6
    sput-wide v4, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastCountdownSampleMs:J

    .line 296
    invoke-static/range {p0 .. p0}, Lcom/gajae/teraboxhelper/AdCountdownProbe;->fromSnapshot(Ljava/util/List;)I

    move-result v8

    .line 304
    invoke-static/range {p0 .. p0}, Lcom/gajae/teraboxhelper/AdCountdownProbe;->vungleCountdownVisible(Ljava/util/List;)Z

    move-result v9

    if-ltz v8, :cond_8

    .line 306
    const-string v9, "mbridge"

    iget-object v10, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->family:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 308
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->currentAdElapsedMs()J

    move-result-wide v9

    .line 307
    invoke-static {v8, v9, v10}, Lcom/gajae/teraboxhelper/MBridgeSkipClose;->noteVerifiedRewardCountdown(IJ)V

    .line 312
    :cond_7
    invoke-static {}, Lcom/gajae/teraboxhelper/AdCloseController;->markVungleRewardCountdownSeen()V

    .line 313
    div-int/lit8 v9, v8, 0xa

    .line 314
    sget v10, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastRewardCountdownBucket:I

    if-eq v9, v10, :cond_9

    .line 315
    sput v9, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastRewardCountdownBucket:I

    .line 316
    const-string v9, "ad_reward_countdown_observed"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p2 .. p3}, Lcom/gajae/teraboxhelper/AdPatternTrace;->mainFields(II)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ",\"ageMs\":"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 317
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->currentAdElapsedMs()J

    move-result-wide v12

    invoke-virtual {v10, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v12, ",\"remainingSeconds\":"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ",\"family\":\""

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->family:Ljava/lang/String;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\",\"source\":\"visible_accessibility_node\""

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 316
    invoke-static {v9, v8}, Lcom/gajae/teraboxhelper/AdPatternTrace;->emit(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_8
    if-eqz v9, :cond_9

    .line 322
    sget-boolean v8, Lcom/gajae/teraboxhelper/AdPatternTrace;->vungleCountdownLogged:Z

    if-nez v8, :cond_9

    .line 324
    sput-boolean v11, Lcom/gajae/teraboxhelper/AdPatternTrace;->vungleCountdownLogged:Z

    .line 325
    const-string v8, "vungle_countdown_id_seen"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p2 .. p3}, Lcom/gajae/teraboxhelper/AdPatternTrace;->mainFields(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ",\"ageMs\":"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 326
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->currentAdElapsedMs()J

    move-result-wide v12

    invoke-virtual {v9, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, ",\"source\":\"resource_id\""

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 325
    invoke-static {v8, v9}, Lcom/gajae/teraboxhelper/AdPatternTrace;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 341
    :cond_9
    :goto_1
    const-string v8, "vungle"

    iget-object v9, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->family:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    const-string v8, "com.dubox.drive"

    iget-object v9, v2, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->o:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    .line 342
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->currentAdElapsedMs()J

    move-result-wide v8

    cmp-long v10, v8, v6

    if-ltz v10, :cond_a

    .line 343
    const-string v10, "explicit_close"

    iget-object v12, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->control:Ljava/lang/String;

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a

    .line 344
    invoke-static {v2, v8, v9}, Lcom/gajae/teraboxhelper/AdCloseController;->tryVungleRewardEarlyClose(Lcom/gajae/teraboxhelper/RewardAccessibilityService;J)Z

    .line 364
    :cond_a
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->currentAdElapsedMs()J

    move-result-wide v8

    .line 377
    const-string v10, "com.dubox.drive"

    iget-object v12, v2, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->o:Ljava/lang/String;

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    .line 381
    invoke-static/range {p0 .. p0}, Lcom/gajae/teraboxhelper/Automation;->isDeadHtmlStage(Ljava/util/List;)Z

    move-result v3

    if-eqz v10, :cond_c

    if-nez v3, :cond_c

    .line 382
    const-string v3, "tree_unlabelled"

    iget-object v12, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->control:Ljava/lang/String;

    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    cmp-long v3, v8, v6

    if-ltz v3, :cond_c

    .line 384
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->adStartForCloseGate()J

    move-result-wide v12

    invoke-static {v12, v13}, Lcom/gajae/teraboxhelper/Automation;->mayCloseNow(J)Z

    move-result v3

    if-eqz v3, :cond_c

    sget-wide v12, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastStallCloseAttemptMs:J

    sub-long v12, v4, v12

    sget-wide v14, Lcom/gajae/teraboxhelper/AdPatternTrace;->stallCloseBackoffMs:J

    cmp-long v3, v12, v14

    if-ltz v3, :cond_c

    .line 386
    sput-wide v4, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastStallCloseAttemptMs:J

    .line 387
    invoke-static {v2}, Lcom/gajae/teraboxhelper/Automation;->tapKnownCloseControl(Ljava/lang/Object;)Z

    move-result v2

    .line 388
    const-string v3, "ad_unlabelled_close_attempt"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p2 .. p3}, Lcom/gajae/teraboxhelper/AdPatternTrace;->mainFields(II)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ",\"ageMs\":"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v12, ",\"family\":\""

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->family:Ljava/lang/String;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "\",\"nodes\":"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->nodes:I

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ",\"tapped\":"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v3, v10}, Lcom/gajae/teraboxhelper/AdPatternTrace;->emit(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v2, :cond_b

    const-wide/16 v2, 0x7d0

    .line 398
    sput-wide v2, Lcom/gajae/teraboxhelper/AdPatternTrace;->stallCloseBackoffMs:J

    goto :goto_3

    .line 399
    :cond_b
    sget-wide v2, Lcom/gajae/teraboxhelper/AdPatternTrace;->stallCloseBackoffMs:J

    const-wide/16 v12, 0x1f40

    cmp-long v10, v2, v12

    if-gez v10, :cond_e

    const-wide/16 v12, 0x2

    mul-long/2addr v2, v12

    .line 400
    sput-wide v2, Lcom/gajae/teraboxhelper/AdPatternTrace;->stallCloseBackoffMs:J

    goto :goto_3

    :cond_c
    if-nez v10, :cond_e

    cmp-long v3, v8, v6

    if-ltz v3, :cond_e

    .line 403
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->adStartForCloseGate()J

    move-result-wide v12

    invoke-static {v12, v13}, Lcom/gajae/teraboxhelper/Automation;->mayCloseNow(J)Z

    move-result v3

    if-eqz v3, :cond_e

    sget-wide v12, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastStallCloseAttemptMs:J

    sub-long v12, v4, v12

    sget-wide v14, Lcom/gajae/teraboxhelper/AdPatternTrace;->stallCloseBackoffMs:J

    cmp-long v3, v12, v14

    if-ltz v3, :cond_e

    .line 409
    sput-wide v4, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastStallCloseAttemptMs:J

    .line 410
    invoke-static {v2}, Lcom/gajae/teraboxhelper/Automation;->bringHostToFront(Ljava/lang/Object;)Z

    move-result v3

    .line 411
    const-string v10, "ad_host_not_front"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p2 .. p3}, Lcom/gajae/teraboxhelper/AdPatternTrace;->mainFields(II)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ",\"ageMs\":"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v13, ",\"foreground\":\""

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 413
    iget-object v13, v2, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->o:Ljava/lang/String;

    if-nez v13, :cond_d

    const-string v2, ""

    goto :goto_2

    :cond_d
    iget-object v2, v2, Lcom/gajae/teraboxhelper/RewardAccessibilityService;->o:Ljava/lang/String;

    :goto_2
    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\",\"restored\":"

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 411
    invoke-static {v10, v2}, Lcom/gajae/teraboxhelper/AdPatternTrace;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 416
    :cond_e
    :goto_3
    sget-boolean v2, Lcom/gajae/teraboxhelper/AdPatternTrace;->noCloseStallLogged:Z

    if-nez v2, :cond_f

    const-wide/32 v2, 0xea60

    cmp-long v2, v8, v2

    if-ltz v2, :cond_f

    sget-wide v2, Lcom/gajae/teraboxhelper/AdPatternTrace;->firstCloseVisibleAtAgeMs:J

    cmp-long v2, v2, v6

    if-gez v2, :cond_f

    const-string v2, "tree_unlabelled"

    iget-object v3, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->control:Ljava/lang/String;

    .line 417
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 418
    sput-boolean v11, Lcom/gajae/teraboxhelper/AdPatternTrace;->noCloseStallLogged:Z

    .line 419
    const-string v2, "ad_no_visible_close_60s"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p2 .. p3}, Lcom/gajae/teraboxhelper/AdPatternTrace;->mainFields(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ",\"ageMs\":"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 420
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->currentAdElapsedMs()J

    move-result-wide v8

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, ",\"lastKnownFamily\":\""

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v8, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastKnownFamily:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\",\"nodes\":"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->nodes:I

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ",\"interaction\":false"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 419
    invoke-static {v2, v3}, Lcom/gajae/teraboxhelper/AdPatternTrace;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 425
    :cond_f
    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->signature()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastSignature:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v2, v11

    if-nez v2, :cond_10

    .line 426
    sget-wide v8, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastPeriodicLogMs:J

    sub-long v8, v4, v8

    const-wide/16 v12, 0x2ee0

    cmp-long v3, v8, v12

    if-ltz v3, :cond_11

    .line 427
    :cond_10
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->currentAdElapsedMs()J

    move-result-wide v8

    .line 428
    const-string v3, "ad_pattern_observed"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p2 .. p3}, Lcom/gajae/teraboxhelper/AdPatternTrace;->mainFields(II)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ",\"ageMs\":"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, ",\"family\":\""

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->family:Ljava/lang/String;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\",\"control\":\""

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->control:Ljava/lang/String;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\",\"resourceId\":\""

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->id:Ljava/lang/String;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\",\"centerX\":"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->x:I

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ",\"centerY\":"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->y:I

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ",\"nodes\":"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->nodes:I

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ",\"changed\":"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/gajae/teraboxhelper/AdPatternTrace;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 436
    invoke-virtual {v0}, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->signature()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastSignature:Ljava/lang/String;

    .line 437
    sput-wide v4, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastPeriodicLogMs:J

    .line 439
    :cond_11
    sget-boolean v2, Lcom/gajae/teraboxhelper/AdPatternTrace;->stillPresentLogged:Z

    if-nez v2, :cond_12

    sget-wide v2, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastAcceptedTapMs:J

    cmp-long v6, v2, v6

    if-lez v6, :cond_12

    sub-long v2, v4, v2

    const-wide/16 v6, 0x9c4

    cmp-long v2, v2, v6

    if-ltz v2, :cond_12

    sget-object v2, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastTappedId:Ljava/lang/String;

    .line 441
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_12

    sget-object v2, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastTappedId:Ljava/lang/String;

    iget-object v3, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 442
    sput-boolean v11, Lcom/gajae/teraboxhelper/AdPatternTrace;->stillPresentLogged:Z

    .line 443
    const-string v2, "ad_close_still_visible_after_dispatch"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p2 .. p3}, Lcom/gajae/teraboxhelper/AdPatternTrace;->mainFields(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ",\"elapsedSinceTapMs\":"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v6, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastAcceptedTapMs:J

    sub-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ",\"firstTapWatchMs\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v4, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastAcceptedTapAgeMs:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ",\"family\":\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->family:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\",\"resourceId\":\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/gajae/teraboxhelper/AdPatternTrace$Pattern;->id:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\""

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/gajae/teraboxhelper/AdPatternTrace;->emit(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 449
    :cond_12
    monitor-exit v1

    return-void

    .line 242
    :cond_13
    :goto_4
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized onCloseAttempt(La/A;Ljava/lang/String;ZIIJ)V
    .locals 5

    const-class v0, Lcom/gajae/teraboxhelper/AdPatternTrace;

    monitor-enter v0

    if-lez p3, :cond_3

    if-nez p0, :cond_0

    goto/16 :goto_1

    .line 455
    :cond_0
    :try_start_0
    invoke-static {p3, p4}, Lcom/gajae/teraboxhelper/AdPatternTrace;->reset(II)V

    .line 456
    iget-object p0, p0, La/A;->c:Ljava/lang/String;

    invoke-static {p0}, Lcom/gajae/teraboxhelper/AdPatternTrace;->safeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 458
    sget-wide v1, Lcom/gajae/teraboxhelper/AdPatternTrace;->firstCloseVisibleAtAgeMs:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-ltz v1, :cond_1

    sget-object v1, Lcom/gajae/teraboxhelper/AdPatternTrace;->firstVisibleCloseId:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 459
    sget-wide v1, Lcom/gajae/teraboxhelper/AdPatternTrace;->firstCloseVisibleAtAgeMs:J

    sub-long v1, p5, v1

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    goto :goto_0

    :cond_1
    const-wide/16 v1, -0x1

    .line 460
    :goto_0
    const-string v3, "ad_close_dispatch_observed"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p3, p4}, Lcom/gajae/teraboxhelper/AdPatternTrace;->mainFields(II)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ",\"watchedMs\":"

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p5, p6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, ",\"visibleToDispatchMs\":"

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, ",\"path\":\""

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 463
    invoke-static {p1}, Lcom/gajae/teraboxhelper/AdPatternTrace;->safeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"resourceId\":\""

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"dispatchAccepted\":"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ",\"dismissalConfirmed\":false"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 460
    invoke-static {v3, p1}, Lcom/gajae/teraboxhelper/AdPatternTrace;->emit(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_2

    .line 468
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    sput-wide p1, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastAcceptedTapMs:J

    .line 469
    sput-wide p5, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastAcceptedTapAgeMs:J

    .line 470
    sput-object p0, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastTappedId:Ljava/lang/String;

    const/4 p0, 0x0

    .line 471
    sput-boolean p0, Lcom/gajae/teraboxhelper/AdPatternTrace;->stillPresentLogged:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 473
    :cond_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 454
    :cond_3
    :goto_1
    monitor-exit v0

    return-void
.end method

.method public static declared-synchronized onReturned(II)V
    .locals 7

    const-class v0, Lcom/gajae/teraboxhelper/AdPatternTrace;

    monitor-enter v0

    if-gtz p0, :cond_0

    .line 477
    monitor-exit v0

    return-void

    .line 478
    :cond_0
    :try_start_0
    sget v1, Lcom/gajae/teraboxhelper/AdPatternTrace;->observedRound:I

    if-ne p0, v1, :cond_1

    sget v1, Lcom/gajae/teraboxhelper/AdPatternTrace;->observedAttempt:I

    if-eq p1, v1, :cond_2

    :cond_1
    invoke-static {p0, p1}, Lcom/gajae/teraboxhelper/AdPatternTrace;->reset(II)V

    .line 479
    :cond_2
    sget-wide v1, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastAcceptedTapMs:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-gtz v1, :cond_3

    const-wide/16 v1, -0x1

    goto :goto_0

    .line 480
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v5, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastAcceptedTapMs:J

    sub-long/2addr v1, v5

    .line 481
    :goto_0
    const-string v5, "ad_close_screen_return_confirmed"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0, p1}, Lcom/gajae/teraboxhelper/AdPatternTrace;->mainFields(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ",\"msAfterLastDispatch\":"

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, ",\"dismissalConfirmed\":true"

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Lcom/gajae/teraboxhelper/AdPatternTrace;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 484
    sput-wide v3, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastAcceptedTapMs:J

    .line 485
    const-string p0, ""

    sput-object p0, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastTappedId:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 486
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized recommendedWatchPollMs()J
    .locals 9

    const-class v0, Lcom/gajae/teraboxhelper/AdPatternTrace;

    monitor-enter v0

    .line 198
    :try_start_0
    invoke-static {}, Lcom/gajae/teraboxhelper/Automation;->currentAdElapsedMs()J

    move-result-wide v1

    sget-wide v3, Lcom/gajae/teraboxhelper/AdPatternTrace;->firstCloseVisibleAtAgeMs:J

    sget-wide v5, Lcom/gajae/teraboxhelper/AdPatternTrace;->lastAcceptedTapMs:J

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-lez v5, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    :goto_0
    invoke-static {v1, v2, v3, v4, v5}, Lcom/gajae/teraboxhelper/AdPatternTrace;->closeAwarePollMs(JJZ)J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-wide v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static reset(II)V
    .locals 1

    .line 233
    sget v0, Lcom/gajae/teraboxhelper/AdPatternTrace;->observedRound:I

    if-ne p0, v0, :cond_0

    sget v0, Lcom/gajae/teraboxhelper/AdPatternTrace;->observedAttempt:I

    if-ne p1, v0, :cond_0

    return-void

    .line 234
    :cond_0
    sput p0, Lcom/gajae/teraboxhelper/AdPatternTrace;->observedRound:I

    .line 235
    sput p1, Lcom/gajae/teraboxhelper/AdPatternTrace;->observedAttempt:I

    .line 236
    invoke-static {}, Lcom/gajae/teraboxhelper/AdPatternTrace;->clearTrackingFields()V

    return-void
.end method

.method public static declared-synchronized resetForNewAd()V
    .locals 2

    const-class v0, Lcom/gajae/teraboxhelper/AdPatternTrace;

    monitor-enter v0

    const/4 v1, -0x1

    .line 209
    :try_start_0
    sput v1, Lcom/gajae/teraboxhelper/AdPatternTrace;->observedRound:I

    .line 210
    sput v1, Lcom/gajae/teraboxhelper/AdPatternTrace;->observedAttempt:I

    .line 211
    invoke-static {}, Lcom/gajae/teraboxhelper/AdPatternTrace;->clearTrackingFields()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 212
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static safeId(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    if-nez p0, :cond_0

    .line 64
    const-string p0, ""

    return-object p0

    .line 65
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 66
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_6

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/16 v3, 0x48

    if-ge v2, v3, :cond_6

    .line 67
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x61

    if-lt v2, v3, :cond_1

    const/16 v3, 0x7a

    if-le v2, v3, :cond_4

    :cond_1
    const/16 v3, 0x41

    if-lt v2, v3, :cond_2

    const/16 v3, 0x5a

    if-le v2, v3, :cond_4

    :cond_2
    const/16 v3, 0x30

    if-lt v2, v3, :cond_3

    const/16 v3, 0x39

    if-le v2, v3, :cond_4

    :cond_3
    const/16 v3, 0x2d

    if-eq v2, v3, :cond_4

    const/16 v3, 0x5f

    if-eq v2, v3, :cond_4

    const/16 v3, 0x2e

    if-eq v2, v3, :cond_4

    const/16 v3, 0x2f

    if-eq v2, v3, :cond_4

    const/16 v3, 0x3a

    if-ne v2, v3, :cond_5

    .line 70
    :cond_4
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 72
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
