###### Class o.l0 (o.l0)
.class public final synthetic Lo/l0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Ljava/lang/String;I)V
    .registers 5

    .line 1
    const/4 v0, 0x2

    iput v0, p0, Lo/l0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/l0;->c:Ljava/lang/Object;

    iput-object p2, p0, Lo/l0;->d:Ljava/lang/Object;

    iput p3, p0, Lo/l0;->b:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;I)V
    .registers 5

    .line 2
    iput p4, p0, Lo/l0;->a:I

    iput-object p1, p0, Lo/l0;->c:Ljava/lang/Object;

    iput p2, p0, Lo/l0;->b:I

    iput-object p3, p0, Lo/l0;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 13

    const/4 v0, 0x0

    iget v1, p0, Lo/l0;->a:I

    packed-switch v1, :pswitch_data_e4

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/l0;->c:Ljava/lang/Object;

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    iget v1, p0, Lo/l0;->b:I

    if-le v0, v1, :cond_2b

    iget-object v0, p0, Lo/l0;->d:Ljava/lang/Object;

    check-cast v0, Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams"

    invoke-static {v3, v2}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->height:I

    invoke-virtual {v0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0}, Landroid/widget/ScrollView;->requestLayout()V

    :cond_2b
    return-void

    :pswitch_2c
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, p0, Lo/l0;->d:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget v2, p0, Lo/l0;->b:I

    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "substring(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v1, p0, Lo/l0;->c:Ljava/lang/Object;

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :pswitch_45
    sget-boolean v0, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    sget-object v0, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    iget-object v1, p0, Lo/l0;->c:Ljava/lang/Object;

    move-object v3, v1

    check-cast v3, Lstudio/guild/preview/FloatingOverlayService;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getApplicationContext(...)"

    invoke-static {v2, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lstudio/guild/preview/SecureRuntime;->verifyActionWithServer(Landroid/content/Context;)Lo/a5;

    move-result-object v4

    iget-object v0, v3, Lstudio/guild/preview/FloatingOverlayService;->o:Landroid/os/Handler;

    new-instance v1, Lo/p0;

    iget v5, p0, Lo/l0;->b:I

    iget-object v2, p0, Lo/l0;->d:Ljava/lang/Object;

    move-object v6, v2

    check-cast v6, Landroid/content/SharedPreferences;

    const/4 v7, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Lo/p0;-><init>(Landroid/content/ContextWrapper;Ljava/lang/Object;ILjava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :pswitch_6f
    iget-object v1, p0, Lo/l0;->c:Ljava/lang/Object;

    check-cast v1, Landroid/content/Context;

    iget v8, p0, Lo/l0;->b:I

    iget-object v2, p0, Lo/l0;->d:Ljava/lang/Object;

    move-object v9, v2

    check-cast v9, Lo/p1;

    const-string v10, "ok"

    :try_start_7c
    sget-object v11, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-static {v1}, Lo/a1;->d(Ljava/lang/Object;)V

    const-string v4, "get_state"

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v2, v11

    move-object v3, v1

    invoke-static/range {v2 .. v7}, Lstudio/guild/preview/SecureRuntime;->call$default(Lstudio/guild/preview/SecureRuntime;Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "get_logs"

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "since"

    invoke-virtual {v4, v5, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "limit"

    const/16 v6, 0xfa

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "put(...)"

    invoke-static {v5, v4}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v11, v1, v3, v4}, Lstudio/guild/preview/SecureRuntime;->call(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v2, v10, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_bf

    const-string v3, "data"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_bf

    sput-object v2, Lo/n0;->m:Lorg/json/JSONObject;

    sget-object v2, Lo/n0;->a:Lo/n0;

    invoke-static {}, Lo/n0;->f()V

    :cond_bf
    invoke-virtual {v1, v10, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_d3

    const-string v2, "logs"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-nez v1, :cond_d8

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    goto :goto_d8

    :cond_d3
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    :cond_d8
    :goto_d8
    sget-object v2, Lo/n0;->m:Lorg/json/JSONObject;

    invoke-virtual {v9, v2, v1}, Lo/p1;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_dd
    .catchall {:try_start_7c .. :try_end_dd} :catchall_dd

    :catchall_dd
    sget-object v1, Lo/n0;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    nop

    :pswitch_data_e4
    .packed-switch 0x0
        :pswitch_6f
        :pswitch_45
        :pswitch_2c
    .end packed-switch
.end method
