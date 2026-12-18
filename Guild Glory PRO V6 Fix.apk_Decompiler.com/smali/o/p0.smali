###### Class o.p0 (o.p0)
.class public final synthetic Lo/p0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Landroid/content/ContextWrapper;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/content/ContextWrapper;Ljava/lang/Object;ILjava/lang/Object;I)V
    .registers 6

    iput p5, p0, Lo/p0;->a:I

    iput-object p1, p0, Lo/p0;->c:Landroid/content/ContextWrapper;

    iput-object p2, p0, Lo/p0;->d:Ljava/lang/Object;

    iput p3, p0, Lo/p0;->b:I

    iput-object p4, p0, Lo/p0;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 14

    const/4 v0, 0x1

    const-string v1, "getApplicationContext(...)"

    const/4 v2, 0x0

    iget v3, p0, Lo/p0;->a:I

    packed-switch v3, :pswitch_data_2b4

    iget-object v3, p0, Lo/p0;->c:Landroid/content/ContextWrapper;

    check-cast v3, Lstudio/guild/preview/MainActivity;

    iget-object v4, p0, Lo/p0;->d:Ljava/lang/Object;

    check-cast v4, Lorg/json/JSONObject;

    iget v5, p0, Lo/p0;->b:I

    iget-object v6, p0, Lo/p0;->e:Ljava/lang/Object;

    check-cast v6, Lorg/json/JSONArray;

    sget-boolean v7, Lstudio/guild/preview/MainActivity;->z0:Z

    invoke-virtual {v3, v4}, Lstudio/guild/preview/MainActivity;->Q(Lorg/json/JSONObject;)Z

    move-result v7

    if-eqz v7, :cond_21

    goto/16 :goto_123

    :cond_21
    invoke-virtual {v3, v4}, Lstudio/guild/preview/MainActivity;->g1(Lorg/json/JSONObject;)V

    const-string v7, "running_team_id"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v8

    const/4 v9, -0x1

    if-eqz v8, :cond_2e

    goto :goto_32

    :cond_2e
    invoke-virtual {v4, v7, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    :goto_32
    if-lez v9, :cond_89

    sget-boolean v7, Lstudio/guild/preview/BotForegroundService;->j:Z

    sget-boolean v7, Lstudio/guild/preview/BotForegroundService;->j:Z

    if-nez v7, :cond_89

    const-string v7, "running_started"

    invoke-virtual {v4, v7, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    const-string v8, "running_guild_id"

    const-string v10, "\u2014"

    invoke-virtual {v4, v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v9}, Lstudio/guild/preview/MainActivity;->j1(I)I

    move-result v9

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v10

    invoke-static {v1, v10}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "running_completed"

    invoke-virtual {v4, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "Matches Started: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "  |  Completed: "

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v11, "Team "

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " Active \u00b7 Guild "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x4

    invoke-static {v10, v1, v7, v8}, Lo/q6;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_89
    const-string v1, "teams"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_96

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    goto :goto_97

    :cond_96
    move v1, v2

    :goto_97
    invoke-virtual {v3}, Lstudio/guild/preview/MainActivity;->u()V

    iget-boolean v4, v3, Lstudio/guild/preview/MainActivity;->l:Z

    if-nez v4, :cond_c2

    iget-object v4, v3, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    const-string v7, "Home"

    invoke-static {v4, v7}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_bc

    iget-object v4, v3, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    const-string v7, "Dashboard"

    invoke-static {v4, v7}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_bc

    iget-object v4, v3, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    const-string v7, "Team"

    invoke-static {v4, v7}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c2

    :cond_bc
    if-eq v1, v5, :cond_c2

    invoke-virtual {v3}, Lstudio/guild/preview/MainActivity;->B0()V

    goto :goto_123

    :cond_c2
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v1

    move v4, v2

    :goto_c7
    if-ge v4, v1, :cond_120

    invoke-virtual {v6, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    iget v7, v3, Lstudio/guild/preview/MainActivity;->m:I

    const-string v8, "id"

    invoke-virtual {v5, v8, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    iput v7, v3, Lstudio/guild/preview/MainActivity;->m:I

    const-string v7, "time"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "msg"

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "["

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "] "

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "level"

    const-string v9, "info"

    invoke-virtual {v5, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v8, v3, Lstudio/guild/preview/MainActivity;->o:Ljava/util/ArrayList;

    new-instance v9, Lo/j4;

    invoke-direct {v9, v7, v5}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v5, v3, Lstudio/guild/preview/MainActivity;->o:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/16 v7, 0x12c

    if-le v5, v7, :cond_11e

    iget-object v5, v3, Lstudio/guild/preview/MainActivity;->o:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_11e
    add-int/2addr v4, v0

    goto :goto_c7

    :cond_120
    invoke-virtual {v3}, Lstudio/guild/preview/MainActivity;->o1()V

    :goto_123
    return-void

    :pswitch_124
    iget-object v3, p0, Lo/p0;->c:Landroid/content/ContextWrapper;

    check-cast v3, Lstudio/guild/preview/FloatingOverlayService;

    iget-object v4, p0, Lo/p0;->d:Ljava/lang/Object;

    check-cast v4, Lo/a5;

    iget v5, p0, Lo/p0;->b:I

    iget-object v6, p0, Lo/p0;->e:Ljava/lang/Object;

    check-cast v6, Landroid/content/SharedPreferences;

    iput-boolean v2, v3, Lstudio/guild/preview/FloatingOverlayService;->n:Z

    sget-boolean v7, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    if-nez v7, :cond_13a

    goto/16 :goto_2ad

    :cond_13a
    instance-of v7, v4, Lo/u4;

    if-eqz v7, :cond_16d

    sget-object v0, Lo/n0;->a:Lo/n0;

    sput v5, Lo/n0;->l:I

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v4, "mc_timer_tid"

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v4, "mc_timer_start_ms"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-interface {v0, v4, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Lo/r0;

    invoke-direct {v1, v3, v2}, Lo/r0;-><init>(Lstudio/guild/preview/FloatingOverlayService;I)V

    invoke-static {v0, v5, v1}, Lo/n0;->h(Landroid/content/Context;ILkotlin/jvm/functions/Function1;)V

    invoke-virtual {v3}, Lstudio/guild/preview/FloatingOverlayService;->n()V

    goto/16 :goto_2ad

    :cond_16d
    instance-of v2, v4, Lo/v4;

    const-string v5, "studio.guild.preview.ACTION_STOP"

    const-class v6, Lstudio/guild/preview/BotForegroundService;

    if-eqz v2, :cond_1be

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    check-cast v4, Lo/v4;

    iget-object v4, v4, Lo/v4;->a:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Device banned: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    :try_start_1a1
    sget-boolean v2, Lstudio/guild/preview/BotForegroundService;->j:Z

    if-eqz v2, :cond_1aa

    invoke-virtual {v0, v1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto/16 :goto_2ad

    :cond_1aa
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_1b2
    .catchall {:try_start_1a1 .. :try_end_1b2} :catchall_1b4

    goto/16 :goto_2ad

    :catchall_1b4
    :try_start_1b4
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_1bc
    .catchall {:try_start_1b4 .. :try_end_1bc} :catchall_2ad

    goto/16 :goto_2ad

    :cond_1be
    instance-of v2, v4, Lo/y4;

    if-eqz v2, :cond_20b

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    check-cast v4, Lo/y4;

    iget-object v4, v4, Lo/y4;->b:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Security violation: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    :try_start_1ee
    sget-boolean v2, Lstudio/guild/preview/BotForegroundService;->j:Z

    if-eqz v2, :cond_1f7

    invoke-virtual {v0, v1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto/16 :goto_2ad

    :cond_1f7
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_1ff
    .catchall {:try_start_1ee .. :try_end_1ff} :catchall_201

    goto/16 :goto_2ad

    :catchall_201
    :try_start_201
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_209
    .catchall {:try_start_201 .. :try_end_209} :catchall_2ad

    goto/16 :goto_2ad

    :cond_20b
    instance-of v2, v4, Lo/z4;

    if-eqz v2, :cond_246

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v4, "App version expired or update required"

    invoke-static {v2, v4, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    :try_start_22b
    sget-boolean v2, Lstudio/guild/preview/BotForegroundService;->j:Z

    if-eqz v2, :cond_234

    invoke-virtual {v0, v1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto/16 :goto_2ad

    :cond_234
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_23c
    .catchall {:try_start_22b .. :try_end_23c} :catchall_23d

    goto :goto_2ad

    :catchall_23d
    :try_start_23d
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_245
    .catchall {:try_start_23d .. :try_end_245} :catchall_2ad

    goto :goto_2ad

    :cond_246
    instance-of v2, v4, Lo/w4;

    if-eqz v2, :cond_28c

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v1, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v2}, Lstudio/guild/preview/SecureSessionStore;->clearSessionKey(Landroid/content/Context;)V

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    check-cast v4, Lo/w4;

    iget-object v4, v4, Lo/w4;->a:Ljava/lang/String;

    invoke-static {v2, v4, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    :try_start_272
    sget-boolean v2, Lstudio/guild/preview/BotForegroundService;->j:Z

    if-eqz v2, :cond_27a

    invoke-virtual {v0, v1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_2ad

    :cond_27a
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_282
    .catchall {:try_start_272 .. :try_end_282} :catchall_283

    goto :goto_2ad

    :catchall_283
    :try_start_283
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_28b
    .catchall {:try_start_283 .. :try_end_28b} :catchall_2ad

    goto :goto_2ad

    :cond_28c
    instance-of v1, v4, Lo/x4;

    if-eqz v1, :cond_2ae

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    check-cast v4, Lo/x4;

    iget-object v2, v4, Lo/x4;->a:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Verification failed: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :catchall_2ad
    :goto_2ad
    return-void

    :cond_2ae
    new-instance v0, Lo/i4;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :pswitch_data_2b4
    .packed-switch 0x0
        :pswitch_124
    .end packed-switch
.end method
