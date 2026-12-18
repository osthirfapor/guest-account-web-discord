###### Class o.j (o.j)
.class public final Lo/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/content/ContextWrapper;


# direct methods
.method public synthetic constructor <init>(Landroid/content/ContextWrapper;I)V
    .registers 3

    iput p2, p0, Lo/j;->a:I

    iput-object p1, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 11

    const-wide/16 v0, 0x3e8

    const-string v2, "getApplicationContext(...)"

    const/4 v3, 0x1

    const/4 v4, 0x0

    iget v5, p0, Lo/j;->a:I

    packed-switch v5, :pswitch_data_1ba

    iget-object v5, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v5, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v5

    if-eqz v5, :cond_63

    sget-object v5, Lo/n0;->a:Lo/n0;

    invoke-static {}, Lo/n0;->d()Z

    move-result v5

    if-eqz v5, :cond_63

    iget-object v5, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v5, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v7, "teams"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    if-eqz v6, :cond_36

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v6

    goto :goto_37

    :cond_36
    move v6, v4

    :goto_37
    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v2, v7}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    iget v8, v5, Lstudio/guild/preview/MainActivity;->m:I

    new-instance v9, Lo/p1;

    invoke-direct {v9, v5, v6}, Lo/p1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-static {}, Lo/n0;->d()Z

    move-result v5

    if-nez v5, :cond_4c

    goto :goto_63

    :cond_4c
    sget-object v5, Lo/n0;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5, v4, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v3

    if-nez v3, :cond_55

    goto :goto_63

    :cond_55
    invoke-virtual {v7}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    new-instance v5, Lo/l0;

    invoke-direct {v5, v3, v8, v9, v4}, Lo/l0;-><init>(Ljava/lang/Object;ILjava/lang/Object;I)V

    sget-object v3, Lo/n0;->b:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v3, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_63
    :goto_63
    iget-object v3, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v3, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v3

    if-eqz v3, :cond_77

    iget-object v3, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v3, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v3}, Lstudio/guild/preview/MainActivity;->m1()V

    :cond_77
    iget-object v3, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v3, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v3

    if-eqz v3, :cond_9d

    iget-object v3, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v3, Lstudio/guild/preview/MainActivity;

    iget-object v3, v3, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    const-string v4, "Dashboard"

    invoke-static {v3, v4}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9d

    iget-object v3, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v3, Lstudio/guild/preview/MainActivity;

    iget-boolean v4, v3, Lstudio/guild/preview/MainActivity;->l:Z

    if-nez v4, :cond_9d

    invoke-virtual {v3}, Lstudio/guild/preview/MainActivity;->p1()V

    :cond_9d
    sget-boolean v3, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    sget-boolean v3, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iget-object v4, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v4, Lstudio/guild/preview/MainActivity;

    iget-object v4, v4, Lstudio/guild/preview/MainActivity;->y0:Ljava/lang/Boolean;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c0

    iget-object v3, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v3, Lstudio/guild/preview/MainActivity;

    iget-object v4, v3, Lstudio/guild/preview/MainActivity;->w0:Landroid/widget/ImageView;

    if-eqz v4, :cond_ba

    goto :goto_bb

    :cond_ba
    const/4 v4, 0x0

    :goto_bb
    if-eqz v4, :cond_c0

    invoke-virtual {v3, v4}, Lstudio/guild/preview/MainActivity;->n1(Landroid/widget/ImageView;)V

    :cond_c0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-object v5, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v5, Lstudio/guild/preview/MainActivity;

    iget-wide v6, v5, Lstudio/guild/preview/MainActivity;->n:J

    sub-long v6, v3, v6

    const-wide/16 v8, 0x1f40

    cmp-long v6, v6, v8

    if-lez v6, :cond_de

    iput-wide v3, v5, Lstudio/guild/preview/MainActivity;->n:J

    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v2, v3}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v3}, Lstudio/guild/preview/SecureRuntime;->checkIntegrity(Landroid/content/Context;)Z

    :cond_de
    iget-object v2, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v2, Lstudio/guild/preview/MainActivity;

    iget-object v2, v2, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :pswitch_e8
    sget-object v5, Lo/n0;->a:Lo/n0;

    invoke-static {}, Lo/n0;->d()Z

    move-result v5

    iget-object v6, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v6, Lstudio/guild/preview/FloatingOverlayService;

    if-eqz v5, :cond_11f

    invoke-virtual {v6}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v2, v5}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v2, Lo/r0;

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7}, Lo/r0;-><init>(Lstudio/guild/preview/FloatingOverlayService;I)V

    invoke-static {}, Lo/n0;->d()Z

    move-result v7

    if-nez v7, :cond_108

    goto :goto_11f

    :cond_108
    sget-object v7, Lo/n0;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v7, v4, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v3

    if-nez v3, :cond_111

    goto :goto_11f

    :cond_111
    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    new-instance v5, Lo/j0;

    invoke-direct {v5, v3, v2, v4}, Lo/j0;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    sget-object v2, Lo/n0;->b:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v2, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_11f
    :goto_11f
    sget-boolean v2, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    invoke-virtual {v6}, Lstudio/guild/preview/FloatingOverlayService;->n()V

    iget-object v2, v6, Lstudio/guild/preview/FloatingOverlayService;->o:Landroid/os/Handler;

    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :pswitch_12a
    iget-object v0, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v0, Lstudio/guild/preview/BotForegroundService;

    iget-boolean v0, v0, Lstudio/guild/preview/BotForegroundService;->e:Z

    if-nez v0, :cond_134

    goto/16 :goto_1b8

    :cond_134
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v5, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v5, Lstudio/guild/preview/BotForegroundService;

    iget-wide v6, v5, Lstudio/guild/preview/BotForegroundService;->f:J

    sub-long v6, v0, v6

    const-wide/16 v8, 0x3a98

    cmp-long v6, v6, v8

    if-lez v6, :cond_175

    iput-wide v0, v5, Lstudio/guild/preview/BotForegroundService;->f:J

    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v2, v5}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v5}, Lstudio/guild/preview/SecureRuntime;->checkIntegrity(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_175

    iget-object v0, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v0, Lstudio/guild/preview/BotForegroundService;

    iput-boolean v4, v0, Lstudio/guild/preview/BotForegroundService;->e:Z

    sget-object v0, Lo/n0;->a:Lo/n0;

    iget-object v0, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v0, Lstudio/guild/preview/BotForegroundService;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v2, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v1, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/BotForegroundService;

    new-instance v2, Lo/f;

    invoke-direct {v2, v1, v3}, Lo/f;-><init>(Lstudio/guild/preview/BotForegroundService;I)V

    invoke-static {v0, v2}, Lo/n0;->i(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    goto :goto_1b8

    :cond_175
    sget-object v2, Lo/n0;->a:Lo/n0;

    invoke-static {}, Lo/n0;->d()Z

    move-result v2

    if-nez v2, :cond_1aa

    sget v0, Lo/n0;->j:I

    const/16 v1, 0xa

    const-wide/16 v4, 0x5dc

    if-eq v0, v1, :cond_194

    sget v0, Lo/n0;->j:I

    if-ne v0, v3, :cond_18a

    goto :goto_194

    :cond_18a
    iget-object v0, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v0, Lstudio/guild/preview/BotForegroundService;

    iget-object v0, v0, Lstudio/guild/preview/BotForegroundService;->d:Landroid/os/Handler;

    invoke-virtual {v0, p0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1b8

    :cond_194
    :goto_194
    sget v0, Lo/n0;->i:I

    if-gtz v0, :cond_1a0

    iget-object v0, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v0, Lstudio/guild/preview/BotForegroundService;

    invoke-virtual {v0}, Lstudio/guild/preview/BotForegroundService;->c()V

    goto :goto_1b8

    :cond_1a0
    iget-object v0, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v0, Lstudio/guild/preview/BotForegroundService;

    iget-object v0, v0, Lstudio/guild/preview/BotForegroundService;->d:Landroid/os/Handler;

    invoke-virtual {v0, p0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1b8

    :cond_1aa
    iget-object v2, p0, Lo/j;->b:Landroid/content/ContextWrapper;

    check-cast v2, Lstudio/guild/preview/BotForegroundService;

    iget-object v3, v2, Lstudio/guild/preview/BotForegroundService;->c:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lo/i;

    invoke-direct {v4, v0, v1, v2, p0}, Lo/i;-><init>(JLstudio/guild/preview/BotForegroundService;Lo/j;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :goto_1b8
    return-void

    nop

    :pswitch_data_1ba
    .packed-switch 0x0
        :pswitch_12a
        :pswitch_e8
    .end packed-switch
.end method

###### Class o.i (o.i)
.class public final synthetic Lo/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:J

.field public final synthetic b:Lstudio/guild/preview/BotForegroundService;

.field public final synthetic c:Lo/j;


# direct methods
.method public synthetic constructor <init>(JLstudio/guild/preview/BotForegroundService;Lo/j;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lo/i;->a:J

    iput-object p3, p0, Lo/i;->b:Lstudio/guild/preview/BotForegroundService;

    iput-object p4, p0, Lo/i;->c:Lo/j;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 20

    move-object/from16 v0, p0

    const/4 v2, 0x2

    const/4 v3, 0x1

    iget-wide v4, v0, Lo/i;->a:J

    iget-object v6, v0, Lo/i;->b:Lstudio/guild/preview/BotForegroundService;

    iget-object v7, v0, Lo/i;->c:Lo/j;

    const-string v8, "running_team_id"

    :try_start_c
    iget-wide v9, v6, Lstudio/guild/preview/BotForegroundService;->g:J
    :try_end_e
    .catchall {:try_start_c .. :try_end_e} :catchall_2c4

    sub-long v9, v4, v9

    const-wide/32 v11, 0x493e0

    cmp-long v9, v9, v11

    const-string v10, "getApplicationContext(...)"

    const/4 v11, 0x0

    if-ltz v9, :cond_7d

    :try_start_1a
    iput-wide v4, v6, Lstudio/guild/preview/BotForegroundService;->g:J

    sget-object v4, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-virtual {v6}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v10, v5}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v4, v5}, Lstudio/guild/preview/SecureRuntime;->verifyActionWithServer(Landroid/content/Context;)Lo/a5;

    move-result-object v4

    instance-of v5, v4, Lo/u4;

    if-eqz v5, :cond_30

    iput v11, v6, Lstudio/guild/preview/BotForegroundService;->h:I

    goto :goto_7d

    :cond_30
    instance-of v5, v4, Lo/x4;

    if-eqz v5, :cond_50

    iget v4, v6, Lstudio/guild/preview/BotForegroundService;->h:I

    add-int/2addr v4, v3

    iput v4, v6, Lstudio/guild/preview/BotForegroundService;->h:I

    if-lt v4, v2, :cond_7d

    iput-boolean v11, v6, Lstudio/guild/preview/BotForegroundService;->e:Z

    sget-object v1, Lo/n0;->a:Lo/n0;

    invoke-virtual {v6}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v10, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v3, Lo/f;

    invoke-direct {v3, v6, v2}, Lo/f;-><init>(Lstudio/guild/preview/BotForegroundService;I)V

    invoke-static {v1, v3}, Lo/n0;->i(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    goto/16 :goto_2cf

    :cond_50
    instance-of v1, v4, Lo/w4;

    if-nez v1, :cond_67

    instance-of v1, v4, Lo/v4;

    if-nez v1, :cond_67

    instance-of v1, v4, Lo/y4;

    if-nez v1, :cond_67

    instance-of v1, v4, Lo/z4;

    if-eqz v1, :cond_61

    goto :goto_67

    :cond_61
    new-instance v1, Lo/i4;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_67
    :goto_67
    iput-boolean v11, v6, Lstudio/guild/preview/BotForegroundService;->e:Z

    sget-object v1, Lo/n0;->a:Lo/n0;

    invoke-virtual {v6}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v10, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v2, Lo/f;

    const/4 v3, 0x3

    invoke-direct {v2, v6, v3}, Lo/f;-><init>(Lstudio/guild/preview/BotForegroundService;I)V

    invoke-static {v1, v2}, Lo/n0;->i(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    goto/16 :goto_2cf

    :cond_7d
    :goto_7d
    sget-object v12, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-virtual {v6}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v13

    invoke-static {v10, v13}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v14, "get_state"

    const/16 v16, 0x4

    const/16 v17, 0x0

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Lstudio/guild/preview/SecureRuntime;->call$default(Lstudio/guild/preview/SecureRuntime;Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "ok"

    invoke-virtual {v2, v4, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_2c4

    const-string v4, "data"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "version_expired"

    invoke-virtual {v2, v4, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_b7

    const-string v4, "key_revoked"

    invoke-virtual {v2, v4, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_b7

    const-string v4, "integrity_locked"

    invoke-virtual {v2, v4, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_ba

    :cond_b7
    move v0, v11

    goto/16 :goto_2af

    :cond_ba
    sget-object v4, Lo/n0;->a:Lo/n0;

    sput-object v2, Lo/n0;->m:Lorg/json/JSONObject;

    invoke-static {}, Lo/n0;->f()V

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, -0x1

    if-eqz v4, :cond_ca

    move v4, v5

    goto :goto_ce

    :cond_ca
    invoke-virtual {v2, v8, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    :goto_ce
    sget v8, Lo/n0;->i:I

    const-string v9, "game_session_state"

    const-string v10, "NONE"

    invoke-virtual {v2, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "jobs"

    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10
    :try_end_de
    .catchall {:try_start_1a .. :try_end_de} :catchall_2c4

    const-string v12, "status"

    const-string v13, ""

    if-eqz v10, :cond_11e

    :try_start_e4
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v14

    move v15, v11

    :goto_e9
    if-ge v15, v14, :cond_11e

    invoke-virtual {v10, v15}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v5, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v1, "running"

    invoke-static {v3, v1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_119

    const-string v1, "kind"

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "done"

    invoke-virtual {v5, v3, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    const-string v10, "total"

    const/4 v14, 0x4

    invoke-virtual {v5, v10, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5
    :try_end_10e
    .catchall {:try_start_e4 .. :try_end_10e} :catchall_2c4

    const/4 v10, 0x1

    if-ge v5, v10, :cond_114

    move/from16 v17, v10

    goto :goto_116

    :cond_114
    move/from16 v17, v5

    :goto_116
    move/from16 v14, v17

    goto :goto_122

    :cond_119
    const/4 v1, 0x1

    add-int/2addr v15, v1

    move v3, v1

    const/4 v5, -0x1

    goto :goto_e9

    :cond_11e
    move v3, v11

    move v10, v3

    move-object v1, v13

    const/4 v14, 0x4

    :goto_122
    const-string v5, "Team "

    if-lez v4, :cond_22a

    :try_start_126
    const-string v1, "running_guild_id"

    const-string v3, "\u2014"

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "running_started"

    invoke-virtual {v2, v3, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    const-string v8, "running_completed"

    invoke-virtual {v2, v8, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v10, "teams"

    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_1de

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v10

    move v14, v11

    :goto_156
    if-ge v14, v10, :cond_1de

    invoke-virtual {v2, v14}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    const-string v11, "id"

    const/4 v0, -0x1

    invoke-virtual {v15, v11, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    if-ne v11, v4, :cond_1d7

    const-string v0, "name"

    invoke-virtual {v15, v0, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "optString(...)"

    invoke-static {v2, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_17f

    move-object v5, v0

    :cond_17f
    const-string v0, "members"

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_1de

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v4, 0x1

    if-ge v2, v4, :cond_18f

    const/4 v2, 0x1

    :cond_18f
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v11, 0x0

    const/16 v18, 0x0

    :goto_196
    if-ge v11, v4, :cond_1d4

    invoke-virtual {v0, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    invoke-virtual {v10, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_1a9

    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v14

    sparse-switch v14, :sswitch_data_2d0

    :cond_1a9
    :goto_1a9
    const/4 v10, 0x1

    goto :goto_1d2

    :sswitch_1ab
    const-string v14, "IN_MATCH"

    invoke-virtual {v10, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1a9

    :cond_1b3
    const/4 v10, 0x1

    goto :goto_1d0

    :sswitch_1b5
    const-string v14, "SEARCHING"

    invoke-virtual {v10, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_1b3

    goto :goto_1a9

    :sswitch_1be
    const-string v14, "IN_TEAM"

    invoke-virtual {v10, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_1b3

    goto :goto_1a9

    :sswitch_1c7
    const-string v14, "ONLINE"

    invoke-virtual {v10, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_1b3

    goto :goto_1a9

    :goto_1d0
    add-int/lit8 v18, v18, 0x1

    :goto_1d2
    add-int/2addr v11, v10

    goto :goto_196

    :cond_1d4
    move/from16 v11, v18

    goto :goto_1e0

    :cond_1d7
    const/4 v11, 0x1

    add-int/2addr v14, v11

    move-object/from16 v0, p0

    const/4 v11, 0x0

    goto/16 :goto_156

    :cond_1de
    const/4 v2, 0x4

    const/4 v11, 0x0

    :goto_1e0
    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "notif_team_active"

    filled-new-array {v5, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ACTIVE"

    invoke-static {v9, v1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20f

    const-string v1, "notif_body_active"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v3, v4, v5, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_225

    :cond_20f
    const-string v1, "notif_body_conn"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v3, v4, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_225
    invoke-virtual {v6, v0, v1}, Lstudio/guild/preview/BotForegroundService;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_2c4

    :cond_22a
    if-gtz v8, :cond_27f

    sget-object v0, Lo/n0;->a:Lo/n0;

    sget v0, Lo/n0;->j:I

    const/4 v2, 0x7

    if-ne v0, v2, :cond_234

    goto :goto_27f

    :cond_234
    if-eqz v10, :cond_273

    const-string v0, "auto_create"

    invoke-static {v1, v0}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_253

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "notif_creating_acc"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_267

    :cond_253
    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "notif_verifying_acc"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_267
    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "notif_running_bg"

    invoke-static {v1, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v0, v1}, Lstudio/guild/preview/BotForegroundService;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2c4

    :cond_273
    iget-object v0, v6, Lstudio/guild/preview/BotForegroundService;->d:Landroid/os/Handler;

    new-instance v1, Lo/h;

    const/4 v2, 0x1

    invoke-direct {v1, v6, v2}, Lo/h;-><init>(Lstudio/guild/preview/BotForegroundService;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2cf

    :cond_27f
    :goto_27f
    if-lez v8, :cond_291

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_299

    :cond_291
    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "nav_team"

    invoke-static {v0, v0}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_299
    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "notif_team_starting"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "notif_body_starting"

    invoke-static {v1, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v0, v1}, Lstudio/guild/preview/BotForegroundService;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2c4

    :goto_2af
    iput-boolean v0, v6, Lstudio/guild/preview/BotForegroundService;->e:Z

    sget-object v0, Lo/n0;->a:Lo/n0;

    invoke-virtual {v6}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v10, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Lo/f;

    const/4 v2, 0x4

    invoke-direct {v1, v6, v2}, Lo/f;-><init>(Lstudio/guild/preview/BotForegroundService;I)V

    invoke-static {v0, v1}, Lo/n0;->i(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V
    :try_end_2c3
    .catchall {:try_start_126 .. :try_end_2c3} :catchall_2c4

    goto :goto_2cf

    :catchall_2c4
    :cond_2c4
    :goto_2c4
    iget-boolean v0, v6, Lstudio/guild/preview/BotForegroundService;->e:Z

    if-eqz v0, :cond_2cf

    iget-object v0, v6, Lstudio/guild/preview/BotForegroundService;->d:Landroid/os/Handler;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, v7, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2cf
    :goto_2cf
    return-void

    :sswitch_data_2d0
    .sparse-switch
        -0x74c255ad -> :sswitch_1c7
        -0x5fdd26c9 -> :sswitch_1be
        0x1015811a -> :sswitch_1b5
        0x63d41e0b -> :sswitch_1ab
    .end sparse-switch
.end method
