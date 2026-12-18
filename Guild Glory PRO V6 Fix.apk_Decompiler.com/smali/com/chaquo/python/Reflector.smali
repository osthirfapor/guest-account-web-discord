###### Class com.chaquo.python.Reflector (com.chaquo.python.Reflector)
.class public Lcom/chaquo/python/Reflector;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static instances:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/chaquo/python/Reflector;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private classes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation
.end field

.field private fields:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field private final klass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private methods:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Member;",
            ">;"
        }
    .end annotation
.end field

.field private multipleMethods:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/reflect/Member;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/chaquo/python/Reflector;->instances:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>(Ljava/lang/Class;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chaquo/python/Reflector;->klass:Ljava/lang/Class;

    return-void
.end method

.method private getDeclaredFields()Ljava/util/Collection;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/chaquo/python/Reflector;->klass:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0
    :try_end_a
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_a} :catch_b

    return-object v0

    :catch_b
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    :try_start_10
    iget-object v1, p0, Lcom/chaquo/python/Reflector;->klass:Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_18
    if-ge v3, v2, :cond_2d

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v5

    iget-object v6, p0, Lcom/chaquo/python/Reflector;->klass:Ljava/lang/Class;
    :try_end_22
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_10 .. :try_end_22} :catch_2d

    if-ne v5, v6, :cond_2a

    :try_start_24
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_2a
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_24 .. :try_end_2a} :catch_2a

    :catch_2a
    :cond_2a
    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    :catch_2d
    :cond_2d
    return-object v0
.end method

.method private getDeclaredMethods()Ljava/util/Collection;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/chaquo/python/Reflector;->klass:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0
    :try_end_a
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_a} :catch_b

    return-object v0

    :catch_b
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    :try_start_10
    iget-object v1, p0, Lcom/chaquo/python/Reflector;->klass:Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_18
    if-ge v3, v2, :cond_30

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v5

    iget-object v6, p0, Lcom/chaquo/python/Reflector;->klass:Ljava/lang/Class;
    :try_end_22
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_10 .. :try_end_22} :catch_30

    if-ne v5, v6, :cond_2d

    :try_start_24
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_2d
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_24 .. :try_end_2d} :catch_2d

    :catch_2d
    :cond_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    :catch_30
    :cond_30
    iget-object v1, p0, Lcom/chaquo/python/Reflector;->klass:Ljava/lang/Class;

    :cond_32
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_62

    invoke-static {v1}, Lcom/chaquo/python/Reflector;->getInstance(Ljava/lang/Class;)Lcom/chaquo/python/Reflector;

    move-result-object v2

    invoke-direct {v2}, Lcom/chaquo/python/Reflector;->getDeclaredMethods()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :catch_44
    :goto_44
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_32

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/reflect/Method;

    :try_start_50
    iget-object v4, p0, Lcom/chaquo/python/Reflector;->klass:Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v4, v5, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_61
    .catch Ljava/lang/NoSuchMethodException; {:try_start_50 .. :try_end_61} :catch_44

    goto :goto_44

    :cond_62
    return-object v0
.end method

.method public static getInstance(Ljava/lang/Class;)Lcom/chaquo/python/Reflector;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/chaquo/python/Reflector;"
        }
    .end annotation

    sget-object v0, Lcom/chaquo/python/Reflector;->instances:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chaquo/python/Reflector;

    if-eqz v0, :cond_b

    return-object v0

    :cond_b
    new-instance v0, Lcom/chaquo/python/Reflector;

    invoke-direct {v0, p0}, Lcom/chaquo/python/Reflector;-><init>(Ljava/lang/Class;)V

    sget-object v1, Lcom/chaquo/python/Reflector;->instances:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private isAccessible(I)Z
    .registers 2

    .line 1
    and-int/lit8 p1, p1, 0x5

    if-eqz p1, :cond_6

    const/4 p1, 0x1

    goto :goto_7

    :cond_6
    const/4 p1, 0x0

    :goto_7
    return p1
