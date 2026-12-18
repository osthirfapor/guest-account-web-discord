###### Class o.n4 (o.n4)
.class public final Lo/n4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public a:F


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 2

    iget v0, p0, Lo/n4;->a:F

    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
