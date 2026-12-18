###### Class o.u0 (o.u0)
.class public final synthetic Lo/u0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .registers 3

    iput p1, p0, Lo/u0;->a:I

    iput-object p2, p0, Lo/u0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget v0, p0, Lo/u0;->a:I

    packed-switch v0, :pswitch_data_ac

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/u0;->b:Ljava/lang/Object;

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x37

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    :pswitch_1e
    iget-object v0, p0, Lo/u0;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/guild/preview/FloatingOverlayService;

    sget-boolean v1, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    sget-boolean v1, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    if-eqz v1, :cond_2b

    invoke-virtual {v0}, Lstudio/guild/preview/FloatingOverlayService;->n()V

    :cond_2b
    return-void

    :pswitch_2c
    sget-boolean v0, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    sget-object v0, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    iget-object v1, p0, Lo/u0;->b:Ljava/lang/Object;

    check-cast v1, Lstudio/guild/preview/FloatingOverlayService;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getApplicationContext(...)"

    invoke-static {v3, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Lstudio/guild/preview/SecureRuntime;->verifyActionWithServer(Landroid/content/Context;)Lo/a5;

    move-result-object v0

    instance-of v2, v0, Lo/v4;

    iget-object v4, v1, Lstudio/guild/preview/FloatingOverlayService;->o:Landroid/os/Handler;

    if-nez v2, :cond_6f

    instance-of v5, v0, Lo/y4;

    if-nez v5, :cond_6f

    instance-of v5, v0, Lo/z4;

    if-nez v5, :cond_6f

    instance-of v5, v0, Lo/w4;

    if-eqz v5, :cond_54

    goto :goto_6f

    :cond_54
    instance-of v2, v0, Lo/x4;

    if-eqz v2, :cond_64

    new-instance v2, Lo/j0;

    check-cast v0, Lo/x4;

    const/4 v3, 0x3

    invoke-direct {v2, v1, v0, v3}, Lo/j0;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v4, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_ab

    :cond_64
    instance-of v0, v0, Lo/u4;

    if-eqz v0, :cond_69

    goto :goto_ab

    :cond_69
    new-instance v0, Lo/i4;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_6f
    :goto_6f
    if-eqz v2, :cond_77

    move-object v2, v0

    check-cast v2, Lo/v4;

    iget-object v2, v2, Lo/v4;->a:Ljava/lang/String;

    goto :goto_94

    :cond_77
    instance-of v2, v0, Lo/y4;

    if-eqz v2, :cond_81

    move-object v2, v0

    check-cast v2, Lo/y4;

    iget-object v2, v2, Lo/y4;->b:Ljava/lang/String;

    goto :goto_94

    :cond_81
    instance-of v2, v0, Lo/z4;

    if-eqz v2, :cond_88

    const-string v2, "App version expired or update required"

    goto :goto_94

    :cond_88
    instance-of v2, v0, Lo/w4;

    if-eqz v2, :cond_92

    move-object v2, v0

    check-cast v2, Lo/w4;

    iget-object v2, v2, Lo/w4;->a:Ljava/lang/String;

    goto :goto_94

    :cond_92
    const-string v2, "Session locked"

    :goto_94
    instance-of v0, v0, Lo/w4;

    if-eqz v0, :cond_a2

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v3, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v0}, Lstudio/guild/preview/SecureSessionStore;->clearSessionKey(Landroid/content/Context;)V

    :cond_a2
    new-instance v0, Lo/j0;

    const/4 v3, 0x2

    invoke-direct {v0, v1, v2, v3}, Lo/j0;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v4, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_ab
    return-void

    :pswitch_data_ac
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_1e
    .end packed-switch
.end method
