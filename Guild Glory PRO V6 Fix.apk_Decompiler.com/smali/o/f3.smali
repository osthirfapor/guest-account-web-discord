###### Class o.f3 (o.f3)
.class public final synthetic Lo/f3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function1;
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Lstudio/guild/preview/MainActivity;

.field public final synthetic d:Ljava/io/Serializable;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/Button;Lstudio/guild/preview/MainActivity;Lo/p4;I)V
    .registers 5

    .line 1
    iput p4, p0, Lo/f3;->a:I

    iput-object p1, p0, Lo/f3;->b:Ljava/lang/Object;

    iput-object p2, p0, Lo/f3;->c:Lstudio/guild/preview/MainActivity;

    iput-object p3, p0, Lo/f3;->d:Ljava/io/Serializable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lo/m4;Lo/m4;Lstudio/guild/preview/MainActivity;)V
    .registers 5

    .line 2
    const/4 v0, 0x2

    iput v0, p0, Lo/f3;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/f3;->b:Ljava/lang/Object;

    iput-object p2, p0, Lo/f3;->d:Ljava/io/Serializable;

    iput-object p3, p0, Lo/f3;->c:Lstudio/guild/preview/MainActivity;

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    const-string v0, "error"

    const/4 v1, 0x0

    const-string v2, "dialog"

    const/4 v3, 0x0

    const-string v4, "ok"

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x1

    const-string v7, "res"

    iget v8, p0, Lo/f3;->a:I

    check-cast p1, Lorg/json/JSONObject;

    packed-switch v8, :pswitch_data_be

    sget-boolean v8, Lstudio/guild/preview/MainActivity;->z0:Z

    .line 1
    invoke-static {v7, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 2
    iget-object v7, p0, Lo/f3;->b:Ljava/lang/Object;

    check-cast v7, Landroid/widget/Button;

    invoke-virtual {v7, v6}, Landroid/view/View;->setEnabled(Z)V

    .line 3
    invoke-virtual {v7, v5}, Landroid/view/View;->setAlpha(F)V

    .line 4
    iget-object v5, p0, Lo/f3;->c:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v5}, Landroid/app/Activity;->isFinishing()Z

    move-result v7

    if-nez v7, :cond_6b

    invoke-virtual {v5}, Landroid/app/Activity;->isDestroyed()Z

    move-result v7

    if-eqz v7, :cond_32

    goto :goto_6b

    .line 5
    :cond_32
    invoke-virtual {p1, v4, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_5e

    .line 6
    iget-object p1, p0, Lo/f3;->d:Ljava/io/Serializable;

    check-cast p1, Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_5a

    check-cast p1, Landroid/app/AlertDialog;

    invoke-static {p1}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    .line 7
    sget-object p1, Lo/a;->a:Lo/a;

    const-string p1, "guild_updated_toast"

    const-string v0, "Guild name updated"

    invoke-static {p1, v0}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 8
    invoke-virtual {v5}, Lstudio/guild/preview/MainActivity;->B0()V

    goto :goto_6b

    .line 9
    :cond_5a
    invoke-static {v2}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    .line 10
    :cond_5e
    const-string v1, "Update failed"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 11
    :cond_6b
    :goto_6b
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_6e
    sget-boolean v8, Lstudio/guild/preview/MainActivity;->z0:Z

    .line 12
    invoke-static {v7, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 13
    iget-object v7, p0, Lo/f3;->b:Ljava/lang/Object;

    check-cast v7, Landroid/widget/Button;

    invoke-virtual {v7, v6}, Landroid/view/View;->setEnabled(Z)V

    .line 14
    invoke-virtual {v7, v5}, Landroid/view/View;->setAlpha(F)V

    .line 15
    iget-object v5, p0, Lo/f3;->c:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v5}, Landroid/app/Activity;->isFinishing()Z

    move-result v6

    if-nez v6, :cond_ba

    invoke-virtual {v5}, Landroid/app/Activity;->isDestroyed()Z

    move-result v6

    if-eqz v6, :cond_8c

    goto :goto_ba

    .line 16
    :cond_8c
    invoke-virtual {p1, v4, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_a7

    .line 17
    iget-object p1, p0, Lo/f3;->d:Ljava/io/Serializable;

    check-cast p1, Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_a3

    check-cast p1, Landroid/app/AlertDialog;

    invoke-static {p1}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    invoke-virtual {v5}, Lstudio/guild/preview/MainActivity;->B0()V

    goto :goto_ba

    :cond_a3
    invoke-static {v2}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    .line 18
    :cond_a7
    invoke-virtual {v5, p1}, Lstudio/guild/preview/MainActivity;->Q(Lorg/json/JSONObject;)Z

    move-result v1

    if-nez v1, :cond_ba

    .line 19
    const-string v1, "Error"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 20
    :cond_ba
    :goto_ba
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    nop

    :pswitch_data_be
    .packed-switch 0x0
        :pswitch_6e
    .end packed-switch
.end method

.method public invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Ljava/lang/String;

    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    .line 21
    const-string p1, "<unused var>"

    invoke-static {p1, p2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 22
    iget-object p1, p0, Lo/f3;->b:Ljava/lang/Object;

    check-cast p1, Lo/m4;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lo/m4;->a:Z

    .line 23
    iget-object p2, p0, Lo/f3;->d:Ljava/io/Serializable;

    check-cast p2, Lo/m4;

    iget-object v0, p0, Lo/f3;->c:Lstudio/guild/preview/MainActivity;

    invoke-static {p1, p2, v0}, Lstudio/guild/preview/MainActivity;->X0(Lo/m4;Lo/m4;Lstudio/guild/preview/MainActivity;)V

    .line 24
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1
.end method
