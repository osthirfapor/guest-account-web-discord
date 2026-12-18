###### Class o.h4 (o.h4)
.class public abstract Lo/h4;
.super Lo/a1;
.source "SourceFile"


# direct methods
.method public static varargs t([Lo/j4;)Ljava/util/Map;
    .registers 6

    array-length v0, p0

    if-lez v0, :cond_32

    new-instance v0, Ljava/util/LinkedHashMap;

    array-length v1, p0

    if-gez v1, :cond_9

    goto :goto_1f

    :cond_9
    const/4 v2, 0x3

    if-ge v1, v2, :cond_f

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_f
    const/high16 v2, 0x40000000    # 2.0f

    if-ge v1, v2, :cond_1c

    int-to-float v1, v1

    const/high16 v2, 0x3f400000    # 0.75f

    div-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    add-float/2addr v1, v2

    float-to-int v1, v1

    goto :goto_1f

    :cond_1c
    const v1, 0x7fffffff

    :goto_1f
    invoke-direct {v0, v1}, Ljava/util/LinkedHashMap;-><init>(I)V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_24
    if-ge v2, v1, :cond_34

    aget-object v3, p0, v2

    iget-object v4, v3, Lo/j4;->a:Ljava/lang/Object;

    iget-object v3, v3, Lo/j4;->b:Ljava/lang/Object;

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_24

    :cond_32
    sget-object v0, Lo/w;->a:Lo/w;

    :cond_34
    return-object v0
.end method
