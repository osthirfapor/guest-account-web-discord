###### Class studio.guild.preview.NativeVault (studio.guild.preview.NativeVault)
.class public final Lstudio/guild/preview/NativeVault;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lstudio/guild/preview/NativeVault;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lstudio/guild/preview/NativeVault;

    invoke-direct {v0}, Lstudio/guild/preview/NativeVault;-><init>()V

    sput-object v0, Lstudio/guild/preview/NativeVault;->INSTANCE:Lstudio/guild/preview/NativeVault;

    const-string v0, "render_core"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final native readKeyServerConfig(Landroid/content/Context;I)Ljava/lang/String;
.end method

.method public static final native readSlot(I)Ljava/lang/String;
.end method

.method public static final native verifyKeyToken(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
.end method
