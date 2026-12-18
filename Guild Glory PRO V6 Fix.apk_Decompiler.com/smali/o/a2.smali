###### Class o.a2 (o.a2)
.class public final synthetic Lo/a2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Lstudio/guild/preview/MainActivity;

.field public final synthetic d:Ljava/io/Serializable;

.field public final synthetic e:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lstudio/guild/preview/MainActivity;Lo/p4;Landroid/widget/Button;)V
    .registers 6

    .line 1
    const/4 v0, 0x2

    iput v0, p0, Lo/a2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/a2;->b:Ljava/lang/Object;

    iput-object p2, p0, Lo/a2;->c:Lstudio/guild/preview/MainActivity;

    iput-object p3, p0, Lo/a2;->d:Ljava/io/Serializable;

    iput-object p4, p0, Lo/a2;->e:Landroid/widget/TextView;

    return-void
.end method

.method public synthetic constructor <init>(Lo/m4;Landroid/widget/EditText;Landroid/widget/TextView;Lstudio/guild/preview/MainActivity;)V
    .registers 6

    .line 2
    const/4 v0, 0x1

    iput v0, p0, Lo/a2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/a2;->d:Ljava/io/Serializable;

    iput-object p2, p0, Lo/a2;->e:Landroid/widget/TextView;

    iput-object p3, p0, Lo/a2;->b:Ljava/lang/Object;

    iput-object p4, p0, Lo/a2;->c:Lstudio/guild/preview/MainActivity;

    return-void
.end method

.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Lo/p4;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .registers 6

    .line 3
    const/4 v0, 0x0

    iput v0, p0, Lo/a2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/a2;->c:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/a2;->d:Ljava/io/Serializable;

    iput-object p3, p0, Lo/a2;->b:Ljava/lang/Object;

    iput-object p4, p0, Lo/a2;->e:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 11

    const/4 p1, 0x0

    const/4 v0, 0x0

    iget v1, p0, Lo/a2;->a:I

    packed-switch v1, :pswitch_data_f2

    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, p0, Lo/a2;->b:Ljava/lang/Object;

    move-object v4, v1

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v1

    iget-object v2, p0, Lo/a2;->d:Ljava/io/Serializable;

    move-object v5, v2

    check-cast v5, Lo/p4;

    iget-object v8, p0, Lo/a2;->c:Lstudio/guild/preview/MainActivity;

    if-eqz v1, :cond_3e

    iget-object p1, v5, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_38

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    invoke-virtual {v8}, Lstudio/guild/preview/MainActivity;->B0()V

    iget-object p1, v8, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v0, Lo/r1;

    const/4 v1, 0x4

    invoke-direct {v0, v8, v1}, Lo/r1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    const-wide/16 v1, 0x96

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_69

    :cond_38
    const-string p1, "dlg"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v0

    :cond_3e
    iget-object v0, p0, Lo/a2;->e:Landroid/widget/TextView;

    move-object v6, v0

    check-cast v6, Landroid/widget/Button;

    invoke-virtual {v6, p1}, Landroid/view/View;->setEnabled(Z)V

    const p1, 0x3f19999a    # 0.6f

    invoke-virtual {v6, p1}, Landroid/view/View;->setAlpha(F)V

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "guild_id"

    invoke-virtual {p1, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "put(...)"

    invoke-static {v0, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Lo/f0;

    const/4 v7, 0x1

    move-object v2, v0

    move-object v3, v8

    invoke-direct/range {v2 .. v7}, Lo/f0;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Lo/p4;Ljava/lang/Object;I)V

    const-string v1, "delete_guild"

    invoke-virtual {v8, v1, p1, v0}, Lstudio/guild/preview/MainActivity;->q(Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    :goto_69
    return-void

    :pswitch_6a
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, p0, Lo/a2;->d:Ljava/io/Serializable;

    check-cast v1, Lo/m4;

    iget-boolean v2, v1, Lo/m4;->a:Z

    xor-int/lit8 v2, v2, 0x1

    iput-boolean v2, v1, Lo/m4;->a:Z

    iget-object v2, p0, Lo/a2;->e:Landroid/widget/TextView;

    check-cast v2, Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v3

    if-gez v3, :cond_81

    goto :goto_82

    :cond_81
    move p1, v3

    :goto_82
    iget-boolean v3, v1, Lo/m4;->a:Z

    if-eqz v3, :cond_87

    goto :goto_8b

    :cond_87
    invoke-static {}, Landroid/text/method/PasswordTransformationMethod;->getInstance()Landroid/text/method/PasswordTransformationMethod;

    move-result-object v0

    :goto_8b
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-le p1, v0, :cond_99

    move p1, v0

    :cond_99
    invoke-virtual {v2, p1}, Landroid/widget/EditText;->setSelection(I)V

    iget-boolean p1, v1, Lo/m4;->a:Z

    if-eqz p1, :cond_ab

    sget-object p1, Lo/a;->a:Lo/a;

    const-string p1, "gate_hide"

    const-string v0, "Hide"

    :goto_a6
    invoke-static {p1, v0}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_b2

    :cond_ab
    sget-object p1, Lo/a;->a:Lo/a;

    const-string p1, "gate_show"

    const-string v0, "Show"

    goto :goto_a6

    :goto_b2
    iget-object v0, p0, Lo/a2;->b:Ljava/lang/Object;

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean p1, v1, Lo/m4;->a:Z

    iget-object v1, p0, Lo/a2;->c:Lstudio/guild/preview/MainActivity;

    if-eqz p1, :cond_c2

    iget p1, v1, Lstudio/guild/preview/MainActivity;->c:I

    goto :goto_c4

    :cond_c2
    iget p1, v1, Lstudio/guild/preview/MainActivity;->e:I

    :goto_c4
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    :pswitch_c8
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/a2;->d:Ljava/io/Serializable;

    move-object v1, p1

    check-cast v1, Lo/p4;

    iget-object p1, v1, Lo/p4;->a:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "srv_choose_guild"

    const-string v2, "Choose Guild Server"

    invoke-static {v0, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lo/f0;

    iget-object v0, p0, Lo/a2;->b:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Landroid/widget/TextView;

    iget-object v4, p0, Lo/a2;->e:Landroid/widget/TextView;

    iget-object v8, p0, Lo/a2;->c:Lstudio/guild/preview/MainActivity;

    const/4 v5, 0x3

    move-object v0, v7

    move-object v3, v8

    invoke-direct/range {v0 .. v5}, Lo/f0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v8, p1, v6, v7}, Lstudio/guild/preview/MainActivity;->V0(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    return-void

    :pswitch_data_f2
    .packed-switch 0x0
        :pswitch_c8
        :pswitch_6a
    .end packed-switch
.end method
