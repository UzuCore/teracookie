.class public final La/A;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/String;

.field public final f:Z

.field public final g:Z

.field public final h:Z

.field public final i:I

.field public final j:I

.field public final k:I

.field public final l:I

.field public final m:F

.field public final n:F


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZIIIILa/d;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    if-nez p1, :cond_0

    move-object p1, v0

    :cond_0
    iput-object p1, p0, La/A;->a:Ljava/lang/String;

    if-nez p2, :cond_1

    move-object p2, v0

    :cond_1
    iput-object p2, p0, La/A;->b:Ljava/lang/String;

    if-nez p3, :cond_2

    move-object p3, v0

    :cond_2
    iput-object p3, p0, La/A;->c:Ljava/lang/String;

    if-nez p4, :cond_3

    move-object p4, v0

    :cond_3
    iput-object p4, p0, La/A;->d:Ljava/lang/String;

    if-nez p5, :cond_4

    move-object p5, v0

    :cond_4
    iput-object p5, p0, La/A;->e:Ljava/lang/String;

    iput-boolean p6, p0, La/A;->f:Z

    iput-boolean p7, p0, La/A;->g:Z

    iput-boolean p8, p0, La/A;->h:Z

    iput p9, p0, La/A;->i:I

    iput p10, p0, La/A;->j:I

    invoke-static {p9, p11}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, La/A;->k:I

    invoke-static {p10, p12}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, La/A;->l:I

    iget p3, p13, La/d;->e:I

    invoke-static {p9, p3}, La/A;->h(II)F

    iget p4, p13, La/d;->f:I

    invoke-static {p10, p4}, La/A;->h(II)F

    move-result p5

    iput p5, p0, La/A;->m:F

    invoke-static {p1, p3}, La/A;->h(II)F

    invoke-static {p2, p4}, La/A;->h(II)F

    move-result p1

    iput p1, p0, La/A;->n:F

    return-void
.end method

.method public static h(II)F
    .locals 1

    int-to-float p0, p0

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p0, p1

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method


# virtual methods
.method public final a()I
    .locals 2

    invoke-virtual {p0}, La/A;->f()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iget v1, p0, La/A;->i:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final b()I
    .locals 2

    invoke-virtual {p0}, La/A;->c()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iget v1, p0, La/A;->j:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final c()I
    .locals 2

    iget v0, p0, La/A;->l:I

    iget v1, p0, La/A;->j:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public final d()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, La/A;->d:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v0, p0, La/A;->e:Ljava/lang/String;

    :cond_0
    return-object v0
.end method

.method public final e()Ljava/lang/String;
    .locals 3

    const/16 v0, 0x2f

    iget-object v1, p0, La/A;->c:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :cond_0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_0

    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    return-object v1
.end method

.method public final f()I
    .locals 2

    iget v0, p0, La/A;->k:I

    iget v1, p0, La/A;->i:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public final g(Ljava/lang/String;)Z
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, La/A;->e()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
