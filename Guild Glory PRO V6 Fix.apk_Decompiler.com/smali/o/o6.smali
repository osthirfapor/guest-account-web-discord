###### Class o.o6 (o.o6)
.class public final Lo/o6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public a:Lo/l1;

.field public volatile b:Ljava/lang/Object;

.field public final c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lo/l1;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/o6;->a:Lo/l1;

    sget-object p1, Lo/q6;->b:Lo/q6;

    iput-object p1, p0, Lo/o6;->b:Ljava/lang/Object;

    iput-object p0, p0, Lo/o6;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lo/o6;->b:Ljava/lang/Object;

    sget-object v1, Lo/q6;->b:Lo/q6;

    if-eq v0, v1, :cond_7

    return-object v0

    :cond_7
    iget-object v0, p0, Lo/o6;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_a
    iget-object v2, p0, Lo/o6;->b:Ljava/lang/Object;

    if-eq v2, v1, :cond_f

    goto :goto_1d

    :cond_f
    iget-object v1, p0, Lo/o6;->a:Lo/l1;

    invoke-static {v1}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lo/l1;->invoke()Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p0, Lo/o6;->b:Ljava/lang/Object;

    const/4 v1, 0x0

    iput-object v1, p0, Lo/o6;->a:Lo/l1;
    :try_end_1d
    .catchall {:try_start_a .. :try_end_1d} :catchall_1f

    :goto_1d
    monitor-exit v0

    return-object v2

    :catchall_1f
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lo/o6;->b:Ljava/lang/Object;

    sget-object v1, Lo/q6;->b:Lo/q6;

    if-eq v0, v1, :cond_f

    invoke-virtual {p0}, Lo/o6;->a()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    :cond_f
    const-string v0, "Lazy value not initialized yet."

    :goto_11
    return-object v0
.end method
