###### Class o.v2 (o.v2)
.class public final synthetic Lo/v2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/InputFilter;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lo/v2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;
    .registers 9

    const/4 p4, 0x0

    iget p5, p0, Lo/v2;->a:I

    packed-switch p5, :pswitch_data_72

    sget-boolean p5, Lstudio/guild/preview/MainActivity;->z0:Z

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    move p6, p2

    :goto_e
    if-ge p6, p3, :cond_39

    invoke-interface {p1, p6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v1, 0x61

    if-gt v1, v0, :cond_1d

    const/16 v1, 0x7b

    if-ge v0, v1, :cond_1d

    goto :goto_33

    :cond_1d
    const/16 v1, 0x41

    if-gt v1, v0, :cond_26

    const/16 v1, 0x5b

    if-ge v0, v1, :cond_26

    goto :goto_33

    :cond_26
    const/16 v1, 0x30

    if-gt v1, v0, :cond_2f

    const/16 v1, 0x3a

    if-ge v0, v1, :cond_2f

    goto :goto_33

    :cond_2f
    const/16 v1, 0x20

    if-ne v0, v1, :cond_36

    :goto_33
    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_36
    add-int/lit8 p6, p6, 0x1

    goto :goto_e

    :cond_39
    invoke-virtual {p5}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    sub-int/2addr p3, p2

    if-ne p1, p3, :cond_41

    goto :goto_45

    :cond_41
    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    :goto_45
    return-object p4

    :pswitch_46
    sget-boolean p5, Lstudio/guild/preview/MainActivity;->z0:Z

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    move p6, p2

    :goto_4e
    if-ge p6, p3, :cond_64

    invoke-interface {p1, p6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isDigit(C)Z

    move-result v0

    if-eqz v0, :cond_61

    invoke-interface {p1, p6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_61
    add-int/lit8 p6, p6, 0x1

    goto :goto_4e

    :cond_64
    invoke-virtual {p5}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    sub-int/2addr p3, p2

    if-ne p1, p3, :cond_6c

    goto :goto_70

    :cond_6c
    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    :goto_70
    return-object p4

    nop

    :pswitch_data_72
    .packed-switch 0x0
        :pswitch_46
    .end packed-switch
.end method
