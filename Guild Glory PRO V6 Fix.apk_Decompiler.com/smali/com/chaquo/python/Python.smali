###### Class com.chaquo.python.Python (com.chaquo.python.Python)
.class public Lcom/chaquo/python/Python;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chaquo/python/Python$Platform;
    }
.end annotation


# static fields
.field private static failed:Z

.field private static instance:Lcom/chaquo/python/Python;

.field private static platform:Lcom/chaquo/python/Python$Platform;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/chaquo/python/Python;

    invoke-direct {v0}, Lcom/chaquo/python/Python;-><init>()V

    sput-object v0, Lcom/chaquo/python/Python;->instance:Lcom/chaquo/python/Python;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized getInstance()Lcom/chaquo/python/Python;
    .registers 2

    const-class v0, Lcom/chaquo/python/Python;

    monitor-enter v0

    :try_start_3
    invoke-static {}, Lcom/chaquo/python/Python;->isStarted()Z

    move-result v1

    if-nez v1, :cond_14

    new-instance v1, Lcom/chaquo/python/GenericPlatform;

    invoke-direct {v1}, Lcom/chaquo/python/GenericPlatform;-><init>()V

    invoke-static {v1}, Lcom/chaquo/python/Python;->start(Lcom/chaquo/python/Python$Platform;)V

    goto :goto_14

    :catchall_12
    move-exception v1

    goto :goto_18

    :cond_14
    :goto_14
    sget-object v1, Lcom/chaquo/python/Python;->instance:Lcom/chaquo/python/Python;
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_12

    monitor-exit v0

    return-object v1

    :goto_18
    :try_start_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_12

    throw v1
.end method

.method private native getModuleNative(Ljava/lang/String;)J
.end method

.method public static declared-synchronized getPlatform()Lcom/chaquo/python/Python$Platform;
    .registers 2

    const-class v0, Lcom/chaquo/python/Python;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/chaquo/python/Python;->platform:Lcom/chaquo/python/Python$Platform;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    :try_start_8
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_8 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public static declared-synchronized isStarted()Z
    .registers 2

    const-class v0, Lcom/chaquo/python/Python;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/chaquo/python/Python;->platform:Lcom/chaquo/python/Python$Platform;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_c

    if-eqz v1, :cond_9

    const/4 v1, 0x1

    goto :goto_a

    :cond_9
    const/4 v1, 0x0

    :goto_a
    monitor-exit v0

    return v1

    :catchall_c
    move-exception v1

    :try_start_d
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_c

    throw v1
.end method

.method public static declared-synchronized start(Lcom/chaquo/python/Python$Platform;)V
    .registers 3

    const-class v0, Lcom/chaquo/python/Python;

    monitor-enter v0

    :try_start_3
    invoke-static {}, Lcom/chaquo/python/Python;->isStarted()Z

    move-result v1

    if-nez v1, :cond_2c

    sget-boolean v1, Lcom/chaquo/python/Python;->failed:Z
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_22

    if-nez v1, :cond_24

    :try_start_d
    invoke-virtual {p0}, Lcom/chaquo/python/Python$Platform;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chaquo/python/Python;->startNative(Lcom/chaquo/python/Python$Platform;Ljava/lang/String;)V

    sget-object v1, Lcom/chaquo/python/Python;->instance:Lcom/chaquo/python/Python;

    invoke-virtual {p0, v1}, Lcom/chaquo/python/Python$Platform;->onStart(Lcom/chaquo/python/Python;)V

    sput-object p0, Lcom/chaquo/python/Python;->platform:Lcom/chaquo/python/Python$Platform;
    :try_end_1b
    .catchall {:try_start_d .. :try_end_1b} :catchall_1d

    monitor-exit v0

    return-void

    :catchall_1d
    move-exception p0

    const/4 v1, 0x1

    :try_start_1f
    sput-boolean v1, Lcom/chaquo/python/Python;->failed:Z

    throw p0

    :catchall_22
    move-exception p0

    goto :goto_34

    :cond_24
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Python startup previously failed, and cannot be retried"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Python already started"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_1f .. :try_end_35} :catchall_22

    throw p0
.end method

.method private static native startNative(Lcom/chaquo/python/Python$Platform;Ljava/lang/String;)V
.end method


# virtual methods
.method public getBuiltins()Lcom/chaquo/python/PyObject;
    .registers 2

    const-string v0, "builtins"

    invoke-virtual {p0, v0}, Lcom/chaquo/python/Python;->getModule(Ljava/lang/String;)Lcom/chaquo/python/PyObject;

    move-result-object v0

    return-object v0
.end method

.method public getModule(Ljava/lang/String;)Lcom/chaquo/python/PyObject;
    .registers 4

    invoke-direct {p0, p1}, Lcom/chaquo/python/Python;->getModuleNative(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/chaquo/python/PyObject;->getInstance(J)Lcom/chaquo/python/PyObject;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

###### Class com.chaquo.python.Python.Platform (com.chaquo.python.Python$Platform)
.class public Lcom/chaquo/python/Python$Platform;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chaquo/python/Python;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Platform"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getPath()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public onStart(Lcom/chaquo/python/Python;)V
    .registers 2

    return-void
.end method
