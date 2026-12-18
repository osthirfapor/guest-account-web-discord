###### Class studio.guild.preview.HardwareIdentity (studio.guild.preview.HardwareIdentity)
.class public final Lstudio/guild/preview/HardwareIdentity;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final ANDROID_KEYSTORE:Ljava/lang/String; = "AndroidKeyStore"

.field public static final INSTANCE:Lstudio/guild/preview/HardwareIdentity;

.field public static final SIGN_ALIAS:Ljava/lang/String; = "gg_v2_device_sign"

.field private static final WIDEVINE_UUID:Ljava/util/UUID;

.field public static final WRAP_ALIAS:Ljava/lang/String; = "gg_v2_device_wrap"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lstudio/guild/preview/HardwareIdentity;

    invoke-direct {v0}, Lstudio/guild/preview/HardwareIdentity;-><init>()V

    sput-object v0, Lstudio/guild/preview/HardwareIdentity;->INSTANCE:Lstudio/guild/preview/HardwareIdentity;

    const-string v0, "edef8ba9-79d6-4ace-a3c8-27dcd51d21ed"

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lstudio/guild/preview/HardwareIdentity;->WIDEVINE_UUID:Ljava/util/UUID;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final clearKeys()V
    .registers 4

    const-string v0, "gg_v2_device_wrap"

    const-string v1, "gg_v2_device_sign"

    :try_start_4
    const-string v2, "AndroidKeyStore"

    invoke-static {v2}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    invoke-virtual {v2, v1}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_17

    invoke-virtual {v2, v1}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V

    :cond_17
    invoke-virtual {v2, v0}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-virtual {v2, v0}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_20
    .catchall {:try_start_4 .. :try_end_20} :catchall_20

    :catchall_20
    :cond_20
    return-void
.end method

