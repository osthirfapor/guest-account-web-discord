###### Class o.f2 (o.f2)
.class public final synthetic Lo/f2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lo/p4;

.field public final synthetic c:Lstudio/guild/preview/MainActivity;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lo/p4;Ljava/lang/String;Lstudio/guild/preview/MainActivity;)V
    .registers 5

    .line 1
    const/4 v0, 0x1

    iput v0, p0, Lo/f2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/f2;->b:Lo/p4;

    iput-object p2, p0, Lo/f2;->d:Ljava/lang/Object;

    iput-object p3, p0, Lo/f2;->c:Lstudio/guild/preview/MainActivity;

    return-void
.end method

.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Lo/p4;Lorg/json/JSONObject;)V
    .registers 5

    .line 2
    const/4 v0, 0x0

    iput v0, p0, Lo/f2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/f2;->c:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/f2;->b:Lo/p4;

    iput-object p3, p0, Lo/f2;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lo/f2;->a:I

    packed-switch v0, :pswitch_data_6c

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/f2;->b:Lo/p4;

    iget-object v0, v0, Lo/p4;->a:Ljava/lang/Object;

    iget-object v1, p0, Lo/f2;->d:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    iget-object v2, p0, Lo/f2;->c:Lstudio/guild/preview/MainActivity;

    if-nez v0, :cond_2c

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "imp_switch_srv_toast"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_40

    :cond_2c
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lo/l1;

    const/16 v1, 0x12

    invoke-direct {v0, v2, v1}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    invoke-virtual {v2, v0}, Lstudio/guild/preview/MainActivity;->q1(Lkotlin/jvm/functions/Function0;)V

    const-string v0, "Team"

    iput-object v0, v2, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    invoke-virtual {v2}, Lstudio/guild/preview/MainActivity;->B0()V

    :goto_40
    sget-object v0, Lo/q6;->c:Lo/q6;

    return-object v0

    :pswitch_43
    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/f2;->b:Lo/p4;

    iget-object v0, v0, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_64

    check-cast v0, Landroid/app/AlertDialog;

    iget-object v1, p0, Lo/f2;->c:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    new-instance v0, Lo/z1;

    iget-object v2, p0, Lo/f2;->d:Ljava/lang/Object;

    check-cast v2, Lorg/json/JSONObject;

    invoke-direct {v0, v1, v2}, Lo/z1;-><init>(Lstudio/guild/preview/MainActivity;Lorg/json/JSONObject;)V

    invoke-virtual {v1, v0}, Lstudio/guild/preview/MainActivity;->q1(Lkotlin/jvm/functions/Function0;)V

    sget-object v0, Lo/q6;->c:Lo/q6;

    return-object v0

    :cond_64
    const-string v0, "dialog"

    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    nop

    :pswitch_data_6c
    .packed-switch 0x0
        :pswitch_43
    .end packed-switch
.end method
