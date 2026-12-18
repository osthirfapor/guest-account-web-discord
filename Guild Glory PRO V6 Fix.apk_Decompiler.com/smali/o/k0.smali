###### Class o.k0 (o.k0)
.class public final synthetic Lo/k0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Z

.field public final synthetic c:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;ZI)V
    .registers 4

    iput p3, p0, Lo/k0;->a:I

    iput-object p1, p0, Lo/k0;->c:Landroid/content/Context;

    iput-boolean p2, p0, Lo/k0;->b:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget v0, p0, Lo/k0;->a:I

    packed-switch v0, :pswitch_data_74

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/k0;->c:Landroid/content/Context;

    check-cast v0, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v1

    if-eqz v1, :cond_1c

    iget-boolean v1, v0, Lstudio/guild/preview/MainActivity;->l:Z

    if-nez v1, :cond_1c

    invoke-virtual {v0}, Lstudio/guild/preview/MainActivity;->B0()V

    goto :goto_53

    :cond_1c
    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v1

    if-nez v1, :cond_53

    iget-boolean v1, p0, Lo/k0;->b:Z

    if-eqz v1, :cond_53

    iget-object v1, v0, Lstudio/guild/preview/MainActivity;->i0:Landroid/widget/EditText;

    if-eqz v1, :cond_53

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_53

    iget-object v1, v0, Lstudio/guild/preview/MainActivity;->i0:Landroid/widget/EditText;

    if-eqz v1, :cond_41

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    if-eqz v1, :cond_41

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_43

    :cond_41
    const-string v1, ""

    :cond_43
    invoke-virtual {v0}, Lstudio/guild/preview/MainActivity;->G()V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_53

    iget-object v0, v0, Lstudio/guild/preview/MainActivity;->i0:Landroid/widget/EditText;

    if-eqz v0, :cond_53

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_53
    :goto_53
    return-void

    :pswitch_54
    iget-object v0, p0, Lo/k0;->c:Landroid/content/Context;

    iget-boolean v1, p0, Lo/k0;->b:Z

    :try_start_58
    sget-object v2, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-static {v0}, Lo/a1;->d(Ljava/lang/Object;)V

    const-string v3, "set_device_binding_mode"

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "enabled"

    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    const-string v4, "put(...)"

    invoke-static {v4, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v2, v0, v3, v1}, Lstudio/guild/preview/SecureRuntime;->call(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    :try_end_72
    .catchall {:try_start_58 .. :try_end_72} :catchall_72

    :catchall_72
    return-void

    nop

    :pswitch_data_74
    .packed-switch 0x0
        :pswitch_54
    .end packed-switch
.end method
