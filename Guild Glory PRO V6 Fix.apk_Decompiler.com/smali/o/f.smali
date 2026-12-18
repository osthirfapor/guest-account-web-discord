###### Class o.f (o.f)
.class public final synthetic Lo/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/BotForegroundService;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/BotForegroundService;I)V
    .registers 3

    iput p2, p0, Lo/f;->a:I

    iput-object p1, p0, Lo/f;->b:Lstudio/guild/preview/BotForegroundService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    const-string v0, "it"

    iget v1, p0, Lo/f;->a:I

    check-cast p1, Lorg/json/JSONObject;

    packed-switch v1, :pswitch_data_6a

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p1, p0, Lo/f;->b:Lstudio/guild/preview/BotForegroundService;

    iget-object v0, p1, Lstudio/guild/preview/BotForegroundService;->d:Landroid/os/Handler;

    new-instance v1, Lo/h;

    const/4 v2, 0x5

    invoke-direct {v1, p1, v2}, Lo/h;-><init>(Lstudio/guild/preview/BotForegroundService;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_1c
    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p1, p0, Lo/f;->b:Lstudio/guild/preview/BotForegroundService;

    iget-object v0, p1, Lstudio/guild/preview/BotForegroundService;->d:Landroid/os/Handler;

    new-instance v1, Lo/h;

    const/4 v2, 0x3

    invoke-direct {v1, p1, v2}, Lo/h;-><init>(Lstudio/guild/preview/BotForegroundService;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_2f
    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p1, p0, Lo/f;->b:Lstudio/guild/preview/BotForegroundService;

    iget-object v0, p1, Lstudio/guild/preview/BotForegroundService;->d:Landroid/os/Handler;

    new-instance v1, Lo/h;

    const/4 v2, 0x4

    invoke-direct {v1, p1, v2}, Lo/h;-><init>(Lstudio/guild/preview/BotForegroundService;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_42
    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p1, p0, Lo/f;->b:Lstudio/guild/preview/BotForegroundService;

    iget-object v0, p1, Lstudio/guild/preview/BotForegroundService;->d:Landroid/os/Handler;

    new-instance v1, Lo/h;

    const/4 v2, 0x2

    invoke-direct {v1, p1, v2}, Lo/h;-><init>(Lstudio/guild/preview/BotForegroundService;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_55
    sget-boolean v1, Lstudio/guild/preview/BotForegroundService;->j:Z

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p1, p0, Lo/f;->b:Lstudio/guild/preview/BotForegroundService;

    iget-object v0, p1, Lstudio/guild/preview/BotForegroundService;->d:Landroid/os/Handler;

    new-instance v1, Lo/h;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lo/h;-><init>(Lstudio/guild/preview/BotForegroundService;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_data_6a
    .packed-switch 0x0
        :pswitch_55
        :pswitch_42
        :pswitch_2f
        :pswitch_1c
    .end packed-switch
.end method