.end method

.method private isAccessible(Ljava/lang/reflect/Member;)Z
    .registers 4

    .line 2
    invoke-interface {p1}, Ljava/lang/reflect/Member;->getModifiers()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/chaquo/python/Reflector;->isAccessible(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 3
    :cond_c
    invoke-interface {p1}, Ljava/lang/reflect/Member;->isSynthetic()Z

    move-result p1

    if-eqz p1, :cond_13

    return v1

    :cond_13
    const/4 p1, 0x1

    return p1
.end method

.method private loadClasses()V
    .registers 7

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chaquo/python/Reflector;->classes:Ljava/util/Map;

    iget-object v0, p0, Lcom/chaquo/python/Reflector;->klass:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredClasses()[Ljava/lang/Class;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v1, :cond_30

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/Class;->getModifiers()I

    move-result v4

    invoke-direct {p0, v4}, Lcom/chaquo/python/Reflector;->isAccessible(I)Z

    move-result v4

    if-eqz v4, :cond_2d

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_28

    goto :goto_2d

    :cond_28
    iget-object v5, p0, Lcom/chaquo/python/Reflector;->classes:Ljava/util/Map;

    invoke-interface {v5, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2d
    :goto_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_30
    return-void
.end method

.method private loadFields()V
    .registers 5

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chaquo/python/Reflector;->fields:Ljava/util/Map;

    invoke-direct {p0}, Lcom/chaquo/python/Reflector;->getDeclaredFields()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Field;

    invoke-direct {p0, v1}, Lcom/chaquo/python/Reflector;->isAccessible(Ljava/lang/reflect/Member;)Z

    move-result v2

    if-eqz v2, :cond_f

    iget-object v2, p0, Lcom/chaquo/python/Reflector;->fields:Ljava/util/Map;

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f

    :cond_2b
    return-void
.end method

.method private loadMethod(Ljava/lang/reflect/Member;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/chaquo/python/Reflector;->methods:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Member;

    if-eqz v0, :cond_1b

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/chaquo/python/Reflector;->multipleMethods:Ljava/util/Map;

    invoke-interface {p1, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2e

    :cond_1b
    iget-object v0, p0, Lcom/chaquo/python/Reflector;->multipleMethods:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_29

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2e

    :cond_29
    iget-object v0, p0, Lcom/chaquo/python/Reflector;->methods:Ljava/util/Map;

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_2e
    return-void
.end method

.method private loadMethods()V
    .registers 6

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chaquo/python/Reflector;->methods:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chaquo/python/Reflector;->multipleMethods:Ljava/util/Map;

    iget-object v0, p0, Lcom/chaquo/python/Reflector;->klass:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_16
    if-ge v2, v1, :cond_28

    aget-object v3, v0, v2

    invoke-direct {p0, v3}, Lcom/chaquo/python/Reflector;->isAccessible(Ljava/lang/reflect/Member;)Z

    move-result v4

    if-eqz v4, :cond_25

    const-string v4, "<init>"

    invoke-direct {p0, v3, v4}, Lcom/chaquo/python/Reflector;->loadMethod(Ljava/lang/reflect/Member;Ljava/lang/String;)V

    :cond_25
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_28
    invoke-direct {p0}, Lcom/chaquo/python/Reflector;->getDeclaredMethods()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_30
    :goto_30
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Method;

    invoke-direct {p0, v1}, Lcom/chaquo/python/Reflector;->isAccessible(Ljava/lang/reflect/Member;)Z

    move-result v2

    if-eqz v2, :cond_30

    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/chaquo/python/Reflector;->loadMethod(Ljava/lang/reflect/Member;Ljava/lang/String;)V

    goto :goto_30

    :cond_4a
    return-void
.end method


# virtual methods
.method public declared-synchronized dir()[Ljava/lang/String;
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/chaquo/python/Reflector;->methods:Ljava/util/Map;

    if-nez v0, :cond_b

    invoke-direct {p0}, Lcom/chaquo/python/Reflector;->loadMethods()V

    goto :goto_b

    :catchall_9
    move-exception v0

    goto :goto_4d

    :cond_b
    :goto_b
    iget-object v0, p0, Lcom/chaquo/python/Reflector;->fields:Ljava/util/Map;

    if-nez v0, :cond_12

    invoke-direct {p0}, Lcom/chaquo/python/Reflector;->loadFields()V

    :cond_12
    iget-object v0, p0, Lcom/chaquo/python/Reflector;->classes:Ljava/util/Map;

    if-nez v0, :cond_19

    invoke-direct {p0}, Lcom/chaquo/python/Reflector;->loadClasses()V

    :cond_19
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iget-object v1, p0, Lcom/chaquo/python/Reflector;->methods:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    iget-object v1, p0, Lcom/chaquo/python/Reflector;->multipleMethods:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    iget-object v1, p0, Lcom/chaquo/python/Reflector;->fields:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    iget-object v1, p0, Lcom/chaquo/python/Reflector;->classes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;
    :try_end_4b
    .catchall {:try_start_1 .. :try_end_4b} :catchall_9

    monitor-exit p0

    return-object v0

    :goto_4d
    :try_start_4d
    monitor-exit p0
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_9

    throw v0
.end method

.method public declared-synchronized getField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/chaquo/python/Reflector;->fields:Ljava/util/Map;

    if-nez v0, :cond_b

    invoke-direct {p0}, Lcom/chaquo/python/Reflector;->loadFields()V

    goto :goto_b

    :catchall_9
    move-exception p1

    goto :goto_15

    :cond_b
    :goto_b
    iget-object v0, p0, Lcom/chaquo/python/Reflector;->fields:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/reflect/Field;
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_9

    monitor-exit p0

    return-object p1

    :goto_15
    :try_start_15
    monitor-exit p0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_9

    throw p1
.end method

.method public declared-synchronized getMethods(Ljava/lang/String;)[Ljava/lang/reflect/Member;
    .registers 4

    const/4 v0, 0x0

    monitor-enter p0

    :try_start_2
    iget-object v1, p0, Lcom/chaquo/python/Reflector;->methods:Ljava/util/Map;

    if-nez v1, :cond_c

    invoke-direct {p0}, Lcom/chaquo/python/Reflector;->loadMethods()V

    goto :goto_c

    :catchall_a
    move-exception p1

    goto :goto_34

    :cond_c
    :goto_c
    iget-object v1, p0, Lcom/chaquo/python/Reflector;->multipleMethods:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_20

    new-array p1, v0, [Ljava/lang/reflect/Member;

    invoke-interface {v1, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/reflect/Member;
    :try_end_1e
    .catchall {:try_start_2 .. :try_end_1e} :catchall_a

    monitor-exit p0

    return-object p1

    :cond_20
    :try_start_20
    iget-object v1, p0, Lcom/chaquo/python/Reflector;->methods:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/reflect/Member;

    if-eqz p1, :cond_31

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/reflect/Member;

    aput-object p1, v1, v0
    :try_end_2f
    .catchall {:try_start_20 .. :try_end_2f} :catchall_a

    monitor-exit p0

    return-object v1

    :cond_31
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    :goto_34
    :try_start_34
    monitor-exit p0
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_a

    throw p1
.end method

.method public declared-synchronized getNestedClass(Ljava/lang/String;)Ljava/lang/Class;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/chaquo/python/Reflector;->classes:Ljava/util/Map;

    if-nez v0, :cond_b

    invoke-direct {p0}, Lcom/chaquo/python/Reflector;->loadClasses()V

    goto :goto_b

    :catchall_9
    move-exception p1

    goto :goto_15

    :cond_b
    :goto_b
    iget-object v0, p0, Lcom/chaquo/python/Reflector;->classes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Class;
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_9

    monitor-exit p0

    return-object p1

    :goto_15
    :try_start_15
    monitor-exit p0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_9

    throw p1
.end method
