###### Class o.v1 (o.v1)
.class public final synthetic Lo/v1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;II)V
    .registers 4

    iput p3, p0, Lo/v1;->a:I

    iput-object p1, p0, Lo/v1;->b:Lstudio/guild/preview/MainActivity;

    iput p2, p0, Lo/v1;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget p1, p0, Lo/v1;->a:I

    packed-switch p1, :pswitch_data_36

    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/v1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lo/r2;

    iget v1, p0, Lo/v1;->c:I

    const/4 v2, 0x1

    invoke-direct {v0, p1, v1, v2}, Lo/r2;-><init>(Lstudio/guild/preview/MainActivity;II)V

    invoke-virtual {p1, v0}, Lstudio/guild/preview/MainActivity;->q1(Lkotlin/jvm/functions/Function0;)V

    return-void

    :pswitch_18
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/v1;->b:Lstudio/guild/preview/MainActivity;

    iget v0, p0, Lo/v1;->c:I

    invoke-virtual {p1, v0}, Lstudio/guild/preview/MainActivity;->b1(I)V

    return-void

    :pswitch_22
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/v1;->b:Lstudio/guild/preview/MainActivity;

    iget v0, p0, Lo/v1;->c:I

    invoke-virtual {p1, v0}, Lstudio/guild/preview/MainActivity;->b1(I)V

    return-void

    :pswitch_2c
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/v1;->b:Lstudio/guild/preview/MainActivity;

    iget v0, p0, Lo/v1;->c:I

    invoke-virtual {p1, v0}, Lstudio/guild/preview/MainActivity;->b1(I)V

    return-void

    :pswitch_data_36
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_22
        :pswitch_18
    .end packed-switch
.end method
