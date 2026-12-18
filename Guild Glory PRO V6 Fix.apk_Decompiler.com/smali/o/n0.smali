###### Class o.n0 (o.n0)
.class public final Lo/n0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lo/n0;

.field public static final b:Ljava/util/concurrent/ExecutorService;

.field public static final c:Ljava/util/concurrent/ScheduledExecutorService;

.field public static final d:Ljava/lang/Object;

.field public static e:Ljava/util/concurrent/CompletableFuture;

.field public static final f:Ljava/util/concurrent/atomic/AtomicLong;

.field public static final g:Ljava/util/concurrent/atomic/AtomicLong;

.field public static final h:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public static volatile i:I

.field public static volatile j:I

.field public static volatile k:Ljava/lang/String;

.field public static volatile l:I

.field public static volatile m:Lorg/json/JSONObject;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lo/n0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lo/n0;->a:Lo/n0;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lo/n0;->b:Ljava/util/concurrent/ExecutorService;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v1

    sput-object v1, Lo/n0;->c:Ljava/util/concurrent/ScheduledExecutorService;

    const-string v1, "workExec"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lo/n0;->d:Ljava/lang/Object;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lo/n0;->f:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lo/n0;->g:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lo/n0;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, -0x1

    sput v0, Lo/n0;->i:I

    const/4 v2, 0x1

    sput v2, Lo/n0;->j:I

    sput v0, Lo/n0;->l:I

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    const-string v3, "guilds"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "active_guild_id"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    const-string v3, "teams"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    const-string v3, "jobs"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "engine_ready"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "game_session_state"

    const-string v2, "NONE"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "engine"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "put(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    sput-object v0, Lo/n0;->m:Lorg/json/JSONObject;

    return-void
.end method

.method public static b()Ljava/lang/String;
    .registers 1

    sget-object v0, Lo/n0;->k:Ljava/lang/String;

    return-object v0
.end method

