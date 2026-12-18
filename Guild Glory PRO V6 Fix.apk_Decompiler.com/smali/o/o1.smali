###### Class o.o1 (o.o1)
.class public final synthetic Lo/o1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;I)V
    .registers 4

    iput p3, p0, Lo/o1;->a:I

    iput-object p1, p0, Lo/o1;->b:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/o1;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    const/4 v0, 0x1

    const-string v1, "optString(...)"

    const-string v2, ""

    const-string v3, "error"

    const-string v4, "invalid_guild"

    const-string v5, "running_team_id"

    const/4 v6, 0x0

    const-string v7, "ok"

    const-string v8, "res"

    iget v9, p0, Lo/o1;->a:I

    packed-switch v9, :pswitch_data_ec

    iget-object v9, p0, Lo/o1;->b:Lstudio/guild/preview/MainActivity;

    iget-object v10, p0, Lo/o1;->c:Ljava/lang/String;

    check-cast p1, Lorg/json/JSONObject;

    sget-boolean v11, Lstudio/guild/preview/MainActivity;->z0:Z

    invoke-static {v8, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p1, v7, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_96

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lo/n0;->a:Lo/n0;

    sget-object v7, Lo/n0;->m:Lorg/json/JSONObject;

    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3c

    sget v5, Lo/n0;->i:I

    if-gtz v5, :cond_3c

    sget-boolean v5, Lstudio/guild/preview/BotForegroundService;->j:Z

    invoke-static {v9}, Lo/q6;->b(Landroid/content/Context;)V

    :cond_3c
    invoke-virtual {p1, v4, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_50

    invoke-static {v10}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-virtual {p1, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v9, v10, p1}, Lstudio/guild/preview/MainActivity;->S0(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_96

    :cond_50
    const-string v1, "cooldown_sec"

    invoke-virtual {p1, v1, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-lez v2, :cond_78

    invoke-virtual {p1, v1, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    int-to-long v4, v0

    const-wide/16 v7, 0x3e8

    mul-long/2addr v4, v7

    add-long/2addr v4, v1

    iput-wide v4, v9, Lstudio/guild/preview/MainActivity;->U:J

    invoke-virtual {v9}, Lstudio/guild/preview/MainActivity;->m1()V

    const-string v0, "Please wait for cooldown"

    invoke-virtual {p1, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v9, p1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_96

    :cond_78
    invoke-virtual {v9, p1}, Lstudio/guild/preview/MainActivity;->Q(Lorg/json/JSONObject;)Z

    move-result v1

    if-nez v1, :cond_96

    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "home_auto_create_failed"

    const-string v2, "Auto-create failed"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v9, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    invoke-virtual {v9, v0}, Lstudio/guild/preview/MainActivity;->R0(Z)V

    :cond_96
    :goto_96
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_99
    iget-object v9, p0, Lo/o1;->b:Lstudio/guild/preview/MainActivity;

    iget-object v10, p0, Lo/o1;->c:Ljava/lang/String;

    check-cast p1, Lorg/json/JSONObject;

    sget-boolean v11, Lstudio/guild/preview/MainActivity;->z0:Z

    invoke-static {v8, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p1, v7, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_e5

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lo/n0;->a:Lo/n0;

    sget-object v7, Lo/n0;->m:Lorg/json/JSONObject;

    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_c0

    sget v5, Lo/n0;->i:I

    if-gtz v5, :cond_c0

    sget-boolean v5, Lstudio/guild/preview/BotForegroundService;->j:Z

    invoke-static {v9}, Lo/q6;->b(Landroid/content/Context;)V

    :cond_c0
    invoke-virtual {p1, v4, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_d1

    invoke-virtual {p1, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v9, v10, p1}, Lstudio/guild/preview/MainActivity;->S0(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_e8

    :cond_d1
    invoke-virtual {v9, p1}, Lstudio/guild/preview/MainActivity;->Q(Lorg/json/JSONObject;)Z

    move-result v1

    if-nez v1, :cond_e8

    const-string v1, "Re-send failed"

    invoke-virtual {p1, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v9, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_e8

    :cond_e5
    invoke-virtual {v9}, Lstudio/guild/preview/MainActivity;->B0()V

    :cond_e8
    :goto_e8
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    nop

    :pswitch_data_ec
    .packed-switch 0x0
        :pswitch_99
    .end packed-switch
.end method
