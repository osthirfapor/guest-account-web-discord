###### Class o.w2 (o.w2)
.class public final synthetic Lo/w2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Lkotlin/jvm/functions/Function0;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Lkotlin/jvm/functions/Function0;I)V
    .registers 4

    iput p3, p0, Lo/w2;->a:I

    iput-object p1, p0, Lo/w2;->b:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/w2;->c:Lkotlin/jvm/functions/Function0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 17

    move-object/from16 v0, p0

    const-string v2, "Key Server verification failed"

    const-string v3, "ERROR: LICENSE EXPIRED OR REVOKED"

    const-string v4, "gate_key_expired"

    const-string v5, "Integrity violation: "

    const-string v6, "getApplicationContext(...)"

    const/4 v7, 0x1

    iget v8, v0, Lo/w2;->a:I

    packed-switch v8, :pswitch_data_220

    iget-object v10, v0, Lo/w2;->b:Lstudio/guild/preview/MainActivity;

    iget-object v14, v0, Lo/w2;->c:Lkotlin/jvm/functions/Function0;

    sget-boolean v8, Lstudio/guild/preview/MainActivity;->z0:Z

    new-instance v11, Lo/m4;

    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    sget-boolean v8, Lstudio/guild/preview/MainActivity;->A0:Z

    iput-boolean v8, v11, Lo/m4;->a:Z

    new-instance v12, Lo/p4;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    sget-object v8, Lstudio/guild/preview/MainActivity;->B0:Ljava/lang/String;

    iput-object v8, v12, Lo/p4;->a:Ljava/lang/Object;

    new-instance v8, Lo/p4;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    new-instance v13, Lo/p4;

    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    new-instance v9, Lo/p4;

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    sget-object v15, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-virtual {v10}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v6, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v15, v1}, Lstudio/guild/preview/SecureRuntime;->verifyActionWithServer(Landroid/content/Context;)Lo/a5;

    move-result-object v1

    instance-of v15, v1, Lo/v4;

    if-eqz v15, :cond_58

    sput-boolean v7, Lstudio/guild/preview/MainActivity;->C0:Z

    check-cast v1, Lo/v4;

    iget-object v2, v1, Lo/v4;->a:Ljava/lang/String;

    sput-object v2, Lstudio/guild/preview/MainActivity;->D0:Ljava/lang/String;

    iget-object v1, v1, Lo/v4;->a:Ljava/lang/String;

    iput-object v1, v8, Lo/p4;->a:Ljava/lang/Object;

    goto/16 :goto_cf

    :cond_58
    instance-of v15, v1, Lo/y4;

    if-eqz v15, :cond_75

    sput-boolean v7, Lstudio/guild/preview/MainActivity;->C0:Z

    check-cast v1, Lo/y4;

    iget-object v1, v1, Lo/y4;->b:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lstudio/guild/preview/MainActivity;->D0:Ljava/lang/String;

    sget-object v1, Lstudio/guild/preview/MainActivity;->D0:Ljava/lang/String;

    iput-object v1, v8, Lo/p4;->a:Ljava/lang/Object;

    goto :goto_cf

    :cond_75
    instance-of v5, v1, Lo/z4;

    if-eqz v5, :cond_9b

    iput-boolean v7, v11, Lo/m4;->a:Z

    check-cast v1, Lo/z4;

    iget-object v1, v1, Lo/z4;->b:Ljava/lang/String;

    invoke-static {v1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_90

    invoke-virtual {v10}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v6, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v1}, Lstudio/guild/preview/SecureRuntime;->tgChannelUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    :cond_90
    iput-object v1, v12, Lo/p4;->a:Ljava/lang/Object;

    sput-boolean v7, Lstudio/guild/preview/MainActivity;->A0:Z

    iget-object v1, v12, Lo/p4;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    sput-object v1, Lstudio/guild/preview/MainActivity;->B0:Ljava/lang/String;

    goto :goto_cf

    :cond_9b
    instance-of v5, v1, Lo/w4;

    if-eqz v5, :cond_b2

    check-cast v1, Lo/w4;

    iget-object v1, v1, Lo/w4;->a:Ljava/lang/String;

    invoke-static {v1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_af

    sget-object v1, Lo/a;->a:Lo/a;

    invoke-static {v4, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_af
    iput-object v1, v13, Lo/p4;->a:Ljava/lang/Object;

    goto :goto_cf

    :cond_b2
    instance-of v3, v1, Lo/u4;

    if-nez v3, :cond_cf

    instance-of v3, v1, Lo/x4;

    if-eqz v3, :cond_c9

    check-cast v1, Lo/x4;

    iget-object v1, v1, Lo/x4;->a:Ljava/lang/String;

    invoke-static {v1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_c5

    goto :goto_c6

    :cond_c5
    move-object v2, v1

    :goto_c6
    iput-object v2, v9, Lo/p4;->a:Ljava/lang/Object;

    goto :goto_cf

    :cond_c9
    new-instance v1, Lo/i4;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_cf
    :goto_cf
    iget-object v1, v8, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v1, :cond_df

    iget-object v1, v10, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v2, Lo/m3;

    const/4 v3, 0x0

    invoke-direct {v2, v10, v8, v14, v3}, Lo/m3;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;Lkotlin/jvm/functions/Function0;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_102

    :cond_df
    iget-boolean v1, v11, Lo/m4;->a:Z

    if-nez v1, :cond_f7

    iget-object v1, v13, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v1, :cond_e8

    goto :goto_f7

    :cond_e8
    iget-object v1, v9, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v1, :cond_102

    iget-object v1, v10, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v2, Lo/m3;

    invoke-direct {v2, v10, v9, v14, v7}, Lo/m3;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;Lkotlin/jvm/functions/Function0;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_102

    :cond_f7
    :goto_f7
    iget-object v1, v10, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v2, Lo/n3;

    move-object v9, v2

    invoke-direct/range {v9 .. v14}, Lo/n3;-><init>(Lstudio/guild/preview/MainActivity;Lo/m4;Lo/p4;Lo/p4;Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_102
    :goto_102
    return-void

    :pswitch_103
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/w2;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_11e

    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_11e

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v1

    if-eqz v1, :cond_11e

    iget-object v1, v0, Lo/w2;->c:Lkotlin/jvm/functions/Function0;

    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_11e
    return-void

    :pswitch_11f
    iget-object v1, v0, Lo/w2;->b:Lstudio/guild/preview/MainActivity;

    iget-object v8, v0, Lo/w2;->c:Lkotlin/jvm/functions/Function0;

    sget-boolean v9, Lstudio/guild/preview/MainActivity;->z0:Z

    new-instance v9, Lo/m4;

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    sget-boolean v10, Lstudio/guild/preview/MainActivity;->A0:Z

    iput-boolean v10, v9, Lo/m4;->a:Z

    new-instance v10, Lo/p4;

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    sget-object v11, Lstudio/guild/preview/MainActivity;->B0:Ljava/lang/String;

    iput-object v11, v10, Lo/p4;->a:Ljava/lang/Object;

    new-instance v11, Lo/p4;

    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    new-instance v12, Lo/p4;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    new-instance v13, Lo/p4;

    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    sget-object v14, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v15

    invoke-static {v6, v15}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v14, v15}, Lstudio/guild/preview/SecureRuntime;->verifyActionWithServer(Landroid/content/Context;)Lo/a5;

    move-result-object v14

    instance-of v15, v14, Lo/v4;

    if-eqz v15, :cond_165

    sput-boolean v7, Lstudio/guild/preview/MainActivity;->C0:Z

    check-cast v14, Lo/v4;

    iget-object v2, v14, Lo/v4;->a:Ljava/lang/String;

    sput-object v2, Lstudio/guild/preview/MainActivity;->D0:Ljava/lang/String;

    iget-object v2, v14, Lo/v4;->a:Ljava/lang/String;

    iput-object v2, v11, Lo/p4;->a:Ljava/lang/Object;

    goto/16 :goto_1dc

    :cond_165
    instance-of v15, v14, Lo/y4;

    if-eqz v15, :cond_182

    sput-boolean v7, Lstudio/guild/preview/MainActivity;->C0:Z

    check-cast v14, Lo/y4;

    iget-object v2, v14, Lo/y4;->b:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lstudio/guild/preview/MainActivity;->D0:Ljava/lang/String;

    sget-object v2, Lstudio/guild/preview/MainActivity;->D0:Ljava/lang/String;

    iput-object v2, v11, Lo/p4;->a:Ljava/lang/Object;

    goto :goto_1dc

    :cond_182
    instance-of v5, v14, Lo/z4;

    if-eqz v5, :cond_1a8

    iput-boolean v7, v9, Lo/m4;->a:Z

    check-cast v14, Lo/z4;

    iget-object v2, v14, Lo/z4;->b:Ljava/lang/String;

    invoke-static {v2}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_19d

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v6, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v2}, Lstudio/guild/preview/SecureRuntime;->tgChannelUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    :cond_19d
    iput-object v2, v10, Lo/p4;->a:Ljava/lang/Object;

    sput-boolean v7, Lstudio/guild/preview/MainActivity;->A0:Z

    iget-object v2, v10, Lo/p4;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    sput-object v2, Lstudio/guild/preview/MainActivity;->B0:Ljava/lang/String;

    goto :goto_1dc

    :cond_1a8
    instance-of v5, v14, Lo/w4;

    if-eqz v5, :cond_1bf

    check-cast v14, Lo/w4;

    iget-object v2, v14, Lo/w4;->a:Ljava/lang/String;

    invoke-static {v2}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1bc

    sget-object v2, Lo/a;->a:Lo/a;

    invoke-static {v4, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_1bc
    iput-object v2, v12, Lo/p4;->a:Ljava/lang/Object;

    goto :goto_1dc

    :cond_1bf
    instance-of v3, v14, Lo/u4;

    if-nez v3, :cond_1dc

    instance-of v3, v14, Lo/x4;

    if-eqz v3, :cond_1d6

    check-cast v14, Lo/x4;

    iget-object v3, v14, Lo/x4;->a:Ljava/lang/String;

    invoke-static {v3}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1d2

    goto :goto_1d3

    :cond_1d2
    move-object v2, v3

    :goto_1d3
    iput-object v2, v13, Lo/p4;->a:Ljava/lang/Object;

    goto :goto_1dc

    :cond_1d6
    new-instance v1, Lo/i4;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_1dc
    :goto_1dc
    iget-object v2, v11, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v2, :cond_1ec

    iget-object v2, v1, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v3, Lo/b3;

    const/4 v4, 0x0

    invoke-direct {v3, v1, v11, v4}, Lo/b3;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;I)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_21f

    :cond_1ec
    iget-boolean v2, v9, Lo/m4;->a:Z

    if-nez v2, :cond_20f

    iget-object v2, v12, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v2, :cond_1f5

    goto :goto_20f

    :cond_1f5
    iget-object v2, v13, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v2, :cond_204

    iget-object v2, v1, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v3, Lo/b3;

    invoke-direct {v3, v1, v13, v7}, Lo/b3;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;I)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_21f

    :cond_204
    iget-object v2, v1, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v3, Lo/w2;

    invoke-direct {v3, v1, v8, v7}, Lo/w2;-><init>(Lstudio/guild/preview/MainActivity;Lkotlin/jvm/functions/Function0;I)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_21f

    :cond_20f
    :goto_20f
    iget-object v8, v1, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v11, Lo/h0;

    const/4 v7, 0x3

    move-object v2, v11

    move-object v3, v1

    move-object v4, v9

    move-object v5, v10

    move-object v6, v12

    invoke-direct/range {v2 .. v7}, Lo/h0;-><init>(Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v8, v11}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_21f
    return-void

    :pswitch_data_220
    .packed-switch 0x0
        :pswitch_11f
        :pswitch_103
    .end packed-switch
.end method

###### Class o.b3 (o.b3)
.class public final synthetic Lo/b3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Lo/p4;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Lo/p4;I)V
    .registers 4

    iput p3, p0, Lo/b3;->a:I

    iput-object p1, p0, Lo/b3;->b:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/b3;->c:Lo/p4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget v0, p0, Lo/b3;->a:I

    packed-switch v0, :pswitch_data_4c

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/b3;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_23

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_23

    iget-object v1, p0, Lo/b3;->c:Lo/p4;

    iget-object v1, v1, Lo/p4;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_23
    return-void

    :pswitch_24
    iget-object v0, p0, Lo/b3;->b:Lstudio/guild/preview/MainActivity;

    iget-object v1, p0, Lo/b3;->c:Lo/p4;

    sget-boolean v2, Lstudio/guild/preview/MainActivity;->z0:Z

    sget-object v2, Lo/n0;->a:Lo/n0;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getApplicationContext(...)"

    invoke-static {v3, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lo/n0;->i(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    sget-boolean v2, Lstudio/guild/preview/BotForegroundService;->j:Z

    invoke-static {v0}, Lo/q6;->b(Landroid/content/Context;)V

    const/4 v2, 0x0

    sput-boolean v2, Lstudio/guild/preview/MainActivity;->z0:Z

    invoke-virtual {v0}, Lstudio/guild/preview/MainActivity;->G()V

    iget-object v1, v1, Lo/p4;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lstudio/guild/preview/MainActivity;->Q0(Ljava/lang/String;)V

    return-void

    :pswitch_data_4c
    .packed-switch 0x0
        :pswitch_24
    .end packed-switch
.end method

###### Class o.m3 (o.m3)
.class public final synthetic Lo/m3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Lo/p4;

.field public final synthetic d:Lkotlin/jvm/functions/Function0;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Lo/p4;Lkotlin/jvm/functions/Function0;I)V
    .registers 5

    iput p4, p0, Lo/m3;->a:I

    iput-object p1, p0, Lo/m3;->b:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/m3;->c:Lo/p4;

    iput-object p3, p0, Lo/m3;->d:Lkotlin/jvm/functions/Function0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    const/4 v0, 0x0

    iget v1, p0, Lo/m3;->a:I

    packed-switch v1, :pswitch_data_5a

    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, p0, Lo/m3;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_23

    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-nez v2, :cond_23

    iget-object v2, p0, Lo/m3;->c:Lo/p4;

    iget-object v2, v2, Lo/p4;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_23
    iget-object v0, p0, Lo/m3;->d:Lkotlin/jvm/functions/Function0;

    if-eqz v0, :cond_2a

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_2a
    return-void

    :pswitch_2b
    iget-object v1, p0, Lo/m3;->b:Lstudio/guild/preview/MainActivity;

    iget-object v2, p0, Lo/m3;->c:Lo/p4;

    iget-object v3, p0, Lo/m3;->d:Lkotlin/jvm/functions/Function0;

    sget-boolean v4, Lstudio/guild/preview/MainActivity;->z0:Z

    sget-object v4, Lo/n0;->a:Lo/n0;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "getApplicationContext(...)"

    invoke-static {v5, v4}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lo/n0;->i(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    sget-boolean v4, Lstudio/guild/preview/BotForegroundService;->j:Z

    invoke-static {v1}, Lo/q6;->b(Landroid/content/Context;)V

    sput-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->G()V

    iget-object v0, v2, Lo/p4;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Lstudio/guild/preview/MainActivity;->Q0(Ljava/lang/String;)V

    if-eqz v3, :cond_58

    invoke-interface {v3}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_58
    return-void

    nop

    :pswitch_data_5a
    .packed-switch 0x0
        :pswitch_2b
    .end packed-switch
.end method
