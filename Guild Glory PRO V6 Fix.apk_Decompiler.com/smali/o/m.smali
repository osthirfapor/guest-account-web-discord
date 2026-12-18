###### Class o.m (o.m)
.class public abstract Lo/m;
.super Lo/a1;
.source "SourceFile"


# direct methods
.method public static varargs t([Ljava/lang/Object;)Ljava/util/List;
    .registers 2

    array-length v0, p0

    if-lez v0, :cond_d

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    const-string v0, "asList(...)"

    invoke-static {v0, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_f

    :cond_d
    sget-object p0, Lo/v;->a:Lo/v;

    :goto_f
    return-object p0
.end method
