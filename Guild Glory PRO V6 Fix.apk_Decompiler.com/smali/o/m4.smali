###### Class o.m4 (o.m4)
.class public final Lo/m4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public a:Z


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 2

    iget-boolean v0, p0, Lo/m4;->a:Z

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
