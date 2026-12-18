###### Class o.h (o.h)
.class public final synthetic Lo/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/BotForegroundService;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/BotForegroundService;I)V
    .registers 3

    iput p2, p0, Lo/h;->a:I

    iput-object p1, p0, Lo/h;->b:Lstudio/guild/preview/BotForegroundService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget v0, p0, Lo/h;->a:I

    packed-switch v0, :pswitch_data_36

    sget-boolean v0, Lstudio/guild/preview/BotForegroundService;->j:Z

    iget-object v0, p0, Lo/h;->b:Lstudio/guild/preview/BotForegroundService;

    invoke-virtual {v0}, Lstudio/guild/preview/BotForegroundService;->c()V

    return-void

    :pswitch_d
    sget-boolean v0, Lstudio/guild/preview/BotForegroundService;->j:Z

    iget-object v0, p0, Lo/h;->b:Lstudio/guild/preview/BotForegroundService;

    invoke-virtual {v0}, Lstudio/guild/preview/BotForegroundService;->c()V

    return-void

    :pswitch_15
    sget-boolean v0, Lstudio/guild/preview/BotForegroundService;->j:Z

    iget-object v0, p0, Lo/h;->b:Lstudio/guild/preview/BotForegroundService;

    invoke-virtual {v0}, Lstudio/guild/preview/BotForegroundService;->c()V

    return-void

    :pswitch_1d
    sget-boolean v0, Lstudio/guild/preview/BotForegroundService;->j:Z

    iget-object v0, p0, Lo/h;->b:Lstudio/guild/preview/BotForegroundService;

    invoke-virtual {v0}, Lstudio/guild/preview/BotForegroundService;->c()V

    return-void

    :pswitch_25
    sget-boolean v0, Lstudio/guild/preview/BotForegroundService;->j:Z

    iget-object v0, p0, Lo/h;->b:Lstudio/guild/preview/BotForegroundService;

    invoke-virtual {v0}, Lstudio/guild/preview/BotForegroundService;->c()V

    return-void

    :pswitch_2d
    sget-boolean v0, Lstudio/guild/preview/BotForegroundService;->j:Z

    iget-object v0, p0, Lo/h;->b:Lstudio/guild/preview/BotForegroundService;

    invoke-virtual {v0}, Lstudio/guild/preview/BotForegroundService;->c()V

    return-void

    nop

    :pswitch_data_36
    .packed-switch 0x0
        :pswitch_2d
        :pswitch_25
        :pswitch_1d
        :pswitch_15
        :pswitch_d
    .end packed-switch
.end method
