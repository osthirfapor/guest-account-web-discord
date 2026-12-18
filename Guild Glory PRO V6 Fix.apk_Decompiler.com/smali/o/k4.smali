###### Class o.k4 (o.k4)
.class public abstract Lo/k4;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 10

    const-class v0, Ljava/lang/Throwable;

    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {v1}, Lo/a1;->d(Ljava/lang/Object;)V

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_c
    const/4 v5, 0x0

    if-ge v4, v2, :cond_37

    aget-object v6, v1, v4

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "addSuppressed"

    invoke-static {v7, v8}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_34

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    const-string v8, "getParameterTypes(...)"

    invoke-static {v8, v7}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    array-length v8, v7

    const/4 v9, 0x1

    if-ne v8, v9, :cond_2c

    aget-object v5, v7, v3

    :cond_2c
    invoke-static {v5, v0}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_34

    move-object v5, v6

    goto :goto_37

    :cond_34
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    :cond_37
    :goto_37
    sput-object v5, Lo/k4;->a:Ljava/lang/reflect/Method;

    array-length v0, v1

    :goto_3a
    if-ge v3, v0, :cond_4e

    aget-object v2, v1, v3

    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v4, "getSuppressed"

    invoke-static {v2, v4}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4b

    goto :goto_4e

    :cond_4b
    add-int/lit8 v3, v3, 0x1

    goto :goto_3a

    :cond_4e
    :goto_4e
    return-void
.end method
