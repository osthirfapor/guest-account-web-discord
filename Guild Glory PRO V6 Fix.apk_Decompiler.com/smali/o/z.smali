###### Class o.z (o.z)
.class public final synthetic Lo/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:J

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;JI)V
    .registers 5

    iput p4, p0, Lo/z;->a:I

    iput-object p1, p0, Lo/z;->c:Ljava/lang/Object;

    iput-wide p2, p0, Lo/z;->b:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget v0, p0, Lo/z;->a:I

    packed-switch v0, :pswitch_data_a4

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/z;->c:Ljava/lang/Object;

    check-cast v0, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_6f

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_18

    goto :goto_6f

    :cond_18
    invoke-virtual {v0}, Lstudio/guild/preview/MainActivity;->W()Z

    move-result v1

    const-string v2, "Settings"

    if-eqz v1, :cond_46

    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "perm_bg_done"

    invoke-static {v1, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v1

    if-eqz v1, :cond_6f

    iget-object v1, v0, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    invoke-static {v1, v2}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6f

    iget-boolean v1, v0, Lstudio/guild/preview/MainActivity;->l:Z

    if-nez v1, :cond_6f

    invoke-virtual {v0}, Lstudio/guild/preview/MainActivity;->B0()V

    goto :goto_6f

    :cond_46
    const-wide/16 v3, 0x1c2

    iget-wide v5, p0, Lo/z;->b:J

    cmp-long v1, v5, v3

    if-gez v1, :cond_5a

    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "perm_bg_battery_hint"

    invoke-static {v1, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lstudio/guild/preview/MainActivity;->g0(Ljava/lang/String;)V

    goto :goto_6f

    :cond_5a
    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v1

    if-eqz v1, :cond_6f

    iget-object v1, v0, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    invoke-static {v1, v2}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6f

    iget-boolean v1, v0, Lstudio/guild/preview/MainActivity;->l:Z

    if-nez v1, :cond_6f

    invoke-virtual {v0}, Lstudio/guild/preview/MainActivity;->B0()V

    :cond_6f
    :goto_6f
    return-void

    :pswitch_70
    iget-object v0, p0, Lo/z;->c:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/CompletableFuture;

    iget-wide v1, p0, Lo/z;->b:J

    invoke-virtual {v0}, Ljava/util/concurrent/CompletableFuture;->isDone()Z

    move-result v3

    if-nez v3, :cond_a3

    const/16 v3, 0x3e8

    int-to-long v3, v3

    div-long/2addr v1, v3

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Engine startup timed out after "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "s"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lo/n0;->k:Ljava/lang/String;

    const/16 v1, 0xa

    sput v1, Lo/n0;->j:I

    sget-object v1, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-virtual {v1}, Lstudio/guild/preview/SecureRuntime;->resetSession()Lorg/json/JSONObject;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    :cond_a3
    return-void

    :pswitch_data_a4
    .packed-switch 0x0
        :pswitch_70
    .end packed-switch
.end method
