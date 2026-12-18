###### Class o.e2 (o.e2)
.class public final synthetic Lo/e2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Landroid/app/AlertDialog;I)V
    .registers 4

    iput p3, p0, Lo/e2;->a:I

    iput-object p1, p0, Lo/e2;->b:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/e2;->c:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 6

    iget p1, p0, Lo/e2;->a:I

    packed-switch p1, :pswitch_data_56

    iget-object p1, p0, Lo/e2;->b:Lstudio/guild/preview/MainActivity;

    iget-object v0, p1, Lstudio/guild/preview/MainActivity;->d0:Landroid/app/AlertDialog;

    iget-object v1, p0, Lo/e2;->c:Landroid/app/AlertDialog;

    if-ne v0, v1, :cond_10

    const/4 v0, 0x0

    iput-object v0, p1, Lstudio/guild/preview/MainActivity;->d0:Landroid/app/AlertDialog;

    :cond_10
    iget-object v0, p1, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v1, Lo/r1;

    const/4 v2, 0x2

    invoke-direct {v1, p1, v2}, Lo/r1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :pswitch_1e
    iget-object p1, p0, Lo/e2;->b:Lstudio/guild/preview/MainActivity;

    iget-object v0, p1, Lstudio/guild/preview/MainActivity;->f0:Landroid/app/AlertDialog;

    iget-object v1, p0, Lo/e2;->c:Landroid/app/AlertDialog;

    if-ne v0, v1, :cond_29

    const/4 v0, 0x0

    iput-object v0, p1, Lstudio/guild/preview/MainActivity;->f0:Landroid/app/AlertDialog;

    :cond_29
    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v0

    if-eqz v0, :cond_3d

    iget-object v0, p1, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v1, Lo/r1;

    const/16 v2, 0x9

    invoke-direct {v1, p1, v2}, Lo/r1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    const-wide/16 v2, 0x15e

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3d
    return-void

    :pswitch_3e
    iget-object p1, p0, Lo/e2;->b:Lstudio/guild/preview/MainActivity;

    iget-object v0, p1, Lstudio/guild/preview/MainActivity;->t0:Landroid/app/AlertDialog;

    iget-object v1, p0, Lo/e2;->c:Landroid/app/AlertDialog;

    if-ne v0, v1, :cond_49

    const/4 v0, 0x0

    iput-object v0, p1, Lstudio/guild/preview/MainActivity;->t0:Landroid/app/AlertDialog;

    :cond_49
    return-void

    :pswitch_4a
    iget-object p1, p0, Lo/e2;->b:Lstudio/guild/preview/MainActivity;

    iget-object v0, p1, Lstudio/guild/preview/MainActivity;->s0:Landroid/app/AlertDialog;

    iget-object v1, p0, Lo/e2;->c:Landroid/app/AlertDialog;

    if-ne v0, v1, :cond_55

    const/4 v0, 0x0

    iput-object v0, p1, Lstudio/guild/preview/MainActivity;->s0:Landroid/app/AlertDialog;

    :cond_55
    return-void

    :pswitch_data_56
    .packed-switch 0x0
        :pswitch_4a
        :pswitch_3e
        :pswitch_1e
    .end packed-switch
.end method
