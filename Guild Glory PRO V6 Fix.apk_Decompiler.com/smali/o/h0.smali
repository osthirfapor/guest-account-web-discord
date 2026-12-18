###### Class o.h0 (o.h0)
.class public final synthetic Lo/h0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/io/Serializable;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 6

    .line 1
    iput p5, p0, Lo/h0;->a:I

    iput-object p1, p0, Lo/h0;->b:Ljava/lang/Object;

    iput-object p2, p0, Lo/h0;->c:Ljava/io/Serializable;

    iput-object p3, p0, Lo/h0;->d:Ljava/lang/Object;

    iput-object p4, p0, Lo/h0;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lo/p4;Landroid/widget/TextView;Ljava/lang/String;Lstudio/guild/preview/MainActivity;)V
    .registers 6

    .line 2
    const/4 v0, 0x2

    iput v0, p0, Lo/h0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/h0;->b:Ljava/lang/Object;

    iput-object p2, p0, Lo/h0;->d:Ljava/lang/Object;

    iput-object p3, p0, Lo/h0;->c:Ljava/io/Serializable;

    iput-object p4, p0, Lo/h0;->e:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 12

    const/4 v0, 0x0

    const/16 v1, 0xff

    const/16 v2, 0x82

    const/16 v3, 0x6e

    const/4 v4, 0x1

    const-string v5, "authBtn"

    const/4 v6, 0x0

    iget v7, p0, Lo/h0;->a:I

    packed-switch v7, :pswitch_data_fe

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/h0;->c:Ljava/io/Serializable;

    check-cast v0, Lo/m4;

    iget-boolean v0, v0, Lo/m4;->a:Z

    iget-object v1, p0, Lo/h0;->d:Ljava/lang/Object;

    check-cast v1, Lo/p4;

    iget-object v1, v1, Lo/p4;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lo/h0;->e:Ljava/lang/Object;

    check-cast v2, Lo/p4;

    iget-object v2, v2, Lo/p4;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lo/h0;->b:Ljava/lang/Object;

    check-cast v3, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v3, v1, v2, v0}, Lstudio/guild/preview/MainActivity;->d1(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    :pswitch_30
    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/h0;->b:Ljava/lang/Object;

    check-cast v0, Lo/p4;

    iget-object v7, v0, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v7, :cond_68

    check-cast v7, Landroid/widget/Button;

    invoke-virtual {v7, v4}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, v0, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_64

    check-cast v0, Landroid/widget/Button;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v4}, Landroid/view/View;->setAlpha(F)V

    invoke-static {v1, v3, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    iget-object v1, p0, Lo/h0;->d:Ljava/lang/Object;

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lo/h0;->c:Ljava/io/Serializable;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lo/h0;->e:Ljava/lang/Object;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1, v0}, Lstudio/guild/preview/MainActivity;->T0(Ljava/lang/String;)V

    return-void

    :cond_64
    invoke-static {v5}, Lo/a1;->m(Ljava/lang/String;)V

    throw v6

    :cond_68
    invoke-static {v5}, Lo/a1;->m(Ljava/lang/String;)V

    throw v6

    :pswitch_6c
    iget-object v7, p0, Lo/h0;->b:Ljava/lang/Object;

    check-cast v7, Lo/t5;

    iget-object v8, p0, Lo/h0;->c:Ljava/io/Serializable;

    check-cast v8, Lo/p4;

    iget-object v9, p0, Lo/h0;->d:Ljava/lang/Object;

    check-cast v9, Landroid/widget/TextView;

    iget-object v10, p0, Lo/h0;->e:Ljava/lang/Object;

    check-cast v10, Lstudio/guild/preview/MainActivity;

    sput-boolean v4, Lstudio/guild/preview/MainActivity;->C0:Z

    iget-object v4, v7, Lo/t5;->a:Ljava/lang/String;

    sput-object v4, Lstudio/guild/preview/MainActivity;->D0:Ljava/lang/String;

    iget-object v4, v8, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v4, :cond_ac

    check-cast v4, Landroid/widget/Button;

    invoke-virtual {v4, v0}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, v8, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_a8

    check-cast v0, Landroid/widget/Button;

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-virtual {v0, v4}, Landroid/view/View;->setAlpha(F)V

    invoke-static {v1, v3, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v0, "DEVICE BANNED"

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v7, Lo/t5;->a:Ljava/lang/String;

    invoke-virtual {v10, v0}, Lstudio/guild/preview/MainActivity;->Q0(Ljava/lang/String;)V

    return-void

    :cond_a8
    invoke-static {v5}, Lo/a1;->m(Ljava/lang/String;)V

    throw v6

    :cond_ac
    invoke-static {v5}, Lo/a1;->m(Ljava/lang/String;)V

    throw v6

    :pswitch_b0
    iget-object v1, p0, Lo/h0;->b:Ljava/lang/Object;

    check-cast v1, Landroid/content/Context;

    iget-object v2, p0, Lo/h0;->c:Ljava/io/Serializable;

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lo/h0;->d:Ljava/lang/Object;

    check-cast v3, Lorg/json/JSONObject;

    iget-object v4, p0, Lo/h0;->e:Ljava/lang/Object;

    check-cast v4, Lkotlin/jvm/functions/Function1;

    const-string v5, "ok"

    :try_start_c2
    sget-object v6, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-virtual {v6, v1, v2, v3}, Lstudio/guild/preview/SecureRuntime;->call(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_c8
    .catchall {:try_start_c2 .. :try_end_c8} :catchall_c9

    goto :goto_e1

    :catchall_c9
    move-exception v1

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v2, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_db

    const-string v1, "Action failed"

    :cond_db
    const-string v3, "error"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    :goto_e1
    invoke-virtual {v1, v5, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_fa

    const-string v0, "data"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_fa

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    sput-object v0, Lo/n0;->m:Lorg/json/JSONObject;

    sget-object v0, Lo/n0;->a:Lo/n0;

    invoke-static {}, Lo/n0;->f()V

    :cond_fa
    invoke-interface {v4, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_data_fe
    .packed-switch 0x0
        :pswitch_b0
        :pswitch_6c
        :pswitch_30
    .end packed-switch
.end method
