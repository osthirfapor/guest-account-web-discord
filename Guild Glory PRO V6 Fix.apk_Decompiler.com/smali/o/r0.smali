###### Class o.r0 (o.r0)
.class public final synthetic Lo/r0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/FloatingOverlayService;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/FloatingOverlayService;I)V
    .registers 3

    iput p2, p0, Lo/r0;->a:I

    iput-object p1, p0, Lo/r0;->b:Lstudio/guild/preview/FloatingOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    const-string v0, "res"

    const/4 v1, 0x1

    iget v2, p0, Lo/r0;->a:I

    check-cast p1, Lorg/json/JSONObject;

    packed-switch v2, :pswitch_data_48

    const-string v0, "it"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p1, p0, Lo/r0;->b:Lstudio/guild/preview/FloatingOverlayService;

    iget-object v0, p1, Lstudio/guild/preview/FloatingOverlayService;->o:Landroid/os/Handler;

    new-instance v2, Lo/u0;

    invoke-direct {v2, v1, p1}, Lo/u0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_1e
    sget-boolean v1, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, p0, Lo/r0;->b:Lstudio/guild/preview/FloatingOverlayService;

    iget-object v1, v0, Lstudio/guild/preview/FloatingOverlayService;->o:Landroid/os/Handler;

    new-instance v2, Lo/q0;

    const/4 v3, 0x0

    invoke-direct {v2, p1, v0, v3}, Lo/q0;-><init>(Lorg/json/JSONObject;Lstudio/guild/preview/FloatingOverlayService;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    :pswitch_33
    sget-boolean v2, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, p0, Lo/r0;->b:Lstudio/guild/preview/FloatingOverlayService;

    iget-object v2, v0, Lstudio/guild/preview/FloatingOverlayService;->o:Landroid/os/Handler;

    new-instance v3, Lo/q0;

    invoke-direct {v3, p1, v0, v1}, Lo/q0;-><init>(Lorg/json/JSONObject;Lstudio/guild/preview/FloatingOverlayService;I)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    sget-object p1, Lo/q6;->c:Lo/q6;

    return-object p1

    nop

    :pswitch_data_48
    .packed-switch 0x0
        :pswitch_33
        :pswitch_1e
    .end packed-switch
.end method

###### Class o.q0 (o.q0)
.class public final synthetic Lo/q0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lorg/json/JSONObject;

.field public final synthetic c:Lstudio/guild/preview/FloatingOverlayService;


# direct methods
.method public synthetic constructor <init>(Lorg/json/JSONObject;Lstudio/guild/preview/FloatingOverlayService;I)V
    .registers 4

    iput p3, p0, Lo/q0;->a:I

    iput-object p1, p0, Lo/q0;->b:Lorg/json/JSONObject;

    iput-object p2, p0, Lo/q0;->c:Lstudio/guild/preview/FloatingOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    const-string v0, "error"

    const/4 v1, 0x0

    const-string v2, "ok"

    iget v3, p0, Lo/q0;->a:I

    packed-switch v3, :pswitch_data_66

    iget-object v3, p0, Lo/q0;->b:Lorg/json/JSONObject;

    iget-object v4, p0, Lo/q0;->c:Lstudio/guild/preview/FloatingOverlayService;

    sget-boolean v5, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    invoke-virtual {v3, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_30

    const-string v2, "aborted"

    invoke-virtual {v3, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_30

    const-string v1, "Start failed"

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_30
    sget-boolean v0, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    if-eqz v0, :cond_37

    invoke-virtual {v4}, Lstudio/guild/preview/FloatingOverlayService;->n()V

    :cond_37
    return-void

    :pswitch_38
    iget-object v3, p0, Lo/q0;->b:Lorg/json/JSONObject;

    iget-object v4, p0, Lo/q0;->c:Lstudio/guild/preview/FloatingOverlayService;

    sget-boolean v5, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    invoke-virtual {v3, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_5e

    const-string v2, ""

    invoke-virtual {v3, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-static {v0}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5e

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_5e
    sget-boolean v0, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    if-eqz v0, :cond_65

    invoke-virtual {v4}, Lstudio/guild/preview/FloatingOverlayService;->n()V

    :cond_65
    return-void

    :pswitch_data_66
    .packed-switch 0x0
        :pswitch_38
    .end packed-switch
.end method
