###### Class o.m0 (o.m0)
.class public abstract synthetic Lo/m0;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method static synthetic constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(Ljava/lang/String;II)I
    .registers 3

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    add-int/2addr p0, p1

    mul-int/2addr p0, p2

    return p0
.end method

.method public static b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;
    .registers 4

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setGravity(I)V

    return-object v0
.end method

.method public static c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V
    .registers 5

    invoke-static {p0, p1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setAllCaps(Z)V

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setTextSize(F)V

    return-void
.end method

.method public static synthetic d(I)Ljava/lang/String;
    .registers 1

    packed-switch p0, :pswitch_data_24

    const/4 p0, 0x0

    throw p0

    :pswitch_5
    const-string p0, "FAILED"

    return-object p0

    :pswitch_8
    const-string p0, "STOPPING"

    return-object p0

    :pswitch_b
    const-string p0, "RUNNING"

    return-object p0

    :pswitch_e
    const-string p0, "STARTING_GAME"

    return-object p0

    :pswitch_11
    const-string p0, "READY"

    return-object p0

    :pswitch_14
    const-string p0, "DEPENDENCIES"

    return-object p0

    :pswitch_17
    const-string p0, "INITIALIZING"

    return-object p0

    :pswitch_1a
    const-string p0, "VALIDATING"

    return-object p0

    :pswitch_1d
    const-string p0, "PREPARING"

    return-object p0

    :pswitch_20
    const-string p0, "IDLE"

    return-object p0

    nop

    :pswitch_data_24
    .packed-switch 0x1
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method
