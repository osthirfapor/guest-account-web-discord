###### Class o.t1 (o.t1)
.class public final synthetic Lo/t1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function1;
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;I)V
    .registers 3

    iput p2, p0, Lo/t1;->a:I

    iput-object p1, p0, Lo/t1;->b:Lstudio/guild/preview/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    const-string v0, "chosen"

    const-string v1, "res"

    const-string v2, "it"

    iget v3, p0, Lo/t1;->a:I

    packed-switch v3, :pswitch_data_a6

    :pswitch_b
    check-cast p1, Ljava/lang/String;

    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    .line 1
    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 2
    iget-object v0, p0, Lo/t1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0, p1}, Lstudio/guild/preview/MainActivity;->h(Ljava/lang/String;)V

    .line 3
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_1a
    check-cast p1, Lorg/json/JSONObject;

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    .line 4
    invoke-static {v2, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 5
    iget-object p1, p0, Lo/t1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {p1}, Lstudio/guild/preview/MainActivity;->w0()V

    .line 6
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_29
    check-cast p1, Lorg/json/JSONObject;

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    .line 7
    invoke-static {v1, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 8
    iget-object v0, p0, Lo/t1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0, p1}, Lstudio/guild/preview/MainActivity;->Q(Lorg/json/JSONObject;)Z

    .line 9
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_38
    check-cast p1, Lorg/json/JSONObject;

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    .line 10
    invoke-static {v1, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 11
    iget-object v0, p0, Lo/t1;->b:Lstudio/guild/preview/MainActivity;

    iget-object v1, v0, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v2, Lo/e3;

    const/4 v3, 0x1

    invoke-direct {v2, v3, p1, v0}, Lo/e3;-><init>(ILorg/json/JSONObject;Lstudio/guild/preview/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 12
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_4f
    check-cast p1, Lorg/json/JSONObject;

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    .line 13
    invoke-static {v2, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 14
    iget-object p1, p0, Lo/t1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {p1}, Lstudio/guild/preview/MainActivity;->o1()V

    .line 15
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_5e
    check-cast p1, Lorg/json/JSONObject;

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    .line 16
    invoke-static {v2, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 17
    iget-object p1, p0, Lo/t1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {p1}, Lstudio/guild/preview/MainActivity;->o1()V

    .line 18
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_6d
    check-cast p1, Lorg/json/JSONObject;

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    .line 19
    invoke-static {v2, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 20
    iget-object p1, p0, Lo/t1;->b:Lstudio/guild/preview/MainActivity;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lstudio/guild/preview/MainActivity;->M0(I)V

    .line 21
    invoke-virtual {p1}, Lstudio/guild/preview/MainActivity;->B0()V

    .line 22
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_80
    check-cast p1, Ljava/lang/String;

    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    .line 23
    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 24
    iget-object v0, p0, Lo/t1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0, p1}, Lstudio/guild/preview/MainActivity;->h(Ljava/lang/String;)V

    .line 25
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_8f
    check-cast p1, Lorg/json/JSONObject;

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    .line 26
    invoke-static {v1, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 27
    iget-object v0, p0, Lo/t1;->b:Lstudio/guild/preview/MainActivity;

    iget-object v1, v0, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v2, Lo/e3;

    const/4 v3, 0x0

    invoke-direct {v2, v3, p1, v0}, Lo/e3;-><init>(ILorg/json/JSONObject;Lstudio/guild/preview/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 28
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_data_a6
    .packed-switch 0x0
        :pswitch_8f
        :pswitch_b
        :pswitch_80
        :pswitch_6d
        :pswitch_5e
        :pswitch_4f
        :pswitch_38
        :pswitch_29
        :pswitch_1a
    .end packed-switch
.end method

.method public invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iget v0, p0, Lo/t1;->a:I

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Ljava/lang/String;

    packed-switch v0, :pswitch_data_2e

    .line 29
    iget-object p1, p0, Lo/t1;->b:Lstudio/guild/preview/MainActivity;

    iget-object p2, p1, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v0, Lo/r1;

    const/4 v1, 0x3

    invoke-direct {v0, p1, v1}, Lo/r1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 30
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    .line 31
    :pswitch_1c
    iget-object p1, p0, Lo/t1;->b:Lstudio/guild/preview/MainActivity;

    iget-object p2, p1, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v0, Lo/r1;

    const/16 v1, 0x8

    invoke-direct {v0, p1, v1}, Lo/r1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 32
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    nop

    :pswitch_data_2e
    .packed-switch 0x1
        :pswitch_1c
    .end packed-switch
.end method

###### Class o.e3 (o.e3)
.class public final synthetic Lo/e3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lorg/json/JSONObject;

.field public final synthetic c:Lstudio/guild/preview/MainActivity;


# direct methods
.method public synthetic constructor <init>(ILorg/json/JSONObject;Lstudio/guild/preview/MainActivity;)V
    .registers 4

    iput p1, p0, Lo/e3;->a:I

    iput-object p2, p0, Lo/e3;->b:Lorg/json/JSONObject;

    iput-object p3, p0, Lo/e3;->c:Lstudio/guild/preview/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    const/4 v0, 0x1

    const-string v1, "error"

    const/4 v2, 0x0

    const-string v3, "ok"

    iget v4, p0, Lo/e3;->a:I

    packed-switch v4, :pswitch_data_6a

    sget-boolean v4, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v4, p0, Lo/e3;->b:Lorg/json/JSONObject;

    invoke-virtual {v4, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    iget-object v5, p0, Lo/e3;->c:Lstudio/guild/preview/MainActivity;

    if-nez v3, :cond_3a

    const-string v3, "aborted"

    invoke-virtual {v4, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_3a

    invoke-virtual {v5, v4}, Lstudio/guild/preview/MainActivity;->Q(Lorg/json/JSONObject;)Z

    move-result v2

    if-nez v2, :cond_3a

    sget-object v2, Lo/a;->a:Lo/a;

    const-string v2, "toast_start_failed"

    const-string v3, "Start failed"

    invoke-static {v2, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_3a
    invoke-virtual {v5}, Lstudio/guild/preview/MainActivity;->o1()V

    return-void

    :pswitch_3e
    sget-boolean v4, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v4, p0, Lo/e3;->b:Lorg/json/JSONObject;

    invoke-virtual {v4, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iget-object v3, p0, Lo/e3;->c:Lstudio/guild/preview/MainActivity;

    if-nez v2, :cond_65

    invoke-virtual {v3, v4}, Lstudio/guild/preview/MainActivity;->Q(Lorg/json/JSONObject;)Z

    move-result v2

    if-nez v2, :cond_65

    sget-object v2, Lo/a;->a:Lo/a;

    const-string v2, "toast_stop_failed"

    const-string v5, "Stop failed"

    invoke-static {v2, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_65
    invoke-virtual {v3}, Lstudio/guild/preview/MainActivity;->o1()V

    return-void

    nop

    :pswitch_data_6a
    .packed-switch 0x0
        :pswitch_3e
    .end packed-switch
.end method
