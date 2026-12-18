###### Class com.chaquo.python.PyObject (com.chaquo.python.PyObject)
.class public Lcom/chaquo/python/PyObject;
.super Ljava/util/AbstractMap;
.source "SourceFile"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractMap<",
        "Ljava/lang/String;",
        "Lcom/chaquo/python/PyObject;",
        ">;",
        "Ljava/lang/AutoCloseable;"
    }
.end annotation


# static fields
.field private static final cache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/chaquo/python/PyObject;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field public addr:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/chaquo/python/PyObject;->cache:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>(J)V
    .registers 3

    invoke-direct {p0}, Ljava/util/AbstractMap;-><init>()V

    iput-wide p1, p0, Lcom/chaquo/python/PyObject;->addr:J

    return-void
.end method

.method public static varargs _chaquopyCall(Lcom/chaquo/python/StaticProxy;Ljava/lang/String;[Ljava/lang/Object;)Lcom/chaquo/python/PyObject;
    .registers 3

    :try_start_0
    invoke-static {p0}, Lcom/chaquo/python/PyObject;->fromJava(Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/chaquo/python/PyObject;->callAttrThrows(Ljava/lang/String;[Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    move-result-object p0
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_8} :catch_d
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_8} :catch_b
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return-object p0

    :catchall_9
    move-exception p0

    goto :goto_f

    :catch_b
    move-exception p0

    goto :goto_15

    :catch_d
    move-exception p0

    goto :goto_15

    :goto_f
    new-instance p1, Ljava/lang/reflect/UndeclaredThrowableException;

    invoke-direct {p1, p0}, Ljava/lang/reflect/UndeclaredThrowableException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :goto_15
    throw p0
.end method

.method public static synthetic access$000(Lcom/chaquo/python/PyObject;)Ljava/util/List;
    .registers 1

    invoke-direct {p0}, Lcom/chaquo/python/PyObject;->dir()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private varargs native callAttrThrowsNative(Ljava/lang/String;[Ljava/lang/Object;)J
.end method

.method private varargs native callThrowsNative([Ljava/lang/Object;)J
.end method

.method private native closeNative()V
.end method

.method private native containsKeyNative(Ljava/lang/String;)Z
.end method

.method private native dir()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public static fromJava(Ljava/lang/Object;)Lcom/chaquo/python/PyObject;
    .registers 3

    invoke-static {p0}, Lcom/chaquo/python/PyObject;->fromJavaNative(Ljava/lang/Object;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/chaquo/python/PyObject;->getInstance(J)Lcom/chaquo/python/PyObject;

    move-result-object p0

    return-object p0
.end method

.method private static native fromJavaNative(Ljava/lang/Object;)J
.end method

.method public static getInstance(J)Lcom/chaquo/python/PyObject;
    .registers 4

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    sget-object v0, Lcom/chaquo/python/PyObject;->cache:Ljava/util/Map;

    monitor-enter v0

    :try_start_b
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_23

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chaquo/python/PyObject;

    if-eqz v1, :cond_23

    monitor-exit v0

    return-object v1

    :catchall_21
    move-exception p0

    goto :goto_36

    :cond_23
    new-instance v1, Lcom/chaquo/python/PyObject;

    invoke-direct {v1, p0, p1}, Lcom/chaquo/python/PyObject;-><init>(J)V

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-object v1

    :goto_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_b .. :try_end_37} :catchall_21

    throw p0
.end method

.method private native getNative(Ljava/lang/String;)J
.end method

.method private native putNative(Ljava/lang/String;Ljava/lang/Object;)J
.end method

.method private native removeNative(Ljava/lang/String;)J
.end method

.method private native typeNative()J
.end method


# virtual methods
.method public asList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chaquo/python/PyObject;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/chaquo/python/PyList;

    invoke-direct {v0, p0}, Lcom/chaquo/python/PyList;-><init>(Lcom/chaquo/python/PyObject;)V

    return-object v0
.end method

.method public asMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lcom/chaquo/python/PyObject;",
            "Lcom/chaquo/python/PyObject;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/chaquo/python/PyMap;

    invoke-direct {v0, p0}, Lcom/chaquo/python/PyMap;-><init>(Lcom/chaquo/python/PyObject;)V

    return-object v0
.end method

.method public asSet()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/chaquo/python/PyObject;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/chaquo/python/PySet;

    invoke-direct {v0, p0}, Lcom/chaquo/python/PySet;-><init>(Lcom/chaquo/python/PyObject;)V

    return-object v0
.end method

.method public varargs call([Ljava/lang/Object;)Lcom/chaquo/python/PyObject;
    .registers 3

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/chaquo/python/PyObject;->callThrows([Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    move-result-object p1
    :try_end_4
    .catch Lcom/chaquo/python/PyException; {:try_start_0 .. :try_end_4} :catch_c
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return-object p1

    :catchall_5
    move-exception p1

    new-instance v0, Lcom/chaquo/python/PyException;

    invoke-direct {v0, p1}, Lcom/chaquo/python/PyException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :catch_c
    move-exception p1

    throw p1
.end method

.method public varargs callAttr(Ljava/lang/String;[Ljava/lang/Object;)Lcom/chaquo/python/PyObject;
    .registers 3

    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/chaquo/python/PyObject;->callAttrThrows(Ljava/lang/String;[Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    move-result-object p1
    :try_end_4
    .catch Lcom/chaquo/python/PyException; {:try_start_0 .. :try_end_4} :catch_c
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return-object p1

    :catchall_5
    move-exception p1

    new-instance p2, Lcom/chaquo/python/PyException;

    invoke-direct {p2, p1}, Lcom/chaquo/python/PyException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :catch_c
    move-exception p1

    throw p1
.end method

.method public varargs callAttrThrows(Ljava/lang/String;[Ljava/lang/Object;)Lcom/chaquo/python/PyObject;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/chaquo/python/PyObject;->callAttrThrowsNative(Ljava/lang/String;[Ljava/lang/Object;)J

    move-result-wide p1

    invoke-static {p1, p2}, Lcom/chaquo/python/PyObject;->getInstance(J)Lcom/chaquo/python/PyObject;

    move-result-object p1

    return-object p1
.end method

.method public varargs callThrows([Ljava/lang/Object;)Lcom/chaquo/python/PyObject;
    .registers 4

    invoke-direct {p0, p1}, Lcom/chaquo/python/PyObject;->callThrowsNative([Ljava/lang/Object;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/chaquo/python/PyObject;->getInstance(J)Lcom/chaquo/python/PyObject;

    move-result-object p1

    return-object p1
.end method

.method public clear()V
    .registers 1

    invoke-super {p0}, Ljava/util/AbstractMap;->clear()V

    return-void
.end method

.method public close()V
    .registers 7

    iget-wide v0, p0, Lcom/chaquo/python/PyObject;->addr:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_9

    return-void

    :cond_9
    sget-object v0, Lcom/chaquo/python/PyObject;->cache:Ljava/util/Map;

    monitor-enter v0

    :try_start_c
    iget-wide v4, p0, Lcom/chaquo/python/PyObject;->addr:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_30

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chaquo/python/PyObject;

    if-eqz v4, :cond_30

    if-eq v4, p0, :cond_30

    iget-wide v4, p0, Lcom/chaquo/python/PyObject;->addr:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_30

    :catchall_2e
    move-exception v1

    goto :goto_37

    :cond_30
    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_c .. :try_end_31} :catchall_2e

    invoke-direct {p0}, Lcom/chaquo/python/PyObject;->closeNative()V

    iput-wide v2, p0, Lcom/chaquo/python/PyObject;->addr:J

    return-void

    :goto_37
    :try_start_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_2e

    throw v1
.end method

.method public containsKey(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/chaquo/python/PyObject;->containsKeyNative(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public containsValue(Ljava/lang/Object;)Z
    .registers 2

    invoke-static {p1}, Lcom/chaquo/python/PyObject;->fromJava(Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    move-result-object p1

    invoke-super {p0, p1}, Ljava/util/AbstractMap;->containsValue(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public entrySet()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Lcom/chaquo/python/PyObject;",
            ">;>;"
        }
    .end annotation

    new-instance v0, Lcom/chaquo/python/PyObject$1;

    invoke-direct {v0, p0}, Lcom/chaquo/python/PyObject$1;-><init>(Lcom/chaquo/python/PyObject;)V

    return-object v0
.end method

.method public native equals(Ljava/lang/Object;)Z
.end method

.method public finalize()V
    .registers 1

    invoke-virtual {p0}, Lcom/chaquo/python/PyObject;->close()V

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void
.end method

.method public get(Ljava/lang/Object;)Lcom/chaquo/python/PyObject;
    .registers 4

    .line 2
    check-cast p1, Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/chaquo/python/PyObject;->getNative(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/chaquo/python/PyObject;->getInstance(J)Lcom/chaquo/python/PyObject;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lcom/chaquo/python/PyObject;->get(Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    move-result-object p1

    return-object p1
.end method

.method public native hashCode()I
.end method

.method public native id()J
.end method

.method public isEmpty()Z
    .registers 2

    invoke-super {p0}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public keySet()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-super {p0}, Ljava/util/AbstractMap;->keySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public put(Ljava/lang/String;Lcom/chaquo/python/PyObject;)Lcom/chaquo/python/PyObject;
    .registers 3

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/chaquo/python/PyObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    move-result-object p1

    return-object p1
.end method

.method public put(Ljava/lang/String;Ljava/lang/Object;)Lcom/chaquo/python/PyObject;
    .registers 3

    .line 3
    invoke-direct {p0, p1, p2}, Lcom/chaquo/python/PyObject;->putNative(Ljava/lang/String;Ljava/lang/Object;)J

    move-result-wide p1

    invoke-static {p1, p2}, Lcom/chaquo/python/PyObject;->getInstance(J)Lcom/chaquo/python/PyObject;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 1
    check-cast p1, Ljava/lang/String;

    check-cast p2, Lcom/chaquo/python/PyObject;

    invoke-virtual {p0, p1, p2}, Lcom/chaquo/python/PyObject;->put(Ljava/lang/String;Lcom/chaquo/python/PyObject;)Lcom/chaquo/python/PyObject;

    move-result-object p1

    return-object p1
.end method

.method public remove(Ljava/lang/Object;)Lcom/chaquo/python/PyObject;
    .registers 4

    .line 2
    check-cast p1, Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/chaquo/python/PyObject;->removeNative(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/chaquo/python/PyObject;->getInstance(J)Lcom/chaquo/python/PyObject;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic remove(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lcom/chaquo/python/PyObject;->remove(Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    move-result-object p1

    return-object p1
.end method

.method public native repr()Ljava/lang/String;
.end method

.method public native toBoolean()Z
.end method

.method public native toByte()B
.end method

.method public native toChar()C
.end method

.method public native toDouble()D
.end method

.method public native toFloat()F
.end method

.method public native toInt()I
.end method

.method public native toJava(Ljava/lang/Class;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation
.end method

.method public native toLong()J
.end method

.method public native toShort()S
.end method

.method public native toString()Ljava/lang/String;
.end method

.method public type()Lcom/chaquo/python/PyObject;
    .registers 3

    invoke-direct {p0}, Lcom/chaquo/python/PyObject;->typeNative()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/chaquo/python/PyObject;->getInstance(J)Lcom/chaquo/python/PyObject;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

###### Class com.chaquo.python.PyObject.AnonymousClass1 (com.chaquo.python.PyObject$1)
.class Lcom/chaquo/python/PyObject$1;
.super Ljava/util/AbstractSet;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chaquo/python/PyObject;->entrySet()Ljava/util/Set;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractSet<",
        "Ljava/util/Map$Entry<",
        "Ljava/lang/String;",
        "Lcom/chaquo/python/PyObject;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chaquo/python/PyObject;


# direct methods
.method public constructor <init>(Lcom/chaquo/python/PyObject;)V
    .registers 2

    iput-object p1, p0, Lcom/chaquo/python/PyObject$1;->this$0:Lcom/chaquo/python/PyObject;

    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Lcom/chaquo/python/PyObject;",
            ">;>;"
        }
    .end annotation

    new-instance v0, Lcom/chaquo/python/PyObject$1$1;

    invoke-direct {v0, p0}, Lcom/chaquo/python/PyObject$1$1;-><init>(Lcom/chaquo/python/PyObject$1;)V

    return-object v0
.end method

.method public size()I
    .registers 2

    iget-object v0, p0, Lcom/chaquo/python/PyObject$1;->this$0:Lcom/chaquo/python/PyObject;

    invoke-static {v0}, Lcom/chaquo/python/PyObject;->access$000(Lcom/chaquo/python/PyObject;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

###### Class com.chaquo.python.PyObject.AnonymousClass1.C00021 (com.chaquo.python.PyObject$1$1)
.class Lcom/chaquo/python/PyObject$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chaquo/python/PyObject$1;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/util/Map$Entry<",
        "Ljava/lang/String;",
        "Lcom/chaquo/python/PyObject;",
        ">;>;"
    }
.end annotation


# instance fields
.field i:I

.field keys:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$1:Lcom/chaquo/python/PyObject$1;


# direct methods
.method public constructor <init>(Lcom/chaquo/python/PyObject$1;)V
    .registers 2

    iput-object p1, p0, Lcom/chaquo/python/PyObject$1$1;->this$1:Lcom/chaquo/python/PyObject$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object p1, p1, Lcom/chaquo/python/PyObject$1;->this$0:Lcom/chaquo/python/PyObject;

    invoke-static {p1}, Lcom/chaquo/python/PyObject;->access$000(Lcom/chaquo/python/PyObject;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chaquo/python/PyObject$1$1;->keys:Ljava/util/List;

    const/4 p1, 0x0

    iput p1, p0, Lcom/chaquo/python/PyObject$1$1;->i:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 3

    iget v0, p0, Lcom/chaquo/python/PyObject$1$1;->i:I

    iget-object v1, p0, Lcom/chaquo/python/PyObject$1$1;->keys:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lcom/chaquo/python/PyObject$1$1;->next()Ljava/util/Map$Entry;

    move-result-object v0

    return-object v0
.end method

.method public next()Ljava/util/Map$Entry;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Lcom/chaquo/python/PyObject;",
            ">;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0}, Lcom/chaquo/python/PyObject$1$1;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 3
    new-instance v0, Lcom/chaquo/python/PyObject$1$1$1;

    invoke-direct {v0, p0}, Lcom/chaquo/python/PyObject$1$1$1;-><init>(Lcom/chaquo/python/PyObject$1$1;)V

    .line 4
    iget v1, p0, Lcom/chaquo/python/PyObject$1$1;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/chaquo/python/PyObject$1$1;->i:I

    return-object v0

    .line 5
    :cond_12
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .registers 4

    iget-object v0, p0, Lcom/chaquo/python/PyObject$1$1;->this$1:Lcom/chaquo/python/PyObject$1;

    iget-object v0, v0, Lcom/chaquo/python/PyObject$1;->this$0:Lcom/chaquo/python/PyObject;

    iget-object v1, p0, Lcom/chaquo/python/PyObject$1$1;->keys:Ljava/util/List;

    iget v2, p0, Lcom/chaquo/python/PyObject$1$1;->i:I

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chaquo/python/PyObject;->remove(Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    return-void
.end method

###### Class com.chaquo.python.PyObject.AnonymousClass1.C00021.C00031 (com.chaquo.python.PyObject$1$1$1)
.class Lcom/chaquo/python/PyObject$1$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Map$Entry;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chaquo/python/PyObject$1$1;->next()Ljava/util/Map$Entry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Map$Entry<",
        "Ljava/lang/String;",
        "Lcom/chaquo/python/PyObject;",
        ">;"
    }
.end annotation


# instance fields
.field key:Ljava/lang/String;

.field final synthetic this$2:Lcom/chaquo/python/PyObject$1$1;


# direct methods
.method public constructor <init>(Lcom/chaquo/python/PyObject$1$1;)V
    .registers 3

    iput-object p1, p0, Lcom/chaquo/python/PyObject$1$1$1;->this$2:Lcom/chaquo/python/PyObject$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lcom/chaquo/python/PyObject$1$1;->keys:Ljava/util/List;

    iget p1, p1, Lcom/chaquo/python/PyObject$1$1;->i:I

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lcom/chaquo/python/PyObject$1$1$1;->key:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public bridge synthetic getKey()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lcom/chaquo/python/PyObject$1$1$1;->getKey()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .registers 2

    .line 2
    iget-object v0, p0, Lcom/chaquo/python/PyObject$1$1$1;->key:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()Lcom/chaquo/python/PyObject;
    .registers 3

    .line 2
    iget-object v0, p0, Lcom/chaquo/python/PyObject$1$1$1;->this$2:Lcom/chaquo/python/PyObject$1$1;

    iget-object v0, v0, Lcom/chaquo/python/PyObject$1$1;->this$1:Lcom/chaquo/python/PyObject$1;

    iget-object v0, v0, Lcom/chaquo/python/PyObject$1;->this$0:Lcom/chaquo/python/PyObject;

    iget-object v1, p0, Lcom/chaquo/python/PyObject$1$1$1;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/chaquo/python/PyObject;->get(Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getValue()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lcom/chaquo/python/PyObject$1$1$1;->getValue()Lcom/chaquo/python/PyObject;

    move-result-object v0

    return-object v0
.end method

.method public setValue(Lcom/chaquo/python/PyObject;)Lcom/chaquo/python/PyObject;
    .registers 4

    .line 2
    iget-object v0, p0, Lcom/chaquo/python/PyObject$1$1$1;->this$2:Lcom/chaquo/python/PyObject$1$1;

    iget-object v0, v0, Lcom/chaquo/python/PyObject$1$1;->this$1:Lcom/chaquo/python/PyObject$1;

    iget-object v0, v0, Lcom/chaquo/python/PyObject$1;->this$0:Lcom/chaquo/python/PyObject;

    iget-object v1, p0, Lcom/chaquo/python/PyObject$1$1$1;->key:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/chaquo/python/PyObject;->put(Ljava/lang/String;Lcom/chaquo/python/PyObject;)Lcom/chaquo/python/PyObject;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    check-cast p1, Lcom/chaquo/python/PyObject;

    invoke-virtual {p0, p1}, Lcom/chaquo/python/PyObject$1$1$1;->setValue(Lcom/chaquo/python/PyObject;)Lcom/chaquo/python/PyObject;

    move-result-object p1

    return-object p1
.end method
