###### Class o.l3 (o.l3)
.class public final synthetic Lo/l3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Lo/p4;

.field public final synthetic d:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Lo/p4;Lorg/json/JSONObject;I)V
    .registers 5

    iput p4, p0, Lo/l3;->a:I

    iput-object p1, p0, Lo/l3;->b:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/l3;->c:Lo/p4;

    iput-object p3, p0, Lo/l3;->d:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    const/4 p1, 0x0

    iget v0, p0, Lo/l3;->a:I

    packed-switch v0, :pswitch_data_44

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/l3;->c:Lo/p4;

    iget-object v0, v0, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_20

    check-cast v0, Landroid/app/AlertDialog;

    iget-object v1, p0, Lo/l3;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    iput-object p1, v1, Lstudio/guild/preview/MainActivity;->p0:Landroid/app/AlertDialog;

    iget-object p1, p0, Lo/l3;->d:Lorg/json/JSONObject;

    invoke-virtual {v1, p1}, Lstudio/guild/preview/MainActivity;->s(Lorg/json/JSONObject;)V

    return-void

    :cond_20
    const-string v0, "dlg"

    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    throw p1

    :pswitch_26
    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/l3;->c:Lo/p4;

    iget-object v0, v0, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_3e

    check-cast v0, Landroid/app/AlertDialog;

    iget-object p1, p0, Lo/l3;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    iget-object v0, p0, Lo/l3;->d:Lorg/json/JSONObject;

    invoke-virtual {p1, v0}, Lstudio/guild/preview/MainActivity;->s(Lorg/json/JSONObject;)V

    return-void

    :cond_3e
    const-string v0, "dialog"

    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    throw p1

    :pswitch_data_44
    .packed-switch 0x0
        :pswitch_26
    .end packed-switch
.end method
