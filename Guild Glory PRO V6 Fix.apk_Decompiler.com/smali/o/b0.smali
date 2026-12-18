###### Class o.b0 (o.b0)
.class public final synthetic Lo/b0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:J

.field public final synthetic c:Lkotlin/jvm/functions/Function2;


# direct methods
.method public synthetic constructor <init>(JLkotlin/jvm/functions/Function2;I)V
    .registers 5

    .line 1
    iput p4, p0, Lo/b0;->a:I

    iput-wide p1, p0, Lo/b0;->b:J

    iput-object p3, p0, Lo/b0;->c:Lkotlin/jvm/functions/Function2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function2;J)V
    .registers 5

    .line 2
    const/4 v0, 0x2

    iput v0, p0, Lo/b0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/b0;->c:Lkotlin/jvm/functions/Function2;

    iput-wide p2, p0, Lo/b0;->b:J

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lo/b0;->a:I

    packed-switch v0, :pswitch_data_a4

    iget-object v0, p0, Lo/b0;->c:Lkotlin/jvm/functions/Function2;

    iget-wide v1, p0, Lo/b0;->b:J

    check-cast p1, Ljava/lang/Boolean;

    check-cast p2, Ljava/lang/Throwable;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_21

    sget-object p1, Lo/n0;->f:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    cmp-long p1, v3, v1

    if-nez p1, :cond_21

    const/4 p1, 0x1

    goto :goto_22

    :cond_21
    const/4 p1, 0x0

    :goto_22
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p2, :cond_2e

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_30

    :cond_2e
    sget-object p2, Lo/n0;->k:Ljava/lang/String;

    :cond_30
    invoke-interface {v0, p1, p2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_36
    iget-wide v0, p0, Lo/b0;->b:J

    iget-object v2, p0, Lo/b0;->c:Lkotlin/jvm/functions/Function2;

    check-cast p1, Ljava/lang/Boolean;

    check-cast p2, Ljava/lang/Throwable;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_52

    sget-object p1, Lo/n0;->f:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    cmp-long p1, v3, v0

    if-nez p1, :cond_52

    const/4 p1, 0x1

    goto :goto_53

    :cond_52
    const/4 p1, 0x0

    :goto_53
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p1, :cond_5b

    goto :goto_67

    :cond_5b
    sget-object p1, Lo/n0;->k:Ljava/lang/String;

    if-nez p1, :cond_66

    if-eqz p2, :cond_67

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    goto :goto_67

    :cond_66
    move-object v1, p1

    :cond_67
    :goto_67
    invoke-interface {v2, v0, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_6d
    iget-wide v0, p0, Lo/b0;->b:J

    iget-object v2, p0, Lo/b0;->c:Lkotlin/jvm/functions/Function2;

    check-cast p1, Ljava/lang/Boolean;

    check-cast p2, Ljava/lang/Throwable;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_89

    sget-object p1, Lo/n0;->f:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    cmp-long p1, v3, v0

    if-nez p1, :cond_89

    const/4 p1, 0x1

    goto :goto_8a

    :cond_89
    const/4 p1, 0x0

    :goto_8a
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p1, :cond_92

    goto :goto_9e

    :cond_92
    sget-object p1, Lo/n0;->k:Ljava/lang/String;

    if-nez p1, :cond_9d

    if-eqz p2, :cond_9e

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    goto :goto_9e

    :cond_9d
    move-object v1, p1

    :cond_9e
    :goto_9e
    invoke-interface {v2, v0, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_data_a4
    .packed-switch 0x0
        :pswitch_6d
        :pswitch_36
    .end packed-switch
.end method
