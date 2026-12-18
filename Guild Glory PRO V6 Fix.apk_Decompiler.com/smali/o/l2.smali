###### Class o.l2 (o.l2)
.class public final synthetic Lo/l2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(ILorg/json/JSONObject;Lstudio/guild/preview/MainActivity;)V
    .registers 4

    iput p1, p0, Lo/l2;->a:I

    iput-object p3, p0, Lo/l2;->b:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/l2;->c:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget p1, p0, Lo/l2;->a:I

    packed-switch p1, :pswitch_data_24

    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/l2;->c:Lorg/json/JSONObject;

    iget-object v0, p0, Lo/l2;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0, p1}, Lstudio/guild/preview/MainActivity;->s(Lorg/json/JSONObject;)V

    return-void

    :pswitch_f
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/l2;->c:Lorg/json/JSONObject;

    iget-object v0, p0, Lo/l2;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0, p1}, Lstudio/guild/preview/MainActivity;->s(Lorg/json/JSONObject;)V

    return-void

    :pswitch_19
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/l2;->c:Lorg/json/JSONObject;

    iget-object v0, p0, Lo/l2;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0, p1}, Lstudio/guild/preview/MainActivity;->s(Lorg/json/JSONObject;)V

    return-void

    nop

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_19
        :pswitch_f
    .end packed-switch
.end method
