###### Class o.g (o.g)
.class public final synthetic Lo/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lo/g;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lo/g;->a:I

    packed-switch v0, :pswitch_data_18

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {p1}, Lstudio/guild/preview/SecureRuntime;->a(Ljava/util/Map$Entry;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1

    :pswitch_c
    check-cast p1, Lorg/json/JSONObject;

    sget-boolean v0, Lstudio/guild/preview/BotForegroundService;->j:Z

    const-string v0, "<unused var>"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_data_18
    .packed-switch 0x0
        :pswitch_c
    .end packed-switch
.end method