.method public static c(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    const-string v0, "context"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "preview"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "udp_stream_mode"

    const-string v1, "A"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_30

    invoke-static {p0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_30

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "toUpperCase(...)"

    invoke-static {v0, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_31

    :cond_30
    move-object p0, v1

    :goto_31
    const-string v0, "B"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3a

    move-object v1, v0

    :cond_3a
    return-object v1
.end method

.method public static d()Z
    .registers 2

    sget v0, Lo/n0;->j:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_13

    sget v0, Lo/n0;->j:I

    const/4 v1, 0x7

    if-eq v0, v1, :cond_13

    sget v0, Lo/n0;->j:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v0, 0x1

    :goto_14
    return v0
.end method

.method public static e(Landroid/content/Context;JLkotlin/jvm/functions/Function2;)Ljava/util/concurrent/CompletableFuture;
    .registers 13

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    sget-object p0, Lo/n0;->f:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    sget-object p0, Lo/n0;->d:Ljava/lang/Object;

    monitor-enter p0

    :try_start_d
    sget-object v0, Lo/n0;->e:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Ljava/util/concurrent/CompletableFuture;->isDone()Z

    move-result v1

    if-nez v1, :cond_2c

    if-eqz p3, :cond_2a

    new-instance p1, Lo/b0;

    invoke-direct {p1, p3, v6, v7}, Lo/b0;-><init>(Lkotlin/jvm/functions/Function2;J)V

    new-instance p2, Lo/c0;

    const/4 p3, 0x2

    invoke-direct {p2, p1, p3}, Lo/c0;-><init>(Lkotlin/jvm/functions/Function2;I)V

    invoke-virtual {v0, p2}, Ljava/util/concurrent/CompletableFuture;->whenComplete(Ljava/util/function/BiConsumer;)Ljava/util/concurrent/CompletableFuture;
    :try_end_27
    .catchall {:try_start_d .. :try_end_27} :catchall_28

    goto :goto_2a

    :catchall_28
    move-exception p1

    goto :goto_82

    :cond_2a
    :goto_2a
    monitor-exit p0

    return-object v0

    :cond_2c
    :try_start_2c
    invoke-static {}, Lo/n0;->d()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_43

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p2

    if-eqz p3, :cond_3e

    invoke-interface {p3, p1, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3e
    invoke-static {p2}, Lo/a1;->d(Ljava/lang/Object;)V
    :try_end_41
    .catchall {:try_start_2c .. :try_end_41} :catchall_28

    monitor-exit p0

    return-object p2

    :cond_43
    :try_start_43
    new-instance v8, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v8}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    sput-object v8, Lo/n0;->e:Ljava/util/concurrent/CompletableFuture;

    sput-object v1, Lo/n0;->k:Ljava/lang/String;

    const/4 v0, 0x2

    sput v0, Lo/n0;->j:I

    sget-object v0, Lo/n0;->c:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lo/z;

    const/4 v2, 0x0

    invoke-direct {v1, v8, p1, p2, v2}, Lo/z;-><init>(Ljava/lang/Object;JI)V

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v1, p1, p2, v2}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v5

    const-string p1, "schedule(...)"

    invoke-static {p1, v5}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object p1, Lo/n0;->b:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lo/a0;

    move-object v0, p2

    move-wide v1, v6

    move-object v3, v8

    invoke-direct/range {v0 .. v5}, Lo/a0;-><init>(JLjava/util/concurrent/CompletableFuture;Landroid/content/Context;Ljava/util/concurrent/ScheduledFuture;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    if-eqz p3, :cond_80

    new-instance p1, Lo/b0;

    const/4 p2, 0x0

    invoke-direct {p1, v6, v7, p3, p2}, Lo/b0;-><init>(JLkotlin/jvm/functions/Function2;I)V

    new-instance p2, Lo/c0;

    const/4 p3, 0x0

    invoke-direct {p2, p1, p3}, Lo/c0;-><init>(Lkotlin/jvm/functions/Function2;I)V

    invoke-virtual {v8, p2}, Ljava/util/concurrent/CompletableFuture;->whenComplete(Ljava/util/function/BiConsumer;)Ljava/util/concurrent/CompletableFuture;
    :try_end_80
    .catchall {:try_start_43 .. :try_end_80} :catchall_28

    :cond_80
    monitor-exit p0

    return-object v8

    :goto_82
    monitor-exit p0

    throw p1
.end method

.method public static f()V
    .registers 4

    sget v0, Lo/n0;->j:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_7

    return-void

    :cond_7
    sget-object v0, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v1, "engine_ready"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_16

    const/4 v0, 0x1

    sput v0, Lo/n0;->j:I

    return-void

    :cond_16
    sget-object v0, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v1, "running_team_id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, -0x1

    if-eqz v0, :cond_22

    goto :goto_28

    :cond_22
    sget-object v0, Lo/n0;->m:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    :goto_28
    sget-object v0, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v1, "game_session_state"

    const-string v3, "NONE"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-lez v2, :cond_3f

    const-string v1, "ACTIVE"

    invoke-static {v0, v1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3f

    const/16 v0, 0x8

    goto :goto_44

    :cond_3f
    if-lez v2, :cond_43

    const/4 v0, 0x7

    goto :goto_44

    :cond_43
    const/4 v0, 0x6

    :goto_44
    sput v0, Lo/n0;->j:I

    return-void
.end method

.method public static g(Landroid/content/Context;Lkotlin/jvm/functions/Function2;)V
    .registers 7

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget-object v0, Lo/n0;->d:Ljava/lang/Object;

    monitor-enter v0

    :try_start_7
    sget-object v1, Lo/n0;->e:Ljava/util/concurrent/CompletableFuture;

    if-eqz v1, :cond_2a

    invoke-virtual {v1}, Ljava/util/concurrent/CompletableFuture;->isDone()Z

    move-result v2

    if-nez v2, :cond_2a

    sget-object p0, Lo/n0;->f:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    new-instance p0, Lo/b0;

    const/4 v4, 0x1

    invoke-direct {p0, v2, v3, p1, v4}, Lo/b0;-><init>(JLkotlin/jvm/functions/Function2;I)V

    new-instance p1, Lo/c0;

    const/4 v2, 0x1

    invoke-direct {p1, p0, v2}, Lo/c0;-><init>(Lkotlin/jvm/functions/Function2;I)V

    invoke-virtual {v1, p1}, Ljava/util/concurrent/CompletableFuture;->whenComplete(Ljava/util/function/BiConsumer;)Ljava/util/concurrent/CompletableFuture;
    :try_end_26
    .catchall {:try_start_7 .. :try_end_26} :catchall_28

    monitor-exit v0

    return-void

    :catchall_28
    move-exception p0

    goto :goto_48

    :cond_2a
    :try_start_2a
    sget-object v1, Lo/n0;->f:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    sget-object v1, Lo/n0;->g:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 v1, -0x1

    sput v1, Lo/n0;->i:I

    const/4 v1, 0x0

    sput-object v1, Lo/n0;->k:Ljava/lang/String;

    const/4 v1, 0x1

    sput v1, Lo/n0;->j:I
    :try_end_3d
    .catchall {:try_start_2a .. :try_end_3d} :catchall_28

    monitor-exit v0

    invoke-static {p0}, Lo/a1;->d(Ljava/lang/Object;)V

    const-wide/32 v0, 0x249f0

    invoke-static {p0, v0, v1, p1}, Lo/n0;->e(Landroid/content/Context;JLkotlin/jvm/functions/Function2;)Ljava/util/concurrent/CompletableFuture;

    return-void

    :goto_48
    monitor-exit v0

    throw p0
.end method

.method public static h(Landroid/content/Context;ILkotlin/jvm/functions/Function1;)V
    .registers 12

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget v0, Lo/n0;->j:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_28

    sget v0, Lo/n0;->i:I

    if-ne v0, p1, :cond_28

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string p1, "ok"

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "deduped"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "put(...)"

    invoke-static {p1, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {p2, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_63

    :cond_28
    sput p1, Lo/n0;->i:I

    sget-object v0, Lo/n0;->g:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v1

    const/4 v0, 0x0

    sput-object v0, Lo/n0;->k:Ljava/lang/String;

    sget-boolean v0, Lstudio/guild/preview/BotForegroundService;->j:Z

    invoke-static {p0}, Lo/a1;->d(Ljava/lang/Object;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Team "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " Active \u00b7 Starting..."

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "Matches Started: 0  |  Connecting bots..."

    const/4 v4, 0x4

    invoke-static {p0, v3, v0, v4}, Lo/q6;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v8, Lo/i0;

    const-wide/32 v6, 0x249f0

    move-object v0, v8

    move v3, p1

    move-object v4, p2

    move-object v5, p0

    invoke-direct/range {v0 .. v7}, Lo/i0;-><init>(JILkotlin/jvm/functions/Function1;Landroid/content/Context;J)V

    const-wide/32 p1, 0x249f0

    invoke-static {p0, p1, p2, v8}, Lo/n0;->e(Landroid/content/Context;JLkotlin/jvm/functions/Function2;)Ljava/util/concurrent/CompletableFuture;

    :goto_63
    return-void
.end method

.method public static i(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V
    .registers 5

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget-object v0, Lo/n0;->f:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    sget-object v0, Lo/n0;->g:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 v0, -0x1

    sput v0, Lo/n0;->i:I

    const/16 v0, 0x9

    sput v0, Lo/n0;->j:I

    sget-object v0, Lo/n0;->b:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lo/j0;

    const/4 v2, 0x1

    invoke-direct {v1, p0, p1, v2}, Lo/j0;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V
    .registers 12

    const-string v0, "params"

    invoke-static {v0, p3}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lo/a1;->d(Ljava/lang/Object;)V

    new-instance v0, Lo/f0;

    const/4 v6, 0x0

    move-object v1, v0

    move-object v2, p4

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v1 .. v6}, Lo/f0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const-wide/32 p2, 0x249f0

    invoke-static {p1, p2, p3, v0}, Lo/n0;->e(Landroid/content/Context;JLkotlin/jvm/functions/Function2;)Ljava/util/concurrent/CompletableFuture;

    return-void
.end method

###### Class o.a0 (o.a0)
.class public final synthetic Lo/a0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:J

.field public final synthetic b:Ljava/util/concurrent/CompletableFuture;

.field public final synthetic c:Landroid/content/Context;

.field public final synthetic d:Ljava/util/concurrent/ScheduledFuture;


# direct methods
.method public synthetic constructor <init>(JLjava/util/concurrent/CompletableFuture;Landroid/content/Context;Ljava/util/concurrent/ScheduledFuture;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lo/a0;->a:J

    iput-object p3, p0, Lo/a0;->b:Ljava/util/concurrent/CompletableFuture;

    iput-object p4, p0, Lo/a0;->c:Landroid/content/Context;

    iput-object p5, p0, Lo/a0;->d:Ljava/util/concurrent/ScheduledFuture;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 15

    iget-wide v0, p0, Lo/a0;->a:J

    iget-object v2, p0, Lo/a0;->b:Ljava/util/concurrent/CompletableFuture;

    iget-object v4, p0, Lo/a0;->c:Landroid/content/Context;

    iget-object v9, p0, Lo/a0;->d:Ljava/util/concurrent/ScheduledFuture;

    const/16 v10, 0xa

    const/4 v11, 0x0

    const/4 v12, 0x0

    :try_start_c
    sget-object v3, Lo/n0;->f:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v5, v5, v0

    if-eqz v5, :cond_32

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v2, v3}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z
    :try_end_1b
    .catchall {:try_start_c .. :try_end_1b} :catchall_2f

    invoke-interface {v9, v12}, Ljava/util/concurrent/Future;->cancel(Z)Z

    sget-object v0, Lo/n0;->d:Ljava/lang/Object;

    monitor-enter v0

    :try_start_21
    sget-object v1, Lo/n0;->e:Ljava/util/concurrent/CompletableFuture;

    if-ne v1, v2, :cond_2a

    sput-object v11, Lo/n0;->e:Ljava/util/concurrent/CompletableFuture;
    :try_end_27
    .catchall {:try_start_21 .. :try_end_27} :catchall_28

    goto :goto_2a

    :catchall_28
    move-exception v1

    goto :goto_2d

    :cond_2a
    :goto_2a
    monitor-exit v0

    goto/16 :goto_14e

    :goto_2d
    monitor-exit v0

    throw v1

    :catchall_2f
    move-exception v3

    goto/16 :goto_103

    :cond_32
    :try_start_32
    sget-object v5, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-static {v4}, Lo/a1;->d(Ljava/lang/Object;)V

    new-instance v6, Lo/g0;

    invoke-direct {v6, v0, v1}, Lo/g0;-><init>(J)V

    invoke-virtual {v5, v4, v6}, Lstudio/guild/preview/SecureRuntime;->ensureBooted(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    cmp-long v3, v6, v0

    if-eqz v3, :cond_5f

    invoke-virtual {v5}, Lstudio/guild/preview/SecureRuntime;->resetSession()Lorg/json/JSONObject;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v2, v3}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z
    :try_end_4f
    .catchall {:try_start_32 .. :try_end_4f} :catchall_2f

    invoke-interface {v9, v12}, Ljava/util/concurrent/Future;->cancel(Z)Z

    sget-object v0, Lo/n0;->d:Ljava/lang/Object;

    monitor-enter v0

    :try_start_55
    sget-object v1, Lo/n0;->e:Ljava/util/concurrent/CompletableFuture;

    if-ne v1, v2, :cond_2a

    sput-object v11, Lo/n0;->e:Ljava/util/concurrent/CompletableFuture;
    :try_end_5b
    .catchall {:try_start_55 .. :try_end_5b} :catchall_5c

    goto :goto_2a

    :catchall_5c
    move-exception v1

    monitor-exit v0

    throw v1

    :cond_5f
    :try_start_5f
    const-string v3, "set_udp_mode"

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "udp_mode"

    sget-object v8, Lo/n0;->a:Lo/n0;

    invoke-static {v4}, Lo/n0;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "put(...)"

    invoke-static {v7, v6}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v5, v4, v3, v6}, Lstudio/guild/preview/SecureRuntime;->call(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    :try_end_7a
    .catchall {:try_start_5f .. :try_end_7a} :catchall_7a

    :catchall_7a
    :try_start_7a
    invoke-static {v4}, Lstudio/guild/preview/SecureRuntime;->isPerIdDeviceBindingEnabled(Landroid/content/Context;)Z

    move-result v3

    sget-object v5, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    const-string v6, "set_device_binding_mode"

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "enabled"

    invoke-virtual {v7, v8, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v3

    const-string v7, "put(...)"

    invoke-static {v7, v3}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v5, v4, v6, v3}, Lstudio/guild/preview/SecureRuntime;->call(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    :try_end_95
    .catchall {:try_start_7a .. :try_end_95} :catchall_95

    :catchall_95
    :try_start_95
    sget-object v13, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    const-string v5, "get_state"

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v3, v13

    invoke-static/range {v3 .. v8}, Lstudio/guild/preview/SecureRuntime;->call$default(Lstudio/guild/preview/SecureRuntime;Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    sget-object v4, Lo/n0;->f:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v4, v4, v0

    if-eqz v4, :cond_c4

    invoke-virtual {v13}, Lstudio/guild/preview/SecureRuntime;->resetSession()Lorg/json/JSONObject;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v2, v3}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z
    :try_end_b3
    .catchall {:try_start_95 .. :try_end_b3} :catchall_2f

    invoke-interface {v9, v12}, Ljava/util/concurrent/Future;->cancel(Z)Z

    sget-object v0, Lo/n0;->d:Ljava/lang/Object;

    monitor-enter v0

    :try_start_b9
    sget-object v1, Lo/n0;->e:Ljava/util/concurrent/CompletableFuture;

    if-ne v1, v2, :cond_2a

    sput-object v11, Lo/n0;->e:Ljava/util/concurrent/CompletableFuture;
    :try_end_bf
    .catchall {:try_start_b9 .. :try_end_bf} :catchall_c1

    goto/16 :goto_2a

    :catchall_c1
    move-exception v1

    monitor-exit v0

    throw v1

    :cond_c4
    :try_start_c4
    const-string v4, "ok"

    invoke-virtual {v3, v4, v12}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_e1

    const-string v4, "data"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_d6

    sput-object v3, Lo/n0;->m:Lorg/json/JSONObject;

    :cond_d6
    sget-object v3, Lo/n0;->a:Lo/n0;

    invoke-static {}, Lo/n0;->f()V

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v3}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    goto :goto_f2

    :cond_e1
    const-string v4, "error"

    const-string v5, "Failed to fetch engine state"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lo/n0;->k:Ljava/lang/String;

    sput v10, Lo/n0;->j:I

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v2, v3}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z
    :try_end_f2
    .catchall {:try_start_c4 .. :try_end_f2} :catchall_2f

    :goto_f2
    invoke-interface {v9, v12}, Ljava/util/concurrent/Future;->cancel(Z)Z

    sget-object v0, Lo/n0;->d:Ljava/lang/Object;

    monitor-enter v0

    :try_start_f8
    sget-object v1, Lo/n0;->e:Ljava/util/concurrent/CompletableFuture;

    if-ne v1, v2, :cond_2a

    sput-object v11, Lo/n0;->e:Ljava/util/concurrent/CompletableFuture;
    :try_end_fe
    .catchall {:try_start_f8 .. :try_end_fe} :catchall_100

    goto/16 :goto_2a

    :catchall_100
    move-exception v1

    monitor-exit v0

    throw v1

    :goto_103
    :try_start_103
    sget-object v4, Lo/n0;->f:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v0, v4, v0

    if-nez v0, :cond_134

    sget-object v0, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-virtual {v0}, Lstudio/guild/preview/SecureRuntime;->getLastError()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_11d

    sget-object v1, Lo/n0;->k:Ljava/lang/String;

    if-nez v1, :cond_11d

    invoke-virtual {v0}, Lstudio/guild/preview/SecureRuntime;->getLastBootDetail()Ljava/lang/String;

    move-result-object v1

    :cond_11d
    if-nez v1, :cond_130

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_130

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    goto :goto_130

    :catchall_12e
    move-exception v0

    goto :goto_151

    :cond_130
    :goto_130
    sput-object v1, Lo/n0;->k:Ljava/lang/String;

    sput v10, Lo/n0;->j:I

    :cond_134
    sget-object v0, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-virtual {v0}, Lstudio/guild/preview/SecureRuntime;->resetSession()Lorg/json/JSONObject;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z
    :try_end_13e
    .catchall {:try_start_103 .. :try_end_13e} :catchall_12e

    invoke-interface {v9, v12}, Ljava/util/concurrent/Future;->cancel(Z)Z

    sget-object v0, Lo/n0;->d:Ljava/lang/Object;

    monitor-enter v0

    :try_start_144
    sget-object v1, Lo/n0;->e:Ljava/util/concurrent/CompletableFuture;

    if-ne v1, v2, :cond_2a

    sput-object v11, Lo/n0;->e:Ljava/util/concurrent/CompletableFuture;
    :try_end_14a
    .catchall {:try_start_144 .. :try_end_14a} :catchall_14c

    goto/16 :goto_2a

    :catchall_14c
    move-exception v1

    goto :goto_14f

    :goto_14e
    return-void

    :goto_14f
    monitor-exit v0

    throw v1

    :goto_151
    invoke-interface {v9, v12}, Ljava/util/concurrent/Future;->cancel(Z)Z

    sget-object v1, Lo/n0;->d:Ljava/lang/Object;

    monitor-enter v1

    :try_start_157
    sget-object v3, Lo/n0;->e:Ljava/util/concurrent/CompletableFuture;

    if-ne v3, v2, :cond_160

    sput-object v11, Lo/n0;->e:Ljava/util/concurrent/CompletableFuture;
    :try_end_15d
    .catchall {:try_start_157 .. :try_end_15d} :catchall_15e

    goto :goto_160

    :catchall_15e
    move-exception v0

    goto :goto_162

    :cond_160
    :goto_160
    monitor-exit v1

    throw v0

    :goto_162
    monitor-exit v1

    throw v0
.end method

###### Class o.g0 (o.g0)
.class public final synthetic Lo/g0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic a:J


# direct methods
.method public synthetic constructor <init>(J)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lo/g0;->a:J

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    iget-wide v0, p0, Lo/g0;->a:J

    check-cast p1, Ljava/lang/String;

    const-string v2, "step"

    invoke-static {v2, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v2, Lo/n0;->f:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long v0, v2, v0

    if-nez v0, :cond_4a

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_4e

    goto :goto_44

    :sswitch_1b
    const-string v0, "INITIALIZING"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_24

    goto :goto_44

    :cond_24
    const/4 p1, 0x4

    goto :goto_48

    :sswitch_26
    const-string v0, "PREPARING"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2f

    goto :goto_44

    :cond_2f
    const/4 p1, 0x2

    goto :goto_48

    :sswitch_31
    const-string v0, "VALIDATING"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3a

    goto :goto_44

    :cond_3a
    const/4 p1, 0x3

    goto :goto_48

    :sswitch_3c
    const-string v0, "DEPENDENCIES"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_47

    :goto_44
    sget p1, Lo/n0;->j:I

    goto :goto_48

    :cond_47
    const/4 p1, 0x5

    :goto_48
    sput p1, Lo/n0;->j:I

    :cond_4a
    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    nop

    :sswitch_data_4e
    .sparse-switch
        -0x57da1ad7 -> :sswitch_3c
        0x1a513453 -> :sswitch_31
        0x69cf13e4 -> :sswitch_26
        0x72462c4d -> :sswitch_1b
    .end sparse-switch
.end method

###### Class o.i0 (o.i0)
.class public final synthetic Lo/i0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:J

.field public final synthetic b:I

.field public final synthetic c:Lkotlin/jvm/functions/Function1;

.field public final synthetic d:Landroid/content/Context;

.field public final synthetic e:J


# direct methods
.method public synthetic constructor <init>(JILkotlin/jvm/functions/Function1;Landroid/content/Context;J)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lo/i0;->a:J

    iput p3, p0, Lo/i0;->b:I

    iput-object p4, p0, Lo/i0;->c:Lkotlin/jvm/functions/Function1;

    iput-object p5, p0, Lo/i0;->d:Landroid/content/Context;

    iput-wide p6, p0, Lo/i0;->e:J

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 19

    move-object/from16 v0, p0

    iget-wide v8, v0, Lo/i0;->a:J

    iget v10, v0, Lo/i0;->b:I

    iget-object v11, v0, Lo/i0;->c:Lkotlin/jvm/functions/Function1;

    iget-object v12, v0, Lo/i0;->d:Landroid/content/Context;

    iget-wide v13, v0, Lo/i0;->e:J

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/String;

    sget-object v3, Lo/n0;->g:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    cmp-long v3, v3, v8

    const-string v4, "put(...)"

    const-string v5, "error"

    const/4 v6, 0x0

    const-string v7, "ok"

    const/4 v15, -0x1

    if-eqz v3, :cond_4d

    sget v1, Lo/n0;->i:I

    if-ne v1, v10, :cond_30

    sput v15, Lo/n0;->i:I

    :cond_30
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v1, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "aborted"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "Start cancelled"

    invoke-virtual {v1, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v4, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v11, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_92

    :cond_4d
    if-nez v1, :cond_6e

    sput v15, Lo/n0;->i:I

    sget-boolean v1, Lstudio/guild/preview/BotForegroundService;->j:Z

    invoke-static {v12}, Lo/q6;->b(Landroid/content/Context;)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v1, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v2, :cond_63

    const-string v2, "Engine preparation failed"

    :cond_63
    invoke-virtual {v1, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v4, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v11, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_92

    :cond_6e
    const/4 v1, 0x7

    sput v1, Lo/n0;->j:I

    sget-object v15, Lo/n0;->c:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v7, Lo/d0;

    move-object v1, v7

    move-wide v2, v8

    move v4, v10

    move-wide v5, v13

    move-object v0, v7

    move-object v7, v12

    invoke-direct/range {v1 .. v7}, Lo/d0;-><init>(JIJLandroid/content/Context;)V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v15, v0, v13, v14, v1}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v7

    sget-object v0, Lo/n0;->b:Ljava/util/concurrent/ExecutorService;

    new-instance v13, Lo/e0;

    move-object v1, v13

    move-object v4, v11

    move-object v5, v12

    move v6, v10

    invoke-direct/range {v1 .. v7}, Lo/e0;-><init>(JLkotlin/jvm/functions/Function1;Landroid/content/Context;ILjava/util/concurrent/ScheduledFuture;)V

    invoke-interface {v0, v13}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :goto_92
    sget-object v0, Lo/q6;->c:Lo/q6;

    return-object v0
.end method

###### Class o.d0 (o.d0)
.class public final synthetic Lo/d0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:J

.field public final synthetic b:I

.field public final synthetic c:J

.field public final synthetic d:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(JIJLandroid/content/Context;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lo/d0;->a:J

    iput p3, p0, Lo/d0;->b:I

    iput-wide p4, p0, Lo/d0;->c:J

    iput-object p6, p0, Lo/d0;->d:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget-wide v0, p0, Lo/d0;->a:J

    iget v2, p0, Lo/d0;->b:I

    iget-wide v3, p0, Lo/d0;->c:J

    iget-object v5, p0, Lo/d0;->d:Landroid/content/Context;

    sget-object v6, Lo/n0;->g:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    cmp-long v0, v6, v0

    if-nez v0, :cond_49

    sget v0, Lo/n0;->j:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_49

    const/4 v0, -0x1

    sput v0, Lo/n0;->i:I

    const/16 v0, 0x3e8

    int-to-long v0, v0

    div-long/2addr v3, v0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Team "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " start timed out after "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "s"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lo/n0;->k:Ljava/lang/String;

    const/16 v0, 0xa

    sput v0, Lo/n0;->j:I

    sget-object v0, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-virtual {v0}, Lstudio/guild/preview/SecureRuntime;->resetSession()Lorg/json/JSONObject;

    sget-boolean v0, Lstudio/guild/preview/BotForegroundService;->j:Z

    invoke-static {v5}, Lo/q6;->b(Landroid/content/Context;)V

    :cond_49
    return-void
.end method

###### Class o.e0 (o.e0)
.class public final synthetic Lo/e0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:J

.field public final synthetic b:Lkotlin/jvm/functions/Function1;

.field public final synthetic c:Landroid/content/Context;

.field public final synthetic d:I

.field public final synthetic e:Ljava/util/concurrent/ScheduledFuture;


# direct methods
.method public synthetic constructor <init>(JLkotlin/jvm/functions/Function1;Landroid/content/Context;ILjava/util/concurrent/ScheduledFuture;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lo/e0;->a:J

    iput-object p3, p0, Lo/e0;->b:Lkotlin/jvm/functions/Function1;

    iput-object p4, p0, Lo/e0;->c:Landroid/content/Context;

    iput p5, p0, Lo/e0;->d:I

    iput-object p6, p0, Lo/e0;->e:Ljava/util/concurrent/ScheduledFuture;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 20

    move-object/from16 v1, p0

    iget-wide v2, v1, Lo/e0;->a:J

    iget-object v4, v1, Lo/e0;->b:Lkotlin/jvm/functions/Function1;

    iget-object v5, v1, Lo/e0;->c:Landroid/content/Context;

    iget v6, v1, Lo/e0;->d:I

    iget-object v7, v1, Lo/e0;->e:Ljava/util/concurrent/ScheduledFuture;

    const-string v8, "error"

    const-string v9, "put(...)"

    const-string v10, "ok"

    const/4 v13, 0x0

    :try_start_13
    sget-object v0, Lo/n0;->g:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v14
    :try_end_19
    .catchall {:try_start_13 .. :try_end_19} :catchall_45

    cmp-long v14, v14, v2

    const-string v15, "Start cancelled"

    const/4 v11, 0x1

    const-string v12, "aborted"

    if-eqz v14, :cond_48

    :try_start_22
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0, v10, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v12, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v8, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v9, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v4, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_39
    .catchall {:try_start_22 .. :try_end_39} :catchall_45

    sget v0, Lo/n0;->i:I

    if-ne v0, v6, :cond_40

    const/4 v2, -0x1

    sput v2, Lo/n0;->i:I

    :cond_40
    invoke-interface {v7, v13}, Ljava/util/concurrent/Future;->cancel(Z)Z

    goto/16 :goto_133

    :catchall_45
    move-exception v0

    goto/16 :goto_e8

    :cond_48
    :try_start_48
    sget-object v14, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    const-string v11, "start_team"

    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "team_id"

    invoke-virtual {v13, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v13, "udp_mode"

    sget-object v16, Lo/n0;->a:Lo/n0;
    :try_end_5b
    .catchall {:try_start_48 .. :try_end_5b} :catchall_45

    move-object/from16 v16, v7

    :try_start_5d
    invoke-static {v5}, Lo/n0;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v13, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v9, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v14, v5, v11, v1}, Lstudio/guild/preview/SecureRuntime;->call(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v17

    cmp-long v0, v17, v2

    if-eqz v0, :cond_a8

    invoke-virtual {v14}, Lstudio/guild/preview/SecureRuntime;->resetSession()Lorg/json/JSONObject;

    sget-boolean v0, Lstudio/guild/preview/BotForegroundService;->j:Z

    invoke-static {v5}, Lo/q6;->b(Landroid/content/Context;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v10, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v12, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v8, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v9, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v4, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_95
    .catchall {:try_start_5d .. :try_end_95} :catchall_a4

    sget v0, Lo/n0;->i:I

    if-ne v0, v6, :cond_9c

    const/4 v1, -0x1

    sput v1, Lo/n0;->i:I

    :cond_9c
    move-object/from16 v7, v16

    :cond_9e
    :goto_9e
    const/4 v1, 0x0

    invoke-interface {v7, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    goto/16 :goto_133

    :catchall_a4
    move-exception v0

    move-object/from16 v7, v16

    goto :goto_e8

    :cond_a8
    move-object/from16 v7, v16

    const/4 v11, 0x0

    :try_start_ab
    invoke-virtual {v1, v10, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_c2

    const-string v0, "data"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_bb

    sput-object v0, Lo/n0;->m:Lorg/json/JSONObject;

    :cond_bb
    invoke-static {}, Lo/n0;->f()V

    invoke-interface {v4, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e0

    :cond_c2
    invoke-static {}, Lo/n0;->d()Z

    move-result v0

    if-eqz v0, :cond_ca

    const/4 v0, 0x6

    goto :goto_cc

    :cond_ca
    const/16 v0, 0xa

    :goto_cc
    sput v0, Lo/n0;->j:I

    sget-object v0, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v11, "running_team_id"

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_dd

    sget-boolean v0, Lstudio/guild/preview/BotForegroundService;->j:Z

    invoke-static {v5}, Lo/q6;->b(Landroid/content/Context;)V

    :cond_dd
    invoke-interface {v4, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e0
    .catchall {:try_start_ab .. :try_end_e0} :catchall_45

    :goto_e0
    sget v0, Lo/n0;->i:I

    if-ne v0, v6, :cond_9e

    const/4 v1, -0x1

    sput v1, Lo/n0;->i:I

    goto :goto_9e

    :goto_e8
    :try_start_e8
    sget-object v1, Lo/n0;->g:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v11
    :try_end_ee
    .catchall {:try_start_e8 .. :try_end_ee} :catchall_10c

    cmp-long v1, v11, v2

    const-string v2, "Start failed"

    if-nez v1, :cond_10e

    :try_start_f4
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_fb

    move-object v1, v2

    :cond_fb
    sput-object v1, Lo/n0;->k:Ljava/lang/String;

    const/16 v1, 0xa

    sput v1, Lo/n0;->j:I

    sget-object v1, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-virtual {v1}, Lstudio/guild/preview/SecureRuntime;->resetSession()Lorg/json/JSONObject;

    sget-boolean v1, Lstudio/guild/preview/BotForegroundService;->j:Z

    invoke-static {v5}, Lo/q6;->b(Landroid/content/Context;)V

    goto :goto_10e

    :catchall_10c
    move-exception v0

    goto :goto_134

    :cond_10e
    :goto_10e
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {v1, v10, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_11f

    goto :goto_120

    :cond_11f
    move-object v2, v0

    :goto_120
    invoke-virtual {v1, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v9, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v4, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_12a
    .catchall {:try_start_f4 .. :try_end_12a} :catchall_10c

    sget v0, Lo/n0;->i:I

    if-ne v0, v6, :cond_9e

    const/4 v1, -0x1

    sput v1, Lo/n0;->i:I

    goto/16 :goto_9e

    :goto_133
    return-void

    :goto_134
    sget v1, Lo/n0;->i:I

    if-ne v1, v6, :cond_13b

    const/4 v1, -0x1

    sput v1, Lo/n0;->i:I

    :cond_13b
    const/4 v1, 0x0

    invoke-interface {v7, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    throw v0
.end method
