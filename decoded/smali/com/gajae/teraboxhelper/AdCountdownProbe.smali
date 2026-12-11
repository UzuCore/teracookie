.class final Lcom/gajae/teraboxhelper/AdCountdownProbe;
.super Ljava/lang/Object;
.source "AdCountdownProbe.java"


# static fields
.field private static final KO_AFTER:Ljava/util/regex/Pattern;

.field private static final KO_BEFORE:Ljava/util/regex/Pattern;

.field private static final REWARD_IN:Ljava/util/regex/Pattern;

.field private static final REWARD_LEFT:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    const-string v0, "(?i)\\b(\\d{1,3})\\s*s(?:ec(?:ond)?s?)?\\s*left\\s*(?:to\\s+be\\s+rewarded|for\\s+(?:the\\s+)?reward)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gajae/teraboxhelper/AdCountdownProbe;->REWARD_LEFT:Ljava/util/regex/Pattern;

    .line 18
    const-string v0, "(?i)\\breward(?:s|ed)?\\s+(?:in|after)\\s+(\\d{1,3})\\s*s(?:ec(?:ond)?s?)?\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gajae/teraboxhelper/AdCountdownProbe;->REWARD_IN:Ljava/util/regex/Pattern;

    .line 20
    const-string v0, "\ubcf4\uc0c1(?:\uae4c\uc9c0|\uc740|\uc744)?\\s*(\\d{1,3})\\s*\ucd08"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gajae/teraboxhelper/AdCountdownProbe;->KO_BEFORE:Ljava/util/regex/Pattern;

    .line 22
    const-string v0, "(\\d{1,3})\\s*\ucd08\\s*(?:\ud6c4\\s*\ubcf4\uc0c1|\ub0a8(?:\uc74c|\uc558\uc2b5\ub2c8\ub2e4)\\s*.*?\ubcf4\uc0c1)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gajae/teraboxhelper/AdCountdownProbe;->KO_AFTER:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fromLabel(Ljava/lang/String;)I
    .locals 5

    const/4 v0, -0x1

    if-eqz p0, :cond_3

    .line 28
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xb4

    if-le v1, v2, :cond_0

    goto :goto_2

    .line 29
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 30
    sget-object v1, Lcom/gajae/teraboxhelper/AdCountdownProbe;->REWARD_LEFT:Ljava/util/regex/Pattern;

    sget-object v2, Lcom/gajae/teraboxhelper/AdCountdownProbe;->REWARD_IN:Ljava/util/regex/Pattern;

    sget-object v3, Lcom/gajae/teraboxhelper/AdCountdownProbe;->KO_BEFORE:Ljava/util/regex/Pattern;

    sget-object v4, Lcom/gajae/teraboxhelper/AdCountdownProbe;->KO_AFTER:Ljava/util/regex/Pattern;

    filled-new-array {v1, v2, v3, v4}, [Ljava/util/regex/Pattern;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_3

    aget-object v3, v1, v2

    .line 32
    invoke-virtual {v3, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 33
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v4, 0x1

    .line 35
    :try_start_0
    invoke-virtual {v3, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-ltz v3, :cond_2

    const/16 v4, 0x258

    if-gt v3, v4, :cond_2

    return v3

    :catch_0
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return v0
.end method

.method static fromSnapshot(Ljava/util/List;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La/A;",
            ">;)I"
        }
    .end annotation

    const/4 v0, -0x1

    if-eqz p0, :cond_3

    .line 43
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 45
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_1

    .line 46
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_2

    goto :goto_0

    .line 47
    :cond_2
    iget-object v2, v1, La/A;->d:Ljava/lang/String;

    invoke-static {v2}, Lcom/gajae/teraboxhelper/AdCountdownProbe;->fromLabel(Ljava/lang/String;)I

    move-result v2

    .line 48
    iget-object v1, v1, La/A;->e:Ljava/lang/String;

    invoke-static {v1}, Lcom/gajae/teraboxhelper/AdCountdownProbe;->fromLabel(Ljava/lang/String;)I

    move-result v1

    .line 49
    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_0

    :cond_3
    :goto_1
    return v0
.end method

.method static vungleCountdownVisible(Ljava/util/List;)Z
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

    if-nez p0, :cond_0

    return v0

    .line 75
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/A;

    if-eqz v1, :cond_1

    .line 76
    iget-boolean v2, v1, La/A;->h:Z

    if-nez v2, :cond_2

    goto :goto_0

    .line 77
    :cond_2
    iget-object v2, v1, La/A;->c:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v1, v1, La/A;->c:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "countdown"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_3
    return v0
.end method
