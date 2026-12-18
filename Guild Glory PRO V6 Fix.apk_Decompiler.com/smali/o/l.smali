###### Class o.l (o.l)
.class public abstract Lo/l;
.super Lo/r;
.source "SourceFile"


# direct methods
.method public static v(Ljava/util/List;)Ljava/lang/Object;
    .registers 2

    const-string v0, "<this>"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_11
    new-instance p0, Ljava/util/NoSuchElementException;

    const-string v0, "List is empty."

    invoke-direct {p0, v0}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static w(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;I)Ljava/lang/String;
    .registers 8

    and-int/lit8 v0, p5, 0x2

    const-string v1, ""

    if-eqz v0, :cond_7

    move-object p2, v1

    :cond_7
    and-int/lit8 v0, p5, 0x4

    if-eqz v0, :cond_c

    move-object p3, v1

    :cond_c
    and-int/lit8 p5, p5, 0x20

    if-eqz p5, :cond_11

    const/4 p4, 0x0

    :cond_11
    const-string p5, "<this>"

    invoke-static {p5, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p5, "prefix"

    invoke-static {p5, p2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p5, "postfix"

    invoke-static {p5, p3}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p2, 0x0

    :goto_2d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    add-int/2addr p2, v1

    if-le p2, v1, :cond_3e

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    :cond_3e
    if-eqz p4, :cond_4a

    invoke-interface {p4, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    goto :goto_2d

    :cond_4a
    if-nez v0, :cond_4d

    goto :goto_4f

    :cond_4d
    instance-of v1, v0, Ljava/lang/CharSequence;

    :goto_4f
    if-eqz v1, :cond_57

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    goto :goto_2d

    :cond_57
    instance-of v1, v0, Ljava/lang/Character;

    if-eqz v1, :cond_65

    check-cast v0, Ljava/lang/Character;

    invoke-virtual {v0}, Ljava/lang/Character;->charValue()C

    move-result v0

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/Appendable;

    goto :goto_2d

    :cond_65
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    goto :goto_2d

    :cond_6d
    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "toString(...)"

    invoke-static {p1, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0
.end method

.method public static final x(Ljava/util/AbstractCollection;)Ljava/util/List;
    .registers 3

    sget-object v0, Lo/v;->a:Lo/v;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v1

    if-eqz v1, :cond_2e

    const/4 v0, 0x1

    if-eq v1, v0, :cond_11

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_2e

    :cond_11
    instance-of v0, p0, Ljava/util/List;

    if-eqz v0, :cond_1d

    check-cast p0, Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    goto :goto_25

    :cond_1d
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    :goto_25
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string p0, "singletonList(...)"

    invoke-static {p0, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2e
    :goto_2e
    return-object v0
.end method
