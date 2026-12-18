###### Class o.j1 (o.j1)
.class public final synthetic Lo/j1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Lo/p4;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Lo/p4;I)V
    .registers 4

    iput p3, p0, Lo/j1;->a:I

    iput-object p1, p0, Lo/j1;->b:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/j1;->c:Lo/p4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 6

    iget p1, p0, Lo/j1;->a:I

    packed-switch p1, :pswitch_data_7a

    iget-object p1, p0, Lo/j1;->b:Lstudio/guild/preview/MainActivity;

    iget-object v0, p1, Lstudio/guild/preview/MainActivity;->p0:Landroid/app/AlertDialog;

    iget-object v1, p0, Lo/j1;->c:Lo/p4;

    iget-object v1, v1, Lo/p4;->a:Ljava/lang/Object;

    const/4 v2, 0x0

    if-eqz v1, :cond_17

    check-cast v1, Landroid/app/AlertDialog;

    if-ne v0, v1, :cond_16

    iput-object v2, p1, Lstudio/guild/preview/MainActivity;->p0:Landroid/app/AlertDialog;

    :cond_16
    return-void

    :cond_17
    const-string p1, "dlg"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v2

    :pswitch_1d
    iget-object p1, p0, Lo/j1;->b:Lstudio/guild/preview/MainActivity;

    iget-object v0, p0, Lo/j1;->c:Lo/p4;

    iget-object v1, p1, Lstudio/guild/preview/MainActivity;->h0:Landroid/app/AlertDialog;

    iget-object v0, v0, Lo/p4;->a:Ljava/lang/Object;

    const/4 v2, 0x0

    if-eqz v0, :cond_44

    check-cast v0, Landroid/app/AlertDialog;

    if-ne v1, v0, :cond_2e

    iput-object v2, p1, Lstudio/guild/preview/MainActivity;->h0:Landroid/app/AlertDialog;

    :cond_2e
    iget-boolean v0, p1, Lstudio/guild/preview/MainActivity;->c0:Z

    if-eqz v0, :cond_43

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->E0:Z

    if-nez v0, :cond_43

    iget-object v0, p1, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v1, Lo/r1;

    const/4 v2, 0x5

    invoke-direct {v1, p1, v2}, Lo/r1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_43
    return-void

    :cond_44
    const-string p1, "dialog"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v2

    :pswitch_4a
    iget-object p1, p0, Lo/j1;->b:Lstudio/guild/preview/MainActivity;

    iget-object v0, p1, Lstudio/guild/preview/MainActivity;->n0:Landroid/app/AlertDialog;

    iget-object v1, p0, Lo/j1;->c:Lo/p4;

    iget-object v1, v1, Lo/p4;->a:Ljava/lang/Object;

    const/4 v2, 0x0

    if-eqz v1, :cond_5c

    check-cast v1, Landroid/app/AlertDialog;

    if-ne v0, v1, :cond_5b

    iput-object v2, p1, Lstudio/guild/preview/MainActivity;->n0:Landroid/app/AlertDialog;

    :cond_5b
    return-void

    :cond_5c
    const-string p1, "dlg"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v2

    :pswitch_62
    iget-object p1, p0, Lo/j1;->b:Lstudio/guild/preview/MainActivity;

    iget-object v0, p1, Lstudio/guild/preview/MainActivity;->g0:Landroid/app/AlertDialog;

    iget-object v1, p0, Lo/j1;->c:Lo/p4;

    iget-object v1, v1, Lo/p4;->a:Ljava/lang/Object;

    const/4 v2, 0x0

    if-eqz v1, :cond_74

    check-cast v1, Landroid/app/AlertDialog;

    if-ne v0, v1, :cond_73

    iput-object v2, p1, Lstudio/guild/preview/MainActivity;->g0:Landroid/app/AlertDialog;

    :cond_73
    return-void

    :cond_74
    const-string p1, "dialog"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v2

    :pswitch_data_7a
    .packed-switch 0x0
        :pswitch_62
        :pswitch_4a
        :pswitch_1d
    .end packed-switch
.end method
