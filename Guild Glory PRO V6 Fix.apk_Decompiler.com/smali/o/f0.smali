###### Class o.f0 (o.f0)
.class public final synthetic Lo/f0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function2;
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 6

    .line 1
    iput p5, p0, Lo/f0;->a:I

    iput-object p1, p0, Lo/f0;->c:Ljava/lang/Object;

    iput-object p2, p0, Lo/f0;->d:Ljava/lang/Object;

    iput-object p3, p0, Lo/f0;->b:Ljava/lang/Object;

    iput-object p4, p0, Lo/f0;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Lo/p4;Ljava/lang/Object;I)V
    .registers 6

    .line 2
    iput p5, p0, Lo/f0;->a:I

    iput-object p1, p0, Lo/f0;->c:Ljava/lang/Object;

    iput-object p2, p0, Lo/f0;->b:Ljava/lang/Object;

    iput-object p3, p0, Lo/f0;->d:Ljava/lang/Object;

    iput-object p4, p0, Lo/f0;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16

    const-string v0, "Delete failed"

    const/4 v1, 0x0

    const/4 v2, -0x1

    const-string v3, "sched_enabled"

    const-string v4, "sched_team_id"

    const-string v5, "sched_guild_id"

    const/4 v6, 0x1

    const-string v7, "error"

    const-string v8, ""

    const/4 v9, 0x0

    const-string v10, "ok"

    const-string v11, "res"

    iget v12, p0, Lo/f0;->a:I

    packed-switch v12, :pswitch_data_21e

    check-cast p1, Lorg/json/JSONObject;

    sget-boolean v12, Lstudio/guild/preview/MainActivity;->z0:Z

    .line 1
    invoke-static {v11, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 2
    iget-object v11, p0, Lo/f0;->c:Ljava/lang/Object;

    check-cast v11, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v11}, Landroid/app/Activity;->isFinishing()Z

    move-result v12

    if-nez v12, :cond_9c

    invoke-virtual {v11}, Landroid/app/Activity;->isDestroyed()Z

    move-result v12

    if-eqz v12, :cond_31

    goto :goto_9c

    .line 3
    :cond_31
    invoke-virtual {p1, v10, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v10

    if-eqz v10, :cond_91

    .line 4
    invoke-virtual {v11}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1, v5, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lo/f0;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {p1, v0}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_60

    .line 5
    invoke-virtual {v11}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v3, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6
    :cond_60
    invoke-virtual {v11, v2}, Lstudio/guild/preview/MainActivity;->M0(I)V

    .line 7
    iget-object p1, p0, Lo/f0;->d:Ljava/lang/Object;

    check-cast p1, Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_8b

    check-cast p1, Landroid/app/AlertDialog;

    invoke-static {p1}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    .line 8
    sget-object p1, Lo/a;->a:Lo/a;

    iget-object p1, p0, Lo/f0;->e:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "guild_del_toast"

    invoke-static {v0, p1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v11, p1, v9}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 9
    invoke-virtual {v11}, Lstudio/guild/preview/MainActivity;->B0()V

    goto :goto_9c

    .line 10
    :cond_8b
    const-string p1, "dialog"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    .line 11
    :cond_91
    invoke-virtual {p1, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v11, p1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 12
    :cond_9c
    :goto_9c
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_9f
    check-cast p1, Ljava/lang/String;

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    .line 13
    const-string v0, "picked"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 14
    iget-object v0, p0, Lo/f0;->c:Ljava/lang/Object;

    check-cast v0, Lo/p4;

    iput-object p1, v0, Lo/p4;->a:Ljava/lang/Object;

    .line 15
    iget-object v1, p0, Lo/f0;->b:Ljava/lang/Object;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1, p1}, Lstudio/guild/preview/MainActivity;->K0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lo/f0;->d:Ljava/lang/Object;

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 16
    iget-object p1, v0, Lo/p4;->a:Ljava/lang/Object;

    check-cast p1, Ljava/lang/CharSequence;

    iget-object v2, p0, Lo/f0;->e:Ljava/lang/Object;

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 17
    iget-object p1, v0, Lo/p4;->a:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Lstudio/guild/preview/MainActivity;->J0(Ljava/lang/String;)I

    move-result p1

    const/16 v0, 0x8

    invoke-virtual {v1, p1, v0}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 18
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_dc
    iget-object v0, p0, Lo/f0;->c:Ljava/lang/Object;

    check-cast v0, Landroid/widget/EditText;

    iget-object v1, p0, Lo/f0;->d:Ljava/lang/Object;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    iget-object v2, p0, Lo/f0;->b:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lo/f0;->e:Ljava/lang/Object;

    check-cast v3, Lo/p4;

    check-cast p1, Lorg/json/JSONObject;

    sget-boolean v4, Lstudio/guild/preview/MainActivity;->z0:Z

    .line 19
    invoke-static {v11, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 20
    invoke-virtual {p1, v10, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_109

    .line 21
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->clear()V

    .line 22
    const-string p1, "Team"

    iput-object p1, v1, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->B0()V

    goto/16 :goto_17e

    .line 23
    :cond_109
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    sget-object v0, Lo/n0;->a:Lo/n0;

    .line 25
    sget-object v0, Lo/n0;->m:Lorg/json/JSONObject;

    .line 26
    const-string v4, "running_team_id"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_121

    .line 27
    sget v0, Lo/n0;->i:I

    if-gtz v0, :cond_121

    .line 28
    sget-boolean v0, Lstudio/guild/preview/BotForegroundService;->j:Z

    invoke-static {v1}, Lo/q6;->b(Landroid/content/Context;)V

    .line 29
    :cond_121
    const-string v0, "invalid_guild"

    invoke-virtual {p1, v0, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_139

    .line 30
    invoke-static {v2}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-virtual {p1, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "optString(...)"

    invoke-static {v0, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, p1}, Lstudio/guild/preview/MainActivity;->S0(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_17e

    .line 31
    :cond_139
    const-string v0, "cooldown_sec"

    invoke-virtual {p1, v0, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-lez v2, :cond_168

    .line 32
    invoke-virtual {p1, v0, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 33
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    int-to-long v10, v0

    const-wide/16 v12, 0x3e8

    mul-long/2addr v10, v12

    add-long/2addr v10, v4

    iput-wide v10, v1, Lstudio/guild/preview/MainActivity;->U:J

    .line 34
    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->m1()V

    iget-object v0, v3, Lo/p4;->a:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 35
    const-string v0, "Wait for cooldown"

    invoke-virtual {p1, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, v9}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_17e

    .line 36
    :cond_168
    invoke-virtual {v1, p1}, Lstudio/guild/preview/MainActivity;->Q(Lorg/json/JSONObject;)Z

    move-result v0

    if-nez v0, :cond_17e

    .line 37
    const-string v0, "Error"

    invoke-virtual {p1, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 38
    invoke-virtual {v1, v6}, Lstudio/guild/preview/MainActivity;->R0(Z)V

    .line 39
    :cond_17e
    :goto_17e
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_181
    check-cast p1, Lorg/json/JSONObject;

    sget-boolean v12, Lstudio/guild/preview/MainActivity;->z0:Z

    .line 40
    invoke-static {v11, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 41
    iget-object v11, p0, Lo/f0;->c:Ljava/lang/Object;

    check-cast v11, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v11}, Landroid/app/Activity;->isFinishing()Z

    move-result v12

    if-nez v12, :cond_21a

    invoke-virtual {v11}, Landroid/app/Activity;->isDestroyed()Z

    move-result v12

    if-eqz v12, :cond_19a

    goto/16 :goto_21a

    .line 42
    :cond_19a
    invoke-virtual {p1, v10, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v10

    if-eqz v10, :cond_203

    .line 43
    invoke-virtual {v11}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1, v5, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lo/f0;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {p1, v0}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1c9

    .line 44
    invoke-virtual {v11}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v3, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 45
    :cond_1c9
    invoke-virtual {v11, v2}, Lstudio/guild/preview/MainActivity;->M0(I)V

    .line 46
    iget-object p1, p0, Lo/f0;->d:Ljava/lang/Object;

    check-cast p1, Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_1fd

    check-cast p1, Landroid/app/AlertDialog;

    invoke-static {p1}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    .line 47
    iput-object v1, v11, Lstudio/guild/preview/MainActivity;->p0:Landroid/app/AlertDialog;

    .line 48
    sget-object p1, Lo/a;->a:Lo/a;

    const-string p1, "guild_invalid_deleted"

    const-string v0, "Invalid guild deleted. Create a new guild."

    invoke-static {p1, v0}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v11, p1, v9}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 49
    invoke-virtual {v11}, Lstudio/guild/preview/MainActivity;->B0()V

    .line 50
    iget-object p1, v11, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v0, Lo/r1;

    const/4 v1, 0x6

    invoke-direct {v0, v11, v1}, Lo/r1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    const-wide/16 v1, 0x96

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_21a

    .line 51
    :cond_1fd
    const-string p1, "dlg"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    .line 52
    :cond_203
    iget-object v1, p0, Lo/f0;->e:Ljava/lang/Object;

    check-cast v1, Landroid/widget/Button;

    invoke-virtual {v1, v6}, Landroid/view/View;->setEnabled(Z)V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 53
    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    .line 54
    invoke-virtual {p1, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v11, p1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 55
    :cond_21a
    :goto_21a
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    nop

    :pswitch_data_21e
    .packed-switch 0x1
        :pswitch_181
        :pswitch_dc
        :pswitch_9f
    .end packed-switch
.end method

.method public invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    check-cast p2, Ljava/lang/String;

    .line 56
    iget-object v0, p0, Lo/f0;->c:Ljava/lang/Object;

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function1;

    if-nez p1, :cond_2e

    .line 57
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "ok"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p2, :cond_1f

    const-string p2, "Engine not ready"

    :cond_1f
    const-string v0, "error"

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "put(...)"

    invoke-static {p2, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v5, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_49

    .line 58
    :cond_2e
    new-instance p1, Lo/h0;

    iget-object p2, p0, Lo/f0;->d:Ljava/lang/Object;

    move-object v2, p2

    check-cast v2, Landroid/content/Context;

    iget-object p2, p0, Lo/f0;->b:Ljava/lang/Object;

    move-object v3, p2

    check-cast v3, Ljava/lang/String;

    iget-object p2, p0, Lo/f0;->e:Ljava/lang/Object;

    move-object v4, p2

    check-cast v4, Lorg/json/JSONObject;

    const/4 v6, 0x0

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lo/h0;-><init>(Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Object;Ljava/lang/Object;I)V

    sget-object p2, Lo/n0;->b:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p2, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 59
    :goto_49
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1
.end method
