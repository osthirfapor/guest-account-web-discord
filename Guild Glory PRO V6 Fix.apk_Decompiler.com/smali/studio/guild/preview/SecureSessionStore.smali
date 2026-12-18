###### Class studio.guild.preview.SecureSessionStore (studio.guild.preview.SecureSessionStore)
.class public final Lstudio/guild/preview/SecureSessionStore;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lstudio/guild/preview/SecureSessionStore$SessionState;
    }
.end annotation


# static fields
.field private static final ANDROID_KEYSTORE:Ljava/lang/String; = "AndroidKeyStore"

.field private static final FIELD_ACTIVE_KEY:Ljava/lang/String; = "active_key_blob"

.field private static final FIELD_BAN:Ljava/lang/String; = "ban_blob"

.field private static final FIELD_CONFIG:Ljava/lang/String; = "config_blob"

.field private static final FIELD_SESSION:Ljava/lang/String; = "session_blob"

.field private static final FIELD_STATIC_LINKS:Ljava/lang/String; = "static_links_blob"

.field public static final INSTANCE:Lstudio/guild/preview/SecureSessionStore;

.field private static final KEY_ALIAS:Ljava/lang/String; = "gg_v2_pref_aes"

.field private static final PREF_NAME:Ljava/lang/String; = "gg_v2_sec_store"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lstudio/guild/preview/SecureSessionStore;

    invoke-direct {v0}, Lstudio/guild/preview/SecureSessionStore;-><init>()V

    sput-object v0, Lstudio/guild/preview/SecureSessionStore;->INSTANCE:Lstudio/guild/preview/SecureSessionStore;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final clearBanMarker(Landroid/content/Context;)V
    .registers 3

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    :try_start_5
    const-string v0, "gg_v2_sec_store"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "ban_blob"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_19

    :catchall_19
    return-void
.end method

.method public static final clearSession(Landroid/content/Context;)V
    .registers 3

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    :try_start_5
    const-string v0, "gg_v2_sec_store"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "session_blob"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_19

    :catchall_19
    return-void
.end method

.method public static final clearSessionKey(Landroid/content/Context;)V
    .registers 3

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    :try_start_5
    const-string v0, "gg_v2_sec_store"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "active_key_blob"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_19

    :catchall_19
    return-void
.end method

