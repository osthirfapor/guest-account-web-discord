###### Class o.m1 (o.m1)
.class public final synthetic Lo/m1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lo/p4;


# direct methods
.method public synthetic constructor <init>(Lo/p4;I)V
    .registers 3

    iput p2, p0, Lo/m1;->a:I

    iput-object p1, p0, Lo/m1;->b:Lo/p4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    const-string p1, "dlg"

    const-string v0, "dialog"

    const/4 v1, 0x0

    iget v2, p0, Lo/m1;->a:I

    packed-switch v2, :pswitch_data_e2

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/m1;->b:Lo/p4;

    iget-object v0, v0, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_18

    check-cast v0, Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    return-void

    :cond_18
    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_1c
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/m1;->b:Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_2a

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void

    :cond_2a
    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_2e
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/m1;->b:Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_3c

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void

    :cond_3c
    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_40
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/m1;->b:Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_4e

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void

    :cond_4e
    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_52
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/m1;->b:Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_60

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void

    :cond_60
    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_64
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/m1;->b:Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_72

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void

    :cond_72
    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_76
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/m1;->b:Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_84

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void

    :cond_84
    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_88
    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/m1;->b:Lo/p4;

    iget-object v0, v0, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_96

    check-cast v0, Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    return-void

    :cond_96
    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_9a
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/m1;->b:Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_a8

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void

    :cond_a8
    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_ac
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/m1;->b:Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_ba

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void

    :cond_ba
    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_be
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/m1;->b:Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_cc

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void

    :cond_cc
    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_d0
    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/m1;->b:Lo/p4;

    iget-object v0, v0, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_de

    check-cast v0, Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    return-void

    :cond_de
    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_data_e2
    .packed-switch 0x0
        :pswitch_d0
        :pswitch_be
        :pswitch_ac
        :pswitch_9a
        :pswitch_88
        :pswitch_76
        :pswitch_64
        :pswitch_52
        :pswitch_40
        :pswitch_2e
        :pswitch_1c
    .end packed-switch
.end method
