###### Class studio.guild.preview.SecureRuntime (studio.guild.preview.SecureRuntime)
.class public final Lstudio/guild/preview/SecureRuntime;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lstudio/guild/preview/SecureRuntime;

.field private static volatile bootedReleaseId:Ljava/lang/String;

.field private static volatile lastBootDetail:Ljava/lang/String;

.field private static volatile lastConfigSyncMs:J

.field private static volatile lastDependencyErrors:Lorg/json/JSONArray;

.field private static volatile lastError:Ljava/lang/String;

.field private static volatile lastTamperMask:I

.field private static final lock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lstudio/guild/preview/SecureRuntime;

    invoke-direct {v0}, Lstudio/guild/preview/SecureRuntime;-><init>()V

    sput-object v0, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    const-string v0, "render_core"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const-string v0, ""

    sput-object v0, Lstudio/guild/preview/SecureRuntime;->bootedReleaseId:Ljava/lang/String;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lstudio/guild/preview/SecureRuntime;->lock:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Ljava/util/Map$Entry;)Ljava/lang/CharSequence;
    .registers 1

    invoke-static {p0}, Lstudio/guild/preview/SecureRuntime;->directKeyServerRequest$lambda$2$lambda$0(Ljava/util/Map$Entry;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static final appTitle(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object p0

    iget-object p0, p0, Lo/l4;->a:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic attestAndSync$default(Lstudio/guild/preview/SecureRuntime;Landroid/content/Context;ZZILjava/lang/Object;)Lo/b6;
    .registers 7

    and-int/lit8 p5, p4, 0x2

    const/4 v0, 0x0

    if-eqz p5, :cond_6

    move p2, v0

    :cond_6
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_b

    move p3, v0

    :cond_b
    invoke-virtual {p0, p1, p2, p3}, Lstudio/guild/preview/SecureRuntime;->attestAndSync(Landroid/content/Context;ZZ)Lo/b6;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic call$default(Lstudio/guild/preview/SecureRuntime;Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;
    .registers 6

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_9

    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    :cond_9
    invoke-virtual {p0, p1, p2, p3}, Lstudio/guild/preview/SecureRuntime;->call(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static final checkIntegrity(Landroid/content/Context;)Z
    .registers 2

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_c

    goto :goto_d

    :cond_c
    move-object p0, v0

    :goto_d
    :try_start_d
    invoke-static {p0}, Lstudio/guild/preview/SecureRuntime;->nativeCheckSelf(Landroid/content/Context;)I

    move-result p0
    :try_end_11
    .catchall {:try_start_d .. :try_end_11} :catchall_12

    goto :goto_14

    :catchall_12
    const/16 p0, 0x20

    :goto_14
    sput p0, Lstudio/guild/preview/SecureRuntime;->lastTamperMask:I

    if-nez p0, :cond_1a

    const/4 p0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p0, 0x0

    :goto_1b
    return p0
.end method

.method public static final clearAllSessionData(Landroid/content/Context;)V
    .registers 2

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_c

    goto :goto_d

    :cond_c
    move-object p0, v0

    :goto_d
    invoke-static {p0}, Lstudio/guild/preview/SecureSessionStore;->clearSession(Landroid/content/Context;)V

    invoke-static {p0}, Lstudio/guild/preview/SecureSessionStore;->clearSessionKey(Landroid/content/Context;)V

    invoke-static {}, Lstudio/guild/preview/HardwareIdentity;->clearKeys()V

    const-string p0, ""

    sput-object p0, Lstudio/guild/preview/SecureRuntime;->bootedReleaseId:Ljava/lang/String;

    return-void
.end method

.method private final directKeyServerRequest(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)Lo/r5;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lo/r5;"
        }
    .end annotation

    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p2

    const-string v0, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v0, p2}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast p2, Ljava/net/HttpURLConnection;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toUpperCase(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v2, 0x2710

    invoke-virtual {p2, v2}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    const/16 v2, 0x2ee0

    invoke-virtual {p2, v2}, Ljava/net/URLConnection;->setReadTimeout(I)V

    invoke-virtual {p2, v0}, Ljava/net/URLConnection;->setUseCaches(Z)V

    const-string v0, "Accept"

    const-string v2, "application/json"

    invoke-virtual {p2, v0, v2}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "User-Agent"

    const-string v2, "GuildGlory-Android/2.0"

    invoke-virtual {p2, v0, v2}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p4

    invoke-interface {p4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_45
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_61

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p2, v2, v0}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_45

    :cond_61
    const/4 p4, 0x0

    if-eqz p3, :cond_b5

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "GET"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b5

    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    new-instance v4, Lo/g;

    const/4 p1, 0x1

    invoke-direct {v4, p1}, Lo/g;-><init>(I)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-string v1, "&"

    const/16 v5, 0x1e

    invoke-static/range {v0 .. v5}, Lo/l;->w(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;I)Ljava/lang/String;

    move-result-object p1

    sget-object p3, Lo/k;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const-string p3, "getBytes(...)"

    invoke-static {p3, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Ljava/net/URLConnection;->setDoOutput(Z)V

    const-string p3, "Content-Type"

    const-string v0, "application/x-www-form-urlencoded; charset=utf-8"

    invoke-virtual {p2, p3, v0}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    array-length p3, p1

    invoke-virtual {p2, p3}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    invoke-virtual {p2}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p3

    :try_start_a7
    invoke-virtual {p3, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_aa
    .catchall {:try_start_a7 .. :try_end_aa} :catchall_ae

    invoke-static {p3, p4}, Lo/a1;->h(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    goto :goto_b5

    :catchall_ae
    move-exception p1

    :try_start_af
    throw p1
    :try_end_b0
    .catchall {:try_start_af .. :try_end_b0} :catchall_b0

    :catchall_b0
    move-exception p2

    invoke-static {p3, p1}, Lo/a1;->h(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2

    :cond_b5
    :goto_b5
    :try_start_b5
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 p3, 0xc8

    if-gt p3, p1, :cond_c8

    const/16 p3, 0x12c

    if-ge p1, p3, :cond_c8

    :goto_c1
    invoke-virtual {p2}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p3

    goto :goto_cf

    :catchall_c6
    move-exception p1

    goto :goto_f7

    :cond_c8
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p3

    if-nez p3, :cond_cf

    goto :goto_c1

    :cond_cf
    :goto_cf
    if-eqz p3, :cond_ec

    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Lo/k;->a:Ljava/nio/charset/Charset;

    invoke-direct {v1, p3, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_dd
    .catchall {:try_start_b5 .. :try_end_dd} :catchall_c6

    :try_start_dd
    invoke-static {v0}, Lo/a1;->k(Ljava/io/BufferedReader;)Ljava/lang/String;

    move-result-object p3
    :try_end_e1
    .catchall {:try_start_dd .. :try_end_e1} :catchall_e5

    :try_start_e1
    invoke-static {v0, p4}, Lo/a1;->h(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_e4
    .catchall {:try_start_e1 .. :try_end_e4} :catchall_c6

    goto :goto_ee

    :catchall_e5
    move-exception p1

    :try_start_e6
    throw p1
    :try_end_e7
    .catchall {:try_start_e6 .. :try_end_e7} :catchall_e7

    :catchall_e7
    move-exception p3

    :try_start_e8
    invoke-static {v0, p1}, Lo/a1;->h(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p3

    :cond_ec
    const-string p3, ""

    :goto_ee
    new-instance p4, Lo/r5;

    invoke-direct {p4, p1, p3}, Lo/r5;-><init>(ILjava/lang/String;)V
    :try_end_f3
    .catchall {:try_start_e8 .. :try_end_f3} :catchall_c6

    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object p4

    :goto_f7
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p1
.end method

.method public static synthetic directKeyServerRequest$default(Lstudio/guild/preview/SecureRuntime;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ILjava/lang/Object;)Lo/r5;
    .registers 7

    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_5

    const/4 p3, 0x0

    :cond_5
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_b

    sget-object p4, Lo/w;->a:Lo/w;

    :cond_b
    invoke-direct {p0, p1, p2, p3, p4}, Lstudio/guild/preview/SecureRuntime;->directKeyServerRequest(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)Lo/r5;

    move-result-object p0

    return-object p0
.end method

.method private static final directKeyServerRequest$lambda$2$lambda$0(Ljava/util/Map$Entry;)Ljava/lang/CharSequence;
    .registers 3

    const-string v0, "<destruct>"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-static {v0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final engineVersion(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object p0

    iget-object p0, p0, Lo/l4;->b:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic ensureBooted$default(Lstudio/guild/preview/SecureRuntime;Landroid/content/Context;ZILjava/lang/Object;)Lo/m5;
    .registers 5

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_5

    const/4 p2, 0x0

    .line 1
    :cond_5
    invoke-virtual {p0, p1, p2}, Lstudio/guild/preview/SecureRuntime;->ensureBooted(Landroid/content/Context;Z)Lo/m5;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic ensureBooted$default(Lstudio/guild/preview/SecureRuntime;Landroid/content/Context;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V
    .registers 5

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_5

    const/4 p2, 0x0

    .line 2
    :cond_5
    invoke-virtual {p0, p1, p2}, Lstudio/guild/preview/SecureRuntime;->ensureBooted(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static final getKeyUrl(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object p0

    iget-object p0, p0, Lo/l4;->g:Ljava/lang/String;

    return-object p0
.end method

.method public static final howToGetKeyUrl(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object p0

    iget-object p0, p0, Lo/l4;->h:Ljava/lang/String;

    return-object p0
.end method

.method public static final howToUseAppUrl(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object p0

    iget-object p0, p0, Lo/l4;->i:Ljava/lang/String;

    return-object p0
.end method

.method public static final isAppExpired(Landroid/content/Context;)Z
    .registers 2

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object p0

    iget-boolean p0, p0, Lo/l4;->e:Z

    return p0
.end method

.method public static final isHardwareTamperClean(Landroid/content/Context;)Z
    .registers 2

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lstudio/guild/preview/SecureRuntime;->checkIntegrity(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static final isHostBlocked(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 6

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "hostOrUrl"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p1}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "toLowerCase(...)"

    invoke-static {v0, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "https://"

    invoke-static {p1, v0}, Lo/e6;->C(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "http://"

    invoke-static {p1, v0}, Lo/e6;->C(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "/"

    invoke-static {p1, v0}, Lo/e6;->D(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, ":"

    invoke-static {p1, v0}, Lo/e6;->D(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "www."

    invoke-static {p1, v0}, Lo/e6;->C(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_43

    goto :goto_82

    :cond_43
    invoke-static {p0}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object p0

    iget-object p0, p0, Lo/l4;->p:Ljava/util/List;

    if-eqz p0, :cond_52

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_52

    goto :goto_82

    :cond_52
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_56
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_82

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_81

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "."

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "suffix"

    invoke-static {v2, v0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_56

    :cond_81
    const/4 v1, 0x1

    :cond_82
    :goto_82
    return v1
.end method

.method public static final isPerIdDeviceBindingEnabled(Landroid/content/Context;)Z
    .registers 2

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x1

    return p0
.end method

.method public static synthetic manifestPublicKey$default(Lstudio/guild/preview/SecureRuntime;Landroid/content/Context;ILjava/lang/Object;)Ljava/lang/String;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    :cond_5
    invoke-virtual {p0, p1}, Lstudio/guild/preview/SecureRuntime;->manifestPublicKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final minAppVersionCode(Landroid/content/Context;)I
    .registers 2

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object p0

    iget p0, p0, Lo/l4;->c:I

    return p0
.end method

.method public static final native nativeCheckSelf(Landroid/content/Context;)I
.end method

.method public static final native nativeGetBootstrapUrl()Ljava/lang/String;
.end method

.method public static final native nativeGetManifestPubKey()Ljava/lang/String;
.end method

.method public static final native nativeGetPinnedCertDigest()Ljava/lang/String;
.end method

.method private final parseIsoTimeMs(Ljava/lang/String;)J
    .registers 7

    invoke-static {p1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_9

    return-wide v1

    :cond_9
    :try_start_9
    invoke-static {p1}, Ljava/time/Instant;->parse(Ljava/lang/CharSequence;)Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v0
    :try_end_11
    .catchall {:try_start_9 .. :try_end_11} :catchall_12

    goto :goto_2f

    :catchall_12
    :try_start_12
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd\'T\'HH:mm:ss.SSS\'Z\'"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v3, "UTC"

    invoke-static {v3}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    invoke-virtual {v0, p1}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    if-eqz p1, :cond_2e

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v1
    :try_end_2e
    .catchall {:try_start_12 .. :try_end_2e} :catchall_2e

    :catchall_2e
    :cond_2e
    move-wide v0, v1

    :goto_2f
    return-wide v0
.end method

.method private final rawHttpRequest(Ljava/lang/String;Ljava/lang/String;[BLjava/util/Map;)Lo/r5;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lo/r5;"
        }
    .end annotation

    new-instance v0, Ljava/net/URL;

    invoke-virtual {p0}, Lstudio/guild/preview/SecureRuntime;->baseUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p2

    const-string v0, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v0, p2}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast p2, Ljava/net/HttpURLConnection;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toUpperCase(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v2, 0x3a98

    invoke-virtual {p2, v2}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    const/16 v2, 0x61a8

    invoke-virtual {p2, v2}, Ljava/net/URLConnection;->setReadTimeout(I)V

    invoke-virtual {p2, v0}, Ljava/net/URLConnection;->setUseCaches(Z)V

    const-string v0, "Accept"

    const-string v2, "application/json"

    invoke-virtual {p2, v0, v2}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "User-Agent"

    const-string v2, "GuildGlory-Android/2.0"

    invoke-virtual {p2, v0, v2}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p4

    invoke-interface {p4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_58
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_74

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p2, v2, v0}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_58

    :cond_74
    const/4 p4, 0x0

    if-eqz p3, :cond_a9

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "GET"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a9

    const/4 p1, 0x1

    invoke-virtual {p2, p1}, Ljava/net/URLConnection;->setDoOutput(Z)V

    const-string p1, "Content-Type"

    const-string v0, "application/json; charset=utf-8"

    invoke-virtual {p2, p1, v0}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    array-length p1, p3

    invoke-virtual {p2, p1}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    invoke-virtual {p2}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    :try_start_9b
    invoke-virtual {p1, p3}, Ljava/io/OutputStream;->write([B)V
    :try_end_9e
    .catchall {:try_start_9b .. :try_end_9e} :catchall_a2

    invoke-static {p1, p4}, Lo/a1;->h(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    goto :goto_a9

    :catchall_a2
    move-exception p2

    :try_start_a3
    throw p2
    :try_end_a4
    .catchall {:try_start_a3 .. :try_end_a4} :catchall_a4

    :catchall_a4
    move-exception p3

    invoke-static {p1, p2}, Lo/a1;->h(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p3

    :cond_a9
    :goto_a9
    :try_start_a9
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 p3, 0xc8

    if-gt p3, p1, :cond_bc

    const/16 p3, 0x12c

    if-ge p1, p3, :cond_bc

    :goto_b5
    invoke-virtual {p2}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p3

    goto :goto_c3

    :catchall_ba
    move-exception p1

    goto :goto_eb

    :cond_bc
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p3

    if-nez p3, :cond_c3

    goto :goto_b5

    :cond_c3
    :goto_c3
    if-eqz p3, :cond_e0

    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Lo/k;->a:Ljava/nio/charset/Charset;

    invoke-direct {v1, p3, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_d1
    .catchall {:try_start_a9 .. :try_end_d1} :catchall_ba

    :try_start_d1
    invoke-static {v0}, Lo/a1;->k(Ljava/io/BufferedReader;)Ljava/lang/String;

    move-result-object p3
    :try_end_d5
    .catchall {:try_start_d1 .. :try_end_d5} :catchall_d9

    :try_start_d5
    invoke-static {v0, p4}, Lo/a1;->h(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_d8
    .catchall {:try_start_d5 .. :try_end_d8} :catchall_ba

    goto :goto_e2

    :catchall_d9
    move-exception p1

    :try_start_da
    throw p1
    :try_end_db
    .catchall {:try_start_da .. :try_end_db} :catchall_db

    :catchall_db
    move-exception p3

    :try_start_dc
    invoke-static {v0, p1}, Lo/a1;->h(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p3

    :cond_e0
    const-string p3, ""

    :goto_e2
    new-instance p4, Lo/r5;

    invoke-direct {p4, p1, p3}, Lo/r5;-><init>(ILjava/lang/String;)V
    :try_end_e7
    .catchall {:try_start_dc .. :try_end_e7} :catchall_ba

    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object p4

    :goto_eb
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p1
.end method

.method public static synthetic rawHttpRequest$default(Lstudio/guild/preview/SecureRuntime;Ljava/lang/String;Ljava/lang/String;[BLjava/util/Map;ILjava/lang/Object;)Lo/r5;
    .registers 7

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_6

    sget-object p4, Lo/w;->a:Lo/w;

    :cond_6
    invoke-direct {p0, p1, p2, p3, p4}, Lstudio/guild/preview/SecureRuntime;->rawHttpRequest(Ljava/lang/String;Ljava/lang/String;[BLjava/util/Map;)Lo/r5;

    move-result-object p0

    return-object p0
.end method

.method public static final reportTamperFromPython(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "reason"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "detailsJson"

    invoke-static {v1, p2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_16

    goto :goto_17

    :cond_16
    move-object p0, v1

    :goto_17
    invoke-static {p0}, Lstudio/guild/preview/SecureSessionStore;->loadSession(Landroid/content/Context;)Lstudio/guild/preview/SecureSessionStore$SessionState;

    move-result-object v1

    if-nez v1, :cond_1e

    return-void

    :cond_1e
    invoke-static {}, Lstudio/guild/preview/HardwareIdentity;->hasActiveKeys()Z

    move-result v2

    if-nez v2, :cond_25

    return-void

    :cond_25
    :try_start_25
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_2a
    .catchall {:try_start_25 .. :try_end_2a} :catchall_2b

    goto :goto_3c

    :catchall_2b
    :try_start_2b
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "raw"

    const/16 v4, 0xf0

    invoke-static {v4, p2}, Lo/e6;->E(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, v3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    :goto_3c
    sget-object p2, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    const-string v3, "POST"

    const-string v4, "/api/security/tamper/v2"

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const/16 v6, 0x96

    invoke-static {v6, p1}, Lo/e6;->E(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "severity"

    const-string v0, "critical"

    invoke-virtual {v5, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "deviceFingerprint"

    invoke-static {p0}, Lstudio/guild/preview/HardwareIdentity;->computeHardwareFingerprint(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "androidIdSoft"

    invoke-static {p0}, Lstudio/guild/preview/HardwareIdentity;->getAndroidIdSoft(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "details"

    invoke-virtual {v5, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-direct {p2, v1, v3, v4, v5}, Lstudio/guild/preview/SecureRuntime;->signedHttpRequest(Lstudio/guild/preview/SecureSessionStore$SessionState;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lo/r5;
    :try_end_71
    .catchall {:try_start_2b .. :try_end_71} :catchall_71

    :catchall_71
    return-void
.end method

.method private final signedHttpRequest(Lstudio/guild/preview/SecureSessionStore$SessionState;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lo/r5;
    .registers 15

    if-eqz p4, :cond_14

    invoke-virtual {p4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p4

    if-eqz p4, :cond_14

    sget-object v0, Lo/k;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p4, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p4

    const-string v0, "getBytes(...)"

    invoke-static {v0, p4}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_17

    :cond_14
    const/4 p4, 0x0

    new-array p4, p4, [B

    :goto_17
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v0, "toString(...)"

    invoke-static {v0, v9}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v0, Lstudio/guild/preview/HardwareIdentity;->INSTANCE:Lstudio/guild/preview/HardwareIdentity;

    move-object v1, p2

    move-object v2, p3

    move-wide v3, v7

    move-object v5, v9

    move-object v6, p4

    invoke-virtual/range {v0 .. v6}, Lstudio/guild/preview/HardwareIdentity;->signCanonicalRequest(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;[B)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "toUpperCase(...)"

    invoke-static {v2, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "GET"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_47

    const/4 p4, 0x0

    :cond_47
    invoke-virtual {p1}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getToken()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Bearer "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lo/j4;

    const-string v3, "Authorization"

    invoke-direct {v2, v3, v1}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getDeviceId()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lo/j4;

    const-string v3, "X-Device-Id"

    invoke-direct {v1, v3, p1}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Lo/j4;

    const-string v4, "X-Req-Ts"

    invoke-direct {v3, v4, p1}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance p1, Lo/j4;

    const-string v4, "X-Req-Nonce"

    invoke-direct {p1, v4, v9}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v4, Lo/j4;

    const-string v5, "X-Req-Sig"

    invoke-direct {v4, v5, v0}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    filled-new-array {v2, v1, v3, p1, v4}, [Lo/j4;

    move-result-object p1

    invoke-static {p1}, Lo/h4;->t([Lo/j4;)Ljava/util/Map;

    move-result-object p1

    invoke-direct {p0, p2, p3, p4, p1}, Lstudio/guild/preview/SecureRuntime;->rawHttpRequest(Ljava/lang/String;Ljava/lang/String;[BLjava/util/Map;)Lo/r5;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic signedHttpRequest$default(Lstudio/guild/preview/SecureRuntime;Lstudio/guild/preview/SecureSessionStore$SessionState;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)Lo/r5;
    .registers 7

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_5

    const/4 p4, 0x0

    :cond_5
    invoke-direct {p0, p1, p2, p3, p4}, Lstudio/guild/preview/SecureRuntime;->signedHttpRequest(Lstudio/guild/preview/SecureSessionStore$SessionState;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lo/r5;

    move-result-object p0

    return-object p0
.end method

.method public static final syncDevicePolicyIfDue(Landroid/content/Context;Z)Z
    .registers 2

    const-string p1, "ctx"

    invoke-static {p1, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    const/4 p0, 0x1

    return p0
.end method

.method public static synthetic syncDevicePolicyIfDue$default(Landroid/content/Context;ZILjava/lang/Object;)Z
    .registers 4

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    :cond_5
    invoke-static {p0, p1}, Lstudio/guild/preview/SecureRuntime;->syncDevicePolicyIfDue(Landroid/content/Context;Z)Z

    move-result p0

    return p0
.end method

.method private final syncSignedConfigInternal(Landroid/content/Context;Lstudio/guild/preview/SecureSessionStore$SessionState;Z)V
    .registers 12

    const-string v0, ""

    if-nez p3, :cond_13

    const/4 p3, 0x0

    const-wide/16 v1, 0x0

    const/4 v3, 0x2

    :try_start_8
    invoke-static {p1, v1, v2, v3, p3}, Lstudio/guild/preview/SecureSessionStore;->hasFreshStaticLinks$default(Landroid/content/Context;JILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_f

    goto :goto_13

    :cond_f
    const-string p3, "/api/v2/config?include_links=0"

    :goto_11
    move-object v4, p3

    goto :goto_16

    :cond_13
    :goto_13
    const-string p3, "/api/v2/config?include_links=1"

    goto :goto_11

    :goto_16
    const-string v3, "GET"

    const/4 v7, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v1, p0

    move-object v2, p2

    invoke-static/range {v1 .. v7}, Lstudio/guild/preview/SecureRuntime;->signedHttpRequest$default(Lstudio/guild/preview/SecureRuntime;Lstudio/guild/preview/SecureSessionStore$SessionState;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)Lo/r5;

    move-result-object p2

    iget p3, p2, Lo/r5;->a:I

    const/16 v1, 0xc8

    if-ne p3, v1, :cond_5d

    invoke-virtual {p2}, Lo/r5;->a()Lorg/json/JSONObject;

    move-result-object p2

    if-nez p2, :cond_2f

    return-void

    :cond_2f
    const-string p3, "configJson"

    invoke-virtual {p2, p3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string v1, "configSig"

    invoke-virtual {p2, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p3}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-static {p3}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5d

    invoke-static {p2}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-static {p2}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5d

    invoke-static {}, Lstudio/guild/preview/SecureRuntime;->nativeGetManifestPubKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p3, p2, v0}, Lo/a1;->q(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5d

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    sput-wide p1, Lstudio/guild/preview/SecureRuntime;->lastConfigSyncMs:J
    :try_end_5d
    .catchall {:try_start_8 .. :try_end_5d} :catchall_5d

    :catchall_5d
    :cond_5d
    return-void
.end method

.method public static synthetic syncSignedConfigInternal$default(Lstudio/guild/preview/SecureRuntime;Landroid/content/Context;Lstudio/guild/preview/SecureSessionStore$SessionState;ZILjava/lang/Object;)V
    .registers 6

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_5

    const/4 p3, 0x0

    :cond_5
    invoke-direct {p0, p1, p2, p3}, Lstudio/guild/preview/SecureRuntime;->syncSignedConfigInternal(Landroid/content/Context;Lstudio/guild/preview/SecureSessionStore$SessionState;Z)V

    return-void
.end method

.method public static final tgChannel(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lstudio/guild/preview/SecureRuntime;->tgChannelUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final tgChannelLabel(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object p0

    iget-object p0, p0, Lo/l4;->k:Ljava/lang/String;

    return-object p0
.end method

.method public static final tgChannelUrl(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object p0

    iget-object p0, p0, Lo/l4;->j:Ljava/lang/String;

    return-object p0
.end method

.method public static final tgContact1(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object p0

    iget-object p0, p0, Lo/l4;->l:Ljava/lang/String;

    return-object p0
.end method

.method public static final tgContact1Label(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object p0

    iget-object p0, p0, Lo/l4;->m:Ljava/lang/String;

    return-object p0
.end method

.method public static final tgContact2(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object p0

    iget-object p0, p0, Lo/l4;->n:Ljava/lang/String;

    return-object p0
.end method

.method public static final tgContact2Label(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object p0

    iget-object p0, p0, Lo/l4;->o:Ljava/lang/String;

    return-object p0
.end method

.method public static final updateRedirectUrl(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object p0

    iget-object p0, p0, Lo/l4;->f:Ljava/lang/String;

    return-object p0
.end method

.method private final verifyKeyWithKeyServerDirect(Landroid/content/Context;Ljava/lang/String;)Lo/q5;
    .registers 15

    const-string v0, "Key server unavailable (HTTP "

    invoke-static {p1}, Lstudio/guild/preview/SecureRuntime;->checkIntegrity(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_12

    new-instance p1, Lo/o5;

    const-string p2, "Security integrity violation"

    const-string v0, "tampered"

    invoke-direct {p1, p2, v0}, Lo/o5;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_12
    const/4 v1, 0x0

    invoke-static {p1, v1}, Lstudio/guild/preview/NativeVault;->readKeyServerConfig(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {p1, v3}, Lstudio/guild/preview/NativeVault;->readKeyServerConfig(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x3

    invoke-static {p1, v4}, Lstudio/guild/preview/NativeVault;->readKeyServerConfig(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x4

    invoke-static {p1, v6}, Lstudio/guild/preview/NativeVault;->readKeyServerConfig(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1ad

    invoke-static {v3}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1ad

    invoke-static {v5}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1ad

    invoke-static {v6}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_60

    goto/16 :goto_1ad

    :cond_60
    invoke-static {p1}, Lstudio/guild/preview/HardwareIdentity;->computeStableDeviceId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    :try_start_64
    const-string v8, "POST"

    const-string v9, "game"

    new-instance v10, Lo/j4;

    invoke-direct {v10, v9, v5}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v5, "user_key"

    new-instance v9, Lo/j4;

    invoke-direct {v9, v5, p2}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v5, "serial"

    new-instance v11, Lo/j4;

    invoke-direct {v11, v5, v7}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    filled-new-array {v10, v9, v11}, [Lo/j4;

    move-result-object v5

    invoke-static {v5}, Lo/h4;->t([Lo/j4;)Ljava/util/Map;

    move-result-object v5

    invoke-static {v6, v3}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    const-string v6, "singletonMap(...)"

    invoke-static {v6, v3}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-direct {p0, v8, v2, v5, v3}, Lstudio/guild/preview/SecureRuntime;->directKeyServerRequest(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)Lo/r5;

    move-result-object v2

    invoke-virtual {v2}, Lo/r5;->a()Lorg/json/JSONObject;

    move-result-object v3
    :try_end_94
    .catchall {:try_start_64 .. :try_end_94} :catchall_cd

    const-string v5, "license_rejected"

    const-string v6, "License key invalid or expired"

    const-string v8, "message"

    const-string v9, "reason"

    const-string v10, ""

    iget v2, v2, Lo/r5;->a:I

    if-eqz v3, :cond_160

    const/16 v11, 0xc8

    if-gt v11, v2, :cond_160

    const/16 v11, 0x12c

    if-ge v2, v11, :cond_160

    :try_start_aa
    const-string v0, "status"

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_143

    const-string v0, "data"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_d0

    const-string v1, "token"

    invoke-virtual {v0, v1, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_d0

    invoke-static {v1}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_d1

    goto :goto_d0

    :catchall_cd
    move-exception p1

    goto/16 :goto_19e

    :cond_d0
    :goto_d0
    move-object v1, v10

    :cond_d1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x20

    if-ne v2, v3, :cond_139

    invoke-static {p1, p2, v7, v1}, Lstudio/guild/preview/NativeVault;->verifyKeyToken(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_e0

    goto :goto_139

    :cond_e0
    if-eqz v0, :cond_102

    const-string p1, "EXP"

    const-string v1, "exp"

    const-string v2, "expires_at"

    invoke-virtual {v0, v2, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_102

    invoke-static {p1}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_101

    goto :goto_102

    :cond_101
    move-object v10, p1

    :cond_102
    :goto_102
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x6

    if-le p1, v0, :cond_132

    invoke-static {v4, p2}, Lo/e6;->E(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-le v4, v0, :cond_114

    move v4, v0

    :cond_114
    sub-int/2addr v0, v4

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "substring(...)"

    invoke-static {v0, p2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "***"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_132
    new-instance p1, Lo/p5;

    invoke-direct {p1, p2, v10}, Lo/p5;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1ac

    :cond_139
    :goto_139
    new-instance p1, Lo/o5;

    const-string p2, "Server token validation failed"

    const-string v0, "token_mismatch"

    invoke-direct {p1, p2, v0}, Lo/o5;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_143
    invoke-virtual {v3, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_15a

    invoke-virtual {v3, v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_158

    goto :goto_159

    :cond_158
    move-object v6, p1

    :goto_159
    move-object p1, v6

    :cond_15a
    new-instance p2, Lo/o5;

    invoke-direct {p2, p1, v5}, Lo/o5;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1ab

    :cond_160
    const/16 p1, 0x190

    if-gt p1, v2, :cond_187

    const/16 p1, 0x1f4

    if-ge v2, p1, :cond_187

    if-eqz v3, :cond_187

    invoke-virtual {v3, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_181

    invoke-virtual {v3, v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_17f

    goto :goto_180

    :cond_17f
    move-object v6, p1

    :goto_180
    move-object p1, v6

    :cond_181
    new-instance p2, Lo/o5;

    invoke-direct {p2, p1, v5}, Lo/o5;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1ab

    :cond_187
    new-instance p1, Lo/n5;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lo/n5;-><init>(Ljava/lang/String;)V
    :try_end_19d
    .catchall {:try_start_aa .. :try_end_19d} :catchall_cd

    goto :goto_1ac

    :goto_19e
    new-instance p2, Lo/n5;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1a8

    const-string p1, "Key server network error"

    :cond_1a8
    invoke-direct {p2, p1}, Lo/n5;-><init>(Ljava/lang/String;)V

    :goto_1ab
    move-object p1, p2

    :goto_1ac
    return-object p1

    :cond_1ad
    :goto_1ad
    new-instance p1, Lo/o5;

    const-string p2, "Security check failed"

    const-string v0, "native_tampered"

    invoke-direct {p1, p2, v0}, Lo/o5;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method

.method public static final verifyLiveAccessBridgeJson(Landroid/content/Context;)Ljava/lang/String;
    .registers 13

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_c

    goto :goto_d

    :cond_c
    move-object p0, v0

    :goto_d
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p0}, Lstudio/guild/preview/HardwareIdentity;->computeStableDeviceId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "deviceId"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v1, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-virtual {v1, p0}, Lstudio/guild/preview/SecureRuntime;->getAppVersionCode(Landroid/content/Context;)I

    move-result v2

    const-string v3, "appVersionCode"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {p0}, Lstudio/guild/preview/SecureRuntime;->checkIntegrity(Landroid/content/Context;)Z

    move-result v2

    const-string v3, "tampered"

    const-string v4, "toString(...)"

    const-string v5, "error"

    const/4 v6, 0x1

    const/4 v7, 0x0

    const-string v8, "ok"

    if-nez v2, :cond_50

    invoke-virtual {v0, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    sget v0, Lstudio/guild/preview/SecureRuntime;->lastTamperMask:I

    invoke-virtual {v1, v0}, Lstudio/guild/preview/SecureRuntime;->describeTamperMask(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0

    :cond_50
    invoke-static {p0}, Lstudio/guild/preview/SecureSessionStore;->loadBanReason(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_73

    invoke-static {v2}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_5d

    goto :goto_73

    :cond_5d
    invoke-virtual {v0, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "banned"

    invoke-virtual {p0, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0

    :cond_73
    :goto_73
    invoke-static {p0}, Lstudio/guild/preview/SecureSessionStore;->loadSessionKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v9

    const-string v10, "key_revoked"

    if-eqz v9, :cond_95

    invoke-virtual {v0, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0, v10, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "Access key required"

    invoke-virtual {p0, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0

    :cond_95
    invoke-virtual {v1, p0}, Lstudio/guild/preview/SecureRuntime;->checkAppStatusDirect(Landroid/content/Context;)Lo/f5;

    move-result-object v9

    instance-of v11, v9, Lo/e5;

    if-eqz v11, :cond_b5

    invoke-virtual {v0, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    check-cast v9, Lo/e5;

    iget-object v0, v9, Lo/e5;->b:Ljava/lang/String;

    invoke-virtual {p0, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0

    :cond_b5
    instance-of v3, v9, Lo/b5;

    if-eqz v3, :cond_e2

    invoke-virtual {v0, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "version_expired"

    invoke-virtual {p0, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    check-cast v9, Lo/b5;

    iget-object v0, v9, Lo/b5;->b:Ljava/lang/String;

    const-string v1, "update_redirect_url"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    iget-boolean v0, v9, Lo/b5;->c:Z

    if-eqz v0, :cond_d4

    const-string v0, "App version expired"

    goto :goto_d6

    :cond_d4
    const-string v0, "Update required"

    :goto_d6
    invoke-virtual {p0, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0

    :cond_e2
    instance-of v3, v9, Lo/c5;

    const-string v11, "network_error"

    if-eqz v3, :cond_100

    invoke-virtual {v0, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0, v11, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    check-cast v9, Lo/c5;

    iget-object v0, v9, Lo/c5;->a:Ljava/lang/String;

    invoke-virtual {p0, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0

    :cond_100
    instance-of v3, v9, Lo/d5;

    if-eqz v3, :cond_169

    invoke-direct {v1, p0, v2}, Lstudio/guild/preview/SecureRuntime;->verifyKeyWithKeyServerDirect(Landroid/content/Context;Ljava/lang/String;)Lo/q5;

    move-result-object v1

    instance-of v2, v1, Lo/p5;

    if-eqz v2, :cond_128

    invoke-virtual {v0, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "cached"

    invoke-virtual {p0, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    check-cast v1, Lo/p5;

    iget-object v0, v1, Lo/p5;->b:Ljava/lang/String;

    const-string v1, "expiresAt"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lo/a1;->d(Ljava/lang/Object;)V

    goto :goto_162

    :cond_128
    instance-of v2, v1, Lo/o5;

    if-eqz v2, :cond_147

    invoke-static {p0}, Lstudio/guild/preview/SecureSessionStore;->clearSessionKey(Landroid/content/Context;)V

    invoke-virtual {v0, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0, v10, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    check-cast v1, Lo/o5;

    iget-object v0, v1, Lo/o5;->a:Ljava/lang/String;

    invoke-virtual {p0, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lo/a1;->d(Ljava/lang/Object;)V

    goto :goto_162

    :cond_147
    instance-of p0, v1, Lo/n5;

    if-eqz p0, :cond_163

    invoke-virtual {v0, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0, v11, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    check-cast v1, Lo/n5;

    iget-object v0, v1, Lo/n5;->a:Ljava/lang/String;

    invoke-virtual {p0, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lo/a1;->d(Ljava/lang/Object;)V

    :goto_162
    return-object p0

    :cond_163
    new-instance p0, Lo/i4;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_169
    new-instance p0, Lo/i4;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0
.end method

.method public static final verifySessionBridge(Landroid/content/Context;)Z
    .registers 3

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lstudio/guild/preview/SecureRuntime;->verifyLiveAccessBridgeJson(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    :try_start_a
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "ok"

    invoke-virtual {v1, p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_15
    .catchall {:try_start_a .. :try_end_15} :catchall_15

    :catchall_15
    return v0
.end method


# virtual methods
.method public final activateLicense(Landroid/content/Context;Ljava/lang/String;)Lo/w5;
    .registers 13

    const-string v0, "ctx"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "licenseKey"

    invoke-static {v0, p2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_11

    goto :goto_12

    :cond_11
    move-object p1, v0

    :goto_12
    invoke-static {p2}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const-string v7, ""

    if-nez v0, :cond_2a

    new-instance p1, Lo/u5;

    const-string p2, "Please enter a license key."

    invoke-direct {p1, p2, v7}, Lo/u5;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_2a
    invoke-static {p1}, Lstudio/guild/preview/SecureRuntime;->checkIntegrity(Landroid/content/Context;)Z

    move-result v0

    const-string v8, "tampered"

    const-string v9, "Security tamper detected: "

    if-nez v0, :cond_4c

    new-instance p1, Lo/u5;

    sget p2, Lstudio/guild/preview/SecureRuntime;->lastTamperMask:I

    invoke-virtual {p0, p2}, Lstudio/guild/preview/SecureRuntime;->describeTamperMask(I)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, v8}, Lo/u5;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_4c
    invoke-static {p1}, Lstudio/guild/preview/SecureSessionStore;->loadBanReason(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5f

    invoke-static {v0}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_59

    goto :goto_5f

    :cond_59
    new-instance p1, Lo/t5;

    invoke-direct {p1, v0}, Lo/t5;-><init>(Ljava/lang/String;)V

    return-object p1

    :cond_5f
    :goto_5f
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v6}, Lstudio/guild/preview/SecureRuntime;->attestAndSync$default(Lstudio/guild/preview/SecureRuntime;Landroid/content/Context;ZZILjava/lang/Object;)Lo/b6;

    move-result-object v0

    instance-of v1, v0, Lo/x5;

    if-eqz v1, :cond_77

    new-instance p1, Lo/t5;

    check-cast v0, Lo/x5;

    iget-object p2, v0, Lo/x5;->a:Ljava/lang/String;

    invoke-direct {p1, p2}, Lo/t5;-><init>(Ljava/lang/String;)V

    return-object p1

    :cond_77
    instance-of v1, v0, Lo/z5;

    if-eqz v1, :cond_91

    new-instance p1, Lo/u5;

    check-cast v0, Lo/z5;

    iget-object p2, v0, Lo/z5;->b:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, v8}, Lo/u5;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_91
    instance-of v1, v0, Lo/a6;

    if-eqz v1, :cond_a3

    new-instance p1, Lo/v5;

    check-cast v0, Lo/a6;

    iget p2, v0, Lo/a6;->a:I

    iget-object v1, v0, Lo/a6;->b:Ljava/lang/String;

    iget-boolean v0, v0, Lo/a6;->c:Z

    invoke-direct {p1, p2, v1, v0}, Lo/v5;-><init>(ILjava/lang/String;Z)V

    return-object p1

    :cond_a3
    instance-of v1, v0, Lstudio/guild/preview/a;

    if-nez v1, :cond_b2

    instance-of v0, v0, Lo/y5;

    if-eqz v0, :cond_ac

    goto :goto_b2

    :cond_ac
    new-instance p1, Lo/i4;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_b2
    :goto_b2
    invoke-virtual {p0, p1}, Lstudio/guild/preview/SecureRuntime;->checkAppStatusDirect(Landroid/content/Context;)Lo/f5;

    move-result-object v0

    instance-of v1, v0, Lo/e5;

    if-eqz v1, :cond_d0

    new-instance p1, Lo/u5;

    check-cast v0, Lo/e5;

    iget-object p2, v0, Lo/e5;->b:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, v8}, Lo/u5;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_d0
    instance-of v1, v0, Lo/b5;

    if-eqz v1, :cond_e2

    new-instance p1, Lo/v5;

    check-cast v0, Lo/b5;

    iget p2, v0, Lo/b5;->a:I

    iget-object v1, v0, Lo/b5;->b:Ljava/lang/String;

    iget-boolean v0, v0, Lo/b5;->c:Z

    invoke-direct {p1, p2, v1, v0}, Lo/v5;-><init>(ILjava/lang/String;Z)V

    return-object p1

    :cond_e2
    instance-of v1, v0, Lo/c5;

    const-string v2, "network_error"

    if-eqz v1, :cond_f2

    new-instance p1, Lo/u5;

    check-cast v0, Lo/c5;

    iget-object p2, v0, Lo/c5;->a:Ljava/lang/String;

    invoke-direct {p1, p2, v2}, Lo/u5;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_f2
    instance-of v0, v0, Lo/d5;

    if-eqz v0, :cond_163

    invoke-direct {p0, p1, p2}, Lstudio/guild/preview/SecureRuntime;->verifyKeyWithKeyServerDirect(Landroid/content/Context;Ljava/lang/String;)Lo/q5;

    move-result-object v0

    instance-of v1, v0, Lo/p5;

    if-eqz v1, :cond_13c

    invoke-static {p1}, Lstudio/guild/preview/SecureSessionStore;->loadSession(Landroid/content/Context;)Lstudio/guild/preview/SecureSessionStore$SessionState;

    move-result-object v1

    if-eqz v1, :cond_10a

    invoke-virtual {v1}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_10e

    :cond_10a
    invoke-static {p1}, Lstudio/guild/preview/HardwareIdentity;->computeStableDeviceId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    :cond_10e
    if-eqz v1, :cond_116

    invoke-virtual {v1}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getToken()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_117

    :cond_116
    move-object v3, v7

    :cond_117
    if-eqz v1, :cond_11e

    invoke-virtual {v1}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getExpiresAtMs()J

    move-result-wide v4

    goto :goto_126

    :cond_11e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/32 v6, 0x36ee80

    add-long/2addr v4, v6

    :goto_126
    check-cast v0, Lo/p5;

    iget-object v7, v0, Lo/p5;->b:Ljava/lang/String;

    const/4 v6, 0x1

    move-object v1, p1

    invoke-static/range {v1 .. v7}, Lstudio/guild/preview/SecureSessionStore;->saveSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;)V

    invoke-static {p1, p2}, Lstudio/guild/preview/SecureSessionStore;->saveSessionKey(Landroid/content/Context;Ljava/lang/String;)V

    new-instance p1, Lo/s5;

    iget-object p2, v0, Lo/p5;->a:Ljava/lang/String;

    iget-object v0, v0, Lo/p5;->b:Ljava/lang/String;

    invoke-direct {p1, p2, v0}, Lo/s5;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_15c

    :cond_13c
    instance-of p2, v0, Lo/o5;

    if-eqz p2, :cond_14f

    invoke-static {p1}, Lstudio/guild/preview/SecureSessionStore;->clearSessionKey(Landroid/content/Context;)V

    new-instance p1, Lo/u5;

    check-cast v0, Lo/o5;

    iget-object p2, v0, Lo/o5;->a:Ljava/lang/String;

    iget-object v0, v0, Lo/o5;->b:Ljava/lang/String;

    invoke-direct {p1, p2, v0}, Lo/u5;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_15c

    :cond_14f
    instance-of p1, v0, Lo/n5;

    if-eqz p1, :cond_15d

    new-instance p1, Lo/u5;

    check-cast v0, Lo/n5;

    iget-object p2, v0, Lo/n5;->a:Ljava/lang/String;

    invoke-direct {p1, p2, v2}, Lo/u5;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :goto_15c
    return-object p1

    :cond_15d
    new-instance p1, Lo/i4;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_163
    new-instance p1, Lo/i4;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
.end method

.method public final attestAndSync(Landroid/content/Context;ZZ)Lo/b6;
    .registers 30

    const-string v0, "Server unreachable ("

    const-string v1, "Server unreachable ("

    const-string v2, "HTTP "

    const-string v3, "ctx"

    move-object/from16 v4, p1

    invoke-static {v3, v4}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    if-nez v3, :cond_14

    move-object v3, v4

    :cond_14
    sget-object v11, Lstudio/guild/preview/SecureRuntime;->lock:Ljava/lang/Object;

    monitor-enter v11

    :try_start_17
    invoke-static {v3}, Lstudio/guild/preview/SecureRuntime;->checkIntegrity(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_68

    sget-object v0, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    sget v1, Lstudio/guild/preview/SecureRuntime;->lastTamperMask:I

    invoke-virtual {v0, v1}, Lstudio/guild/preview/SecureRuntime;->describeTamperMask(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3}, Lstudio/guild/preview/SecureSessionStore;->loadSession(Landroid/content/Context;)Lstudio/guild/preview/SecureSessionStore$SessionState;

    move-result-object v2

    if-eqz v2, :cond_5f

    invoke-static {}, Lstudio/guild/preview/HardwareIdentity;->hasActiveKeys()Z

    move-result v4
    :try_end_2f
    .catchall {:try_start_17 .. :try_end_2f} :catchall_5c

    if-eqz v4, :cond_5f

    :try_start_31
    const-string v4, "POST"

    const-string v5, "/api/security/tamper/v2"

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "reason"

    invoke-virtual {v6, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "severity"

    const-string v8, "critical"

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "deviceFingerprint"

    invoke-static {v3}, Lstudio/guild/preview/HardwareIdentity;->computeHardwareFingerprint(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "androidIdSoft"

    invoke-static {v3}, Lstudio/guild/preview/HardwareIdentity;->getAndroidIdSoft(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v7, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-direct {v0, v2, v4, v5, v6}, Lstudio/guild/preview/SecureRuntime;->signedHttpRequest(Lstudio/guild/preview/SecureSessionStore$SessionState;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lo/r5;
    :try_end_5b
    .catchall {:try_start_31 .. :try_end_5b} :catchall_5f

    goto :goto_5f

    :catchall_5c
    move-exception v0

    goto/16 :goto_467

    :catchall_5f
    :cond_5f
    :goto_5f
    :try_start_5f
    new-instance v0, Lo/z5;

    sget v2, Lstudio/guild/preview/SecureRuntime;->lastTamperMask:I

    invoke-direct {v0, v2, v1}, Lo/z5;-><init>(ILjava/lang/String;)V
    :try_end_66
    .catchall {:try_start_5f .. :try_end_66} :catchall_5c

    monitor-exit v11

    return-object v0

    :cond_68
    :try_start_68
    invoke-static {v3}, Lstudio/guild/preview/HardwareIdentity;->computeHardwareFingerprint(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v3}, Lstudio/guild/preview/HardwareIdentity;->getAndroidIdSoft(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v13

    sget-object v14, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-virtual {v14, v3}, Lstudio/guild/preview/SecureRuntime;->getAppVersionCode(Landroid/content/Context;)I

    move-result v15

    invoke-static {v3}, Lstudio/guild/preview/SecureSessionStore;->loadSession(Landroid/content/Context;)Lstudio/guild/preview/SecureSessionStore$SessionState;

    move-result-object v10

    const/16 v9, 0xc8

    const/4 v7, 0x0

    if-nez p2, :cond_1e2

    if-eqz v10, :cond_1e2

    invoke-static {}, Lstudio/guild/preview/HardwareIdentity;->hasActiveKeys()Z

    move-result v4

    if-eqz v4, :cond_1e2

    invoke-virtual {v10}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getExpiresAtMs()J

    move-result-wide v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    sub-long v4, v4, v16

    const-wide/32 v16, 0x493e0

    cmp-long v4, v4, v16

    if-lez v4, :cond_c8

    if-nez p3, :cond_a5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v4, Lstudio/guild/preview/SecureRuntime;->lastConfigSyncMs:J

    sub-long/2addr v0, v4

    cmp-long v0, v0, v16

    if-lez v0, :cond_ae

    :cond_a5
    const/4 v9, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x4

    move-object v4, v14

    move-object v5, v3

    move-object v6, v10

    invoke-static/range {v4 .. v9}, Lstudio/guild/preview/SecureRuntime;->syncSignedConfigInternal$default(Lstudio/guild/preview/SecureRuntime;Landroid/content/Context;Lstudio/guild/preview/SecureSessionStore$SessionState;ZILjava/lang/Object;)V

    :cond_ae
    invoke-static {v3}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object v0

    iget v1, v0, Lo/l4;->c:I

    if-ge v15, v1, :cond_c1

    new-instance v2, Lo/a6;

    iget-object v3, v0, Lo/l4;->f:Ljava/lang/String;

    iget-boolean v0, v0, Lo/l4;->e:Z

    invoke-direct {v2, v1, v3, v0}, Lo/a6;-><init>(ILjava/lang/String;Z)V
    :try_end_bf
    .catchall {:try_start_68 .. :try_end_bf} :catchall_5c

    monitor-exit v11

    return-object v2

    :cond_c1
    :try_start_c1
    new-instance v0, Lstudio/guild/preview/a;

    invoke-direct {v0, v10}, Lstudio/guild/preview/a;-><init>(Lstudio/guild/preview/SecureSessionStore$SessionState;)V
    :try_end_c6
    .catchall {:try_start_c1 .. :try_end_c6} :catchall_5c

    monitor-exit v11

    return-object v0

    :cond_c8
    :try_start_c8
    const-string v4, "POST"

    const-string v5, "/api/v2/session/refresh"

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "deviceFingerprint"

    invoke-virtual {v6, v8, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v8, "androidIdSoft"

    invoke-virtual {v6, v8, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v8, "appVersionCode"

    invoke-virtual {v6, v8, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-direct {v14, v10, v4, v5, v6}, Lstudio/guild/preview/SecureRuntime;->signedHttpRequest(Lstudio/guild/preview/SecureSessionStore$SessionState;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lo/r5;

    move-result-object v4

    invoke-virtual {v4}, Lo/r5;->a()Lorg/json/JSONObject;

    move-result-object v8

    iget v5, v4, Lo/r5;->a:I

    if-ne v5, v9, :cond_1ac

    if-eqz v8, :cond_1ac

    const-string v5, "ok"

    invoke-virtual {v8, v5, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_1ac

    new-instance v6, Lstudio/guild/preview/SecureSessionStore$SessionState;

    const-string v4, "deviceId"

    invoke-virtual {v10}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getDeviceId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "optString(...)"

    invoke-static {v5, v4}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v5, "token"

    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "getString(...)"

    invoke-static {v7, v5}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v7, "expiresAt"
    :try_end_114
    .catchall {:try_start_c8 .. :try_end_114} :catchall_1e2

    :try_start_114
    const-string v9, ""

    invoke-virtual {v8, v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v9, "optString(...)"

    invoke-static {v9, v7}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-direct {v14, v7}, Lstudio/guild/preview/SecureRuntime;->parseIsoTimeMs(Ljava/lang/String;)J

    move-result-wide v19

    invoke-virtual {v10}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getLicenseActive()Z

    move-result v21

    invoke-virtual {v10}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getLicenseExpiresAt()Ljava/lang/String;

    move-result-object v22

    move-object/from16 v16, v6

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    invoke-direct/range {v16 .. v22}, Lstudio/guild/preview/SecureSessionStore$SessionState;-><init>(Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;)V

    invoke-virtual {v6}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getDeviceId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getToken()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getExpiresAtMs()J

    move-result-wide v9

    invoke-virtual {v6}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getLicenseActive()Z

    move-result v16

    invoke-virtual {v6}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getLicenseExpiresAt()Ljava/lang/String;

    move-result-object v17
    :try_end_148
    .catchall {:try_start_114 .. :try_end_148} :catchall_1a5

    move-object v4, v3

    move-object/from16 p2, v6

    move-object v6, v7

    move-object/from16 v18, v0

    move-object v0, v8

    move-wide v7, v9

    const/16 v10, 0xc8

    move/from16 v9, v16

    move-object/from16 v16, v1

    move v1, v10

    move-object/from16 v10, v17

    :try_start_159
    invoke-static/range {v4 .. v10}, Lstudio/guild/preview/SecureSessionStore;->saveSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;)V

    const/4 v9, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x4

    move-object v4, v14

    move-object v5, v3

    move-object/from16 v6, p2

    invoke-static/range {v4 .. v9}, Lstudio/guild/preview/SecureRuntime;->syncSignedConfigInternal$default(Lstudio/guild/preview/SecureRuntime;Landroid/content/Context;Lstudio/guild/preview/SecureSessionStore$SessionState;ZILjava/lang/Object;)V

    const-string v4, "minAppVersionCode"

    invoke-static {v3}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object v5

    iget v5, v5, Lo/l4;->c:I

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "updateRedirectUrl"

    const-string v6, ""

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "getKeyUrl"

    const-string v7, ""

    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v5, v0}, Lo/a1;->a(Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v3}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object v0

    iget v4, v0, Lo/l4;->c:I

    if-ge v15, v4, :cond_19c

    new-instance v5, Lo/a6;

    iget-object v6, v0, Lo/l4;->f:Ljava/lang/String;

    iget-boolean v0, v0, Lo/l4;->e:Z

    invoke-direct {v5, v4, v6, v0}, Lo/a6;-><init>(ILjava/lang/String;Z)V
    :try_end_19a
    .catchall {:try_start_159 .. :try_end_19a} :catchall_1e7

    monitor-exit v11

    return-object v5

    :cond_19c
    :try_start_19c
    new-instance v0, Lstudio/guild/preview/a;

    move-object/from16 v4, p2

    invoke-direct {v0, v4}, Lstudio/guild/preview/a;-><init>(Lstudio/guild/preview/SecureSessionStore$SessionState;)V
    :try_end_1a3
    .catchall {:try_start_19c .. :try_end_1a3} :catchall_1e7

    monitor-exit v11

    return-object v0

    :catchall_1a5
    move-object/from16 v18, v0

    move-object/from16 v16, v1

    const/16 v1, 0xc8

    goto :goto_1e7

    :cond_1ac
    move-object/from16 v18, v0

    move-object/from16 v16, v1

    move-object v0, v8

    move v1, v9

    :try_start_1b2
    iget v4, v4, Lo/r5;->a:I

    const/16 v5, 0x193

    if-ne v4, v5, :cond_1e7

    if-eqz v0, :cond_1c1

    const-string v4, "error"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1c2

    :cond_1c1
    const/4 v4, 0x0

    :goto_1c2
    const-string v5, "device_banned"

    invoke-static {v4, v5}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1e7

    const-string v4, "reason"

    const-string v5, "Device permanently banned"

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3}, Lstudio/guild/preview/SecureSessionStore;->clearSession(Landroid/content/Context;)V

    invoke-static {v0}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-static {v3, v0}, Lstudio/guild/preview/SecureSessionStore;->saveBanMarker(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v4, Lo/x5;

    invoke-direct {v4, v0}, Lo/x5;-><init>(Ljava/lang/String;)V
    :try_end_1e0
    .catchall {:try_start_1b2 .. :try_end_1e0} :catchall_1e7

    monitor-exit v11

    return-object v4

    :catchall_1e2
    :cond_1e2
    move-object/from16 v18, v0

    move-object/from16 v16, v1

    move v1, v9

    :catchall_1e7
    :cond_1e7
    :goto_1e7
    :try_start_1e7
    sget-object v0, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    const-string v20, "GET"

    const-string v21, "/api/v2/attest/challenge"

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x8

    const/16 v25, 0x0

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v25}, Lstudio/guild/preview/SecureRuntime;->rawHttpRequest$default(Lstudio/guild/preview/SecureRuntime;Ljava/lang/String;Ljava/lang/String;[BLjava/util/Map;ILjava/lang/Object;)Lo/r5;

    move-result-object v4

    invoke-virtual {v4}, Lo/r5;->a()Lorg/json/JSONObject;

    move-result-object v5

    iget v6, v4, Lo/r5;->a:I

    if-ne v6, v1, :cond_418

    if-eqz v5, :cond_418

    const-string v6, "ok"

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_210

    goto/16 :goto_418

    :cond_210
    const-string v4, "challenge"

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lstudio/guild/preview/HardwareIdentity;->INSTANCE:Lstudio/guild/preview/HardwareIdentity;

    invoke-static {v4}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-virtual {v5, v4}, Lstudio/guild/preview/HardwareIdentity;->generateAttestedKeyPairs(Ljava/lang/String;)Lo/w0;

    move-result-object v5

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "challenge"

    invoke-virtual {v6, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "signChain"

    new-instance v7, Lorg/json/JSONArray;

    iget-object v8, v5, Lo/w0;->c:Ljava/util/ArrayList;

    invoke-direct {v7, v8}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v6, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "wrapChain"

    new-instance v7, Lorg/json/JSONArray;

    iget-object v8, v5, Lo/w0;->d:Ljava/util/ArrayList;

    invoke-direct {v7, v8}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v6, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "proofSignature"

    iget-object v5, v5, Lo/w0;->e:Ljava/lang/String;

    invoke-virtual {v6, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "appVersionCode"

    invoke-virtual {v6, v4, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "deviceFingerprint"

    invoke-virtual {v6, v4, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "androidIdSoft"

    invoke-virtual {v6, v4, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "deviceModel"

    sget-object v5, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget-object v7, Landroid/os/Build;->MODEL:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "sdkInt"

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v6, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v20, "POST"

    const-string v21, "/api/v2/attest"

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "toString(...)"

    invoke-static {v5, v4}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v5, Lo/k;->a:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    const-string v5, "getBytes(...)"

    invoke-static {v5, v4}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const/16 v25, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x8

    move-object/from16 v19, v0

    move-object/from16 v22, v4

    invoke-static/range {v19 .. v25}, Lstudio/guild/preview/SecureRuntime;->rawHttpRequest$default(Lstudio/guild/preview/SecureRuntime;Ljava/lang/String;Ljava/lang/String;[BLjava/util/Map;ILjava/lang/Object;)Lo/r5;

    move-result-object v4

    invoke-virtual {v4}, Lo/r5;->a()Lorg/json/JSONObject;

    move-result-object v12

    iget v5, v4, Lo/r5;->a:I

    const/16 v13, 0x8

    const/4 v7, 0x1

    if-ne v5, v1, :cond_38b

    if-eqz v12, :cond_38b

    const-string v1, "ok"

    const/4 v5, 0x0

    invoke-virtual {v12, v1, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_38b

    invoke-static {v3}, Lstudio/guild/preview/SecureSessionStore;->clearBanMarker(Landroid/content/Context;)V

    invoke-static {v3}, Lstudio/guild/preview/SecureSessionStore;->loadSession(Landroid/content/Context;)Lstudio/guild/preview/SecureSessionStore$SessionState;

    move-result-object v1

    new-instance v2, Lstudio/guild/preview/SecureSessionStore$SessionState;

    const-string v4, "deviceId"

    invoke-virtual {v12, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "getString(...)"

    invoke-static {v5, v4}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v5, "token"

    invoke-virtual {v12, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "getString(...)"

    invoke-static {v6, v5}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v6, "expiresAt"

    const-string v8, ""

    invoke-virtual {v12, v6, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "optString(...)"

    invoke-static {v8, v6}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-direct {v0, v6}, Lstudio/guild/preview/SecureRuntime;->parseIsoTimeMs(Ljava/lang/String;)J

    move-result-wide v19

    if-eqz v1, :cond_2fa

    invoke-virtual {v1}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getLicenseActive()Z

    move-result v6

    if-ne v6, v7, :cond_2fa

    move/from16 v21, v7

    goto :goto_300

    :cond_2fa
    const/16 v21, 0x0

    goto :goto_300

    :catchall_2fd
    move-exception v0

    goto/16 :goto_455

    :goto_300
    if-eqz v1, :cond_30c

    invoke-virtual {v1}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getLicenseExpiresAt()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_309

    goto :goto_30c

    :cond_309
    :goto_309
    move-object/from16 v22, v1

    goto :goto_30f

    :cond_30c
    :goto_30c
    const-string v1, ""

    goto :goto_309

    :goto_30f
    move-object/from16 v16, v2

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    invoke-direct/range {v16 .. v22}, Lstudio/guild/preview/SecureSessionStore$SessionState;-><init>(Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;)V

    invoke-virtual {v2}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getDeviceId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getToken()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getExpiresAtMs()J

    move-result-wide v7

    invoke-virtual {v2}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getLicenseActive()Z

    move-result v9

    invoke-virtual {v2}, Lstudio/guild/preview/SecureSessionStore$SessionState;->getLicenseExpiresAt()Ljava/lang/String;

    move-result-object v10

    move-object v4, v3

    invoke-static/range {v4 .. v10}, Lstudio/guild/preview/SecureSessionStore;->saveSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;)V

    const/4 v9, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x4

    move-object v4, v0

    move-object v5, v3

    move-object v6, v2

    invoke-static/range {v4 .. v9}, Lstudio/guild/preview/SecureRuntime;->syncSignedConfigInternal$default(Lstudio/guild/preview/SecureRuntime;Landroid/content/Context;Lstudio/guild/preview/SecureSessionStore$SessionState;ZILjava/lang/Object;)V

    const-string v0, "policy"

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_348

    const-string v1, "minAppVersionCode"

    invoke-virtual {v0, v1, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    goto :goto_34e

    :cond_348
    invoke-static {v3}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object v1

    iget v1, v1, Lo/l4;->c:I

    :goto_34e
    if-eqz v0, :cond_35c

    const-string v4, "updateRedirectUrl"

    invoke-static {v3}, Lstudio/guild/preview/SecureRuntime;->updateRedirectUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_360

    :cond_35c
    invoke-static {v3}, Lstudio/guild/preview/SecureRuntime;->updateRedirectUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    :cond_360
    if-eqz v0, :cond_36c

    const-string v5, "getKeyUrl"

    const-string v6, ""

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_36e

    :cond_36c
    const-string v0, ""

    :cond_36e
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v5, v4, v0}, Lo/a1;->a(Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V

    if-ge v15, v1, :cond_384

    new-instance v0, Lo/a6;

    invoke-static {v3}, Lo/a1;->j(Landroid/content/Context;)Lo/l4;

    move-result-object v2

    iget-boolean v2, v2, Lo/l4;->e:Z

    invoke-direct {v0, v1, v4, v2}, Lo/a6;-><init>(ILjava/lang/String;Z)V
    :try_end_382
    .catchall {:try_start_1e7 .. :try_end_382} :catchall_2fd

    monitor-exit v11

    return-object v0

    :cond_384
    :try_start_384
    new-instance v0, Lstudio/guild/preview/a;

    invoke-direct {v0, v2}, Lstudio/guild/preview/a;-><init>(Lstudio/guild/preview/SecureSessionStore$SessionState;)V

    goto/16 :goto_465

    :cond_38b
    if-eqz v12, :cond_397

    const-string v0, "error"

    const-string v1, "attest_failed"

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_399

    :cond_397
    const-string v0, "attest_failed"

    :cond_399
    if-eqz v12, :cond_3a3

    const-string v1, "reason"

    invoke-virtual {v12, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3b1

    :cond_3a3
    iget v1, v4, Lo/r5;->a:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_3b1
    if-eqz v12, :cond_3bd

    const-string v2, "banned"

    const/4 v5, 0x0

    invoke-virtual {v12, v2, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-ne v2, v7, :cond_3bd

    goto :goto_3c5

    :cond_3bd
    const-string v2, "device_banned"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3d2

    :goto_3c5
    invoke-static {v3}, Lstudio/guild/preview/SecureSessionStore;->clearSession(Landroid/content/Context;)V

    invoke-static {v3, v1}, Lstudio/guild/preview/SecureSessionStore;->saveBanMarker(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v0, Lo/x5;

    invoke-direct {v0, v1}, Lo/x5;-><init>(Ljava/lang/String;)V
    :try_end_3d0
    .catchall {:try_start_384 .. :try_end_3d0} :catchall_2fd

    monitor-exit v11

    return-object v0

    :cond_3d2
    :try_start_3d2
    iget v2, v4, Lo/r5;->a:I

    const/16 v4, 0x1aa

    if-eq v2, v4, :cond_3f1

    const-string v2, "update_required"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3f1

    const-string v2, "app_expired"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3e9

    goto :goto_3f1

    :cond_3e9
    new-instance v2, Lo/y5;

    invoke-direct {v2, v1, v0}, Lo/y5;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_465

    :cond_3f1
    :goto_3f1
    new-instance v1, Lo/a6;

    if-eqz v12, :cond_3fb

    const-string v2, "minAppVersionCode"

    invoke-virtual {v12, v2, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    :cond_3fb
    if-eqz v12, :cond_409

    const-string v2, "updateUrl"

    invoke-static {v3}, Lstudio/guild/preview/SecureRuntime;->updateRedirectUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_40d

    :cond_409
    invoke-static {v3}, Lstudio/guild/preview/SecureRuntime;->updateRedirectUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    :cond_40d
    const-string v3, "app_expired"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-direct {v1, v13, v2, v0}, Lo/a6;-><init>(ILjava/lang/String;Z)V
    :try_end_416
    .catchall {:try_start_3d2 .. :try_end_416} :catchall_2fd

    monitor-exit v11

    return-object v1

    :cond_418
    :goto_418
    :try_start_418
    new-instance v0, Lo/y5;

    if-eqz v5, :cond_439

    const-string v1, "message"

    iget v2, v4, Lo/r5;->a:I

    new-instance v3, Ljava/lang/StringBuilder;

    move-object/from16 v6, v16

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_44e

    :cond_439
    iget v1, v4, Lo/r5;->a:I

    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v3, v18

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_44e
    const-string v2, ""

    invoke-direct {v0, v1, v2}, Lo/y5;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_453
    .catchall {:try_start_418 .. :try_end_453} :catchall_2fd

    monitor-exit v11

    return-object v0

    :goto_455
    :try_start_455
    new-instance v1, Lo/y5;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_45f

    const-string v0, "Attestation failed"

    :cond_45f
    const-string v2, ""

    invoke-direct {v1, v0, v2}, Lo/y5;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_464
    .catchall {:try_start_455 .. :try_end_464} :catchall_5c

    move-object v0, v1

    :goto_465
    monitor-exit v11

    return-object v0

    :goto_467
    monitor-exit v11

    throw v0
.end method

.method public final baseUrl()Ljava/lang/String;
    .registers 11

    const/4 v0, -0x1

    invoke-static {}, Lstudio/guild/preview/SecureRuntime;->nativeGetBootstrapUrl()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [C

    const/16 v4, 0x2f

    const/4 v5, 0x0

    aput-char v4, v3, v5

    const-string v4, "<this>"

    invoke-static {v4, v1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v0

    if-ltz v4, :cond_37

    :goto_19
    add-int/lit8 v6, v4, -0x1

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v7

    move v8, v5

    :goto_20
    if-ge v8, v2, :cond_29

    aget-char v9, v3, v8

    if-ne v7, v9, :cond_27

    goto :goto_2a

    :cond_27
    add-int/2addr v8, v2

    goto :goto_20

    :cond_29
    move v8, v0

    :goto_2a
    if-ltz v8, :cond_31

    if-gez v6, :cond_2f

    goto :goto_37

    :cond_2f
    move v4, v6

    goto :goto_19

    :cond_31
    add-int/2addr v4, v2

    invoke-virtual {v1, v5, v4}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_39

    :cond_37
    :goto_37
    const-string v0, ""

    :goto_39
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final call(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 5

    const-string v0, "ctx"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "action"

    invoke-static {v0, p2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "params"

    invoke-static {v0, p3}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_16

    goto :goto_17

    :cond_16
    move-object p1, v0

    :goto_17
    invoke-static {p1}, Lstudio/guild/preview/SecureRuntime;->checkIntegrity(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_37

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string p2, "ok"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "error"

    const-string p3, "Security check failed"

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "put(...)"

    invoke-static {p2, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p1

    :cond_37
    sget-object v0, Lstudio/guild/preview/SecureRuntime;->bootedReleaseId:Ljava/lang/String;

    invoke-static {v0}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_43

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lstudio/guild/preview/SecureRuntime;->ensureBooted(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    :cond_43
    invoke-static {}, Lcom/chaquo/python/Python;->isStarted()Z

    move-result v0

    if-nez v0, :cond_51

    new-instance v0, Lcom/chaquo/python/android/AndroidPlatform;

    invoke-direct {v0, p1}, Lcom/chaquo/python/android/AndroidPlatform;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/chaquo/python/Python;->start(Lcom/chaquo/python/Python$Platform;)V

    :cond_51
    invoke-static {}, Lcom/chaquo/python/Python;->getInstance()Lcom/chaquo/python/Python;

    move-result-object p1

    const-string v0, "loader"

    invoke-virtual {p1, v0}, Lcom/chaquo/python/Python;->getModule(Ljava/lang/String;)Lcom/chaquo/python/PyObject;

    move-result-object p1

    invoke-virtual {p3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "call_api"

    invoke-virtual {p1, p3, p2}, Lcom/chaquo/python/PyObject;->callAttr(Ljava/lang/String;[Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chaquo/python/PyObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "toString(...)"

    invoke-static {p2, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object p2
.end method

.method public final checkAppStatusDirect(Landroid/content/Context;)Lo/f5;
    .registers 24

    move-object/from16 v8, p0

    const-string v0, "redirectUrl"

    const-string v9, "isExpired"

    const-string v10, "Key server status unavailable (HTTP "

    const-string v1, "ctx"

    move-object/from16 v2, p1

    invoke-static {v1, v2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_17

    move-object v11, v2

    goto :goto_18

    :cond_17
    move-object v11, v1

    :goto_18
    invoke-static {v11}, Lstudio/guild/preview/SecureRuntime;->checkIntegrity(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2c

    new-instance v0, Lo/e5;

    sget v1, Lstudio/guild/preview/SecureRuntime;->lastTamperMask:I

    sget v2, Lstudio/guild/preview/SecureRuntime;->lastTamperMask:I

    invoke-virtual {v8, v2}, Lstudio/guild/preview/SecureRuntime;->describeTamperMask(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lo/e5;-><init>(ILjava/lang/String;)V

    return-object v0

    :cond_2c
    const/4 v1, 0x1

    invoke-static {v11, v1}, Lstudio/guild/preview/NativeVault;->readKeyServerConfig(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_49

    new-instance v0, Lo/e5;

    const/16 v1, 0x20

    const-string v2, "native_vault_tampered"

    invoke-direct {v0, v1, v2}, Lo/e5;-><init>(ILjava/lang/String;)V

    return-object v0

    :cond_49
    :try_start_49
    const-string v2, "GET"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xc

    const/4 v7, 0x0

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v7}, Lstudio/guild/preview/SecureRuntime;->directKeyServerRequest$default(Lstudio/guild/preview/SecureRuntime;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ILjava/lang/Object;)Lo/r5;

    move-result-object v1

    invoke-virtual {v1}, Lo/r5;->a()Lorg/json/JSONObject;

    move-result-object v2

    iget v3, v1, Lo/r5;->a:I

    const/16 v4, 0xc8

    if-gt v4, v3, :cond_ef

    const/16 v4, 0x12c

    if-ge v3, v4, :cond_ef

    if-eqz v2, :cond_ef

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_79

    const-string v3, "status"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_79

    goto/16 :goto_ef

    :catchall_76
    move-exception v0

    goto/16 :goto_108

    :cond_79
    const-string v1, ""

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "optString(...)"

    invoke-static {v3, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v1}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_96

    invoke-static {v11}, Lstudio/guild/preview/SecureRuntime;->updateRedirectUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    :cond_96
    const/4 v3, 0x0

    invoke-virtual {v2, v9, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-static {v0, v1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lo/a1;->c()Lo/l4;

    move-result-object v12

    invoke-static {v1}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "http://"

    invoke-static {v0, v3}, Lo/m6;->v(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_bc

    const-string v3, "https://"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_bb

    goto :goto_bc

    :cond_bb
    const/4 v0, 0x0

    :cond_bc
    :goto_bc
    if-nez v0, :cond_c0

    iget-object v0, v12, Lo/l4;->f:Ljava/lang/String;

    :cond_c0
    move-object v15, v0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const v21, 0xffcf

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move v14, v2

    invoke-static/range {v12 .. v21}, Lo/l4;->a(Lo/l4;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lo/l4;

    move-result-object v0

    sput-object v0, Lo/a1;->b:Lo/l4;

    invoke-virtual {v8, v11}, Lstudio/guild/preview/SecureRuntime;->getAppVersionCode(Landroid/content/Context;)I

    move-result v0

    invoke-static {v11}, Lstudio/guild/preview/SecureRuntime;->minAppVersionCode(Landroid/content/Context;)I

    move-result v3

    if-nez v2, :cond_e9

    if-ge v0, v3, :cond_e3

    goto :goto_e9

    :cond_e3
    new-instance v0, Lo/d5;

    invoke-direct {v0, v1}, Lo/d5;-><init>(Ljava/lang/String;)V

    goto :goto_116

    :cond_e9
    :goto_e9
    new-instance v0, Lo/b5;

    invoke-direct {v0, v3, v1, v2}, Lo/b5;-><init>(ILjava/lang/String;Z)V

    goto :goto_116

    :cond_ef
    :goto_ef
    new-instance v0, Lo/c5;

    iget v1, v1, Lo/r5;->a:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lo/c5;-><init>(Ljava/lang/String;)V
    :try_end_107
    .catchall {:try_start_49 .. :try_end_107} :catchall_76

    return-object v0

    :goto_108
    new-instance v1, Lo/c5;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_112

    const-string v0, "App status network error"

    :cond_112
    invoke-direct {v1, v0}, Lo/c5;-><init>(Ljava/lang/String;)V

    move-object v0, v1

    :goto_116
    return-object v0
.end method

.method public final describeTamperMask(I)Ljava/lang/String;
    .registers 8

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    and-int/lit8 v1, p1, 0x1

    if-eqz v1, :cond_e

    const-string v1, "debugger_or_tracer"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_e
    and-int/lit8 v1, p1, 0x2

    if-eqz v1, :cond_17

    const-string v1, "hook_framework_or_frida"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_17
    and-int/lit8 v1, p1, 0x4

    if-eqz v1, :cond_20

    const-string v1, "package_mismatch"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_20
    and-int/lit8 v1, p1, 0x8

    if-eqz v1, :cond_29

    const-string v1, "signature_mismatch"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_29
    and-int/lit8 v1, p1, 0x10

    if-eqz v1, :cond_32

    const-string v1, "debuggable_flag"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_32
    and-int/lit8 p1, p1, 0x20

    if-eqz p1, :cond_3b

    const-string p1, "native_prologue_hook"

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3b
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_44

    const-string p1, "integrity_clean"

    goto :goto_4f

    :cond_44
    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v1, ","

    const/4 v2, 0x0

    const/16 v5, 0x3e

    invoke-static/range {v0 .. v5}, Lo/l;->w(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;I)Ljava/lang/String;

    move-result-object p1

    :goto_4f
    return-object p1
.end method

.method public final ensureBooted(Landroid/content/Context;Z)Lo/m5;
    .registers 20

    const-string v0, "HTTP "

    const-string v1, "HTTP "

    const-string v2, "ctx"

    move-object/from16 v3, p1

    invoke-static {v2, v3}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 1
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    if-nez v2, :cond_12

    move-object v2, v3

    .line 2
    :cond_12
    sget-object v9, Lstudio/guild/preview/SecureRuntime;->lock:Ljava/lang/Object;

    monitor-enter v9

    .line 3
    :try_start_15
    invoke-static {v2}, Lstudio/guild/preview/SecureRuntime;->checkIntegrity(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_2f

    .line 4
    new-instance v0, Lo/k5;

    sget v1, Lstudio/guild/preview/SecureRuntime;->lastTamperMask:I

    sget-object v2, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    sget v3, Lstudio/guild/preview/SecureRuntime;->lastTamperMask:I

    invoke-virtual {v2, v3}, Lstudio/guild/preview/SecureRuntime;->describeTamperMask(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lo/k5;-><init>(ILjava/lang/String;)V
    :try_end_2a
    .catchall {:try_start_15 .. :try_end_2a} :catchall_2c

    monitor-exit v9

    return-object v0

    :catchall_2c
    move-exception v0

    goto/16 :goto_381

    .line 5
    :cond_2f
    :try_start_2f
    invoke-static {v2}, Lstudio/guild/preview/SecureSessionStore;->loadSessionKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_42

    .line 6
    new-instance v0, Lo/i5;

    const-string v1, "Active license required"

    invoke-direct {v0, v1}, Lo/i5;-><init>(Ljava/lang/String;)V
    :try_end_40
    .catchall {:try_start_2f .. :try_end_40} :catchall_2c

    monitor-exit v9

    return-object v0

    .line 7
    :cond_42
    :try_start_42
    sget-object v15, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-virtual {v15, v2}, Lstudio/guild/preview/SecureRuntime;->checkAppStatusDirect(Landroid/content/Context;)Lo/f5;

    move-result-object v3

    .line 8
    instance-of v4, v3, Lo/e5;

    if-eqz v4, :cond_5c

    new-instance v0, Lo/k5;

    move-object v1, v3

    check-cast v1, Lo/e5;

    .line 9
    iget v1, v1, Lo/e5;->a:I

    .line 10
    check-cast v3, Lo/e5;

    .line 11
    iget-object v2, v3, Lo/e5;->b:Ljava/lang/String;

    .line 12
    invoke-direct {v0, v1, v2}, Lo/k5;-><init>(ILjava/lang/String;)V
    :try_end_5a
    .catchall {:try_start_42 .. :try_end_5a} :catchall_2c

    monitor-exit v9

    return-object v0

    .line 13
    :cond_5c
    :try_start_5c
    instance-of v4, v3, Lo/b5;

    if-eqz v4, :cond_75

    new-instance v0, Lo/l5;

    move-object v1, v3

    check-cast v1, Lo/b5;

    .line 14
    iget v1, v1, Lo/b5;->a:I

    .line 15
    move-object v2, v3

    check-cast v2, Lo/b5;

    .line 16
    iget-object v2, v2, Lo/b5;->b:Ljava/lang/String;

    .line 17
    check-cast v3, Lo/b5;

    .line 18
    iget-boolean v3, v3, Lo/b5;->c:Z

    .line 19
    invoke-direct {v0, v1, v2, v3}, Lo/l5;-><init>(ILjava/lang/String;Z)V
    :try_end_73
    .catchall {:try_start_5c .. :try_end_73} :catchall_2c

    monitor-exit v9

    return-object v0

    .line 20
    :cond_75
    :try_start_75
    instance-of v4, v3, Lo/c5;

    if-eqz v4, :cond_84

    new-instance v0, Lo/h5;

    check-cast v3, Lo/c5;

    .line 21
    iget-object v1, v3, Lo/c5;->a:Ljava/lang/String;

    .line 22
    invoke-direct {v0, v1}, Lo/h5;-><init>(Ljava/lang/String;)V
    :try_end_82
    .catchall {:try_start_75 .. :try_end_82} :catchall_2c

    monitor-exit v9

    return-object v0

    .line 23
    :cond_84
    :try_start_84
    instance-of v3, v3, Lo/d5;

    if-eqz v3, :cond_37b

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x6

    const/4 v8, 0x0

    move-object v3, v15

    move-object v4, v2

    .line 24
    invoke-static/range {v3 .. v8}, Lstudio/guild/preview/SecureRuntime;->attestAndSync$default(Lstudio/guild/preview/SecureRuntime;Landroid/content/Context;ZZILjava/lang/Object;)Lo/b6;

    move-result-object v3

    .line 25
    instance-of v4, v3, Lo/x5;

    if-eqz v4, :cond_a1

    new-instance v0, Lo/g5;

    check-cast v3, Lo/x5;

    .line 26
    iget-object v1, v3, Lo/x5;->a:Ljava/lang/String;

    .line 27
    invoke-direct {v0, v1}, Lo/g5;-><init>(Ljava/lang/String;)V
    :try_end_9f
    .catchall {:try_start_84 .. :try_end_9f} :catchall_2c

    monitor-exit v9

    return-object v0

    .line 28
    :cond_a1
    :try_start_a1
    instance-of v4, v3, Lo/a6;

    if-eqz v4, :cond_ba

    .line 29
    new-instance v0, Lo/l5;

    .line 30
    move-object v1, v3

    check-cast v1, Lo/a6;

    .line 31
    iget v1, v1, Lo/a6;->a:I

    .line 32
    move-object v2, v3

    check-cast v2, Lo/a6;

    .line 33
    iget-object v2, v2, Lo/a6;->b:Ljava/lang/String;

    .line 34
    check-cast v3, Lo/a6;

    .line 35
    iget-boolean v3, v3, Lo/a6;->c:Z

    .line 36
    invoke-direct {v0, v1, v2, v3}, Lo/l5;-><init>(ILjava/lang/String;Z)V
    :try_end_b8
    .catchall {:try_start_a1 .. :try_end_b8} :catchall_2c

    monitor-exit v9

    return-object v0

    .line 37
    :cond_ba
    :try_start_ba
    instance-of v4, v3, Lo/z5;

    if-eqz v4, :cond_ce

    .line 38
    new-instance v0, Lo/k5;

    move-object v1, v3

    check-cast v1, Lo/z5;

    .line 39
    iget v1, v1, Lo/z5;->a:I

    .line 40
    check-cast v3, Lo/z5;

    .line 41
    iget-object v2, v3, Lo/z5;->b:Ljava/lang/String;

    .line 42
    invoke-direct {v0, v1, v2}, Lo/k5;-><init>(ILjava/lang/String;)V
    :try_end_cc
    .catchall {:try_start_ba .. :try_end_cc} :catchall_2c

    monitor-exit v9

    return-object v0

    .line 43
    :cond_ce
    :try_start_ce
    instance-of v4, v3, Lo/y5;

    if-eqz v4, :cond_dd

    .line 44
    new-instance v0, Lo/h5;

    check-cast v3, Lo/y5;

    .line 45
    iget-object v1, v3, Lo/y5;->a:Ljava/lang/String;

    .line 46
    invoke-direct {v0, v1}, Lo/h5;-><init>(Ljava/lang/String;)V
    :try_end_db
    .catchall {:try_start_ce .. :try_end_db} :catchall_2c

    monitor-exit v9

    return-object v0

    .line 47
    :cond_dd
    :try_start_dd
    const-string v4, "null cannot be cast to non-null type studio.guild.preview.SecureRuntime.SessionOutcome.Active"

    invoke-static {v4, v3}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v3, Lstudio/guild/preview/a;

    .line 48
    iget-object v8, v3, Lstudio/guild/preview/a;->a:Lstudio/guild/preview/SecureSessionStore$SessionState;
    :try_end_e6
    .catchall {:try_start_dd .. :try_end_e6} :catchall_2c

    .line 49
    :try_start_e6
    const-string v12, "GET"

    const-string v13, "/api/v2/release/active"

    const/16 v16, 0x0

    const/4 v14, 0x0

    const/16 v3, 0x8

    move-object v10, v15

    move-object v11, v8

    move-object v7, v15

    move v15, v3

    invoke-static/range {v10 .. v16}, Lstudio/guild/preview/SecureRuntime;->signedHttpRequest$default(Lstudio/guild/preview/SecureRuntime;Lstudio/guild/preview/SecureSessionStore$SessionState;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)Lo/r5;

    move-result-object v10

    .line 50
    iget v3, v10, Lo/r5;->a:I

    const/16 v4, 0x191

    if-ne v3, v4, :cond_138

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v11, 0x4

    const/4 v12, 0x0

    move-object v3, v7

    move-object v4, v2

    move-object v15, v7

    move v7, v11

    move-object v11, v8

    move-object v8, v12

    .line 51
    invoke-static/range {v3 .. v8}, Lstudio/guild/preview/SecureRuntime;->attestAndSync$default(Lstudio/guild/preview/SecureRuntime;Landroid/content/Context;ZZILjava/lang/Object;)Lo/b6;

    move-result-object v3

    .line 52
    instance-of v4, v3, Lstudio/guild/preview/a;

    if-eqz v4, :cond_128

    .line 53
    check-cast v3, Lstudio/guild/preview/a;

    .line 54
    iget-object v8, v3, Lstudio/guild/preview/a;->a:Lstudio/guild/preview/SecureSessionStore$SessionState;

    .line 55
    const-string v12, "GET"

    const-string v13, "/api/v2/release/active"

    const/16 v16, 0x0

    const/4 v14, 0x0

    const/16 v3, 0x8

    move-object v10, v15

    move-object v11, v8

    move-object v4, v15

    move v15, v3

    invoke-static/range {v10 .. v16}, Lstudio/guild/preview/SecureRuntime;->signedHttpRequest$default(Lstudio/guild/preview/SecureRuntime;Lstudio/guild/preview/SecureSessionStore$SessionState;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)Lo/r5;

    move-result-object v10

    goto :goto_13b

    :catchall_125
    move-exception v0

    goto/16 :goto_36c

    :cond_128
    move-object v4, v15

    .line 56
    instance-of v5, v3, Lo/x5;

    if-eqz v5, :cond_13a

    .line 57
    new-instance v0, Lo/g5;

    check-cast v3, Lo/x5;

    .line 58
    iget-object v1, v3, Lo/x5;->a:Ljava/lang/String;

    .line 59
    invoke-direct {v0, v1}, Lo/g5;-><init>(Ljava/lang/String;)V
    :try_end_136
    .catchall {:try_start_e6 .. :try_end_136} :catchall_125

    monitor-exit v9

    return-object v0

    :cond_138
    move-object v4, v7

    move-object v11, v8

    :cond_13a
    move-object v8, v11

    .line 60
    :goto_13b
    :try_start_13b
    invoke-virtual {v10}, Lo/r5;->a()Lorg/json/JSONObject;

    move-result-object v3

    .line 61
    iget v5, v10, Lo/r5;->a:I

    const/16 v6, 0xc8

    const/4 v7, 0x0

    if-ne v5, v6, :cond_2ed

    if-eqz v3, :cond_2ed

    .line 62
    const-string v5, "ok"

    invoke-virtual {v3, v5, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_152

    goto/16 :goto_2ed

    .line 63
    :cond_152
    const-string v0, "release"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 64
    const-string v3, "id"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez p2, :cond_16f

    .line 65
    sget-object v3, Lstudio/guild/preview/SecureRuntime;->bootedReleaseId:Ljava/lang/String;

    invoke-static {v3, v0}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16f

    .line 66
    new-instance v1, Lo/j5;

    invoke-direct {v1, v0}, Lo/j5;-><init>(Ljava/lang/String;)V
    :try_end_16d
    .catchall {:try_start_13b .. :try_end_16d} :catchall_125

    monitor-exit v9

    return-object v1

    .line 67
    :cond_16f
    :try_start_16f
    const-string v3, "POST"

    .line 68
    const-string v5, "/api/v2/release/package"

    .line 69
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    const-string v11, "releaseId"

    invoke-virtual {v10, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 70
    invoke-direct {v4, v8, v3, v5, v10}, Lstudio/guild/preview/SecureRuntime;->signedHttpRequest(Lstudio/guild/preview/SecureSessionStore$SessionState;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lo/r5;

    move-result-object v3

    .line 71
    invoke-virtual {v3}, Lo/r5;->a()Lorg/json/JSONObject;

    move-result-object v5

    .line 72
    iget v8, v3, Lo/r5;->a:I

    if-ne v8, v6, :cond_2ac

    if-eqz v5, :cond_2ac

    .line 73
    const-string v6, "ok"

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_195

    goto/16 :goto_2ac

    .line 74
    :cond_195
    const-string v1, "manifestJson"

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 75
    const-string v3, "manifestSig"

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 76
    invoke-static {v1}, Lo/a1;->d(Ljava/lang/Object;)V

    .line 77
    invoke-static {v3}, Lo/a1;->d(Ljava/lang/Object;)V

    .line 78
    invoke-static {}, Lstudio/guild/preview/SecureRuntime;->nativeGetManifestPubKey()Ljava/lang/String;

    move-result-object v12

    .line 79
    const-string v6, "wrappedDek"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v6, "getString(...)"

    invoke-static {v6, v13}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    .line 80
    const-string v6, "packageBase64"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v5, "getString(...)"

    invoke-static {v5, v14}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    .line 81
    invoke-virtual {v4, v2}, Lstudio/guild/preview/SecureRuntime;->getAppVersionCode(Landroid/content/Context;)I

    move-result v15

    move-object v10, v1

    move-object v11, v3

    .line 82
    invoke-static/range {v10 .. v15}, Lo/a1;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lo/s4;

    move-result-object v4

    .line 83
    invoke-static {}, Lcom/chaquo/python/Python;->isStarted()Z

    move-result v5

    if-nez v5, :cond_1d9

    .line 84
    new-instance v5, Lcom/chaquo/python/android/AndroidPlatform;

    invoke-direct {v5, v2}, Lcom/chaquo/python/android/AndroidPlatform;-><init>(Landroid/content/Context;)V

    invoke-static {v5}, Lcom/chaquo/python/Python;->start(Lcom/chaquo/python/Python$Platform;)V

    .line 85
    :cond_1d9
    invoke-static {}, Lcom/chaquo/python/Python;->getInstance()Lcom/chaquo/python/Python;

    move-result-object v5

    const-string v6, "loader"

    invoke-virtual {v5, v6}, Lcom/chaquo/python/Python;->getModule(Ljava/lang/String;)Lcom/chaquo/python/PyObject;

    move-result-object v5

    const-string v6, "getModule(...)"

    invoke-static {v6, v5}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    .line 86
    const-string v6, "boot_from_memory"

    .line 87
    iget-object v4, v4, Lo/s4;->c:[B

    .line 88
    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    .line 89
    filled-new-array {v4, v8, v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 90
    invoke-virtual {v5, v6, v1}, Lcom/chaquo/python/PyObject;->callAttr(Ljava/lang/String;[Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    move-result-object v1

    .line 91
    invoke-virtual {v1}, Lcom/chaquo/python/PyObject;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "toString(...)"

    invoke-static {v3, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    .line 92
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 93
    const-string v1, "ok"

    invoke-virtual {v3, v1, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_226

    .line 94
    new-instance v0, Lo/h5;

    const-string v1, "error"

    const-string v2, "Python RAM boot failed"

    invoke-virtual {v3, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "optString(...)"

    invoke-static {v2, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-direct {v0, v1}, Lo/h5;-><init>(Ljava/lang/String;)V
    :try_end_224
    .catchall {:try_start_16f .. :try_end_224} :catchall_125

    monitor-exit v9

    return-object v0

    .line 95
    :cond_226
    :try_start_226
    const-string v1, "call_api"

    .line 96
    const-string v3, "verify_action_access"

    .line 97
    const-string v4, "{\"action\":\"boot_init\"}"

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    .line 98
    invoke-virtual {v5, v1, v3}, Lcom/chaquo/python/PyObject;->callAttr(Ljava/lang/String;[Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    move-result-object v1

    .line 99
    invoke-virtual {v1}, Lcom/chaquo/python/PyObject;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "toString(...)"

    invoke-static {v3, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_23d
    .catchall {:try_start_226 .. :try_end_23d} :catchall_125

    .line 100
    :try_start_23d
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_242
    .catchall {:try_start_23d .. :try_end_242} :catchall_243

    goto :goto_248

    :catchall_243
    :try_start_243
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 101
    :goto_248
    const-string v1, "ok"

    invoke-virtual {v3, v1, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_2a0

    .line 102
    const-string v0, "version_expired"

    invoke-virtual {v3, v0, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_273

    .line 103
    new-instance v0, Lo/l5;

    .line 104
    invoke-static {v2}, Lstudio/guild/preview/SecureRuntime;->minAppVersionCode(Landroid/content/Context;)I

    move-result v1

    .line 105
    const-string v4, "update_redirect_url"

    invoke-static {v2}, Lstudio/guild/preview/SecureRuntime;->updateRedirectUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "optString(...)"

    invoke-static {v3, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v3, 0x1

    .line 106
    invoke-direct {v0, v1, v2, v3}, Lo/l5;-><init>(ILjava/lang/String;Z)V
    :try_end_271
    .catchall {:try_start_243 .. :try_end_271} :catchall_125

    monitor-exit v9

    return-object v0

    .line 107
    :cond_273
    :try_start_273
    const-string v0, "auth_error"

    const-string v1, "error"

    const-string v4, "Python verification failed"

    invoke-virtual {v3, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 108
    const-string v1, "key_revoked"

    invoke-virtual {v3, v1, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_296

    .line 109
    invoke-static {v2}, Lstudio/guild/preview/SecureSessionStore;->clearSessionKey(Landroid/content/Context;)V

    .line 110
    new-instance v1, Lo/i5;

    invoke-static {v0}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-direct {v1, v0}, Lo/i5;-><init>(Ljava/lang/String;)V
    :try_end_294
    .catchall {:try_start_273 .. :try_end_294} :catchall_125

    monitor-exit v9

    return-object v1

    .line 111
    :cond_296
    :try_start_296
    new-instance v1, Lo/h5;

    invoke-static {v0}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-direct {v1, v0}, Lo/h5;-><init>(Ljava/lang/String;)V
    :try_end_29e
    .catchall {:try_start_296 .. :try_end_29e} :catchall_125

    monitor-exit v9

    return-object v1

    .line 112
    :cond_2a0
    :try_start_2a0
    sput-object v0, Lstudio/guild/preview/SecureRuntime;->bootedReleaseId:Ljava/lang/String;

    .line 113
    new-instance v1, Lo/j5;

    invoke-static {v0}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-direct {v1, v0}, Lo/j5;-><init>(Ljava/lang/String;)V

    goto/16 :goto_379

    :cond_2ac
    :goto_2ac
    if-eqz v5, :cond_2b8

    .line 114
    const-string v0, "error"

    const-string v4, "package_fetch_failed"

    invoke-virtual {v5, v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2c6

    .line 115
    :cond_2b8
    iget v0, v3, Lo/r5;->a:I

    .line 116
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 117
    :cond_2c6
    const-string v1, "device_banned"

    invoke-static {v0, v1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e6

    if-eqz v5, :cond_2da

    .line 118
    const-string v0, "reason"

    const-string v1, "Banned"

    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2dc

    :cond_2da
    const-string v0, "Banned"

    .line 119
    :cond_2dc
    invoke-static {v2, v0}, Lstudio/guild/preview/SecureSessionStore;->saveBanMarker(Landroid/content/Context;Ljava/lang/String;)V

    .line 120
    new-instance v1, Lo/g5;

    invoke-direct {v1, v0}, Lo/g5;-><init>(Ljava/lang/String;)V
    :try_end_2e4
    .catchall {:try_start_2a0 .. :try_end_2e4} :catchall_125

    monitor-exit v9

    return-object v1

    .line 121
    :cond_2e6
    :try_start_2e6
    new-instance v1, Lo/h5;

    invoke-direct {v1, v0}, Lo/h5;-><init>(Ljava/lang/String;)V
    :try_end_2eb
    .catchall {:try_start_2e6 .. :try_end_2eb} :catchall_125

    monitor-exit v9

    return-object v1

    :cond_2ed
    :goto_2ed
    if-eqz v3, :cond_2f9

    .line 122
    :try_start_2ef
    const-string v1, "error"

    const-string v4, "release_error"

    invoke-virtual {v3, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_307

    .line 123
    :cond_2f9
    iget v1, v10, Lo/r5;->a:I

    .line 124
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 125
    :cond_307
    const-string v0, "device_banned"

    invoke-static {v1, v0}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_327

    if-eqz v3, :cond_31b

    .line 126
    const-string v0, "reason"

    const-string v1, "Banned"

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_31d

    :cond_31b
    const-string v0, "Banned"

    .line 127
    :cond_31d
    invoke-static {v2, v0}, Lstudio/guild/preview/SecureSessionStore;->saveBanMarker(Landroid/content/Context;Ljava/lang/String;)V

    .line 128
    new-instance v1, Lo/g5;

    invoke-direct {v1, v0}, Lo/g5;-><init>(Ljava/lang/String;)V
    :try_end_325
    .catchall {:try_start_2ef .. :try_end_325} :catchall_125

    monitor-exit v9

    return-object v1

    .line 129
    :cond_327
    :try_start_327
    iget v0, v10, Lo/r5;->a:I

    const/16 v4, 0x1aa

    if-eq v0, v4, :cond_349

    .line 130
    const-string v0, "update_required"

    invoke-static {v1, v0}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_336

    goto :goto_349

    .line 131
    :cond_336
    new-instance v0, Lo/h5;

    if-eqz v3, :cond_344

    const-string v2, "reason"

    invoke-virtual {v3, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_343

    goto :goto_344

    :cond_343
    move-object v1, v2

    :cond_344
    :goto_344
    invoke-direct {v0, v1}, Lo/h5;-><init>(Ljava/lang/String;)V
    :try_end_347
    .catchall {:try_start_327 .. :try_end_347} :catchall_125

    monitor-exit v9

    return-object v0

    .line 132
    :cond_349
    :goto_349
    :try_start_349
    new-instance v0, Lo/l5;

    const/16 v1, 0x8

    if-eqz v3, :cond_355

    .line 133
    const-string v4, "minAppVersionCode"

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    :cond_355
    if-eqz v3, :cond_363

    .line 134
    const-string v4, "updateUrl"

    invoke-static {v2}, Lstudio/guild/preview/SecureRuntime;->updateRedirectUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_367

    :cond_363
    invoke-static {v2}, Lstudio/guild/preview/SecureRuntime;->updateRedirectUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 135
    :cond_367
    invoke-direct {v0, v1, v3, v7}, Lo/l5;-><init>(ILjava/lang/String;Z)V
    :try_end_36a
    .catchall {:try_start_349 .. :try_end_36a} :catchall_125

    monitor-exit v9

    return-object v0

    .line 136
    :goto_36c
    :try_start_36c
    new-instance v1, Lo/h5;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_376

    const-string v0, "Boot error"

    :cond_376
    invoke-direct {v1, v0}, Lo/h5;-><init>(Ljava/lang/String;)V
    :try_end_379
    .catchall {:try_start_36c .. :try_end_379} :catchall_2c

    .line 137
    :goto_379
    monitor-exit v9

    return-object v1

    .line 138
    :cond_37b
    :try_start_37b
    new-instance v0, Lo/i4;

    .line 139
    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    .line 140
    throw v0
    :try_end_381
    .catchall {:try_start_37b .. :try_end_381} :catchall_2c

    .line 141
    :goto_381
    monitor-exit v9

    throw v0
.end method

.method public final ensureBooted(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lo/q6;",
            ">;)V"
        }
    .end annotation

    const-string v0, "ctx"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz p2, :cond_c

    .line 142
    const-string v0, "PREPARING"

    invoke-interface {p2, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c
    const/4 v0, 0x0

    .line 143
    sput-object v0, Lstudio/guild/preview/SecureRuntime;->lastError:Ljava/lang/String;

    .line 144
    sput-object v0, Lstudio/guild/preview/SecureRuntime;->lastBootDetail:Ljava/lang/String;

    .line 145
    sput-object v0, Lstudio/guild/preview/SecureRuntime;->lastDependencyErrors:Lorg/json/JSONArray;

    if-eqz p2, :cond_1a

    .line 146
    const-string v1, "VALIDATING"

    invoke-interface {p2, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1a
    const/4 v1, 0x0

    .line 147
    invoke-virtual {p0, p1, v1}, Lstudio/guild/preview/SecureRuntime;->ensureBooted(Landroid/content/Context;Z)Lo/m5;

    move-result-object p1

    .line 148
    instance-of v1, p1, Lo/j5;

    if-eqz v1, :cond_33

    if-eqz p2, :cond_2a

    .line 149
    const-string v1, "DEPENDENCIES"

    invoke-interface {p2, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    :cond_2a
    sput-object v0, Lstudio/guild/preview/SecureRuntime;->lastError:Ljava/lang/String;

    .line 151
    check-cast p1, Lo/j5;

    .line 152
    iget-object p1, p1, Lo/j5;->a:Ljava/lang/String;

    .line 153
    sput-object p1, Lstudio/guild/preview/SecureRuntime;->lastBootDetail:Ljava/lang/String;

    return-void

    .line 154
    :cond_33
    instance-of p2, p1, Lo/i5;

    if-nez p2, :cond_ce

    .line 155
    instance-of p2, p1, Lo/g5;

    if-nez p2, :cond_ae

    .line 156
    instance-of p2, p1, Lo/l5;

    const-string v0, ")"

    if-eqz p2, :cond_6b

    .line 157
    check-cast p1, Lo/l5;

    .line 158
    iget-boolean p2, p1, Lo/l5;->c:Z

    if-eqz p2, :cond_4a

    .line 159
    const-string p2, "App version expired"

    goto :goto_5d

    .line 160
    :cond_4a
    iget p2, p1, Lo/l5;->a:I

    .line 161
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Update required (min v"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_5d
    sput-object p2, Lstudio/guild/preview/SecureRuntime;->lastError:Ljava/lang/String;

    .line 162
    iget-object p1, p1, Lo/l5;->b:Ljava/lang/String;

    .line 163
    sput-object p1, Lstudio/guild/preview/SecureRuntime;->lastBootDetail:Ljava/lang/String;

    .line 164
    new-instance p1, Ljava/lang/IllegalStateException;

    sget-object p2, Lstudio/guild/preview/SecureRuntime;->lastError:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 165
    :cond_6b
    instance-of p2, p1, Lo/k5;

    if-nez p2, :cond_8b

    .line 166
    instance-of p2, p1, Lo/h5;

    if-eqz p2, :cond_85

    .line 167
    check-cast p1, Lo/h5;

    .line 168
    iget-object p2, p1, Lo/h5;->a:Ljava/lang/String;

    .line 169
    sput-object p2, Lstudio/guild/preview/SecureRuntime;->lastError:Ljava/lang/String;

    .line 170
    iget-object p2, p1, Lo/h5;->a:Ljava/lang/String;

    .line 171
    sput-object p2, Lstudio/guild/preview/SecureRuntime;->lastBootDetail:Ljava/lang/String;

    .line 172
    new-instance p2, Ljava/lang/IllegalStateException;

    .line 173
    iget-object p1, p1, Lo/h5;->a:Ljava/lang/String;

    .line 174
    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 175
    :cond_85
    new-instance p1, Lo/i4;

    .line 176
    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    .line 177
    throw p1

    .line 178
    :cond_8b
    check-cast p1, Lo/k5;

    .line 179
    iget-object p2, p1, Lo/k5;->b:Ljava/lang/String;

    .line 180
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Security violation ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lstudio/guild/preview/SecureRuntime;->lastError:Ljava/lang/String;

    .line 181
    iget-object p1, p1, Lo/k5;->b:Ljava/lang/String;

    .line 182
    sput-object p1, Lstudio/guild/preview/SecureRuntime;->lastBootDetail:Ljava/lang/String;

    .line 183
    new-instance p1, Ljava/lang/SecurityException;

    sget-object p2, Lstudio/guild/preview/SecureRuntime;->lastError:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 184
    :cond_ae
    check-cast p1, Lo/g5;

    .line 185
    iget-object p2, p1, Lo/g5;->a:Ljava/lang/String;

    .line 186
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Device permanently banned: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lstudio/guild/preview/SecureRuntime;->lastError:Ljava/lang/String;

    .line 187
    iget-object p1, p1, Lo/g5;->a:Ljava/lang/String;

    .line 188
    sput-object p1, Lstudio/guild/preview/SecureRuntime;->lastBootDetail:Ljava/lang/String;

    .line 189
    new-instance p1, Ljava/lang/SecurityException;

    sget-object p2, Lstudio/guild/preview/SecureRuntime;->lastError:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 190
    :cond_ce
    check-cast p1, Lo/i5;

    .line 191
    iget-object p2, p1, Lo/i5;->a:Ljava/lang/String;

    .line 192
    sput-object p2, Lstudio/guild/preview/SecureRuntime;->lastError:Ljava/lang/String;

    .line 193
    iget-object p2, p1, Lo/i5;->a:Ljava/lang/String;

    .line 194
    sput-object p2, Lstudio/guild/preview/SecureRuntime;->lastBootDetail:Ljava/lang/String;

    .line 195
    new-instance p2, Ljava/lang/IllegalStateException;

    .line 196
    iget-object p1, p1, Lo/i5;->a:Ljava/lang/String;

    .line 197
    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final getActiveEngineVersion()Ljava/lang/String;
    .registers 2

    sget-object v0, Lstudio/guild/preview/SecureRuntime;->bootedReleaseId:Ljava/lang/String;

    return-object v0
.end method

.method public final getAppVersionCode(Landroid/content/Context;)I
    .registers 5

    const-string v0, "ctx"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    :try_start_5
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1c

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lo/t4;->b()Landroid/content/pm/PackageManager$PackageInfoFlags;

    move-result-object v2

    invoke-static {v1, p1, v2}, Lo/t4;->a(Landroid/content/pm/PackageManager;Ljava/lang/String;Landroid/content/pm/PackageManager$PackageInfoFlags;)Landroid/content/pm/PackageInfo;

    move-result-object p1

    goto :goto_29

    :cond_1c
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    :goto_29
    const/16 v1, 0x1c

    if-lt v0, v1, :cond_33

    invoke-static {p1}, Lo/v0;->a(Landroid/content/pm/PackageInfo;)J

    move-result-wide v0

    long-to-int p1, v0

    goto :goto_38

    :cond_33
    iget p1, p1, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_35
    .catchall {:try_start_5 .. :try_end_35} :catchall_36

    goto :goto_38

    :catchall_36
    const/16 p1, 0x8

    :goto_38
    return p1
.end method

.method public final getLastBootDetail()Ljava/lang/String;
    .registers 2

    sget-object v0, Lstudio/guild/preview/SecureRuntime;->lastBootDetail:Ljava/lang/String;

    return-object v0
.end method

.method public final getLastDependencyErrors()Lorg/json/JSONArray;
    .registers 2

    sget-object v0, Lstudio/guild/preview/SecureRuntime;->lastDependencyErrors:Lorg/json/JSONArray;

    return-object v0
.end method

.method public final getLastError()Ljava/lang/String;
    .registers 2

    sget-object v0, Lstudio/guild/preview/SecureRuntime;->lastError:Ljava/lang/String;

    return-object v0
.end method

.method public final inspectLocalModules(Landroid/content/Context;)Lorg/json/JSONObject;
    .registers 4

    const-string v0, "ctx"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_c

    goto :goto_d

    :cond_c
    move-object p1, v0

    :goto_d
    :try_start_d
    invoke-static {}, Lcom/chaquo/python/Python;->isStarted()Z

    move-result v0

    if-nez v0, :cond_1b

    new-instance v0, Lcom/chaquo/python/android/AndroidPlatform;

    invoke-direct {v0, p1}, Lcom/chaquo/python/android/AndroidPlatform;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/chaquo/python/Python;->start(Lcom/chaquo/python/Python$Platform;)V

    :cond_1b
    invoke-static {}, Lcom/chaquo/python/Python;->getInstance()Lcom/chaquo/python/Python;

    move-result-object p1

    const-string v0, "loader"

    invoke-virtual {p1, v0}, Lcom/chaquo/python/Python;->getModule(Ljava/lang/String;)Lcom/chaquo/python/PyObject;

    move-result-object p1

    const-string v0, "inspect_pip_modules"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Lcom/chaquo/python/PyObject;->callAttr(Ljava/lang/String;[Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chaquo/python/PyObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "toString(...)"

    invoke-static {v0, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_3c
    .catchall {:try_start_d .. :try_end_3c} :catchall_3d

    goto :goto_3e

    :catchall_3d
    const/4 v0, 0x0

    :goto_3e
    return-object v0
.end method

.method public final manifestPublicKey(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    invoke-static {}, Lstudio/guild/preview/SecureRuntime;->nativeGetManifestPubKey()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final resetSession()Lorg/json/JSONObject;
    .registers 6

    const-string v0, "ok"

    const/4 v1, 0x0

    sput-object v1, Lstudio/guild/preview/SecureRuntime;->lastError:Ljava/lang/String;

    const/4 v1, 0x0

    :try_start_6
    invoke-static {}, Lcom/chaquo/python/Python;->isStarted()Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-static {}, Lcom/chaquo/python/Python;->getInstance()Lcom/chaquo/python/Python;

    move-result-object v2

    const-string v3, "loader"

    invoke-virtual {v2, v3}, Lcom/chaquo/python/Python;->getModule(Ljava/lang/String;)Lcom/chaquo/python/PyObject;

    move-result-object v2

    const-string v3, "reset_runtime"

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Lcom/chaquo/python/PyObject;->callAttr(Ljava/lang/String;[Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chaquo/python/PyObject;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v3, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    goto :goto_51

    :catchall_2d
    move-exception v2

    goto :goto_3a

    :cond_2f
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const/4 v3, 0x1

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_39
    .catchall {:try_start_6 .. :try_end_39} :catchall_2d

    goto :goto_51

    :goto_3a
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_4b

    const-string v1, "Reset failed"

    :cond_4b
    const-string v2, "error"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    :goto_51
    return-object v3
.end method

.method public final setLastBootDetail(Ljava/lang/String;)V
    .registers 2

    sput-object p1, Lstudio/guild/preview/SecureRuntime;->lastBootDetail:Ljava/lang/String;

    return-void
.end method

.method public final setLastDependencyErrors(Lorg/json/JSONArray;)V
    .registers 2

    sput-object p1, Lstudio/guild/preview/SecureRuntime;->lastDependencyErrors:Lorg/json/JSONArray;

    return-void
.end method

.method public final setLastError(Ljava/lang/String;)V
    .registers 2

    sput-object p1, Lstudio/guild/preview/SecureRuntime;->lastError:Ljava/lang/String;

    return-void
.end method

.method public final verifyActionWithServer(Landroid/content/Context;)Lo/a5;
    .registers 5

    const-string v0, "ctx"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_c

    goto :goto_d

    :cond_c
    move-object p1, v0

    :goto_d
    invoke-static {p1}, Lstudio/guild/preview/SecureRuntime;->checkIntegrity(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_21

    new-instance p1, Lo/y4;

    sget v0, Lstudio/guild/preview/SecureRuntime;->lastTamperMask:I

    sget v1, Lstudio/guild/preview/SecureRuntime;->lastTamperMask:I

    invoke-virtual {p0, v1}, Lstudio/guild/preview/SecureRuntime;->describeTamperMask(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lo/y4;-><init>(ILjava/lang/String;)V

    return-object p1

    :cond_21
    invoke-static {p1}, Lstudio/guild/preview/SecureSessionStore;->loadBanReason(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_34

    invoke-static {v0}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2e

    goto :goto_34

    :cond_2e
    new-instance p1, Lo/v4;

    invoke-direct {p1, v0}, Lo/v4;-><init>(Ljava/lang/String;)V

    return-object p1

    :cond_34
    :goto_34
    invoke-static {p1}, Lstudio/guild/preview/SecureSessionStore;->loadSessionKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_48

    new-instance p1, Lo/w4;

    const-string v0, "Access key required for this session"

    const-string v1, "missing_session_key"

    invoke-direct {p1, v0, v1}, Lo/w4;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_48
    invoke-virtual {p0, p1}, Lstudio/guild/preview/SecureRuntime;->checkAppStatusDirect(Landroid/content/Context;)Lo/f5;

    move-result-object v1

    instance-of v2, v1, Lo/e5;

    if-eqz v2, :cond_5c

    new-instance p1, Lo/y4;

    check-cast v1, Lo/e5;

    iget v0, v1, Lo/e5;->a:I

    iget-object v1, v1, Lo/e5;->b:Ljava/lang/String;

    invoke-direct {p1, v0, v1}, Lo/y4;-><init>(ILjava/lang/String;)V

    return-object p1

    :cond_5c
    instance-of v2, v1, Lo/b5;

    if-eqz v2, :cond_6e

    new-instance p1, Lo/z4;

    check-cast v1, Lo/b5;

    iget v0, v1, Lo/b5;->a:I

    iget-object v2, v1, Lo/b5;->b:Ljava/lang/String;

    iget-boolean v1, v1, Lo/b5;->c:Z

    invoke-direct {p1, v0, v2, v1}, Lo/z4;-><init>(ILjava/lang/String;Z)V

    return-object p1

    :cond_6e
    instance-of v2, v1, Lo/c5;

    if-eqz v2, :cond_7c

    new-instance p1, Lo/x4;

    check-cast v1, Lo/c5;

    iget-object v0, v1, Lo/c5;->a:Ljava/lang/String;

    invoke-direct {p1, v0}, Lo/x4;-><init>(Ljava/lang/String;)V

    return-object p1

    :cond_7c
    instance-of v1, v1, Lo/d5;

    if-eqz v1, :cond_b9

    invoke-direct {p0, p1, v0}, Lstudio/guild/preview/SecureRuntime;->verifyKeyWithKeyServerDirect(Landroid/content/Context;Ljava/lang/String;)Lo/q5;

    move-result-object v0

    instance-of v1, v0, Lo/p5;

    if-eqz v1, :cond_92

    new-instance p1, Lo/u4;

    check-cast v0, Lo/p5;

    iget-object v0, v0, Lo/p5;->b:Ljava/lang/String;

    invoke-direct {p1, v0}, Lo/u4;-><init>(Ljava/lang/String;)V

    goto :goto_b2

    :cond_92
    instance-of v1, v0, Lo/o5;

    if-eqz v1, :cond_a5

    invoke-static {p1}, Lstudio/guild/preview/SecureSessionStore;->clearSessionKey(Landroid/content/Context;)V

    new-instance p1, Lo/w4;

    check-cast v0, Lo/o5;

    iget-object v1, v0, Lo/o5;->a:Ljava/lang/String;

    iget-object v0, v0, Lo/o5;->b:Ljava/lang/String;

    invoke-direct {p1, v1, v0}, Lo/w4;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b2

    :cond_a5
    instance-of p1, v0, Lo/n5;

    if-eqz p1, :cond_b3

    new-instance p1, Lo/x4;

    check-cast v0, Lo/n5;

    iget-object v0, v0, Lo/n5;->a:Ljava/lang/String;

    invoke-direct {p1, v0}, Lo/x4;-><init>(Ljava/lang/String;)V

    :goto_b2
    return-object p1

    :cond_b3
    new-instance p1, Lo/i4;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_b9
    new-instance p1, Lo/i4;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
.end method
