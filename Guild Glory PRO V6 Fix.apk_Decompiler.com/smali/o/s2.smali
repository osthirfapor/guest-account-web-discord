###### Class o.s2 (o.s2)
.class public final synthetic Lo/s2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function2;
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic a:Lstudio/guild/preview/MainActivity;

.field public final synthetic b:Lo/p4;

.field public final synthetic c:Lo/p4;

.field public final synthetic d:Landroid/widget/TextView;

.field public final synthetic e:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;

.field public final synthetic g:Ljava/io/Serializable;

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Lo/a4;Ljava/util/LinkedHashMap;Landroid/widget/TextView;Lo/m4;Lo/p4;Lo/m4;Lo/p4;)V
    .registers 9

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/s2;->a:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/s2;->e:Ljava/lang/Object;

    iput-object p3, p0, Lo/s2;->f:Ljava/lang/Object;

    iput-object p4, p0, Lo/s2;->d:Landroid/widget/TextView;

    iput-object p5, p0, Lo/s2;->g:Ljava/io/Serializable;

    iput-object p6, p0, Lo/s2;->b:Lo/p4;

    iput-object p7, p0, Lo/s2;->h:Ljava/lang/Object;

    iput-object p8, p0, Lo/s2;->c:Lo/p4;

    return-void
.end method

