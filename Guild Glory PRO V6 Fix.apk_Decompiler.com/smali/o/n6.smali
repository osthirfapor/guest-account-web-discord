###### Class o.n6 (o.n6)
.class public final Lo/n6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function2;
.implements Lkotlin/jvm/internal/FunctionBase;
.implements Ljava/io/Serializable;


# instance fields
.field public final a:I

.field public final synthetic b:Ljava/util/List;

.field public final synthetic c:Z


# direct methods
.method public constructor <init>(Ljava/util/List;Z)V
    .registers 3

    iput-object p1, p0, Lo/n6;->b:Ljava/util/List;

    iput-boolean p2, p0, Lo/n6;->c:Z

    const/4 p1, 0x2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lo/n6;->a:I

    return-void
.end method


# virtual methods
.method public final getArity()I
    .registers 2

    iget v0, p0, Lo/n6;->a:I

    return v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    check-cast p1, Ljava/lang/CharSequence;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    const-string v0, "$this$$receiver"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, p0, Lo/n6;->b:Ljava/util/List;

    const/4 v1, 0x0

    const/4 v2, 0x0

    iget-boolean v9, p0, Lo/n6;->c:Z

    const/4 v3, 0x1

    if-nez v9, :cond_4e

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v4

    if-ne v4, v3, :cond_4e

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-eqz v4, :cond_46

    if-ne v4, v3, :cond_3e

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v3, 0x4

    invoke-static {p2, v3, p1, v0, v1}, Lo/e6;->y(IILjava/lang/CharSequence;Ljava/lang/String;Z)I

    move-result p1

    if-gez p1, :cond_33

    goto/16 :goto_cd

    :cond_33
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance p2, Lo/j4;

    invoke-direct {p2, p1, v0}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_ce

    :cond_3e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "List has more than one element."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_46
    new-instance p1, Ljava/util/NoSuchElementException;

    const-string p2, "List is empty."

    invoke-direct {p1, p2}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4e
    new-instance v4, Lo/z0;

    if-gez p2, :cond_53

    move p2, v1

    :cond_53
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-direct {v4, p2, v1, v3}, Lo/x0;-><init>(III)V

    instance-of v1, p1, Ljava/lang/String;

    iget v10, v4, Lo/x0;->b:I

    if-eqz v1, :cond_9a

    if-le p2, v10, :cond_64

    goto/16 :goto_cd

    :cond_64
    :goto_64
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_68
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_86

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v3, v11

    check-cast v3, Ljava/lang/String;

    move-object v5, p1

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v4, 0x0

    move v6, p2

    move v8, v9

    invoke-static/range {v3 .. v8}, Lo/m6;->t(Ljava/lang/String;ILjava/lang/String;IIZ)Z

    move-result v3

    if-eqz v3, :cond_68

    goto :goto_87

    :cond_86
    move-object v11, v2

    :goto_87
    check-cast v11, Ljava/lang/String;

    if-eqz v11, :cond_95

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance p2, Lo/j4;

    invoke-direct {p2, p1, v11}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_ce

    :cond_95
    if-eq p2, v10, :cond_cd

    add-int/lit8 p2, p2, 0x1

    goto :goto_64

    :cond_9a
    if-le p2, v10, :cond_9d

    goto :goto_cd

    :cond_9d
    :goto_9d
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    invoke-static {p2, v5, p1, v4, v9}, Lo/e6;->B(IILjava/lang/CharSequence;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_a1

    goto :goto_ba

    :cond_b9
    move-object v3, v2

    :goto_ba
    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_c8

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance p2, Lo/j4;

    invoke-direct {p2, p1, v3}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_ce

    :cond_c8
    if-eq p2, v10, :cond_cd

    add-int/lit8 p2, p2, 0x1

    goto :goto_9d

    :cond_cd
    :goto_cd
    move-object p2, v2

    :goto_ce
    if-eqz p2, :cond_e3

    iget-object p1, p2, Lo/j4;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance v2, Lo/j4;

    iget-object p2, p2, Lo/j4;->a:Ljava/lang/Object;

    invoke-direct {v2, p2, p1}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_e3
    return-object v2
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    sget-object v0, Lo/q4;->a:Lo/r4;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getGenericInterfaces()[Ljava/lang/reflect/Type;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "kotlin.jvm.functions."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_22

    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :cond_22
    const-string v1, "renderLambdaToString(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method
