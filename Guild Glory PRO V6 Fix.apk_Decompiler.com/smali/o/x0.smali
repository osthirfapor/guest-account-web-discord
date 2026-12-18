###### Class o.x0 (o.x0)
.class public abstract Lo/x0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Iterable;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I


# direct methods
.method public constructor <init>(III)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p3, :cond_50

    const/high16 v0, -0x80000000

    if-eq p3, v0, :cond_48

    iput p1, p0, Lo/x0;->a:I

    if-lez p3, :cond_23

    if-lt p1, p2, :cond_10

    goto :goto_3b

    :cond_10
    rem-int v0, p2, p3

    if-ltz v0, :cond_15

    goto :goto_16

    :cond_15
    add-int/2addr v0, p3

    :goto_16
    rem-int/2addr p1, p3

    if-ltz p1, :cond_1a

    goto :goto_1b

    :cond_1a
    add-int/2addr p1, p3

    :goto_1b
    sub-int/2addr v0, p1

    rem-int/2addr v0, p3

    if-ltz v0, :cond_20

    goto :goto_21

    :cond_20
    add-int/2addr v0, p3

    :goto_21
    sub-int/2addr p2, v0

    goto :goto_3b

    :cond_23
    if-gez p3, :cond_40

    if-gt p1, p2, :cond_28

    goto :goto_3b

    :cond_28
    neg-int v0, p3

    rem-int/2addr p1, v0

    if-ltz p1, :cond_2d

    goto :goto_2e

    :cond_2d
    add-int/2addr p1, v0

    :goto_2e
    rem-int v1, p2, v0

    if-ltz v1, :cond_33

    goto :goto_34

    :cond_33
    add-int/2addr v1, v0

    :goto_34
    sub-int/2addr p1, v1

    rem-int/2addr p1, v0

    if-ltz p1, :cond_39

    goto :goto_3a

    :cond_39
    add-int/2addr p1, v0

    :goto_3a
    add-int/2addr p2, p1

    :goto_3b
    iput p2, p0, Lo/x0;->b:I

    iput p3, p0, Lo/x0;->c:I

    return-void

    :cond_40
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Step is zero."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_48
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Step must be greater than Int.MIN_VALUE to avoid overflow on negation."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_50
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Step must be non-zero."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .registers 5

    new-instance v0, Lo/y0;

    iget v1, p0, Lo/x0;->a:I

    iget v2, p0, Lo/x0;->b:I

    iget v3, p0, Lo/x0;->c:I

    invoke-direct {v0, v1, v2, v3}, Lo/y0;-><init>(III)V

    return-object v0
.end method
