###### Class o.c0 (o.c0)
.class public final synthetic Lo/c0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lkotlin/jvm/functions/Function2;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function2;I)V
    .registers 3

    iput p2, p0, Lo/c0;->a:I

    iput-object p1, p0, Lo/c0;->b:Lkotlin/jvm/functions/Function2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iget v0, p0, Lo/c0;->a:I

    packed-switch v0, :pswitch_data_1e

    iget-object v0, p0, Lo/c0;->b:Lkotlin/jvm/functions/Function2;

    check-cast v0, Lo/b0;

    invoke-virtual {v0, p1, p2}, Lo/b0;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_d
    iget-object v0, p0, Lo/c0;->b:Lkotlin/jvm/functions/Function2;

    check-cast v0, Lo/b0;

    invoke-virtual {v0, p1, p2}, Lo/b0;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_15
    iget-object v0, p0, Lo/c0;->b:Lkotlin/jvm/functions/Function2;

    check-cast v0, Lo/b0;

    invoke-virtual {v0, p1, p2}, Lo/b0;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_15
        :pswitch_d
    .end packed-switch
.end method
