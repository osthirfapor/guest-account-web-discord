###### Class studio.guild.preview.BotForegroundService (studio.guild.preview.BotForegroundService)
.class public final Lstudio/guild/preview/BotForegroundService;
.super Landroid/app/Service;
.source "SourceFile"


# static fields
.field public static volatile j:Z


# instance fields
.field public a:Landroid/os/PowerManager$WakeLock;

.field public b:Landroid/net/wifi/WifiManager$WifiLock;

.field public final c:Ljava/util/concurrent/ExecutorService;

.field public final d:Landroid/os/Handler;

.field public volatile e:Z

.field public f:J

.field public g:J

.field public h:I

.field public final i:Lo/j;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lstudio/guild/preview/BotForegroundService;->c:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lstudio/guild/preview/BotForegroundService;->d:Landroid/os/Handler;

    new-instance v0, Lo/j;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lo/j;-><init>(Landroid/content/ContextWrapper;I)V

    iput-object v0, p0, Lstudio/guild/preview/BotForegroundService;->i:Lo/j;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification;
    .registers 13

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lstudio/guild/preview/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x24000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/4 v1, 0x0

    const/high16 v2, 0xc000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    new-instance v3, Landroid/content/Intent;

    const-class v4, Lstudio/guild/preview/BotForegroundService;

    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "studio.guild.preview.ACTION_STOP_BOTS"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v4, 0x1

    invoke-static {p0, v4, v3, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    new-instance v3, Landroid/text/SpannableString;

    sget-object v5, Lo/a;->a:Lo/a;

    const-string v5, "notif_stop"

    const-string v6, "STOP"

    invoke-static {v5, v6}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    const/16 v6, 0xff

    const/16 v7, 0x48

    invoke-static {v6, v7, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    invoke-direct {v5, v8}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v3}, Landroid/text/SpannableString;->length()I

    move-result v8

    const/16 v9, 0x21

    invoke-virtual {v3, v5, v1, v8, v9}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    new-instance v5, Landroid/text/style/StyleSpan;

    invoke-direct {v5, v4}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v3}, Landroid/text/SpannableString;->length()I

    move-result v8

    invoke-virtual {v3, v5, v1, v8, v9}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    new-instance v1, Landroid/app/Notification$Action$Builder;

    const v5, 0x1080023

    invoke-direct {v1, v5, v3, v2}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v1

    const-string v2, "build(...)"

    invoke-static {v2, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    new-instance v5, Landroid/app/Notification$Builder;

    const-string v8, "guild_live_status_v3"

    invoke-direct {v5, p0, v8}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/16 v8, 0x1f

    if-lt v3, v8, :cond_76

    invoke-static {v5}, Lo/e;->a(Landroid/app/Notification$Builder;)V

    :cond_76
    invoke-virtual {v5, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    new-instance v3, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v3}, Landroid/app/Notification$BigTextStyle;-><init>()V

    invoke-virtual {v3, p2}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    const/high16 p2, 0x7f020000

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object p1

    const-string p2, "service"

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-static {v6, v7, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    invoke-static {v2, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p1
.end method

.method public final b()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lstudio/guild/preview/BotForegroundService;->a:Landroid/os/PowerManager$WakeLock;

    const/4 v1, 0x1

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-ne v0, v1, :cond_12

    iget-object v0, p0, Lstudio/guild/preview/BotForegroundService;->a:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_12
    iget-object v0, p0, Lstudio/guild/preview/BotForegroundService;->b:Landroid/net/wifi/WifiManager$WifiLock;

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result v0

    if-ne v0, v1, :cond_23

    iget-object v0, p0, Lstudio/guild/preview/BotForegroundService;->b:Landroid/net/wifi/WifiManager$WifiLock;

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->release()V
    :try_end_23
    .catchall {:try_start_0 .. :try_end_23} :catchall_23

    :catchall_23
    :cond_23
    return-void
.end method

.method public final c()V
    .registers 3

    const/4 v0, 0x0

    sput-boolean v0, Lstudio/guild/preview/BotForegroundService;->j:Z

    iput-boolean v0, p0, Lstudio/guild/preview/BotForegroundService;->e:Z

    iget-object v0, p0, Lstudio/guild/preview/BotForegroundService;->d:Landroid/os/Handler;

    iget-object v1, p0, Lstudio/guild/preview/BotForegroundService;->i:Lo/j;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Lstudio/guild/preview/BotForegroundService;->b()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/Service;->stopForeground(I)V

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    return-void
.end method

.method public final d(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.app.NotificationManager"

    invoke-static {v1, v0}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, p1, p2}, Lstudio/guild/preview/BotForegroundService;->a(Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object p1

    const/16 p2, 0x1b59

    invoke-virtual {v0, p2, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_16

    :catchall_16
    return-void
.end method

.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public final onCreate()V
    .registers 7

    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "getApplicationContext(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v0}, Lstudio/guild/preview/SecureRuntime;->checkIntegrity(Landroid/content/Context;)Z

    sget-object v0, Lo/a;->a:Lo/a;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v1, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Lo/a;->a(Landroid/content/Context;)Ljava/lang/String;

    new-instance v0, Landroid/app/NotificationChannel;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v1, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v2}, Lstudio/guild/preview/SecureRuntime;->appTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " Live Status"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "guild_live_status_v3"

    const/4 v3, 0x3

    invoke-direct {v0, v2, v1, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const-string v1, "Shows live Team status, Matches Started, and Stop control"

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    const-string v4, "notification"

    invoke-virtual {p0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type android.app.NotificationManager"

    invoke-static {v5, v4}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v4, Landroid/app/NotificationManager;

    invoke-virtual {v4, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    const-string v0, "power"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v4, "null cannot be cast to non-null type android.os.PowerManager"

    invoke-static {v4, v0}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v0, Landroid/os/PowerManager;

    const-string v4, "GuildGloryPro::BotWakeLock"

    invoke-virtual {v0, v2, v4}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    iput-object v0, p0, Lstudio/guild/preview/BotForegroundService;->a:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "wifi"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type android.net.wifi.WifiManager"

    invoke-static {v2, v0}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v0, Landroid/net/wifi/WifiManager;

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    if-lt v2, v4, :cond_93

    const/4 v3, 0x4

    :cond_93
    const-string v2, "GuildGloryPro::BotWifiLock"

    invoke-virtual {v0, v3, v2}, Landroid/net/wifi/WifiManager;->createWifiLock(ILjava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager$WifiLock;->setReferenceCounted(Z)V

    iput-object v0, p0, Lstudio/guild/preview/BotForegroundService;->b:Landroid/net/wifi/WifiManager$WifiLock;

    return-void
.end method

.method public final onDestroy()V
    .registers 3

    const/4 v0, 0x0

    sput-boolean v0, Lstudio/guild/preview/BotForegroundService;->j:Z

    iput-boolean v0, p0, Lstudio/guild/preview/BotForegroundService;->e:Z

    iget-object v0, p0, Lstudio/guild/preview/BotForegroundService;->d:Landroid/os/Handler;

    iget-object v1, p0, Lstudio/guild/preview/BotForegroundService;->i:Lo/j;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Lstudio/guild/preview/BotForegroundService;->b()V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public final onStartCommand(Landroid/content/Intent;II)I
    .registers 13

    const/4 p2, 0x0

    sget-object p3, Lo/a;->a:Lo/a;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "getApplicationContext(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p3, v0}, Lo/a;->a(Landroid/content/Context;)Ljava/lang/String;

    if-eqz p1, :cond_16

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p3

    goto :goto_17

    :cond_16
    const/4 p3, 0x0

    :goto_17
    const-string v0, "title_text"

    const/4 v2, 0x4

    const-string v3, "notif_body_active"

    const-string v4, "status_text"

    const/4 v5, 0x1

    if-eqz p3, :cond_b3

    invoke-virtual {p3}, Ljava/lang/String;->hashCode()I

    move-result v6

    const v7, -0x737bf54e

    const/4 v8, 0x2

    if-eq v6, v7, :cond_a6

    const v7, -0x14753f07

    if-eq v6, v7, :cond_73

    const v7, 0x7ed84b79

    if-eq v6, v7, :cond_37

    goto/16 :goto_b3

    :cond_37
    const-string v6, "studio.guild.preview.ACTION_UPDATE"

    invoke-virtual {p3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_40

    goto :goto_b3

    :cond_40
    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_5e

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p3, v4, p2, v2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v3, p2}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    :cond_5e
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_6f

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {v1, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p1}, Lstudio/guild/preview/SecureRuntime;->appTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    :cond_6f
    invoke-virtual {p0, p1, p3}, Lstudio/guild/preview/BotForegroundService;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v5

    :cond_73
    const-string v6, "studio.guild.preview.ACTION_STOP_BOTS"

    invoke-virtual {p3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_7c

    goto :goto_b3

    :cond_7c
    iput-boolean p2, p0, Lstudio/guild/preview/BotForegroundService;->e:Z

    iget-object p1, p0, Lstudio/guild/preview/BotForegroundService;->d:Landroid/os/Handler;

    iget-object p3, p0, Lstudio/guild/preview/BotForegroundService;->i:Lo/j;

    invoke-virtual {p1, p3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-string p1, "notif_stopping_title"

    invoke-static {p1, p1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "notif_stopping_body"

    invoke-static {p3, p3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p3}, Lstudio/guild/preview/BotForegroundService;->d(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lo/n0;->a:Lo/n0;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {v1, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance p3, Lo/f;

    invoke-direct {p3, p0, p2}, Lo/f;-><init>(Lstudio/guild/preview/BotForegroundService;I)V

    invoke-static {p1, p3}, Lo/n0;->i(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    return v8

    :cond_a6
    const-string v6, "studio.guild.preview.ACTION_STOP"

    invoke-virtual {p3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_af

    goto :goto_b3

    :cond_af
    invoke-virtual {p0}, Lstudio/guild/preview/BotForegroundService;->c()V

    return v8

    :cond_b3
    :goto_b3
    if-eqz p1, :cond_bb

    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_d3

    :cond_bb
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p3, v4, v6, v2}, [Ljava/lang/Object;

    move-result-object p3

    invoke-static {v3, p3}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    :cond_d3
    if-eqz p1, :cond_db

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_e6

    :cond_db
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v0}, Lstudio/guild/preview/SecureRuntime;->appTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    :cond_e6
    invoke-virtual {p0, v0, p3}, Lstudio/guild/preview/BotForegroundService;->a(Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object p3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_f4

    invoke-static {p0, p3}, Lo/d;->b(Lstudio/guild/preview/BotForegroundService;Landroid/app/Notification;)V

    goto :goto_f9

    :cond_f4
    const/16 v0, 0x1b59

    invoke-virtual {p0, v0, p3}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V

    :goto_f9
    sput-boolean v5, Lstudio/guild/preview/BotForegroundService;->j:Z

    :try_start_fb
    iget-object p3, p0, Lstudio/guild/preview/BotForegroundService;->a:Landroid/os/PowerManager$WakeLock;

    if-eqz p3, :cond_10f

    invoke-virtual {p3}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p3

    if-nez p3, :cond_10f

    iget-object p3, p0, Lstudio/guild/preview/BotForegroundService;->a:Landroid/os/PowerManager$WakeLock;

    if-eqz p3, :cond_10f

    const-wide/32 v2, 0x2932e00

    invoke-virtual {p3, v2, v3}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    :cond_10f
    iget-object p3, p0, Lstudio/guild/preview/BotForegroundService;->b:Landroid/net/wifi/WifiManager$WifiLock;

    if-eqz p3, :cond_120

    invoke-virtual {p3}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result p3

    if-nez p3, :cond_120

    iget-object p3, p0, Lstudio/guild/preview/BotForegroundService;->b:Landroid/net/wifi/WifiManager$WifiLock;

    if-eqz p3, :cond_120

    invoke-virtual {p3}, Landroid/net/wifi/WifiManager$WifiLock;->acquire()V
    :try_end_120
    .catchall {:try_start_fb .. :try_end_120} :catchall_120

    :catchall_120
    :cond_120
    const/4 p3, -0x1

    if-eqz p1, :cond_129

    const-string v0, "start_team_id"

    invoke-virtual {p1, v0, p3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p3

    :cond_129
    if-lez p3, :cond_13c

    sget-object p1, Lo/n0;->a:Lo/n0;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {v1, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Lo/g;

    invoke-direct {v0, p2}, Lo/g;-><init>(I)V

    invoke-static {p1, p3, v0}, Lo/n0;->h(Landroid/content/Context;ILkotlin/jvm/functions/Function1;)V

    :cond_13c
    iget-boolean p1, p0, Lstudio/guild/preview/BotForegroundService;->e:Z

    if-nez p1, :cond_14b

    iput-boolean v5, p0, Lstudio/guild/preview/BotForegroundService;->e:Z

    iget-object p1, p0, Lstudio/guild/preview/BotForegroundService;->d:Landroid/os/Handler;

    iget-object p2, p0, Lstudio/guild/preview/BotForegroundService;->i:Lo/j;

    const-wide/16 v0, 0x5dc

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_14b
    return v5
.end method
