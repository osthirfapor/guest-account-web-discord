###### Class com.chaquo.python.PySet (com.chaquo.python.PySet)
.class Lcom/chaquo/python/PySet;
.super Ljava/util/AbstractSet;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractSet<",
        "Lcom/chaquo/python/PyObject;",
        ">;"
    }
.end annotation


# instance fields
.field private final methods:Lcom/chaquo/python/MethodCache;

.field private final obj:Lcom/chaquo/python/PyObject;


# direct methods
.method public constructor <init>(Lcom/chaquo/python/PyObject;)V
    .registers 3

    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    iput-object p1, p0, Lcom/chaquo/python/PySet;->obj:Lcom/chaquo/python/PyObject;

    new-instance v0, Lcom/chaquo/python/MethodCache;

    invoke-direct {v0, p1}, Lcom/chaquo/python/MethodCache;-><init>(Lcom/chaquo/python/PyObject;)V

    iput-object v0, p0, Lcom/chaquo/python/PySet;->methods:Lcom/chaquo/python/MethodCache;

    const-string p1, "__contains__"

    invoke-virtual {v0, p1}, Lcom/chaquo/python/MethodCache;->get(Ljava/lang/String;)Lcom/chaquo/python/PyObject;

    const-string p1, "__iter__"

    invoke-virtual {v0, p1}, Lcom/chaquo/python/MethodCache;->get(Ljava/lang/String;)Lcom/chaquo/python/PyObject;

    const-string p1, "__len__"

    invoke-virtual {v0, p1}, Lcom/chaquo/python/MethodCache;->get(Ljava/lang/String;)Lcom/chaquo/python/PyObject;

    return-void
.end method


# virtual methods
.method public add(Lcom/chaquo/python/PyObject;)Z
    .registers 4

    .line 2
    iget-object v0, p0, Lcom/chaquo/python/PySet;->methods:Lcom/chaquo/python/MethodCache;

    const-string v1, "add"

    invoke-virtual {v0, v1}, Lcom/chaquo/python/MethodCache;->get(Ljava/lang/String;)Lcom/chaquo/python/PyObject;

    move-result-object v0

    .line 3
    invoke-virtual {p0, p1}, Lcom/chaquo/python/PySet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    const/4 p1, 0x0

    return p1

    .line 4
    :cond_10
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/chaquo/python/PyObject;->call([Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    const/4 p1, 0x1

    return p1
.end method

.method public bridge synthetic add(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    check-cast p1, Lcom/chaquo/python/PyObject;

    invoke-virtual {p0, p1}, Lcom/chaquo/python/PySet;->add(Lcom/chaquo/python/PyObject;)Z

    move-result p1

    return p1
.end method

.method public clear()V
    .registers 3

    iget-object v0, p0, Lcom/chaquo/python/PySet;->methods:Lcom/chaquo/python/MethodCache;

    const-string v1, "clear"

    invoke-virtual {v0, v1}, Lcom/chaquo/python/MethodCache;->get(Ljava/lang/String;)Lcom/chaquo/python/PyObject;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/chaquo/python/PyObject;->call([Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lcom/chaquo/python/PySet;->methods:Lcom/chaquo/python/MethodCache;

    const-string v1, "__contains__"

    invoke-virtual {v0, v1}, Lcom/chaquo/python/MethodCache;->get(Ljava/lang/String;)Lcom/chaquo/python/PyObject;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/chaquo/python/PyObject;->call([Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chaquo/python/PyObject;->toBoolean()Z

    move-result p1

    return p1
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/chaquo/python/PyObject;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/chaquo/python/PySet$1;

    iget-object v1, p0, Lcom/chaquo/python/PySet;->methods:Lcom/chaquo/python/MethodCache;

    invoke-direct {v0, p0, v1}, Lcom/chaquo/python/PySet$1;-><init>(Lcom/chaquo/python/PySet;Lcom/chaquo/python/MethodCache;)V

    return-object v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/chaquo/python/PySet;->methods:Lcom/chaquo/python/MethodCache;

    const-string v1, "remove"

    invoke-virtual {v0, v1}, Lcom/chaquo/python/MethodCache;->get(Ljava/lang/String;)Lcom/chaquo/python/PyObject;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/chaquo/python/PyObject;->call([Ljava/lang/Object;)Lcom/chaquo/python/PyObject;
    :try_end_f
    .catch Lcom/chaquo/python/PyException; {:try_start_0 .. :try_end_f} :catch_11

    const/4 p1, 0x1

    return p1

    :catch_11
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "KeyError:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_20

    const/4 p1, 0x0

    return p1

    :cond_20
    throw p1
.end method

.method public size()I
    .registers 3

    iget-object v0, p0, Lcom/chaquo/python/PySet;->methods:Lcom/chaquo/python/MethodCache;

    const-string v1, "__len__"

    invoke-virtual {v0, v1}, Lcom/chaquo/python/MethodCache;->get(Ljava/lang/String;)Lcom/chaquo/python/PyObject;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/chaquo/python/PyObject;->call([Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chaquo/python/PyObject;->toInt()I

    move-result v0

    return v0
.end method

###### Class com.chaquo.python.PySet.AnonymousClass1 (com.chaquo.python.PySet$1)
.class Lcom/chaquo/python/PySet$1;
.super Lcom/chaquo/python/PyIterator;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chaquo/python/PySet;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chaquo/python/PyIterator<",
        "Lcom/chaquo/python/PyObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chaquo/python/PySet;


# direct methods
.method public constructor <init>(Lcom/chaquo/python/PySet;Lcom/chaquo/python/MethodCache;)V
    .registers 3

    iput-object p1, p0, Lcom/chaquo/python/PySet$1;->this$0:Lcom/chaquo/python/PySet;

    invoke-direct {p0, p2}, Lcom/chaquo/python/PyIterator;-><init>(Lcom/chaquo/python/MethodCache;)V

    return-void
.end method


# virtual methods
.method public makeNext(Lcom/chaquo/python/PyObject;)Lcom/chaquo/python/PyObject;
    .registers 2

    .line 1
    return-object p1
.end method

.method public bridge synthetic makeNext(Lcom/chaquo/python/PyObject;)Ljava/lang/Object;
    .registers 2

    .line 2
    invoke-virtual {p0, p1}, Lcom/chaquo/python/PySet$1;->makeNext(Lcom/chaquo/python/PyObject;)Lcom/chaquo/python/PyObject;

    move-result-object p1

    return-object p1
.end method
