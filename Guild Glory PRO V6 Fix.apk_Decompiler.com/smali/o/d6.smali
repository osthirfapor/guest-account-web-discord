###### Class o.d6 (o.d6)
.class public final Lo/d6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Iterable;


# instance fields
.field public final synthetic a:Lo/t;


# direct methods
.method public constructor <init>(Lo/t;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/d6;->a:Lo/t;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .registers 3

    iget-object v0, p0, Lo/d6;->a:Lo/t;

    new-instance v1, Lo/s;

    invoke-direct {v1, v0}, Lo/s;-><init>(Lo/t;)V

    return-object v1
.end method
