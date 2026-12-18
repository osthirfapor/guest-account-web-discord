###### Class o.t (o.t)
.class public final Lo/t;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I

.field public final c:I

.field public final d:Lo/n6;


# direct methods
.method public constructor <init>(Ljava/lang/String;IILo/n6;)V
    .registers 6

    const-string v0, "input"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/t;->a:Ljava/lang/String;

    iput p2, p0, Lo/t;->b:I

    iput p3, p0, Lo/t;->c:I

    iput-object p4, p0, Lo/t;->d:Lo/n6;

    return-void
.end method
