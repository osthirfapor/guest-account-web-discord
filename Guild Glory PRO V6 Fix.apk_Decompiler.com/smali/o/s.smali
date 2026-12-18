###### Class o.s (o.s)
.class public final Lo/s;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:Lo/z0;

.field public e:I

.field public final synthetic f:Lo/t;


# direct methods
.method public constructor <init>(Lo/t;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/s;->f:Lo/t;

    const/4 v0, -0x1

    iput v0, p0, Lo/s;->a:I

    iget v0, p1, Lo/t;->b:I

    iget-object p1, p1, Lo/t;->a:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Lo/a1;->i(III)I

    move-result p1

    iput p1, p0, Lo/s;->b:I

    iput p1, p0, Lo/s;->c:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 10

    iget v0, p0, Lo/s;->c:I

    const/4 v1, 0x0

    if-gez v0, :cond_c

    iput v1, p0, Lo/s;->a:I

    const/4 v0, 0x0

    iput-object v0, p0, Lo/s;->d:Lo/z0;

    goto/16 :goto_80

    :cond_c
    iget-object v2, p0, Lo/s;->f:Lo/t;

    iget v3, v2, Lo/t;->c:I

    const-string v4, "<this>"

    const/4 v5, 0x1

    iget-object v6, v2, Lo/t;->a:Ljava/lang/String;

    const/4 v7, -0x1

    if-lez v3, :cond_1f

    iget v8, p0, Lo/s;->e:I

    add-int/2addr v8, v5

    iput v8, p0, Lo/s;->e:I

    if-ge v8, v3, :cond_25

    :cond_1f
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v3

    if-le v0, v3, :cond_39

    :cond_25
    new-instance v0, Lo/z0;

    iget v1, p0, Lo/s;->b:I

    invoke-static {v4, v6}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v5

    invoke-direct {v0, v1, v2, v5}, Lo/x0;-><init>(III)V

    iput-object v0, p0, Lo/s;->d:Lo/z0;

    iput v7, p0, Lo/s;->c:I

    goto :goto_7e

    :cond_39
    iget-object v0, v2, Lo/t;->d:Lo/n6;

    iget v2, p0, Lo/s;->c:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v6, v2}, Lo/n6;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo/j4;

    if-nez v0, :cond_5d

    new-instance v0, Lo/z0;

    iget v1, p0, Lo/s;->b:I

    invoke-static {v4, v6}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v5

    invoke-direct {v0, v1, v2, v5}, Lo/x0;-><init>(III)V

    iput-object v0, p0, Lo/s;->d:Lo/z0;

    iput v7, p0, Lo/s;->c:I

    goto :goto_7e

    :cond_5d
    iget-object v2, v0, Lo/j4;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    iget-object v0, v0, Lo/j4;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iget v3, p0, Lo/s;->b:I

    invoke-static {v3, v2}, Lo/a1;->p(II)Lo/z0;

    move-result-object v3

    iput-object v3, p0, Lo/s;->d:Lo/z0;

    add-int/2addr v2, v0

    iput v2, p0, Lo/s;->b:I

    if-nez v0, :cond_7b

    move v1, v5

    :cond_7b
    add-int/2addr v2, v1

    iput v2, p0, Lo/s;->c:I

    :goto_7e
    iput v5, p0, Lo/s;->a:I

    :goto_80
    return-void
.end method

.method public final hasNext()Z
    .registers 3

    iget v0, p0, Lo/s;->a:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_8

    invoke-virtual {p0}, Lo/s;->a()V

    :cond_8
    iget v0, p0, Lo/s;->a:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    :goto_f
    return v1
.end method

.method public final next()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lo/s;->a:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_8

    invoke-virtual {p0}, Lo/s;->a()V

    :cond_8
    iget v0, p0, Lo/s;->a:I

    if-eqz v0, :cond_19

    iget-object v0, p0, Lo/s;->d:Lo/z0;

    const-string v2, "null cannot be cast to non-null type kotlin.ranges.IntRange"

    invoke-static {v2, v0}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v2, 0x0

    iput-object v2, p0, Lo/s;->d:Lo/z0;

    iput v1, p0, Lo/s;->a:I

    return-object v0

    :cond_19
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final remove()V
    .registers 3

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Operation is not supported for read-only collection"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
