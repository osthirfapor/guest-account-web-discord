###### Class o.q6 (o.q6)
.class public final Lo/q6;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final b:Lo/q6;

.field public static final c:Lo/q6;


# instance fields
.field public final synthetic a:I


# direct methods
.method static synthetic constructor <clinit>()V
    .registers 2

    new-instance v0, Lo/q6;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lo/q6;-><init>(I)V

    sput-object v0, Lo/q6;->b:Lo/q6;

    new-instance v0, Lo/q6;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lo/q6;-><init>(I)V

    sput-object v0, Lo/q6;->c:Lo/q6;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lo/q6;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    sget-boolean v0, Lstudio/guild/preview/BotForegroundService;->j:Z

    and-int/lit8 p3, p3, 0x8

    if-eqz p3, :cond_7

    const/4 p2, 0x0

    :cond_7
    const-string p3, "context"

    invoke-static {p3, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p3, "statusText"

    invoke-static {p3, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance p3, Landroid/content/Intent;

    const-class v0, Lstudio/guild/preview/BotForegroundService;

    invoke-direct {p3, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "studio.guild.preview.ACTION_START"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "status_text"

    invoke-virtual {p3, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-eqz p2, :cond_30

    invoke-static {p2}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2b

    goto :goto_30

    :cond_2b
    const-string p1, "title_text"

    invoke-virtual {p3, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_30
    :goto_30
    :try_start_30
    invoke-virtual {p0, p3}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_33

    :catchall_33
    return-void
.end method

.method public static b(Landroid/content/Context;)V
    .registers 4

    const-string v0, "context"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lstudio/guild/preview/BotForegroundService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "studio.guild.preview.ACTION_STOP"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    :try_start_11
    sget-boolean v2, Lstudio/guild/preview/BotForegroundService;->j:Z

    if-eqz v2, :cond_19

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_2a

    :cond_19
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_21
    .catchall {:try_start_11 .. :try_end_21} :catchall_22

    goto :goto_2a

    :catchall_22
    :try_start_22
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_2a
    .catchall {:try_start_22 .. :try_end_2a} :catchall_2a

    :catchall_2a
    :goto_2a
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    iget v0, p0, Lo/q6;->a:I

    packed-switch v0, :pswitch_data_e

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_a
    const-string v0, "kotlin.Unit"

    return-object v0

    nop

    :pswitch_data_e
    .packed-switch 0x1
        :pswitch_a
    .end packed-switch
.end method
