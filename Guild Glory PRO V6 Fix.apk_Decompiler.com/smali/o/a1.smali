###### Class o.a1 (o.a1)
.class public abstract Lo/a1;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:[Ljava/lang/Object;

.field public static volatile b:Lo/l4;

.field public static volatile c:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    sput-object v0, Lo/a1;->a:[Ljava/lang/Object;

    return-void
.end method

.method public static a(Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V
    .registers 13

    invoke-static {}, Lo/a1;->c()Lo/l4;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 p0, 0x0

    if-eqz p1, :cond_18

    invoke-static {p1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_12

    goto :goto_13

    :cond_12
    move-object p1, p0

    :goto_13
    if-nez p1, :cond_16

    goto :goto_18

    :cond_16
    :goto_16
    move-object v3, p1

    goto :goto_1b

    :cond_18
    :goto_18
    iget-object p1, v0, Lo/l4;->f:Ljava/lang/String;

    goto :goto_16

    :goto_1b
    if-eqz p2, :cond_2a

    invoke-static {p2}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_24

    goto :goto_25

    :cond_24
    move-object p2, p0

    :goto_25
    if-nez p2, :cond_28

    goto :goto_2a

    :cond_28
    move-object v4, p2

    goto :goto_2d

    :cond_2a
    :goto_2a
    iget-object p0, v0, Lo/l4;->g:Ljava/lang/String;

    move-object v4, p0

    :goto_2d
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const v9, 0xff9b

    invoke-static/range {v0 .. v9}, Lo/l4;->a(Lo/l4;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lo/l4;

    move-result-object p0

    sput-object p0, Lo/a1;->b:Lo/l4;

    return-void
.end method

.method public static b(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 2

    if-nez p0, :cond_8

    if-nez p1, :cond_6

    const/4 p0, 0x1

    goto :goto_c

    :cond_6
    const/4 p0, 0x0

    goto :goto_c

    :cond_8
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    :goto_c
    return p0
.end method

.method public static c()Lo/l4;
    .registers 18

    sget-object v0, Lo/a1;->b:Lo/l4;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    new-instance v0, Lo/l4;

    move-object v1, v0

    const/16 v2, 0x8

    invoke-static {v2}, Lstudio/guild/preview/NativeVault;->readSlot(I)Ljava/lang/String;

    move-result-object v7

    const/16 v2, 0x9

    invoke-static {v2}, Lstudio/guild/preview/NativeVault;->readSlot(I)Ljava/lang/String;

    move-result-object v8

    const/4 v2, 0x4

    invoke-static {v2}, Lstudio/guild/preview/NativeVault;->readSlot(I)Ljava/lang/String;

    move-result-object v9

    const/4 v2, 0x5

    invoke-static {v2}, Lstudio/guild/preview/NativeVault;->readSlot(I)Ljava/lang/String;

    move-result-object v10

    const/4 v2, 0x6

    invoke-static {v2}, Lstudio/guild/preview/NativeVault;->readSlot(I)Ljava/lang/String;

    move-result-object v11

    const/4 v2, 0x7

    invoke-static {v2}, Lstudio/guild/preview/NativeVault;->readSlot(I)Ljava/lang/String;

    move-result-object v12

    const/4 v2, 0x2

    invoke-static {v2}, Lstudio/guild/preview/NativeVault;->readSlot(I)Ljava/lang/String;

    move-result-object v13

    const/4 v2, 0x3

    invoke-static {v2}, Lstudio/guild/preview/NativeVault;->readSlot(I)Ljava/lang/String;

    move-result-object v14

    const/4 v2, 0x0

    invoke-static {v2}, Lstudio/guild/preview/NativeVault;->readSlot(I)Ljava/lang/String;

    move-result-object v15

    const/4 v2, 0x1

    invoke-static {v2}, Lstudio/guild/preview/NativeVault;->readSlot(I)Ljava/lang/String;

    move-result-object v16

    const-string v2, "powerxmodzzz.site"

    const-string v3, "powerxmodezz.site"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lo/m;->t([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v17

    const-string v3, "0.8.0"

    const/16 v4, 0x8

    const-string v2, "Guild Glory Pro"

    const/16 v5, 0x3e7

    const/4 v6, 0x0

    invoke-direct/range {v1 .. v17}, Lo/l4;-><init>(Ljava/lang/String;Ljava/lang/String;IIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    sput-object v0, Lo/a1;->b:Lo/l4;

    return-object v0
.end method

.method public static d(Ljava/lang/Object;)V
    .registers 1

    if-eqz p0, :cond_3

    return-void

    :cond_3
    new-instance p0, Ljava/lang/NullPointerException;

    invoke-direct {p0}, Ljava/lang/NullPointerException;-><init>()V

    invoke-static {p0}, Lo/a1;->l(Ljava/lang/RuntimeException;)V

    throw p0
.end method

.method public static e(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 2

    if-eqz p1, :cond_3

    return-void

    :cond_3
    new-instance p1, Ljava/lang/NullPointerException;

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lo/a1;->l(Ljava/lang/RuntimeException;)V

    throw p1
.end method

.method public static f(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3

    if-eqz p1, :cond_3

    return-void

    :cond_3
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, " must not be null"

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lo/a1;->l(Ljava/lang/RuntimeException;)V

    throw p1
.end method

.method public static g(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6

    if-nez p1, :cond_60

    new-instance p1, Ljava/lang/NullPointerException;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const-class v1, Lo/a1;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_13
    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_22

    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    :cond_22
    :goto_22
    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_31

    add-int/lit8 v2, v2, 0x1

    goto :goto_22

    :cond_31
    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Parameter specified as non-null is null: method "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", parameter "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lo/a1;->l(Ljava/lang/RuntimeException;)V

    throw p1

    :cond_60
    return-void
.end method

.method public static final h(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    .registers 4

    if-eqz p0, :cond_2b

    if-nez p1, :cond_8

    invoke-interface {p0}, Ljava/io/Closeable;->close()V

    goto :goto_2b

    :cond_8
    :try_start_8
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_c

    goto :goto_2b

    :catchall_c
    move-exception p0

    if-eq p1, p0, :cond_2b

    sget-object v0, Lo/b1;->a:Ljava/lang/Integer;

    if-eqz v0, :cond_28

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x13

    if-lt v0, v1, :cond_1c

    goto :goto_28

    :cond_1c
    sget-object v0, Lo/k4;->a:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_2b

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2b

    :cond_28
    :goto_28
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2b
    :goto_2b
    return-void
.end method

.method public static i(III)I
    .registers 5

    if-gt p1, p2, :cond_9

    if-ge p0, p1, :cond_5

    return p1

    :cond_5
    if-le p0, p2, :cond_8

    return p2

    :cond_8
    return p0

    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot coerce value to an empty range: maximum "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " is less than minimum "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p1, 0x2e

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static j(Landroid/content/Context;)Lo/l4;
    .registers 11

    const-string v0, "ctx"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    sget-boolean v0, Lo/a1;->c:Z

    if-nez v0, :cond_67

    const/4 v0, 0x1

    sput-boolean v0, Lo/a1;->c:Z

    invoke-static {p0}, Lstudio/guild/preview/SecureSessionStore;->loadSignedConfig(Landroid/content/Context;)Lo/j4;

    move-result-object v0

    if-eqz v0, :cond_24

    iget-object v1, v0, Lo/j4;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v0, v0, Lo/j4;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    sget-object v2, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-virtual {v2, p0}, Lstudio/guild/preview/SecureRuntime;->manifestPublicKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v3, v1, v0, v2}, Lo/a1;->q(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    :cond_24
    invoke-static {p0}, Lstudio/guild/preview/SecureSessionStore;->loadStaticLinks(Landroid/content/Context;)Lo/c6;

    move-result-object p0

    if-eqz p0, :cond_67

    invoke-static {}, Lo/a1;->c()Lo/l4;

    move-result-object v0

    iget-object v1, p0, Lo/c6;->a:Ljava/lang/String;

    invoke-static {v1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_38

    iget-object v1, v0, Lo/l4;->h:Ljava/lang/String;

    :cond_38
    move-object v5, v1

    iget-object v1, p0, Lo/c6;->b:Ljava/lang/String;

    invoke-static {v1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_43

    iget-object v1, v0, Lo/l4;->i:Ljava/lang/String;

    :cond_43
    move-object v6, v1

    iget-object v1, p0, Lo/c6;->c:Ljava/lang/String;

    invoke-static {v1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4e

    iget-object v1, v0, Lo/l4;->j:Ljava/lang/String;

    :cond_4e
    move-object v7, v1

    iget-object p0, p0, Lo/c6;->d:Ljava/lang/String;

    invoke-static {p0}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_59

    iget-object p0, v0, Lo/l4;->k:Ljava/lang/String;

    :cond_59
    move-object v8, p0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const v9, 0xf87f

    invoke-static/range {v0 .. v9}, Lo/l4;->a(Lo/l4;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lo/l4;

    move-result-object p0

    sput-object p0, Lo/a1;->b:Lo/l4;

    :cond_67
    invoke-static {}, Lo/a1;->c()Lo/l4;

    move-result-object p0

    return-object p0
.end method

.method public static final k(Ljava/io/BufferedReader;)Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    const/16 v1, 0x2000

    new-array v1, v1, [C

    invoke-virtual {p0, v1}, Ljava/io/Reader;->read([C)I

    move-result v2

    :goto_d
    if-ltz v2, :cond_18

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/Writer;->write([CII)V

    invoke-virtual {p0, v1}, Ljava/io/Reader;->read([C)I

    move-result v2

    goto :goto_d

    :cond_18
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "toString(...)"

    invoke-static {v0, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0
.end method

.method public static l(Ljava/lang/RuntimeException;)V
    .registers 7

    const-class v0, Lo/a1;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    array-length v2, v1

    const/4 v3, -0x1

    const/4 v4, 0x0

    :goto_d
    if-ge v4, v2, :cond_1f

    aget-object v5, v1, v4

    invoke-virtual {v5}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1c

    move v3, v4

    :cond_1c
    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    :cond_1f
    add-int/lit8 v3, v3, 0x1

    invoke-static {v1, v3, v2}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/StackTraceElement;

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    return-void
.end method

.method public static m(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "lateinit property "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " has not been initialized"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lo/i4;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lo/a1;->l(Ljava/lang/RuntimeException;)V

    throw v0
.end method

.method public static final n(Ljava/util/Collection;)[Ljava/lang/Object;
    .registers 6

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    sget-object v1, Lo/a1;->a:[Ljava/lang/Object;

    if-nez v0, :cond_9

    goto :goto_58

    :cond_9
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_14

    goto :goto_58

    :cond_14
    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    move v4, v1

    move-object v1, v0

    move v0, v4

    :goto_1a
    add-int/lit8 v2, v0, 0x1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v1, v0

    array-length v0, v1

    const-string v3, "copyOf(...)"

    if-lt v2, v0, :cond_4b

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2e

    goto :goto_58

    :cond_2e
    mul-int/lit8 v0, v2, 0x3

    add-int/lit8 v0, v0, 0x1

    ushr-int/lit8 v0, v0, 0x1

    if-gt v0, v2, :cond_42

    const v0, 0x7ffffffd

    if-ge v2, v0, :cond_3c

    goto :goto_42

    :cond_3c
    new-instance p0, Ljava/lang/OutOfMemoryError;

    invoke-direct {p0}, Ljava/lang/OutOfMemoryError;-><init>()V

    throw p0

    :cond_42
    :goto_42
    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v3, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_49
    move v0, v2

    goto :goto_1a

    :cond_4b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_49

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v3, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_58
    return-object v1
.end method

.method public static final o(Ljava/util/Collection;[Ljava/lang/Object;)[Ljava/lang/Object;
    .registers 7

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez v0, :cond_12

    array-length p0, p1

    if-lez p0, :cond_7e

    aput-object v1, p1, v2

    goto/16 :goto_7e

    :cond_12
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_22

    array-length p0, p1

    if-lez p0, :cond_7e

    aput-object v1, p1, v2

    goto :goto_7e

    :cond_22
    array-length v3, p1

    if-gt v0, v3, :cond_27

    move-object v0, p1

    goto :goto_3a

    :cond_27
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v3

    invoke-static {v3, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v0

    const-string v3, "null cannot be cast to non-null type kotlin.Array<kotlin.Any?>"

    invoke-static {v3, v0}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v0, [Ljava/lang/Object;

    :goto_3a
    add-int/lit8 v3, v2, 0x1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    aput-object v4, v0, v2

    array-length v2, v0

    const-string v4, "copyOf(...)"

    if-lt v3, v2, :cond_6c

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_4f

    move-object p1, v0

    goto :goto_7e

    :cond_4f
    mul-int/lit8 v2, v3, 0x3

    add-int/lit8 v2, v2, 0x1

    ushr-int/lit8 v2, v2, 0x1

    if-gt v2, v3, :cond_63

    const v2, 0x7ffffffd

    if-ge v3, v2, :cond_5d

    goto :goto_63

    :cond_5d
    new-instance p0, Ljava/lang/OutOfMemoryError;

    invoke-direct {p0}, Ljava/lang/OutOfMemoryError;-><init>()V

    throw p0

    :cond_63
    :goto_63
    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    invoke-static {v4, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_6a
    move v2, v3

    goto :goto_3a

    :cond_6c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_6a

    if-ne v0, p1, :cond_77

    aput-object v1, p1, v3

    goto :goto_7e

    :cond_77
    invoke-static {v0, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    invoke-static {v4, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_7e
    :goto_7e
    return-object p1
.end method

.method public static p(II)Lo/z0;
    .registers 4

    const/high16 v0, -0x80000000

    if-gt p1, v0, :cond_9

    sget-object p0, Lo/z0;->d:Lo/z0;

    sget-object p0, Lo/z0;->d:Lo/z0;

    return-object p0

    :cond_9
    new-instance v0, Lo/z0;

    const/4 v1, 0x1

    sub-int/2addr p1, v1

    invoke-direct {v0, p0, p1, v1}, Lo/x0;-><init>(III)V

    return-object v0
.end method

.method public static q(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 40

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "tgChannelUrl"

    const-string v3, "howToUseAppUrl"

    const-string v4, "howToGetKeyUrl"

    const-string v5, "configJson"

    invoke-static {v5, v1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v5, "configSigB64"

    move-object/from16 v6, p2

    invoke-static {v5, v6}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v5, "manifestPubKeyB64"

    move-object/from16 v7, p3

    invoke-static {v5, v7}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p1 .. p3}, Lo/a1;->s(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    const/4 v7, 0x0

    if-nez v5, :cond_25

    return v7

    :cond_25
    :try_start_25
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lo/a1;->c()Lo/l4;

    move-result-object v8

    const-string v9, "blockedHosts"

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    if-nez v9, :cond_3f

    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    goto :goto_3f

    :catchall_3c
    move v14, v7

    goto/16 :goto_175

    :cond_3f
    :goto_3f
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v11
    :try_end_48
    .catchall {:try_start_25 .. :try_end_48} :catchall_3c

    move v12, v7

    :goto_49
    const-string v13, ""

    const-string v14, "optString(...)"

    if-ge v12, v11, :cond_75

    :try_start_4f
    invoke-virtual {v9, v12, v13}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v14, v13}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v13}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "toLowerCase(...)"

    invoke-static {v14, v13}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v14

    if-lez v14, :cond_72

    invoke-virtual {v10, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_72
    add-int/lit8 v12, v12, 0x1

    goto :goto_49

    :cond_75
    invoke-virtual {v5, v4, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v14, v9}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v9}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_8c

    iget-object v9, v8, Lo/l4;->h:Ljava/lang/String;

    :cond_8c
    invoke-virtual {v5, v3, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v14, v11}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v11}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_a3

    iget-object v11, v8, Lo/l4;->i:Ljava/lang/String;

    :cond_a3
    invoke-virtual {v5, v2, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v14, v12}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v12}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v15

    if-eqz v15, :cond_ba

    iget-object v12, v8, Lo/l4;->j:Ljava/lang/String;

    :cond_ba
    const-string v15, "tgChannelLabel"

    invoke-virtual {v5, v15, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v14, v13}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v13}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v15

    if-eqz v15, :cond_d3

    iget-object v13, v8, Lo/l4;->k:Ljava/lang/String;

    :cond_d3
    new-instance v32, Lo/l4;

    const-string v15, "appTitle"
    :try_end_d7
    .catchall {:try_start_4f .. :try_end_d7} :catchall_3c

    :try_start_d7
    iget-object v7, v8, Lo/l4;->a:Ljava/lang/String;

    invoke-virtual {v5, v15, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v14, v7}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v15, "engineVersion"

    iget-object v1, v8, Lo/l4;->b:Ljava/lang/String;

    invoke-virtual {v5, v15, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v15, "minAppVersionCode"

    iget v6, v8, Lo/l4;->c:I

    invoke-virtual {v5, v15, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    const-string v6, "maxAppVersionCode"

    iget v15, v8, Lo/l4;->d:I

    invoke-virtual {v5, v6, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v19

    iget-boolean v6, v8, Lo/l4;->e:Z

    const-string v15, "updateRedirectUrl"

    move-object/from16 v33, v2

    iget-object v2, v8, Lo/l4;->f:Ljava/lang/String;

    invoke-virtual {v5, v15, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v15, "getKeyUrl"

    move-object/from16 v34, v3

    iget-object v3, v8, Lo/l4;->g:Ljava/lang/String;

    invoke-virtual {v5, v15, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v14, 0x2

    invoke-static {v14}, Lstudio/guild/preview/NativeVault;->readSlot(I)Ljava/lang/String;

    move-result-object v27

    const/4 v14, 0x3

    invoke-static {v14}, Lstudio/guild/preview/NativeVault;->readSlot(I)Ljava/lang/String;

    move-result-object v28
    :try_end_121
    .catchall {:try_start_d7 .. :try_end_121} :catchall_174

    const/4 v14, 0x0

    :try_start_122
    invoke-static {v14}, Lstudio/guild/preview/NativeVault;->readSlot(I)Ljava/lang/String;

    move-result-object v29

    const/16 v35, 0x1

    invoke-static/range {v35 .. v35}, Lstudio/guild/preview/NativeVault;->readSlot(I)Ljava/lang/String;

    move-result-object v30

    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_135

    :goto_132
    move-object/from16 v31, v10

    goto :goto_138

    :cond_135
    iget-object v10, v8, Lo/l4;->p:Ljava/util/List;

    goto :goto_132

    :goto_138
    move-object/from16 v15, v32

    move-object/from16 v16, v7

    move-object/from16 v17, v1

    move/from16 v20, v6

    move-object/from16 v21, v2

    move-object/from16 v22, v3

    move-object/from16 v23, v9

    move-object/from16 v24, v11

    move-object/from16 v25, v12

    move-object/from16 v26, v13

    invoke-direct/range {v15 .. v31}, Lo/l4;-><init>(Ljava/lang/String;Ljava/lang/String;IIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    sput-object v32, Lo/a1;->b:Lo/l4;

    sput-boolean v35, Lo/a1;->c:Z

    if-eqz v0, :cond_171

    invoke-static/range {p0 .. p2}, Lstudio/guild/preview/SecureSessionStore;->saveSignedConfig(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_16e

    move-object/from16 v1, v34

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_16e

    move-object/from16 v1, v33

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_171

    :cond_16e
    invoke-static {v0, v9, v11, v12, v13}, Lstudio/guild/preview/SecureSessionStore;->saveStaticLinks(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_171
    .catchall {:try_start_122 .. :try_end_171} :catchall_175

    :cond_171
    move/from16 v7, v35

    goto :goto_176

    :catchall_174
    const/4 v14, 0x0

    :catchall_175
    :goto_175
    move v7, v14

    :goto_176
    return v7
.end method

.method public static r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lo/s4;
    .registers 14

    const-string v0, "|"

    const-string v1, "manifestPubKeyB64"

    invoke-static {v1, p2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0, p1, p2}, Lo/a1;->s(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_169

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "releaseId"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p2, "packageVersion"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "minAppVersionCode"

    const/16 v2, 0x8

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "payloadHash"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "getString(...)"

    invoke-static {v3, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "toLowerCase(...)"

    invoke-static {v5, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v6, "packageHash"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p1, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    if-lt p5, v1, :cond_14d

    invoke-static {p4}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    const/4 p5, 0x0

    invoke-static {p4, p5}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p4

    array-length v1, p4

    const/16 v3, 0x1d

    if-lt v1, v3, :cond_145

    invoke-static {p4}, Lstudio/guild/preview/HardwareIdentity;->sha256Hex([B)Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lo/k;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    const-string v4, "getBytes(...)"

    invoke-static {v4, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p1, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-static {v4, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v1, p1}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result p1

    if-eqz p1, :cond_13d

    sget-object p1, Lstudio/guild/preview/HardwareIdentity;->INSTANCE:Lstudio/guild/preview/HardwareIdentity;

    invoke-virtual {p1}, Lstudio/guild/preview/HardwareIdentity;->getWrapPrivateKey()Ljava/security/PrivateKey;

    move-result-object p1

    invoke-static {p3}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, p5}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p3

    new-instance v1, Ljavax/crypto/spec/OAEPParameterSpec;

    sget-object v3, Ljava/security/spec/MGF1ParameterSpec;->SHA1:Ljava/security/spec/MGF1ParameterSpec;

    sget-object v5, Ljavax/crypto/spec/PSource$PSpecified;->DEFAULT:Ljavax/crypto/spec/PSource$PSpecified;

    const-string v6, "SHA-256"

    const-string v7, "MGF1"

    invoke-direct {v1, v6, v7, v3, v5}, Ljavax/crypto/spec/OAEPParameterSpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;Ljavax/crypto/spec/PSource;)V

    const/4 v3, 0x2

    :try_start_9c
    const-string v5, "RSA/ECB/OAEPPadding"

    invoke-static {v5}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v5

    invoke-virtual {v5, v3, p1, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    invoke-virtual {v5, p3}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p1
    :try_end_a9
    .catchall {:try_start_9c .. :try_end_a9} :catchall_aa

    goto :goto_b7

    :catchall_aa
    const-string v5, "RSA/ECB/OAEPWithSHA-256AndMGF1Padding"

    invoke-static {v5}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v5

    invoke-virtual {v5, v3, p1, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    invoke-virtual {v5, p3}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p1

    :goto_b7
    const/16 p3, 0xc

    :try_start_b9
    invoke-static {p4, p5, p3}, Lo/c;->u([BII)[B

    move-result-object v1

    array-length v5, p4

    invoke-static {p4, p3, v5}, Lo/c;->u([BII)[B

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    sget-object v0, Lo/k;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p4, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p4

    invoke-static {v4, p4}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "AES/GCM/NoPadding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    new-instance v5, Ljavax/crypto/spec/SecretKeySpec;

    const-string v6, "AES"

    invoke-direct {v5, p1, v6}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-instance v6, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v7, 0x80

    invoke-direct {v6, v7, v1}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    invoke-virtual {v0, v3, v5, v6}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    invoke-virtual {v0, p4}, Ljavax/crypto/Cipher;->updateAAD([B)V

    invoke-virtual {v0, p3}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p3

    invoke-static {p3}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-static {p3}, Lstudio/guild/preview/HardwareIdentity;->sha256Hex([B)Ljava/lang/String;

    move-result-object p4

    sget-object v0, Lo/k;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p4, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-static {v4, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-static {v4, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v1, v0}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result v0

    if-eqz v0, :cond_130

    new-instance v0, Lo/s4;

    invoke-static {p0}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-static {p2}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-direct {v0, p0, p2, p3, p4}, Lo/s4;-><init>(Ljava/lang/String;Ljava/lang/String;[BLjava/lang/String;)V
    :try_end_129
    .catchall {:try_start_b9 .. :try_end_129} :catchall_12e

    array-length p0, p1

    invoke-static {p1, p5, p0, p5}, Ljava/util/Arrays;->fill([BIIB)V

    return-object v0

    :catchall_12e
    move-exception p0

    goto :goto_138

    :cond_130
    :try_start_130
    new-instance p0, Ljava/lang/SecurityException;

    const-string p2, "Decrypted payload SHA-256 mismatch"

    invoke-direct {p0, p2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_138
    .catchall {:try_start_130 .. :try_end_138} :catchall_12e

    :goto_138
    array-length p2, p1

    invoke-static {p1, p5, p2, p5}, Ljava/util/Arrays;->fill([BIIB)V

    throw p0

    :cond_13d
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Encrypted package hash mismatch"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_145
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Encrypted package malformed"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_14d
    new-instance p0, Ljava/lang/SecurityException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "App version "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " below release minimum "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_169
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Release manifest ES256 signature invalid"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static s(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    const-string v0, "payloadJson"

    invoke-static {v0, p0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "sigB64"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "manifestPubKeyB64"

    invoke-static {v0, p2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v0, 0x0

    :try_start_10
    invoke-static {p2}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p2

    const-string v1, "EC"

    invoke-static {v1}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v1

    new-instance v2, Ljava/security/spec/X509EncodedKeySpec;

    invoke-direct {v2, p2}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    invoke-virtual {v1, v2}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p2

    const-string v1, "SHA256withECDSA"

    invoke-static {v1}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    sget-object p2, Lo/k;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const-string p2, "getBytes(...)"

    invoke-static {p2, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v1, p0}, Ljava/security/Signature;->update([B)V

    invoke-static {p1}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/security/Signature;->verify([B)Z

    move-result v0
    :try_end_52
    .catchall {:try_start_10 .. :try_end_52} :catchall_52

    :catchall_52
    return v0
.end method
