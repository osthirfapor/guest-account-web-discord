###### Class o.p1 (o.p1)
.class public final synthetic Lo/p1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lstudio/guild/preview/MainActivity;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/p1;->a:Lstudio/guild/preview/MainActivity;

    iput p2, p0, Lo/p1;->b:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    move-object v2, p1

    check-cast v2, Lorg/json/JSONObject;

    move-object v4, p2

    check-cast v4, Lorg/json/JSONArray;

    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    const-string p1, "stateObj"

    invoke-static {p1, v2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "arr"

    invoke-static {p1, v4}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v1, p0, Lo/p1;->a:Lstudio/guild/preview/MainActivity;

    iget-object p1, v1, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance p2, Lo/p0;

    iget v3, p0, Lo/p1;->b:I

    const/4 v5, 0x1

    move-object v0, p2

    invoke-direct/range {v0 .. v5}, Lo/p0;-><init>(Landroid/content/ContextWrapper;Ljava/lang/Object;ILjava/lang/Object;I)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1
.end method
