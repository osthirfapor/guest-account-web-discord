###### Class o.d3 (o.d3)
.class public final synthetic Lo/d3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:I


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;ILjava/lang/String;II)V
    .registers 6

    iput p5, p0, Lo/d3;->a:I

    iput-object p1, p0, Lo/d3;->b:Lstudio/guild/preview/MainActivity;

    iput p2, p0, Lo/d3;->c:I

    iput-object p3, p0, Lo/d3;->d:Ljava/lang/String;

    iput p4, p0, Lo/d3;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    const-string v0, "team_delete_desc"

    const-string v1, "team_delete_title"

    const-string v2, "DELETE TEAM"

    const-string v3, "team_delete_tag"

    iget v4, p0, Lo/d3;->a:I

    packed-switch v4, :pswitch_data_76

    sget-boolean v4, Lstudio/guild/preview/MainActivity;->z0:Z

    sget-object v4, Lo/a;->a:Lo/a;

    invoke-static {v3, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lo/d3;->c:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v4}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v5, p0, Lo/d3;->d:Ljava/lang/String;

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v0, v4}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Lo/s1;

    iget v5, p0, Lo/d3;->e:I

    iget-object v6, p0, Lo/d3;->b:Lstudio/guild/preview/MainActivity;

    const/4 v7, 0x0

    invoke-direct {v4, v6, v5, v3, v7}, Lo/s1;-><init>(Lstudio/guild/preview/MainActivity;III)V

    invoke-static {v6, v2, v1, v0, v4}, Lstudio/guild/preview/MainActivity;->P0(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    sget-object v0, Lo/q6;->c:Lo/q6;

    return-object v0

    :pswitch_41
    sget-boolean v4, Lstudio/guild/preview/MainActivity;->z0:Z

    sget-object v4, Lo/a;->a:Lo/a;

    invoke-static {v3, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lo/d3;->c:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v4}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v5, p0, Lo/d3;->d:Ljava/lang/String;

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v0, v4}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Lo/s1;

    iget v5, p0, Lo/d3;->e:I

    iget-object v6, p0, Lo/d3;->b:Lstudio/guild/preview/MainActivity;

    const/4 v7, 0x1

    invoke-direct {v4, v6, v5, v3, v7}, Lo/s1;-><init>(Lstudio/guild/preview/MainActivity;III)V

    invoke-static {v6, v2, v1, v0, v4}, Lstudio/guild/preview/MainActivity;->P0(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    sget-object v0, Lo/q6;->c:Lo/q6;

    return-object v0

    nop

    :pswitch_data_76
    .packed-switch 0x0
        :pswitch_41
    .end packed-switch
.end method

###### Class o.s1 (o.s1)
.class public final synthetic Lo/s1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:I

.field public final synthetic d:I


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;III)V
    .registers 5

    iput p4, p0, Lo/s1;->a:I

    iput-object p1, p0, Lo/s1;->b:Lstudio/guild/preview/MainActivity;

    iput p2, p0, Lo/s1;->c:I

    iput p3, p0, Lo/s1;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    const-string v0, "delete_team"

    const-string v1, "put(...)"

    const-string v2, "team_id"

    iget v3, p0, Lo/s1;->a:I

    packed-switch v3, :pswitch_data_4c

    sget-boolean v3, Lstudio/guild/preview/MainActivity;->z0:Z

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    iget v4, p0, Lo/s1;->c:I

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v1, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Lo/g3;

    iget v3, p0, Lo/s1;->d:I

    iget-object v5, p0, Lo/s1;->b:Lstudio/guild/preview/MainActivity;

    const/4 v6, 0x1

    invoke-direct {v1, v5, v4, v3, v6}, Lo/g3;-><init>(Ljava/lang/Object;III)V

    invoke-virtual {v5, v0, v2, v1}, Lstudio/guild/preview/MainActivity;->q(Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    sget-object v0, Lo/q6;->c:Lo/q6;

    return-object v0

    :pswitch_2b
    sget-boolean v3, Lstudio/guild/preview/MainActivity;->z0:Z

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    iget v4, p0, Lo/s1;->c:I

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v1, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Lo/g3;

    iget v3, p0, Lo/s1;->d:I

    iget-object v5, p0, Lo/s1;->b:Lstudio/guild/preview/MainActivity;

    const/4 v6, 0x0

    invoke-direct {v1, v5, v4, v3, v6}, Lo/g3;-><init>(Ljava/lang/Object;III)V

    invoke-virtual {v5, v0, v2, v1}, Lstudio/guild/preview/MainActivity;->q(Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    sget-object v0, Lo/q6;->c:Lo/q6;

    return-object v0

    nop

    :pswitch_data_4c
    .packed-switch 0x0
        :pswitch_2b
    .end packed-switch
.end method