.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Lo/p4;Ljava/lang/String;Landroid/widget/EditText;Lo/p4;Lo/p4;Landroid/widget/TextView;Landroid/widget/Button;)V
    .registers 9

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/s2;->a:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/s2;->b:Lo/p4;

    iput-object p3, p0, Lo/s2;->e:Ljava/lang/Object;

    iput-object p4, p0, Lo/s2;->f:Ljava/lang/Object;

    iput-object p5, p0, Lo/s2;->c:Lo/p4;

    iput-object p6, p0, Lo/s2;->g:Ljava/io/Serializable;

    iput-object p7, p0, Lo/s2;->d:Landroid/widget/TextView;

    iput-object p8, p0, Lo/s2;->h:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    check-cast p1, Lorg/json/JSONObject;

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    .line 1
    const-string v0, "res"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 2
    iget-object v0, p0, Lo/s2;->a:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_10b

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_19

    goto/16 :goto_10b

    .line 3
    :cond_19
    const-string v1, "ok"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x1

    if-eqz v1, :cond_f2

    .line 4
    const-string v1, "guild"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iget-object v1, p0, Lo/s2;->e:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    if-eqz p1, :cond_3b

    const-string v5, "guild_id"

    invoke-virtual {p1, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_3a

    goto :goto_3b

    :cond_3a
    move-object v1, p1

    :cond_3b
    :goto_3b
    iget-object p1, p0, Lo/s2;->b:Lo/p4;

    iput-object v1, p1, Lo/p4;->a:Ljava/lang/Object;

    .line 5
    iget-object v1, p0, Lo/s2;->f:Ljava/lang/Object;

    check-cast v1, Landroid/widget/EditText;

    invoke-virtual {v1, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 6
    iget-object v1, p0, Lo/s2;->c:Lo/p4;

    iget-object v5, v1, Lo/p4;->a:Ljava/lang/Object;

    const/4 v6, 0x0

    const-string v7, "saveIdBtn"

    if-eqz v5, :cond_ee

    check-cast v5, Landroid/widget/Button;

    iget-object v8, p1, Lo/p4;->a:Ljava/lang/Object;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u2713 Guild ID Saved ("

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ")"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7
    iget-object v5, v1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v5, :cond_ea

    check-cast v5, Landroid/widget/Button;

    invoke-virtual {v5, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 8
    iget-object v1, v1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v1, :cond_e6

    check-cast v1, Landroid/widget/Button;

    const v5, 0x3f266666    # 0.65f

    invoke-virtual {v1, v5}, Landroid/view/View;->setAlpha(F)V

    .line 9
    iget-object v1, p0, Lo/s2;->g:Ljava/io/Serializable;

    check-cast v1, Lo/p4;

    iget-object v5, v1, Lo/p4;->a:Ljava/lang/Object;

    const-string v7, "rejoinBtn"

    if-eqz v5, :cond_e2

    check-cast v5, Landroid/widget/Button;

    invoke-virtual {v5, v2}, Landroid/view/View;->setVisibility(I)V

    .line 10
    iget-object v5, v1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v5, :cond_de

    check-cast v5, Landroid/widget/Button;

    invoke-virtual {v5, v4}, Landroid/view/View;->setEnabled(Z)V

    .line 11
    iget-object v1, v1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v1, :cond_da

    check-cast v1, Landroid/widget/Button;

    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    const/16 v1, 0xe3

    const/16 v3, 0x9a

    const/16 v4, 0x34

    .line 12
    invoke-static {v4, v1, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    iget-object v3, p0, Lo/s2;->d:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 13
    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "guild_saved_tap_rejoin"

    const-string v4, "New Guild ID saved! Now tap Re-join Team below to re-send join requests."

    invoke-static {v1, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 14
    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Guild ID updated -> "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 15
    iget-boolean p1, v0, Lstudio/guild/preview/MainActivity;->l:Z

    if-nez p1, :cond_10b

    invoke-virtual {v0}, Lstudio/guild/preview/MainActivity;->B0()V

    goto :goto_10b

    .line 16
    :cond_da
    invoke-static {v7}, Lo/a1;->m(Ljava/lang/String;)V

    throw v6

    .line 17
    :cond_de
    invoke-static {v7}, Lo/a1;->m(Ljava/lang/String;)V

    throw v6

    .line 18
    :cond_e2
    invoke-static {v7}, Lo/a1;->m(Ljava/lang/String;)V

    throw v6

    .line 19
    :cond_e6
    invoke-static {v7}, Lo/a1;->m(Ljava/lang/String;)V

    throw v6

    .line 20
    :cond_ea
    invoke-static {v7}, Lo/a1;->m(Ljava/lang/String;)V

    throw v6

    .line 21
    :cond_ee
    invoke-static {v7}, Lo/a1;->m(Ljava/lang/String;)V

    throw v6

    .line 22
    :cond_f2
    iget-object v1, p0, Lo/s2;->h:Ljava/lang/Object;

    check-cast v1, Landroid/widget/Button;

    invoke-virtual {v1, v4}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    .line 23
    const-string v1, "error"

    const-string v2, "Update failed"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 24
    :cond_10b
    :goto_10b
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1
.end method

.method public invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    move-object v8, p2

    check-cast v8, Ljava/lang/String;

    .line 25
    iget-object v1, p0, Lo/s2;->a:Lstudio/guild/preview/MainActivity;

    iget-object p1, v1, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance p2, Lo/a3;

    iget-object v0, p0, Lo/s2;->e:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lo/a4;

    iget-object v0, p0, Lo/s2;->f:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Ljava/util/LinkedHashMap;

    iget-object v5, p0, Lo/s2;->d:Landroid/widget/TextView;

    iget-object v0, p0, Lo/s2;->g:Ljava/io/Serializable;

    move-object v6, v0

    check-cast v6, Lo/m4;

    iget-object v7, p0, Lo/s2;->b:Lo/p4;

    iget-object v0, p0, Lo/s2;->h:Ljava/lang/Object;

    move-object v9, v0

    check-cast v9, Lo/m4;

    iget-object v10, p0, Lo/s2;->c:Lo/p4;

    move-object v0, p2

    invoke-direct/range {v0 .. v10}, Lo/a3;-><init>(Lstudio/guild/preview/MainActivity;Lo/a4;ZLjava/util/LinkedHashMap;Landroid/widget/TextView;Lo/m4;Lo/p4;Ljava/lang/String;Lo/m4;Lo/p4;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 26
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1
.end method

###### Class o.a3 (o.a3)
.class public final synthetic Lo/a3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lstudio/guild/preview/MainActivity;

.field public final synthetic b:Lo/a4;

.field public final synthetic c:Z

.field public final synthetic d:Ljava/util/LinkedHashMap;

.field public final synthetic e:Landroid/widget/TextView;

.field public final synthetic f:Lo/m4;

.field public final synthetic g:Lo/p4;

.field public final synthetic h:Ljava/lang/String;

.field public final synthetic i:Lo/m4;

.field public final synthetic j:Lo/p4;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Lo/a4;ZLjava/util/LinkedHashMap;Landroid/widget/TextView;Lo/m4;Lo/p4;Ljava/lang/String;Lo/m4;Lo/p4;)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/a3;->a:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/a3;->b:Lo/a4;

    iput-boolean p3, p0, Lo/a3;->c:Z

    iput-object p4, p0, Lo/a3;->d:Ljava/util/LinkedHashMap;

    iput-object p5, p0, Lo/a3;->e:Landroid/widget/TextView;

    iput-object p6, p0, Lo/a3;->f:Lo/m4;

    iput-object p7, p0, Lo/a3;->g:Lo/p4;

    iput-object p8, p0, Lo/a3;->h:Ljava/lang/String;

    iput-object p9, p0, Lo/a3;->i:Lo/m4;

    iput-object p10, p0, Lo/a3;->j:Lo/p4;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 14

    iget-object v7, p0, Lo/a3;->a:Lstudio/guild/preview/MainActivity;

    iget-object v0, v7, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    iget-object v1, p0, Lo/a3;->b:Lo/a4;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {v7}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_7c

    invoke-virtual {v7}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_17

    goto/16 :goto_7c

    :cond_17
    iget-object v6, p0, Lo/a3;->d:Ljava/util/LinkedHashMap;

    iget-object v4, p0, Lo/a3;->e:Landroid/widget/TextView;

    iget-object v3, p0, Lo/a3;->f:Lo/m4;

    iget-object v5, p0, Lo/a3;->g:Lo/p4;

    iget-boolean v0, p0, Lo/a3;->c:Z

    if-nez v0, :cond_35

    new-instance v8, Lo/i3;

    iget-object v9, p0, Lo/a3;->h:Ljava/lang/String;

    move-object v0, v8

    move-object v1, v7

    move-object v2, v3

    move-object v3, v5

    move-object v5, v9

    invoke-direct/range {v0 .. v6}, Lo/i3;-><init>(Lstudio/guild/preview/MainActivity;Lo/m4;Lo/p4;Landroid/widget/TextView;Ljava/lang/String;Ljava/util/LinkedHashMap;)V

    iget-object v0, v7, Lstudio/guild/preview/MainActivity;->h:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, v8}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_7c

    :cond_35
    const-string v0, "ram_engine"

    invoke-virtual {v6, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_4c

    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "mod_verifying_ram"

    const-string v2, "Verifying RAM..."

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4c
    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "mod_verifying_lbl"

    const-string v1, "Verifying installed device modules & 100% RAM execution..."

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v8, Lo/n0;->a:Lo/n0;

    invoke-virtual {v7}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v9

    const-string v0, "getApplicationContext(...)"

    invoke-static {v0, v9}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v10, Lo/j3;

    iget-object v11, p0, Lo/a3;->i:Lo/m4;

    iget-object v12, p0, Lo/a3;->j:Lo/p4;

    move-object v0, v10

    move-object v1, v4

    move-object v2, v6

    move-object v4, v11

    move-object v6, v12

    invoke-direct/range {v0 .. v7}, Lo/j3;-><init>(Landroid/widget/TextView;Ljava/util/LinkedHashMap;Lo/m4;Lo/m4;Lo/p4;Lo/p4;Lstudio/guild/preview/MainActivity;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "verify_runtime"

    invoke-virtual {v8, v9, v1, v0, v10}, Lo/n0;->a(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    :cond_7c
    :goto_7c
    return-void
.end method

###### Class o.i3 (o.i3)
.class public final synthetic Lo/i3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lstudio/guild/preview/MainActivity;

.field public final synthetic b:Lo/m4;

.field public final synthetic c:Lo/p4;

.field public final synthetic d:Landroid/widget/TextView;

.field public final synthetic e:Ljava/lang/String;

.field public final synthetic f:Ljava/util/LinkedHashMap;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Lo/m4;Lo/p4;Landroid/widget/TextView;Ljava/lang/String;Ljava/util/LinkedHashMap;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/i3;->a:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/i3;->b:Lo/m4;

    iput-object p3, p0, Lo/i3;->c:Lo/p4;

    iput-object p4, p0, Lo/i3;->d:Landroid/widget/TextView;

    iput-object p5, p0, Lo/i3;->e:Ljava/lang/String;

    iput-object p6, p0, Lo/i3;->f:Ljava/util/LinkedHashMap;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 11

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    sget-object v0, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    iget-object v2, p0, Lo/i3;->a:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "getApplicationContext(...)"

    invoke-static {v3, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lstudio/guild/preview/SecureRuntime;->inspectLocalModules(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v7

    iget-object v0, v2, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v9, Lo/p3;

    iget-object v3, p0, Lo/i3;->b:Lo/m4;

    iget-object v4, p0, Lo/i3;->c:Lo/p4;

    iget-object v5, p0, Lo/i3;->d:Landroid/widget/TextView;

    iget-object v8, p0, Lo/i3;->f:Ljava/util/LinkedHashMap;

    iget-object v6, p0, Lo/i3;->e:Ljava/lang/String;

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Lo/p3;-><init>(Lstudio/guild/preview/MainActivity;Lo/m4;Lo/p4;Landroid/widget/TextView;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/LinkedHashMap;)V

    invoke-virtual {v0, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class o.p3 (o.p3)
.class public final synthetic Lo/p3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lstudio/guild/preview/MainActivity;

.field public final synthetic b:Lo/m4;

.field public final synthetic c:Lo/p4;

.field public final synthetic d:Landroid/widget/TextView;

.field public final synthetic e:Ljava/lang/String;

.field public final synthetic f:Lorg/json/JSONObject;

.field public final synthetic g:Ljava/util/LinkedHashMap;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Lo/m4;Lo/p4;Landroid/widget/TextView;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/LinkedHashMap;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/p3;->a:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/p3;->b:Lo/m4;

    iput-object p3, p0, Lo/p3;->c:Lo/p4;

    iput-object p4, p0, Lo/p3;->d:Landroid/widget/TextView;

    iput-object p5, p0, Lo/p3;->e:Ljava/lang/String;

    iput-object p6, p0, Lo/p3;->f:Lorg/json/JSONObject;

    iput-object p7, p0, Lo/p3;->g:Ljava/util/LinkedHashMap;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/p3;->a:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_c2

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_12

    goto/16 :goto_c2

    :cond_12
    iget-object v0, p0, Lo/p3;->b:Lo/m4;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lo/m4;->a:Z

    iget-object v0, p0, Lo/p3;->c:Lo/p4;

    iget-object v1, v0, Lo/p4;->a:Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "installBtn"

    if-eqz v1, :cond_be

    check-cast v1, Landroid/widget/Button;

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, v0, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_ba

    check-cast v0, Landroid/widget/Button;

    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "mod_retry_btn"

    const-string v2, "Retry Install Modules"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lo/p3;->e:Ljava/lang/String;

    if-eqz v0, :cond_3e

    goto :goto_46

    :cond_3e
    const-string v0, "mod_fail_lbl"

    const-string v1, "Module installation failed"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_46
    iget-object v1, p0, Lo/p3;->d:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v0, 0xff

    const/16 v2, 0x6e

    invoke-static {v0, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v1, p0, Lo/p3;->g:Ljava/util/LinkedHashMap;

    iget-object v3, p0, Lo/p3;->f:Lorg/json/JSONObject;

    const-string v4, "ram_engine"

    if-eqz v3, :cond_62

    invoke-static {v1, v3}, Lstudio/guild/preview/MainActivity;->U(Ljava/util/LinkedHashMap;Lorg/json/JSONObject;)V

    goto :goto_9d

    :cond_62
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6a
    :goto_6a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    invoke-static {v6, v4}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6a

    sget-object v6, Lo/a;->a:Lo/a;

    const-string v6, "toast_start_failed"

    const-string v7, "Failed"

    invoke-static {v6, v7}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v0, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_6a

    :cond_9d
    :goto_9d
    invoke-virtual {v1, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v1, :cond_c2

    sget-object v3, Lo/a;->a:Lo/a;

    const-string v3, "mod_missing"

    const-string v4, "Missing"

    invoke-static {v3, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v0, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_c2

    :cond_ba
    invoke-static {v3}, Lo/a1;->m(Ljava/lang/String;)V

    throw v2

    :cond_be
    invoke-static {v3}, Lo/a1;->m(Ljava/lang/String;)V

    throw v2

    :cond_c2
    :goto_c2
    return-void
.end method

###### Class o.j3 (o.j3)
.class public final synthetic Lo/j3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic a:Lstudio/guild/preview/MainActivity;

.field public final synthetic b:Lo/m4;

.field public final synthetic c:Ljava/util/LinkedHashMap;

.field public final synthetic d:Lo/m4;

.field public final synthetic e:Lo/p4;

.field public final synthetic f:Lo/p4;

.field public final synthetic g:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Ljava/util/LinkedHashMap;Lo/m4;Lo/m4;Lo/p4;Lo/p4;Lstudio/guild/preview/MainActivity;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p7, p0, Lo/j3;->a:Lstudio/guild/preview/MainActivity;

    iput-object p3, p0, Lo/j3;->b:Lo/m4;

    iput-object p2, p0, Lo/j3;->c:Ljava/util/LinkedHashMap;

    iput-object p4, p0, Lo/j3;->d:Lo/m4;

    iput-object p5, p0, Lo/j3;->e:Lo/p4;

    iput-object p6, p0, Lo/j3;->f:Lo/p4;

    iput-object p1, p0, Lo/j3;->g:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    move-object v3, p1

    check-cast v3, Lorg/json/JSONObject;

    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    const-string p1, "verifyRes"

    invoke-static {p1, v3}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v1, p0, Lo/j3;->a:Lstudio/guild/preview/MainActivity;

    iget-object p1, v1, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v9, Lo/o3;

    iget-object v2, p0, Lo/j3;->b:Lo/m4;

    iget-object v4, p0, Lo/j3;->c:Ljava/util/LinkedHashMap;

    iget-object v5, p0, Lo/j3;->d:Lo/m4;

    iget-object v6, p0, Lo/j3;->e:Lo/p4;

    iget-object v7, p0, Lo/j3;->f:Lo/p4;

    iget-object v8, p0, Lo/j3;->g:Landroid/widget/TextView;

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lo/o3;-><init>(Lstudio/guild/preview/MainActivity;Lo/m4;Lorg/json/JSONObject;Ljava/util/LinkedHashMap;Lo/m4;Lo/p4;Lo/p4;Landroid/widget/TextView;)V

    invoke-virtual {p1, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1
.end method

###### Class o.o3 (o.o3)
.class public final synthetic Lo/o3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lstudio/guild/preview/MainActivity;

.field public final synthetic b:Lo/m4;

.field public final synthetic c:Lorg/json/JSONObject;

.field public final synthetic d:Ljava/util/LinkedHashMap;

.field public final synthetic e:Lo/m4;

.field public final synthetic f:Lo/p4;

.field public final synthetic g:Lo/p4;

.field public final synthetic h:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Lo/m4;Lorg/json/JSONObject;Ljava/util/LinkedHashMap;Lo/m4;Lo/p4;Lo/p4;Landroid/widget/TextView;)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/o3;->a:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/o3;->b:Lo/m4;

    iput-object p3, p0, Lo/o3;->c:Lorg/json/JSONObject;

    iput-object p4, p0, Lo/o3;->d:Ljava/util/LinkedHashMap;

    iput-object p5, p0, Lo/o3;->e:Lo/m4;

    iput-object p6, p0, Lo/o3;->f:Lo/p4;

    iput-object p7, p0, Lo/o3;->g:Lo/p4;

    iput-object p8, p0, Lo/o3;->h:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 15

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/o3;->a:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_134

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_12

    goto/16 :goto_134

    :cond_12
    iget-object v1, p0, Lo/o3;->b:Lo/m4;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lo/m4;->a:Z

    iget-object v1, p0, Lo/o3;->c:Lorg/json/JSONObject;

    const-string v3, "ok"

    const/4 v4, 0x1

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v5, "ram_only"

    invoke-virtual {v1, v5, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    const-string v6, "ram_count"

    const/16 v7, 0xa

    invoke-virtual {v1, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    iget-object v7, p0, Lo/o3;->d:Ljava/util/LinkedHashMap;

    invoke-static {v7, v1}, Lstudio/guild/preview/MainActivity;->U(Ljava/util/LinkedHashMap;Lorg/json/JSONObject;)V

    const-string v1, "ram_engine"

    invoke-virtual {v7, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const/16 v7, 0xff

    const/16 v8, 0x9a

    const/16 v9, 0xe3

    const/16 v10, 0x34

    if-eqz v1, :cond_70

    if-eqz v5, :cond_59

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 RAM"

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_5b

    :cond_59
    const-string v6, "RAM"

    :goto_5b
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v5, :cond_65

    invoke-static {v10, v9, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    goto :goto_6d

    :cond_65
    const/16 v5, 0xb4

    const/16 v6, 0x5a

    invoke-static {v7, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    :goto_6d
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_70
    iget-object v1, p0, Lo/o3;->f:Lo/p4;

    iget-object v5, p0, Lo/o3;->h:Landroid/widget/TextView;

    const/4 v6, 0x0

    const-string v11, "installBtn"

    if-eqz v3, :cond_fb

    iget-object v3, p0, Lo/o3;->e:Lo/m4;

    iput-boolean v4, v3, Lo/m4;->a:Z

    invoke-virtual {v0}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    const-string v12, "modules_installed"

    invoke-interface {v7, v12, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    const-string v12, "modules_installed_ver"

    iget-object v13, v0, Lstudio/guild/preview/MainActivity;->u0:Ljava/lang/String;

    invoke-interface {v7, v12, v13}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v7, v1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v7, :cond_f7

    check-cast v7, Landroid/widget/Button;

    sget-object v12, Lo/a;->a:Lo/a;

    const-string v12, "mod_done_btn"

    const-string v13, "Modules Installed (100% RAM)"

    invoke-static {v12, v13}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v1, :cond_f3

    check-cast v1, Landroid/widget/Button;

    invoke-virtual {v1, v4}, Landroid/view/View;->setEnabled(Z)V

    iget-object v1, p0, Lo/o3;->g:Lo/p4;

    iget-object v1, v1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v1, :cond_ed

    check-cast v1, Landroid/widget/Button;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    const-string v1, "mod_all_ok_lbl"

    const-string v4, "All modules installed! Running 100% in RAM."

    invoke-static {v1, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v10, v9, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v1, "mod_done_toast"

    const-string v4, "Modules installed \u00b7 Engine running 100% in RAM"

    invoke-static {v1, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    iget-object v1, v0, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v2, Lo/j0;

    const/16 v4, 0x9

    invoke-direct {v2, v0, v3, v4}, Lo/j0;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    const-wide/16 v3, 0x3b6

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_134

    :cond_ed
    const-string v0, "continueBtn"

    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    throw v6

    :cond_f3
    invoke-static {v11}, Lo/a1;->m(Ljava/lang/String;)V

    throw v6

    :cond_f7
    invoke-static {v11}, Lo/a1;->m(Ljava/lang/String;)V

    throw v6

    :cond_fb
    iget-object v0, v1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_130

    check-cast v0, Landroid/widget/Button;

    invoke-virtual {v0, v4}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, v1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_12c

    check-cast v0, Landroid/widget/Button;

    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "mod_retry_btn"

    const-string v2, "Retry Install Modules"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "mod_err_verify_lbl"

    const-string v1, "One or more required modules failed verification."

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v0, 0x6e

    invoke-static {v7, v0, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_134

    :cond_12c
    invoke-static {v11}, Lo/a1;->m(Ljava/lang/String;)V

    throw v6

    :cond_130
    invoke-static {v11}, Lo/a1;->m(Ljava/lang/String;)V

    throw v6

    :cond_134
    :goto_134
    return-void
.end method
