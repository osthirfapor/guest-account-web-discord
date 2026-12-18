###### Class o.q1 (o.q1)
.class public final synthetic Lo/q1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/io/Serializable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/io/Serializable;Lstudio/guild/preview/MainActivity;I)V
    .registers 5

    .line 1
    iput p4, p0, Lo/q1;->a:I

    iput-object p1, p0, Lo/q1;->c:Ljava/lang/Object;

    iput-object p2, p0, Lo/q1;->d:Ljava/io/Serializable;

    iput-object p3, p0, Lo/q1;->b:Lstudio/guild/preview/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 2
    const/4 v0, 0x0

    iput v0, p0, Lo/q1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/q1;->b:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/q1;->c:Ljava/lang/Object;

    iput-object p3, p0, Lo/q1;->d:Ljava/io/Serializable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 12

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget v3, p0, Lo/q1;->a:I

    packed-switch v3, :pswitch_data_17a

    iget-object v3, p0, Lo/q1;->c:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, p0, Lo/q1;->d:Ljava/io/Serializable;

    check-cast v4, Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v5, p0, Lo/q1;->b:Lstudio/guild/preview/MainActivity;

    sget-boolean v6, Lstudio/guild/preview/MainActivity;->z0:Z

    :try_start_14
    new-instance v6, Ljava/net/URL;

    invoke-direct {v6, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    const-string v6, "null cannot be cast to non-null type javax.net.ssl.HttpsURLConnection"

    invoke-static {v6, v3}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v3, Ljavax/net/ssl/HttpsURLConnection;

    const-string v6, "GET"

    invoke-virtual {v3, v6}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v6, 0x898

    invoke-virtual {v3, v6}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    invoke-virtual {v3, v6}, Ljava/net/URLConnection;->setReadTimeout(I)V
    :try_end_31
    .catchall {:try_start_14 .. :try_end_31} :catchall_126

    :try_start_31
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6

    const/16 v7, 0xc8

    if-gt v7, v6, :cond_122

    const/16 v7, 0x12c

    if-ge v6, v7, :cond_122

    invoke-virtual {v3}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    const-string v7, "getInputStream(...)"

    invoke-static {v7, v6}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v7, Lo/k;->a:Ljava/nio/charset/Charset;

    new-instance v8, Ljava/io/InputStreamReader;

    invoke-direct {v8, v6, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    new-instance v6, Ljava/io/BufferedReader;

    const/16 v7, 0x2000

    invoke-direct {v6, v8, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_54
    .catchall {:try_start_31 .. :try_end_54} :catchall_a0

    :try_start_54
    invoke-static {v6}, Lo/a1;->k(Ljava/io/BufferedReader;)Ljava/lang/String;

    move-result-object v7
    :try_end_58
    .catchall {:try_start_54 .. :try_end_58} :catchall_11b

    :try_start_58
    invoke-static {v6, v1}, Lo/a1;->h(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    invoke-static {v7}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v6, "{"

    invoke-static {v1, v6}, Lo/m6;->v(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6
    :try_end_69
    .catchall {:try_start_58 .. :try_end_69} :catchall_a0

    const/4 v7, 0x2

    const-string v8, "toUpperCase(...)"

    const-string v9, ""

    if-eqz v6, :cond_a3

    :try_start_70
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "success"

    invoke-virtual {v6, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_c6

    const-string v1, "country_code"

    const-string v10, "country"

    invoke-virtual {v6, v10, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v6, "optString(...)"

    invoke-static {v6, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v1}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_c6

    :catchall_a0
    move-object v1, v3

    goto/16 :goto_126

    :cond_a3
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    if-ne v6, v7, :cond_c6

    move v6, v0

    :goto_aa
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v6, v10, :cond_bd

    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v10}, Ljava/lang/Character;->isLetter(C)Z

    move-result v10

    if-nez v10, :cond_bb

    goto :goto_c6

    :cond_bb
    add-int/2addr v6, v2

    goto :goto_aa

    :cond_bd
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_c6
    :goto_c6
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v1, v7, :cond_122

    invoke-virtual {v4, v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-eqz v1, :cond_122

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9}, Lstudio/guild/preview/MainActivity;->d0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v6, "detected_country"

    invoke-interface {v4, v6, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v6, "detected_server"

    invoke-interface {v4, v6, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-virtual {v5}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v6

    const-string v7, "manual_server_selected"

    invoke-interface {v6, v7, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_fe

    const-string v0, "preferred_server"

    invoke-interface {v4, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_fe
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object v0, Lo/a;->a:Lo/a;

    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v4, "getApplicationContext(...)"

    invoke-static {v4, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v1, v9}, Lo/a;->h(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    iget-object v1, v5, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v4, Lo/k0;

    invoke-direct {v4, v5, v0, v2}, Lo/k0;-><init>(Landroid/content/Context;ZI)V

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_11a
    .catchall {:try_start_70 .. :try_end_11a} :catchall_a0

    goto :goto_122

    :catchall_11b
    move-exception v0

    :try_start_11c
    throw v0
    :try_end_11d
    .catchall {:try_start_11c .. :try_end_11d} :catchall_11d

    :catchall_11d
    move-exception v1

    :try_start_11e
    invoke-static {v6, v0}, Lo/a1;->h(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_122
    .catchall {:try_start_11e .. :try_end_122} :catchall_a0

    :cond_122
    :goto_122
    :try_start_122
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_12b

    :catchall_126
    :goto_126
    if-eqz v1, :cond_12b

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_12b
    .catchall {:try_start_122 .. :try_end_12b} :catchall_12b

    :catchall_12b
    :cond_12b
    :goto_12b
    return-void

    :pswitch_12c
    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/q1;->c:Ljava/lang/Object;

    check-cast v0, Lo/m4;

    iput-boolean v2, v0, Lo/m4;->a:Z

    iget-object v1, p0, Lo/q1;->d:Ljava/io/Serializable;

    check-cast v1, Lo/m4;

    iget-object v2, p0, Lo/q1;->b:Lstudio/guild/preview/MainActivity;

    invoke-static {v1, v0, v2}, Lstudio/guild/preview/MainActivity;->X0(Lo/m4;Lo/m4;Lstudio/guild/preview/MainActivity;)V

    return-void

    :pswitch_13e
    iget-object v3, p0, Lo/q1;->c:Ljava/lang/Object;

    check-cast v3, Lo/v5;

    iget-object v4, p0, Lo/q1;->d:Ljava/io/Serializable;

    check-cast v4, Lo/p4;

    iget-object v5, p0, Lo/q1;->b:Lstudio/guild/preview/MainActivity;

    sput-boolean v2, Lstudio/guild/preview/MainActivity;->A0:Z

    iget-object v2, v3, Lo/v5;->b:Ljava/lang/String;

    sput-object v2, Lstudio/guild/preview/MainActivity;->B0:Ljava/lang/String;

    iget-object v2, v4, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v2, :cond_15d

    check-cast v2, Landroid/widget/Button;

    invoke-virtual {v2, v0}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, v3, Lo/v5;->b:Ljava/lang/String;

    invoke-virtual {v5, v0}, Lstudio/guild/preview/MainActivity;->Z0(Ljava/lang/String;)V

    return-void

    :cond_15d
    const-string v0, "authBtn"

    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_163
    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/q1;->c:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lo/a1;->d(Ljava/lang/Object;)V

    iget-object v1, p0, Lo/q1;->d:Ljava/io/Serializable;

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lo/a1;->d(Ljava/lang/Object;)V

    iget-object v2, p0, Lo/q1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v2, v0, v1}, Lstudio/guild/preview/MainActivity;->S0(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_17a
    .packed-switch 0x0
        :pswitch_163
        :pswitch_13e
        :pswitch_12c
    .end packed-switch
.end method
