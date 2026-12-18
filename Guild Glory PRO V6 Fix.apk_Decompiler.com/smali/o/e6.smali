###### Class o.e6 (o.e6)
.class public abstract Lo/e6;
.super Lo/m6;
.source "SourceFile"


# direct methods
.method public static A(Ljava/lang/String;[Ljava/lang/String;ZI)Lo/t;
    .registers 6

    if-ltz p3, :cond_17

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    const-string v0, "asList(...)"

    invoke-static {v0, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Lo/t;

    new-instance v1, Lo/n6;

    invoke-direct {v1, p1, p2}, Lo/n6;-><init>(Ljava/util/List;Z)V

    const/4 p1, 0x0

    invoke-direct {v0, p0, p1, p3, v1}, Lo/t;-><init>(Ljava/lang/String;IILo/n6;)V

    return-object v0

    :cond_17
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Limit must be non-negative, but was "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static final B(IILjava/lang/CharSequence;Ljava/lang/String;Z)Z
    .registers 9

    const-string v0, "<this>"

    invoke-static {v0, p3}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "other"

    invoke-static {v0, p2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v0, 0x0

    if-ltz p0, :cond_4a

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, p1

    if-ltz v1, :cond_4a

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    sub-int/2addr v1, p1

    if-le p0, v1, :cond_1c

    goto :goto_4a

    :cond_1c
    move v1, v0

    :goto_1d
    if-ge v1, p1, :cond_48

    invoke-virtual {p3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    add-int v3, p0, v1

    invoke-interface {p2, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    if-ne v2, v3, :cond_2c

    goto :goto_45

    :cond_2c
    if-nez p4, :cond_2f

    goto :goto_44

    :cond_2f
    invoke-static {v2}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v2

    invoke-static {v3}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v3

    if-eq v2, v3, :cond_45

    invoke-static {v2}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v2

    invoke-static {v3}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v3

    if-ne v2, v3, :cond_44

    goto :goto_45

    :cond_44
    :goto_44
    return v0

    :cond_45
    :goto_45
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    :cond_48
    const/4 p0, 0x1

    return p0

    :cond_4a
    :goto_4a
    return v0
.end method

.method public static C(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, "<this>"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "substring(...)"

    invoke-static {p1, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_18
    return-object p0
.end method

.method public static D(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x6

    const/4 v1, 0x0

    invoke-static {v1, v0, p0, p1, v1}, Lo/e6;->y(IILjava/lang/CharSequence;Ljava/lang/String;Z)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_a

    goto :goto_13

    :cond_a
    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string p1, "substring(...)"

    invoke-static {p1, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_13
    return-object p0
.end method

.method public static E(ILjava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, "<this>"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    if-ltz p0, :cond_19

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-le p0, v0, :cond_e

    move p0, v0

    :cond_e
    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string p1, "substring(...)"

    invoke-static {p1, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0

    :cond_19
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Requested character count "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " is less than zero."

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .registers 8

    const-string v0, "<this>"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_e
    if-gt v3, v0, :cond_38

    if-nez v4, :cond_14

    move v5, v3

    goto :goto_15

    :cond_14
    move v5, v0

    :goto_15
    invoke-interface {p0, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v6

    if-nez v6, :cond_28

    invoke-static {v5}, Ljava/lang/Character;->isSpaceChar(C)Z

    move-result v5

    if-eqz v5, :cond_26

    goto :goto_28

    :cond_26
    move v5, v2

    goto :goto_29

    :cond_28
    :goto_28
    move v5, v1

    :goto_29
    if-nez v4, :cond_32

    if-nez v5, :cond_2f

    move v4, v1

    goto :goto_e

    :cond_2f
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    :cond_32
    if-nez v5, :cond_35

    goto :goto_38

    :cond_35
    add-int/lit8 v0, v0, -0x1

    goto :goto_e

    :cond_38
    :goto_38
    add-int/2addr v0, v1

    invoke-interface {p0, v3, v0}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    const-string v0, "<this>"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {v1, v0, p0, p1, v1}, Lo/e6;->y(IILjava/lang/CharSequence;Ljava/lang/String;Z)I

    move-result p0

    if-ltz p0, :cond_e

    const/4 v1, 0x1

    :cond_e
    return v1
.end method

.method public static final x(Ljava/lang/CharSequence;Ljava/lang/String;IZ)I
    .registers 12

    const-string v0, "<this>"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "string"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    if-nez p3, :cond_18

    instance-of v0, p0, Ljava/lang/String;

    if-nez v0, :cond_11

    goto :goto_18

    :cond_11
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p0

    goto :goto_61

    :cond_18
    :goto_18
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    new-instance v1, Lo/z0;

    if-gez p2, :cond_21

    const/4 p2, 0x0

    :cond_21
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-le v0, v2, :cond_28

    move v0, v2

    :cond_28
    const/4 v2, 0x1

    invoke-direct {v1, p2, v0, v2}, Lo/x0;-><init>(III)V

    instance-of v0, p0, Ljava/lang/String;

    iget v1, v1, Lo/x0;->b:I

    if-eqz v0, :cond_4d

    if-le p2, v1, :cond_35

    goto :goto_60

    :cond_35
    :goto_35
    move-object v4, p0

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v3, 0x0

    move-object v2, p1

    move v5, p2

    move v7, p3

    invoke-static/range {v2 .. v7}, Lo/m6;->t(Ljava/lang/String;ILjava/lang/String;IIZ)Z

    move-result v0

    if-eqz v0, :cond_48

    :goto_46
    move p0, p2

    goto :goto_61

    :cond_48
    if-eq p2, v1, :cond_60

    add-int/lit8 p2, p2, 0x1

    goto :goto_35

    :cond_4d
    if-le p2, v1, :cond_50

    goto :goto_60

    :cond_50
    :goto_50
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {p2, v0, p0, p1, p3}, Lo/e6;->B(IILjava/lang/CharSequence;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_5b

    goto :goto_46

    :cond_5b
    if-eq p2, v1, :cond_60

    add-int/lit8 p2, p2, 0x1

    goto :goto_50

    :cond_60
    :goto_60
    const/4 p0, -0x1

    :goto_61
    return p0
.end method

.method public static synthetic y(IILjava/lang/CharSequence;Ljava/lang/String;Z)I
    .registers 7

    and-int/lit8 v0, p1, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move p0, v1

    :cond_6
    and-int/lit8 p1, p1, 0x4

    if-eqz p1, :cond_b

    move p4, v1

    :cond_b
    invoke-static {p2, p3, p0, p4}, Lo/e6;->x(Ljava/lang/CharSequence;Ljava/lang/String;IZ)I

    move-result p0

    return p0
.end method

.method public static z(Ljava/lang/CharSequence;)Z
    .registers 5

    const-string v0, "<this>"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v0, 0x0

    move v1, v0

    :goto_7
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-ge v1, v2, :cond_20

    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v3

    if-nez v3, :cond_1d

    invoke-static {v2}, Ljava/lang/Character;->isSpaceChar(C)Z

    move-result v2

    if-eqz v2, :cond_21

    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_20
    const/4 v0, 0x1

    :cond_21
    return v0
.end method
