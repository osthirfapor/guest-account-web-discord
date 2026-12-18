###### Class o.g1 (o.g1)
.class public final synthetic Lo/g1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Lo/p4;


# direct methods
.method public synthetic constructor <init>(Lo/p4;Lstudio/guild/preview/MainActivity;I)V
    .registers 4

    .line 1
    iput p3, p0, Lo/g1;->a:I

    iput-object p1, p0, Lo/g1;->c:Lo/p4;

    iput-object p2, p0, Lo/g1;->b:Lstudio/guild/preview/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Lo/p4;I)V
    .registers 4

    .line 2
    iput p3, p0, Lo/g1;->a:I

    iput-object p1, p0, Lo/g1;->b:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/g1;->c:Lo/p4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 10

    const/4 p1, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x0

    iget v2, p0, Lo/g1;->a:I

    packed-switch v2, :pswitch_data_22a

    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/g1;->c:Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_1e

    check-cast p1, Landroid/app/AlertDialog;

    iget-object v0, p0, Lo/g1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    invoke-virtual {v0}, Lstudio/guild/preview/MainActivity;->B0()V

    return-void

    :cond_1e
    const-string p1, "dlg"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_24
    iget-object p1, p0, Lo/g1;->b:Lstudio/guild/preview/MainActivity;

    iget-object v2, p0, Lo/g1;->c:Lo/p4;

    sget-boolean v3, Lstudio/guild/preview/MainActivity;->z0:Z

    sget-object v3, Lo/a;->a:Lo/a;

    monitor-enter v3

    :try_start_2d
    const-string v4, "context"

    invoke-static {v4, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v4, "preview"

    invoke-virtual {p1, v4, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "detected_lang"

    const-string v6, "en"

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_5f

    invoke-static {v5}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_5f

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v7, "ROOT"

    invoke-static {v7, v6}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "toLowerCase(...)"

    invoke-static {v6, v5}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_60

    :catchall_5d
    move-exception p1

    goto :goto_cb

    :cond_5f
    move-object v5, v1

    :goto_60
    if-nez v5, :cond_64

    const-string v5, ""

    :cond_64
    invoke-static {v5}, Lo/a;->b(Ljava/lang/String;)Lo/c1;

    move-result-object v5

    iget-object v5, v5, Lo/c1;->a:Ljava/lang/String;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v6, "manual_lang_selected"

    invoke-interface {v4, v6, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v6, "preferred_lang"

    invoke-interface {v4, v6, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object v4, Lo/a;->d:Ljava/lang/Object;

    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_8d

    const-string v4, "en"

    invoke-static {p1, v4}, Lo/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4

    sput-object v4, Lo/a;->d:Ljava/lang/Object;

    :cond_8d
    const-string v4, "en"

    invoke-static {v5, v4}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_98

    sget-object v4, Lo/a;->d:Ljava/lang/Object;

    goto :goto_9c

    :cond_98
    invoke-static {p1, v5}, Lo/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4

    :goto_9c
    sput-object v4, Lo/a;->e:Ljava/util/Map;

    sput-object v5, Lo/a;->c:Ljava/lang/String;
    :try_end_a0
    .catchall {:try_start_2d .. :try_end_a0} :catchall_5d

    monitor-exit v3

    invoke-static {v5}, Lo/a;->b(Ljava/lang/String;)Lo/c1;

    move-result-object v3

    iget-object v2, v2, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v2, :cond_c5

    check-cast v2, Landroid/app/AlertDialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->dismiss()V

    const-string v1, "lang_auto_toast"

    iget-object v2, v3, Lo/c1;->b:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {p1}, Lstudio/guild/preview/MainActivity;->s0()V

    return-void

    :cond_c5
    const-string p1, "dialog"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :goto_cb
    :try_start_cb
    monitor-exit v3
    :try_end_cc
    .catchall {:try_start_cb .. :try_end_cc} :catchall_5d

    throw p1

    :pswitch_cd
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/g1;->c:Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_12d

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    const-string p1, "package:"

    iget-object v1, p0, Lo/g1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->W()Z

    move-result v2

    if-eqz v2, :cond_f6

    sget-object p1, Lo/a;->a:Lo/a;

    const-string p1, "perm_bg_already"

    const-string v2, "Background running is already allowed"

    invoke-static {p1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_12c

    :cond_f6
    :try_start_f6
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v2, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object p1

    if-eqz p1, :cond_127

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v1, Lstudio/guild/preview/MainActivity;->b0:J

    const/16 p1, 0x7d3

    invoke-virtual {v1, v0, p1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_126
    .catchall {:try_start_f6 .. :try_end_126} :catchall_127

    goto :goto_12c

    :catchall_127
    :cond_127
    const-string p1, "Open Battery usage -> Allow background activity"

    invoke-virtual {v1, p1}, Lstudio/guild/preview/MainActivity;->g0(Ljava/lang/String;)V

    :goto_12c
    return-void

    :cond_12d
    const-string p1, "dialog"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_133
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/g1;->c:Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_146

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lo/g1;->b:Lstudio/guild/preview/MainActivity;

    invoke-static {p1}, Lstudio/guild/preview/MainActivity;->y(Lstudio/guild/preview/MainActivity;)V

    return-void

    :cond_146
    const-string p1, "dialog"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_14c
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/g1;->c:Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_163

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lo/g1;->b:Lstudio/guild/preview/MainActivity;

    invoke-static {p1}, Lstudio/guild/preview/SecureRuntime;->getKeyUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lstudio/guild/preview/MainActivity;->n0(Ljava/lang/String;)V

    return-void

    :cond_163
    const-string p1, "dialog"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_169
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/g1;->c:Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_180

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lo/g1;->b:Lstudio/guild/preview/MainActivity;

    invoke-static {p1}, Lstudio/guild/preview/SecureRuntime;->getKeyUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lstudio/guild/preview/MainActivity;->n0(Ljava/lang/String;)V

    return-void

    :cond_180
    const-string p1, "dialog"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_186
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/g1;->c:Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_1b0

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lo/g1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {p1}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "modules_installed"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "modules_installed_ver"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p1}, Lstudio/guild/preview/MainActivity;->T()V

    return-void

    :cond_1b0
    const-string p1, "dlg"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_1b6
    iget-object p1, p0, Lo/g1;->b:Lstudio/guild/preview/MainActivity;

    iput-boolean v0, p1, Lstudio/guild/preview/MainActivity;->a0:Z

    iget-object p1, p0, Lo/g1;->c:Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_1c6

    check-cast p1, Landroid/app/AlertDialog;

    invoke-static {p1}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    return-void

    :cond_1c6
    const-string p1, "dialog"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_1cc
    iget-object v2, p0, Lo/g1;->b:Lstudio/guild/preview/MainActivity;

    iput-boolean p1, v2, Lstudio/guild/preview/MainActivity;->a0:Z

    iget-object v3, p0, Lo/g1;->c:Lo/p4;

    iget-object v3, v3, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v3, :cond_208

    check-cast v3, Landroid/app/AlertDialog;

    invoke-static {v3}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    invoke-virtual {v2}, Lstudio/guild/preview/MainActivity;->R()Z

    move-result v1

    if-nez v1, :cond_1f3

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v1, v3, :cond_1f3

    const-string p1, "android.permission.POST_NOTIFICATIONS"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x7d1

    invoke-virtual {v2, p1, v0}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_207

    :cond_1f3
    invoke-virtual {v2}, Lstudio/guild/preview/MainActivity;->W()Z

    move-result v1

    if-nez v1, :cond_207

    iput-boolean v0, v2, Lstudio/guild/preview/MainActivity;->a0:Z

    iget-object v0, v2, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v1, Lo/r1;

    invoke-direct {v1, v2, p1}, Lo/r1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_207
    :goto_207
    return-void

    :cond_208
    const-string p1, "dialog"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_20e
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/g1;->c:Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_224

    check-cast p1, Landroid/app/AlertDialog;

    iget-object v0, p0, Lo/g1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    invoke-virtual {v0}, Lstudio/guild/preview/MainActivity;->B0()V

    return-void

    :cond_224
    const-string p1, "dialog"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_data_22a
    .packed-switch 0x0
        :pswitch_20e
        :pswitch_1cc
        :pswitch_1b6
        :pswitch_186
        :pswitch_169
        :pswitch_14c
        :pswitch_133
        :pswitch_cd
        :pswitch_24
    .end packed-switch
.end method
