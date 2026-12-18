###### Class o.c2 (o.c2)
.class public final synthetic Lo/c2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;I)V
    .registers 4

    iput p3, p0, Lo/c2;->a:I

    iput-object p1, p0, Lo/c2;->b:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/c2;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    const-string p1, "Select Your Server"

    const-string v0, "null cannot be cast to non-null type android.content.ClipboardManager"

    const-string v1, "clipboard"

    const/4 v2, 0x0

    iget v3, p0, Lo/c2;->a:I

    packed-switch v3, :pswitch_data_b0

    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/c2;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v1, Landroid/content/ClipboardManager;

    const-string v0, "DNS hostname"

    iget-object v3, p0, Lo/c2;->c:Ljava/lang/String;

    invoke-static {v0, v3}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "dns_copied"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :pswitch_38
    new-instance v0, Lo/t1;

    iget-object v1, p0, Lo/c2;->b:Lstudio/guild/preview/MainActivity;

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lo/t1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    iget-object v2, p0, Lo/c2;->c:Ljava/lang/String;

    sget-boolean v3, Lstudio/guild/preview/MainActivity;->z0:Z

    invoke-virtual {v1, v2, p1, v0}, Lstudio/guild/preview/MainActivity;->V0(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    return-void

    :pswitch_48
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/c2;->c:Ljava/lang/String;

    iget-object v0, p0, Lo/c2;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lo/k1;

    invoke-direct {v1, v0, p1, v2}, Lo/k1;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Lstudio/guild/preview/MainActivity;->q1(Lkotlin/jvm/functions/Function0;)V

    return-void

    :pswitch_5a
    new-instance v0, Lo/t1;

    iget-object v1, p0, Lo/c2;->b:Lstudio/guild/preview/MainActivity;

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lo/t1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    iget-object v2, p0, Lo/c2;->c:Ljava/lang/String;

    sget-boolean v3, Lstudio/guild/preview/MainActivity;->z0:Z

    invoke-virtual {v1, v2, p1, v0}, Lstudio/guild/preview/MainActivity;->V0(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    return-void

    :pswitch_6b
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/c2;->c:Ljava/lang/String;

    iget-object v0, p0, Lo/c2;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0, p1}, Lstudio/guild/preview/MainActivity;->m0(Ljava/lang/String;)V

    :try_start_74
    iget-object p1, v0, Lstudio/guild/preview/MainActivity;->f0:Landroid/app/AlertDialog;

    if-eqz p1, :cond_7b

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V
    :try_end_7b
    .catchall {:try_start_74 .. :try_end_7b} :catchall_7b

    :catchall_7b
    :cond_7b
    return-void

    :pswitch_7c
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/c2;->c:Ljava/lang/String;

    iget-object v0, p0, Lo/c2;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0, p1}, Lstudio/guild/preview/MainActivity;->m0(Ljava/lang/String;)V

    return-void

    :pswitch_86
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/c2;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v1, Landroid/content/ClipboardManager;

    iget-object v0, p0, Lo/c2;->c:Ljava/lang/String;

    const-string v3, "Update Link"

    invoke-static {v3, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "upd_link_copied"

    const-string v1, "Update link copied!"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :pswitch_data_b0
    .packed-switch 0x0
        :pswitch_86
        :pswitch_7c
        :pswitch_6b
        :pswitch_5a
        :pswitch_48
        :pswitch_38
    .end packed-switch
.end method