.method private final getOrCreateMasterKey()Ljavax/crypto/SecretKey;
    .registers 6

    const-string v0, "AndroidKeyStore"

    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    const-string v3, "gg_v2_pref_aes"

    invoke-virtual {v1, v3, v2}, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;

    move-result-object v1

    instance-of v4, v1, Ljavax/crypto/SecretKey;

    if-eqz v4, :cond_17

    move-object v2, v1

    check-cast v2, Ljavax/crypto/SecretKey;

    :cond_17
    if-eqz v2, :cond_1a

    return-object v2

    :cond_1a
    const-string v1, "AES"

    invoke-static {v1, v0}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/KeyGenerator;

    move-result-object v0

    new-instance v1, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    const/4 v2, 0x3

    invoke-direct {v1, v3, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    const-string v2, "GCM"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setBlockModes([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v1

    const-string v2, "NoPadding"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setEncryptionPaddings([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v1

    const/16 v2, 0x100

    invoke-virtual {v1, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setKeySize(I)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object v1

    const-string v2, "build(...)"

    invoke-static {v2, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljavax/crypto/KeyGenerator;->init(Ljava/security/spec/AlgorithmParameterSpec;)V

    invoke-virtual {v0}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    move-result-object v0

    const-string v1, "generateKey(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public static final hasFreshStaticLinks(Landroid/content/Context;J)Z
    .registers 8

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lstudio/guild/preview/SecureSessionStore;->loadStaticLinks(Landroid/content/Context;)Lo/c6;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_d

    return v0

    :cond_d
    iget-object v1, p0, Lo/c6;->a:Ljava/lang/String;

    invoke-static {v1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_38

    iget-object v1, p0, Lo/c6;->b:Ljava/lang/String;

    invoke-static {v1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_38

    iget-object v1, p0, Lo/c6;->c:Ljava/lang/String;

    invoke-static {v1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_26

    goto :goto_38

    :cond_26
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lo/c6;->e:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long p0, v3, v1

    if-gtz p0, :cond_38

    cmp-long p0, v1, p1

    if-gtz p0, :cond_38

    const/4 v0, 0x1

    :cond_38
    :goto_38
    return v0
.end method

.method public static synthetic hasFreshStaticLinks$default(Landroid/content/Context;JILjava/lang/Object;)Z
    .registers 5

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_7

    const-wide/32 p1, 0xa4cb80

    :cond_7
    invoke-static {p0, p1, p2}, Lstudio/guild/preview/SecureSessionStore;->hasFreshStaticLinks(Landroid/content/Context;J)Z

    move-result p0

    return p0
.end method

.method public static final loadBanReason(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v0, Lstudio/guild/preview/SecureSessionStore;->INSTANCE:Lstudio/guild/preview/SecureSessionStore;

    const-string v1, "ban_blob"

    invoke-direct {v0, p0, v1}, Lstudio/guild/preview/SecureSessionStore;->unseal(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_11

    return-object v0

    :cond_11
    :try_start_11
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "reason"

    const-string v2, ""

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-static {p0}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_25
    .catchall {:try_start_11 .. :try_end_25} :catchall_28

    if-nez v1, :cond_28

    move-object v0, p0

    :catchall_28
    :cond_28
    return-object v0
.end method

.method public static final loadSession(Landroid/content/Context;)Lstudio/guild/preview/SecureSessionStore$SessionState;
    .registers 12

    const-string v0, ""

    const-string v1, "ctx"

    invoke-static {v1, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v1, Lstudio/guild/preview/SecureSessionStore;->INSTANCE:Lstudio/guild/preview/SecureSessionStore;

    const-string v2, "session_blob"

    invoke-direct {v1, p0, v2}, Lstudio/guild/preview/SecureSessionStore;->unseal(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    if-nez p0, :cond_13

    return-object v1

    :cond_13
    :try_start_13
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "deviceId"

    invoke-virtual {v2, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string p0, "token"

    invoke-virtual {v2, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string p0, "expiresAtMs"

    const-wide/16 v6, 0x0

    invoke-virtual {v2, p0, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    invoke-static {v4}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-static {v4}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_60

    invoke-static {v5}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-static {v5}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_60

    cmp-long p0, v8, v6

    if-gtz p0, :cond_43

    goto :goto_60

    :cond_43
    new-instance p0, Lstudio/guild/preview/SecureSessionStore$SessionState;

    const-string v3, "licenseActive"

    const/4 v6, 0x0

    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v10

    const-string v3, "licenseExpiresAt"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "optString(...)"

    invoke-static {v2, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    move-object v3, p0

    move-wide v6, v8

    move v8, v10

    move-object v9, v0

    invoke-direct/range {v3 .. v9}, Lstudio/guild/preview/SecureSessionStore$SessionState;-><init>(Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;)V
    :try_end_5e
    .catchall {:try_start_13 .. :try_end_5e} :catchall_60

    move-object v1, p0

    nop

    :catchall_60
    :cond_60
    :goto_60
    return-object v1
.end method

.method public static final loadSessionKey(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v0, Lstudio/guild/preview/SecureSessionStore;->INSTANCE:Lstudio/guild/preview/SecureSessionStore;

    const-string v1, "active_key_blob"

    invoke-direct {v0, p0, v1}, Lstudio/guild/preview/SecureSessionStore;->unseal(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ""

    if-nez p0, :cond_12

    return-object v0

    :cond_12
    :try_start_12
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "key"

    invoke-virtual {v1, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "optString(...)"

    invoke-static {v1, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_2a
    .catchall {:try_start_12 .. :try_end_2a} :catchall_2a

    :catchall_2a
    return-object v0
.end method

.method public static final loadSignedConfig(Landroid/content/Context;)Lo/j4;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Lo/j4;"
        }
    .end annotation

    const-string v0, ""

    const-string v1, "ctx"

    invoke-static {v1, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v1, Lstudio/guild/preview/SecureSessionStore;->INSTANCE:Lstudio/guild/preview/SecureSessionStore;

    const-string v2, "config_blob"

    invoke-direct {v1, p0, v2}, Lstudio/guild/preview/SecureSessionStore;->unseal(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    if-nez p0, :cond_13

    return-object v1

    :cond_13
    :try_start_13
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "json"

    invoke-virtual {v2, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v3, "sig"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-static {p0}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3c

    invoke-static {v0}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-static {v0}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3c

    new-instance v2, Lo/j4;

    invoke-direct {v2, p0, v0}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_3b
    .catchall {:try_start_13 .. :try_end_3b} :catchall_3c

    move-object v1, v2

    :catchall_3c
    :cond_3c
    return-object v1
.end method

.method public static final loadStaticLinks(Landroid/content/Context;)Lo/c6;
    .registers 12

    const-string v0, "optString(...)"

    const-string v1, ""

    const-string v2, "ctx"

    invoke-static {v2, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v2, Lstudio/guild/preview/SecureSessionStore;->INSTANCE:Lstudio/guild/preview/SecureSessionStore;

    const-string v3, "static_links_blob"

    invoke-direct {v2, p0, v3}, Lstudio/guild/preview/SecureSessionStore;->unseal(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    if-nez p0, :cond_15

    return-object v2

    :cond_15
    :try_start_15
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance p0, Lo/c6;

    const-string v4, "howToGetKeyUrl"

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v4}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v4, "howToUseAppUrl"

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v4}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v4, "tgChannelUrl"

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v4}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v4, "tgChannelLabel"

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v1}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v0, "cachedAtMs"

    const-wide/16 v9, 0x0

    invoke-virtual {v3, v0, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    move-object v4, p0

    invoke-direct/range {v4 .. v10}, Lo/c6;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    :try_end_6c
    .catchall {:try_start_15 .. :try_end_6c} :catchall_6d

    move-object v2, p0

    :catchall_6d
    return-object v2
.end method

.method public static final saveBanMarker(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "reason"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v1, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    sget-object p1, Lstudio/guild/preview/SecureSessionStore;->INSTANCE:Lstudio/guild/preview/SecureSessionStore;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "ban_blob"

    invoke-direct {p1, p0, v1, v0}, Lstudio/guild/preview/SecureSessionStore;->seal(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final saveSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;)V
    .registers 11

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "deviceId"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "token"

    invoke-static {v1, p2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "licenseExpiresAt"

    invoke-static {v2, p6}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v3, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v3, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "expiresAtMs"

    invoke-virtual {v3, p1, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p1, "licenseActive"

    invoke-virtual {v3, p1, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-virtual {v3, v2, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object p1, Lstudio/guild/preview/SecureSessionStore;->INSTANCE:Lstudio/guild/preview/SecureSessionStore;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "toString(...)"

    invoke-static {p3, p2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p3, "session_blob"

    invoke-direct {p1, p0, p3, p2}, Lstudio/guild/preview/SecureSessionStore;->seal(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final saveSessionKey(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "rawKey"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p1}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_1c

    invoke-static {p0}, Lstudio/guild/preview/SecureSessionStore;->clearSessionKey(Landroid/content/Context;)V

    return-void

    :cond_1c
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "key"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    sget-object p1, Lstudio/guild/preview/SecureSessionStore;->INSTANCE:Lstudio/guild/preview/SecureSessionStore;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "active_key_blob"

    invoke-direct {p1, p0, v1, v0}, Lstudio/guild/preview/SecureSessionStore;->seal(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final saveSignedConfig(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "configJson"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "configSigB64"

    invoke-static {v0, p2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "json"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "sig"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object p1, Lstudio/guild/preview/SecureSessionStore;->INSTANCE:Lstudio/guild/preview/SecureSessionStore;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "toString(...)"

    invoke-static {v0, p2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "config_blob"

    invoke-direct {p1, p0, v0, p2}, Lstudio/guild/preview/SecureSessionStore;->seal(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final saveStaticLinks(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "howToGetKeyUrl"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "howToUseAppUrl"

    invoke-static {v1, p2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "tgChannelUrl"

    invoke-static {v2, p3}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v3, "tgChannelLabel"

    invoke-static {v3, p4}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p1}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {p2}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {p3}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {p4}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "cachedAtMs"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    invoke-virtual {v4, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    sget-object p1, Lstudio/guild/preview/SecureSessionStore;->INSTANCE:Lstudio/guild/preview/SecureSessionStore;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "toString(...)"

    invoke-static {p3, p2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p3, "static_links_blob"

    invoke-direct {p1, p0, p3, p2}, Lstudio/guild/preview/SecureSessionStore;->seal(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private final seal(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    :try_start_0
    invoke-direct {p0}, Lstudio/guild/preview/SecureSessionStore;->getOrCreateMasterKey()Ljavax/crypto/SecretKey;

    move-result-object v0

    const-string v1, "AES/GCM/NoPadding"

    invoke-static {v1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2, v0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    invoke-virtual {v1}, Ljavax/crypto/Cipher;->getIV()[B

    move-result-object v0

    sget-object v2, Lo/k;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p3, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p3

    const-string v2, "getBytes(...)"

    invoke-static {v2, p3}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v1, p3}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p3

    array-length v1, v0

    array-length v2, p3

    add-int/2addr v1, v2

    new-array v1, v1, [B

    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0

    array-length v2, p3

    invoke-static {p3, v3, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const-string p3, "gg_v2_sec_store"

    invoke-virtual {p1, p3, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const/4 p3, 0x2

    invoke-static {v1, p3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_46
    .catchall {:try_start_0 .. :try_end_46} :catchall_46

    :catchall_46
    return-void
.end method

.method private final unseal(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "gg_v2_sec_store"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_f

    return-object v0

    :cond_f
    const/4 p2, 0x2

    invoke-static {p1, p2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    array-length v1, p1

    const/16 v3, 0x1c

    if-gt v1, v3, :cond_1a

    return-object v0

    :cond_1a
    const/16 v1, 0xc

    invoke-static {p1, v2, v1}, Lo/c;->u([BII)[B

    move-result-object v2

    array-length v3, p1

    invoke-static {p1, v1, v3}, Lo/c;->u([BII)[B

    move-result-object p1

    invoke-direct {p0}, Lstudio/guild/preview/SecureSessionStore;->getOrCreateMasterKey()Ljavax/crypto/SecretKey;

    move-result-object v1

    const-string v3, "AES/GCM/NoPadding"

    invoke-static {v3}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v3

    new-instance v4, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v5, 0x80

    invoke-direct {v4, v5, v2}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    invoke-virtual {v3, p2, v1, v4}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    invoke-virtual {v3, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p1

    const-string p2, "doFinal(...)"

    invoke-static {p2, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object p2, Lo/k;->a:Ljava/nio/charset/Charset;

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p1, p2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_49
    .catchall {:try_start_1 .. :try_end_49} :catchall_4a

    move-object v0, v1

    :catchall_4a
    return-object v0
.end method

###### Class studio.guild.preview.SecureSessionStore.SessionState (studio.guild.preview.SecureSessionStore$SessionState)
.class public final Lstudio/guild/preview/SecureSessionStore$SessionState;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lstudio/guild/preview/SecureSessionStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SessionState"
.end annotation


# instance fields
.field private final deviceId:Ljava/lang/String;

.field private final expiresAtMs:J

.field private final licenseActive:Z

.field private final licenseExpiresAt:Ljava/lang/String;

.field private final token:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;)V
    .registers 8

    const-string v0, "deviceId"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "token"

    invoke-static {v0, p2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "licenseExpiresAt"

    invoke-static {v0, p6}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->deviceId:Ljava/lang/String;

    iput-object p2, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->token:Ljava/lang/String;

    iput-wide p3, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->expiresAtMs:J

    iput-boolean p5, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->licenseActive:Z

    iput-object p6, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->licenseExpiresAt:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lstudio/guild/preview/SecureSessionStore$SessionState;Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;ILjava/lang/Object;)Lstudio/guild/preview/SecureSessionStore$SessionState;
    .registers 13

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_6

    iget-object p1, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->deviceId:Ljava/lang/String;

    :cond_6
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_c

    iget-object p2, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->token:Ljava/lang/String;

    :cond_c
    move-object p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_13

    iget-wide p3, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->expiresAtMs:J

    :cond_13
    move-wide v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_1a

    iget-boolean p5, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->licenseActive:Z

    :cond_1a
    move v2, p5

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_21

    iget-object p6, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->licenseExpiresAt:Ljava/lang/String;

    :cond_21
    move-object v3, p6

    move-object p2, p0

    move-object p3, p1

    move-object p4, p8

    move-wide p5, v0

    move p7, v2

    move-object p8, v3

    invoke-virtual/range {p2 .. p8}, Lstudio/guild/preview/SecureSessionStore$SessionState;->copy(Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;)Lstudio/guild/preview/SecureSessionStore$SessionState;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->deviceId:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->token:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()J
    .registers 3

    iget-wide v0, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->expiresAtMs:J

    return-wide v0
.end method

.method public final component4()Z
    .registers 2

    iget-boolean v0, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->licenseActive:Z

    return v0
.end method

.method public final component5()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->licenseExpiresAt:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;)Lstudio/guild/preview/SecureSessionStore$SessionState;
    .registers 15

    const-string v0, "deviceId"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "token"

    invoke-static {v0, p2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "licenseExpiresAt"

    invoke-static {v0, p6}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Lstudio/guild/preview/SecureSessionStore$SessionState;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move v6, p5

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Lstudio/guild/preview/SecureSessionStore$SessionState;-><init>(Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lstudio/guild/preview/SecureSessionStore$SessionState;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lstudio/guild/preview/SecureSessionStore$SessionState;

    iget-object v1, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->deviceId:Ljava/lang/String;

    iget-object v3, p1, Lstudio/guild/preview/SecureSessionStore$SessionState;->deviceId:Ljava/lang/String;

    invoke-static {v1, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->token:Ljava/lang/String;

    iget-object v3, p1, Lstudio/guild/preview/SecureSessionStore$SessionState;->token:Ljava/lang/String;

    invoke-static {v1, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-wide v3, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->expiresAtMs:J

    iget-wide v5, p1, Lstudio/guild/preview/SecureSessionStore$SessionState;->expiresAtMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2b

    return v2

    :cond_2b
    iget-boolean v1, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->licenseActive:Z

    iget-boolean v3, p1, Lstudio/guild/preview/SecureSessionStore$SessionState;->licenseActive:Z

    if-eq v1, v3, :cond_32

    return v2

    :cond_32
    iget-object v1, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->licenseExpiresAt:Ljava/lang/String;

    iget-object p1, p1, Lstudio/guild/preview/SecureSessionStore$SessionState;->licenseExpiresAt:Ljava/lang/String;

    invoke-static {v1, p1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3d

    return v2

    :cond_3d
    return v0
.end method

.method public final getDeviceId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->deviceId:Ljava/lang/String;

    return-object v0
.end method

.method public final getExpiresAtMs()J
    .registers 3

    iget-wide v0, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->expiresAtMs:J

    return-wide v0
.end method

.method public final getLicenseActive()Z
    .registers 2

    iget-boolean v0, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->licenseActive:Z

    return v0
.end method

.method public final getLicenseExpiresAt()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->licenseExpiresAt:Ljava/lang/String;

    return-object v0
.end method

.method public final getToken()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->token:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 5

    iget-object v0, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->deviceId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x1f

    mul-int/2addr v0, v1

    iget-object v2, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->token:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lo/m0;->a(Ljava/lang/String;II)I

    move-result v0

    iget-wide v2, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->expiresAtMs:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v2, v0

    mul-int/2addr v2, v1

    iget-boolean v0, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->licenseActive:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    iget-object v1, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->licenseExpiresAt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public toString()Ljava/lang/String;
    .registers 9

    iget-object v0, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->deviceId:Ljava/lang/String;

    iget-object v1, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->token:Ljava/lang/String;

    iget-wide v2, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->expiresAtMs:J

    iget-boolean v4, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->licenseActive:Z

    iget-object v5, p0, Lstudio/guild/preview/SecureSessionStore$SessionState;->licenseExpiresAt:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "SessionState(deviceId="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", token="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", expiresAtMs="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", licenseActive="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", licenseExpiresAt="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