.method public static final computeHardwareFingerprint(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    const-string v0, ""

    const-string v1, "ctx"

    invoke-static {v1, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v1, Lstudio/guild/preview/HardwareIdentity;->INSTANCE:Lstudio/guild/preview/HardwareIdentity;

    invoke-direct {v1}, Lstudio/guild/preview/HardwareIdentity;->readWidevineUniqueIdHex()Ljava/lang/String;

    move-result-object v1

    :try_start_d
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v2, "android_id"

    invoke-static {p0, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_17
    .catchall {:try_start_d .. :try_end_17} :catchall_1b

    if-nez p0, :cond_1a

    goto :goto_1b

    :cond_1a
    move-object v0, p0

    :catchall_1b
    :goto_1b
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "GG_HWFP_V2|"

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x7c

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Build;->BOARD:Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_6b

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6b
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "toString(...)"

    invoke-static {v0, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v0, Lo/k;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const-string v0, "getBytes(...)"

    invoke-static {v0, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lstudio/guild/preview/HardwareIdentity;->sha256Hex([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final computeStableDeviceId(Landroid/content/Context;)Ljava/lang/String;
    .registers 9

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lstudio/guild/preview/HardwareIdentity;->computeHardwareFingerprint(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "toLowerCase(...)"

    invoke-static {v2, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x8

    const-string v5, "encodeToString(...)"

    const/16 v6, 0xb

    const-string v7, "getBytes(...)"

    if-lt v3, v4, :cond_45

    const-string p0, "GG_HWID_V2|"

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lo/k;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-static {v7, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lstudio/guild/preview/HardwareIdentity;->sha256Bytes([B)[B

    move-result-object p0

    invoke-static {p0, v6}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0

    :cond_45
    invoke-static {p0}, Lstudio/guild/preview/HardwareIdentity;->getAndroidIdSoft(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x6

    if-lt v1, v2, :cond_7a

    const-string p0, "GG_AIDID_V2|"

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lo/k;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-static {v7, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lstudio/guild/preview/HardwareIdentity;->sha256Bytes([B)[B

    move-result-object p0

    invoke-static {p0, v6}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0

    :cond_7a
    invoke-static {p0}, Lstudio/guild/preview/HardwareIdentity;->getOrCreateDeviceId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final generateEcSigningKey([BZ)V
    .registers 7

    const-string v0, "EC"

    const-string v1, "AndroidKeyStore"

    invoke-static {v0, v1}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    move-result-object v0

    new-instance v1, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    const-string v2, "gg_v2_device_sign"

    const/4 v3, 0x4

    invoke-direct {v1, v2, v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    new-instance v2, Ljava/security/spec/ECGenParameterSpec;

    const-string v3, "secp256r1"

    invoke-direct {v2, v3}, Ljava/security/spec/ECGenParameterSpec;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setAlgorithmParameterSpec(Ljava/security/spec/AlgorithmParameterSpec;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v1

    const-string v2, "SHA-256"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setDigests([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setAttestationChallenge([B)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object p1

    const-string v1, "setAttestationChallenge(...)"

    invoke-static {v1, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_39

    if-eqz p2, :cond_39

    invoke-static {p1}, Lo/v0;->b(Landroid/security/keystore/KeyGenParameterSpec$Builder;)V

    :cond_39
    invoke-virtual {p1}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/security/KeyPairGenerator;->initialize(Ljava/security/spec/AlgorithmParameterSpec;)V

    invoke-virtual {v0}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    return-void
.end method

.method private final generateRsaWrapKey([BZ)V
    .registers 7

    const-string v0, "RSA"

    const-string v1, "AndroidKeyStore"

    invoke-static {v0, v1}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    move-result-object v0

    new-instance v1, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    const-string v2, "gg_v2_device_wrap"

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    const/16 v2, 0x800

    invoke-virtual {v1, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setKeySize(I)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v1

    const-string v2, "SHA-256"

    const-string v3, "SHA-1"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setDigests([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v1

    const-string v2, "OAEPPadding"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setEncryptionPaddings([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setAttestationChallenge([B)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object p1

    const-string v1, "setAttestationChallenge(...)"

    invoke-static {v1, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_40

    if-eqz p2, :cond_40

    invoke-static {p1}, Lo/v0;->b(Landroid/security/keystore/KeyGenParameterSpec$Builder;)V

    :cond_40
    invoke-virtual {p1}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/security/KeyPairGenerator;->initialize(Ljava/security/spec/AlgorithmParameterSpec;)V

    invoke-virtual {v0}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    return-void
.end method

.method public static final getAndroidIdSoft(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    const-string v0, ""

    const-string v1, "ctx"

    invoke-static {v1, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    :try_start_7
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "android_id"

    invoke-static {p0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_13

    if-nez p0, :cond_14

    :catchall_13
    move-object p0, v0

    :cond_14
    invoke-static {p0}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1b

    return-object v0

    :cond_1b
    const-string v0, "GG_AID_V2|"

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lo/k;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const-string v0, "getBytes(...)"

    invoke-static {v0, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lstudio/guild/preview/HardwareIdentity;->sha256Hex([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getOrCreateDeviceId(Landroid/content/Context;)Ljava/lang/String;
    .registers 8

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lstudio/guild/preview/HardwareIdentity;->computeHardwareFingerprint(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "toLowerCase(...)"

    invoke-static {v0, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x8

    const/16 v2, 0xb

    if-lt v0, v1, :cond_45

    const-string v0, "GG_HWID_V2|"

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lo/k;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const-string v0, "getBytes(...)"

    invoke-static {v0, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lstudio/guild/preview/HardwareIdentity;->sha256Bytes([B)[B

    move-result-object p0

    invoke-static {p0, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    const-string v0, "encodeToString(...)"

    invoke-static {v0, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0

    :cond_45
    const/16 v0, 0x18

    :try_start_47
    const-string v1, "AndroidKeyStore"

    invoke-static {v1}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    const-string v3, "gg_v2_device_sign"

    invoke-virtual {v1, v3}, Ljava/security/KeyStore;->getCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;

    move-result-object v3

    const-string v4, "gg_v2_device_wrap"

    invoke-virtual {v1, v4}, Ljava/security/KeyStore;->getCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;

    move-result-object v1

    if-eqz v3, :cond_89

    if-eqz v1, :cond_89

    invoke-virtual {v3}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v3

    invoke-interface {v3}, Ljava/security/Key;->getEncoded()[B

    move-result-object v3

    invoke-virtual {v1}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v1

    invoke-interface {v1}, Ljava/security/Key;->getEncoded()[B

    move-result-object v1

    array-length v4, v3

    array-length v5, v1

    add-int/2addr v4, v5

    new-array v4, v4, [B

    array-length v5, v3

    const/4 v6, 0x0

    invoke-static {v3, v6, v4, v6, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v3, v3

    array-length v5, v1

    invoke-static {v1, v6, v4, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v4}, Lstudio/guild/preview/HardwareIdentity;->sha256Bytes([B)[B

    move-result-object v1

    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    goto :goto_92

    :cond_89
    invoke-static {v0, p0}, Lo/e6;->E(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_8d
    .catchall {:try_start_47 .. :try_end_8d} :catchall_8e

    goto :goto_92

    :catchall_8e
    invoke-static {v0, p0}, Lo/e6;->E(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_92
    return-object p0
.end method

.method public static final hasActiveKeys()Z
    .registers 3

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "AndroidKeyStore"

    invoke-static {v1}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    const-string v2, "gg_v2_device_sign"

    invoke-virtual {v1, v2}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1c

    const-string v2, "gg_v2_device_wrap"

    invoke-virtual {v1, v2}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v1
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_1c

    if-eqz v1, :cond_1c

    const/4 v0, 0x1

    :catchall_1c
    :cond_1c
    return v0
.end method

.method private final readWidevineUniqueIdHex()Ljava/lang/String;
    .registers 6

    const-string v0, ""

    const/16 v1, 0x1c

    const/4 v2, 0x0

    :try_start_5
    new-instance v3, Landroid/media/MediaDrm;

    sget-object v4, Lstudio/guild/preview/HardwareIdentity;->WIDEVINE_UUID:Ljava/util/UUID;

    invoke-direct {v3, v4}, Landroid/media/MediaDrm;-><init>(Ljava/util/UUID;)V
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_32

    :try_start_c
    const-string v2, "deviceUniqueId"

    invoke-virtual {v3, v2}, Landroid/media/MediaDrm;->getPropertyByteArray(Ljava/lang/String;)[B

    move-result-object v2

    const-string v4, "getPropertyByteArray(...)"

    invoke-static {v4, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    array-length v4, v2

    if-nez v4, :cond_1c

    const/4 v4, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v4, 0x0

    :goto_1d
    if-nez v4, :cond_26

    invoke-static {v2}, Lstudio/guild/preview/HardwareIdentity;->sha256Hex([B)Ljava/lang/String;

    move-result-object v0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_24

    goto :goto_26

    :catchall_24
    move-object v2, v3

    goto :goto_32

    :cond_26
    :goto_26
    :try_start_26
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v1, :cond_2e

    invoke-virtual {v3}, Landroid/media/MediaDrm;->release()V

    goto :goto_41

    :cond_2e
    invoke-virtual {v3}, Landroid/media/MediaDrm;->release()V

    goto :goto_41

    :catchall_32
    :goto_32
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v1, :cond_3c

    if-eqz v2, :cond_41

    invoke-virtual {v2}, Landroid/media/MediaDrm;->release()V

    goto :goto_41

    :cond_3c
    if-eqz v2, :cond_41

    invoke-virtual {v2}, Landroid/media/MediaDrm;->release()V
    :try_end_41
    .catchall {:try_start_26 .. :try_end_41} :catchall_41

    :catchall_41
    :cond_41
    :goto_41
    return-object v0
.end method

.method public static final sha256Bytes([B)[B
    .registers 2

    const-string v0, "data"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    const-string v0, "digest(...)"

    invoke-static {v0, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0
.end method

.method public static final sha256Hex([B)Ljava/lang/String;
    .registers 6

    const-string v0, "data"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0}, Lstudio/guild/preview/HardwareIdentity;->sha256Bytes([B)[B

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_13
    if-ge v2, v1, :cond_32

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x1

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%02x"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    :cond_32
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "toString(...)"

    invoke-static {v0, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0
.end method


# virtual methods
.method public final generateAttestedKeyPairs(Ljava/lang/String;)Lo/w0;
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "gg_v2_device_wrap"

    const-string v3, "gg_v2_device_sign"

    const-string v4, "challengeUtf8"

    invoke-static {v4, v1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v4, Lo/k;->a:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    const-string v5, "getBytes(...)"

    invoke-static {v5, v4}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v6, "AndroidKeyStore"

    invoke-static {v6}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    :try_start_22
    invoke-virtual {v6, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2b

    invoke-virtual {v6, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_2b
    .catchall {:try_start_22 .. :try_end_2b} :catchall_2b

    :catchall_2b
    :cond_2b
    :try_start_2b
    invoke-virtual {v6, v2}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_34

    invoke-virtual {v6, v2}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_34
    .catchall {:try_start_2b .. :try_end_34} :catchall_34

    :catchall_34
    :cond_34
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x1c

    const/4 v10, 0x0

    if-lt v8, v9, :cond_4b

    const/4 v8, 0x1

    :try_start_3c
    invoke-direct {v0, v4, v8}, Lstudio/guild/preview/HardwareIdentity;->generateEcSigningKey([BZ)V
    :try_end_3f
    .catchall {:try_start_3c .. :try_end_3f} :catchall_40

    goto :goto_43

    :catchall_40
    invoke-direct {v0, v4, v10}, Lstudio/guild/preview/HardwareIdentity;->generateEcSigningKey([BZ)V

    :goto_43
    :try_start_43
    invoke-direct {v0, v4, v8}, Lstudio/guild/preview/HardwareIdentity;->generateRsaWrapKey([BZ)V
    :try_end_46
    .catchall {:try_start_43 .. :try_end_46} :catchall_47

    goto :goto_51

    :catchall_47
    invoke-direct {v0, v4, v10}, Lstudio/guild/preview/HardwareIdentity;->generateRsaWrapKey([BZ)V

    goto :goto_51

    :cond_4b
    invoke-direct {v0, v4, v10}, Lstudio/guild/preview/HardwareIdentity;->generateEcSigningKey([BZ)V

    invoke-direct {v0, v4, v10}, Lstudio/guild/preview/HardwareIdentity;->generateRsaWrapKey([BZ)V

    :goto_51
    invoke-virtual {v6, v7}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    invoke-virtual {v6, v3}, Ljava/security/KeyStore;->getCertificateChain(Ljava/lang/String;)[Ljava/security/cert/Certificate;

    move-result-object v4

    if-eqz v4, :cond_137

    invoke-virtual {v6, v2}, Ljava/security/KeyStore;->getCertificateChain(Ljava/lang/String;)[Ljava/security/cert/Certificate;

    move-result-object v2

    if-eqz v2, :cond_12f

    array-length v8, v4

    const/4 v9, 0x2

    if-lt v8, v9, :cond_127

    array-length v8, v2

    if-lt v8, v9, :cond_127

    aget-object v8, v4, v10

    invoke-virtual {v8}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v8

    invoke-interface {v8}, Ljava/security/Key;->getEncoded()[B

    move-result-object v8

    aget-object v11, v2, v10

    invoke-virtual {v11}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v11

    invoke-interface {v11}, Ljava/security/Key;->getEncoded()[B

    move-result-object v11

    array-length v12, v8

    array-length v13, v11

    add-int/2addr v12, v13

    new-array v12, v12, [B

    array-length v13, v8

    invoke-static {v8, v10, v12, v10, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v8, v8

    array-length v13, v11

    invoke-static {v11, v10, v12, v8, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v12}, Lstudio/guild/preview/HardwareIdentity;->sha256Bytes([B)[B

    move-result-object v8

    const/16 v12, 0xb

    invoke-static {v8, v12}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v14

    invoke-static {v11}, Lstudio/guild/preview/HardwareIdentity;->sha256Hex([B)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v6, v3, v7}, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;

    move-result-object v3

    instance-of v6, v3, Ljava/security/PrivateKey;

    if-eqz v6, :cond_a2

    move-object v7, v3

    check-cast v7, Ljava/security/PrivateKey;

    :cond_a2
    if-eqz v7, :cond_11f

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "ATTEST_V2:"

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lo/k;->a:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-static {v5, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v3, "SHA256withECDSA"

    invoke-static {v3}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/security/Signature;->initSign(Ljava/security/PrivateKey;)V

    invoke-virtual {v3, v1}, Ljava/security/Signature;->update([B)V

    invoke-virtual {v3}, Ljava/security/Signature;->sign()[B

    move-result-object v1

    invoke-static {v14}, Lo/a1;->d(Ljava/lang/Object;)V

    new-instance v3, Ljava/util/ArrayList;

    array-length v5, v4

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    array-length v5, v4

    move v6, v10

    :goto_de
    if-ge v6, v5, :cond_f0

    aget-object v7, v4, v6

    invoke-virtual {v7}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object v7

    invoke-static {v7, v9}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_de

    :cond_f0
    new-instance v4, Ljava/util/ArrayList;

    array-length v5, v2

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    array-length v5, v2

    :goto_f7
    if-ge v10, v5, :cond_109

    aget-object v6, v2, v10

    invoke-virtual {v6}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object v6

    invoke-static {v6, v9}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    goto :goto_f7

    :cond_109
    invoke-static {v1, v9}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    const-string v2, "encodeToString(...)"

    invoke-static {v2, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v2, Lo/w0;

    move-object v13, v2

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    move-object/from16 v18, v1

    invoke-direct/range {v13 .. v18}, Lo/w0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;)V

    return-object v2

    :cond_11f
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Signing private key missing from Keystore"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_127
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Device does not support hardware Key Attestation"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_12f
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Wrap key attestation chain unavailable"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_137
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Signing key attestation chain unavailable"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final getWrapPrivateKey()Ljava/security/PrivateKey;
    .registers 4

    const-string v0, "AndroidKeyStore"

    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    const-string v2, "gg_v2_device_wrap"

    invoke-virtual {v0, v2, v1}, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;

    move-result-object v0

    instance-of v2, v0, Ljava/security/PrivateKey;

    if-eqz v2, :cond_17

    move-object v1, v0

    check-cast v1, Ljava/security/PrivateKey;

    :cond_17
    if-eqz v1, :cond_1a

    return-object v1

    :cond_1a
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Device wrap private key missing"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final signCanonicalRequest(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;[B)Ljava/lang/String;
    .registers 10

    const-string v0, "method"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "pathWithQuery"

    invoke-static {v0, p2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "nonce"

    invoke-static {v0, p5}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "bodyBytes"

    invoke-static {v0, p6}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "AndroidKeyStore"

    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    const-string v2, "gg_v2_device_sign"

    invoke-virtual {v0, v2, v1}, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;

    move-result-object v0

    instance-of v2, v0, Ljava/security/PrivateKey;

    if-eqz v2, :cond_2b

    move-object v1, v0

    check-cast v1, Ljava/security/PrivateKey;

    :cond_2b
    if-eqz v1, :cond_88

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "toUpperCase(...)"

    invoke-static {v0, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p6}, Lstudio/guild/preview/HardwareIdentity;->sha256Hex([B)Ljava/lang/String;

    move-result-object p6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SHA256withECDSA"

    invoke-static {p2}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/security/Signature;->initSign(Ljava/security/PrivateKey;)V

    sget-object p3, Lo/k;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const-string p3, "getBytes(...)"

    invoke-static {p3, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p2, p1}, Ljava/security/Signature;->update([B)V

    invoke-virtual {p2}, Ljava/security/Signature;->sign()[B

    move-result-object p1

    const/4 p2, 0x2

    invoke-static {p1, p2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    const-string p2, "encodeToString(...)"

    invoke-static {p2, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p1

    :cond_88
    new-instance p1, Ljava/lang/SecurityException;

    const-string p2, "Device signing key missing"

    invoke-direct {p1, p2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
