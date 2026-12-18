###### Class o.s3 (o.s3)
.class public final synthetic Lo/s3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Landroid/widget/TextView;

.field public final synthetic d:Lo/p4;

.field public final synthetic e:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;

.field public final synthetic g:Ljava/lang/Object;

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Landroid/widget/LinearLayout;Lstudio/guild/preview/MainActivity;Landroid/widget/TextView;Landroid/widget/CheckBox;Landroid/content/SharedPreferences;Lo/p4;)V
    .registers 9

    .line 1
    const/4 v0, 0x1

    iput v0, p0, Lo/s3;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/s3;->e:Ljava/lang/Object;

    iput-object p2, p0, Lo/s3;->f:Ljava/lang/Object;

    iput-object p3, p0, Lo/s3;->b:Lstudio/guild/preview/MainActivity;

    iput-object p4, p0, Lo/s3;->c:Landroid/widget/TextView;

    iput-object p5, p0, Lo/s3;->g:Ljava/lang/Object;

    iput-object p6, p0, Lo/s3;->h:Ljava/lang/Object;

    iput-object p7, p0, Lo/s3;->d:Lo/p4;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/widget/TextView;Ljava/util/LinkedHashMap;Lo/m4;Lo/m4;Lo/p4;Lo/p4;Lstudio/guild/preview/MainActivity;)V
    .registers 9

    .line 2
    const/4 v0, 0x0

    iput v0, p0, Lo/s3;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p7, p0, Lo/s3;->b:Lstudio/guild/preview/MainActivity;

    iput-object p3, p0, Lo/s3;->e:Ljava/lang/Object;

    iput-object p4, p0, Lo/s3;->f:Ljava/lang/Object;

    iput-object p5, p0, Lo/s3;->d:Lo/p4;

    iput-object p6, p0, Lo/s3;->g:Ljava/lang/Object;

    iput-object p1, p0, Lo/s3;->c:Landroid/widget/TextView;

    iput-object p2, p0, Lo/s3;->h:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 13

    iget v0, p0, Lo/s3;->a:I

    packed-switch v0, :pswitch_data_108

    iget-object v0, p0, Lo/s3;->e:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Landroid/widget/EditText;

    iget-object v0, p0, Lo/s3;->f:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lo/s3;->c:Landroid/widget/TextView;

    iget-object v0, p0, Lo/s3;->g:Ljava/lang/Object;

    move-object v5, v0

    check-cast v5, Landroid/widget/CheckBox;

    iget-object v0, p0, Lo/s3;->h:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Landroid/content/SharedPreferences;

    iget-object v7, p0, Lo/s3;->d:Lo/p4;

    iget-object v3, p0, Lo/s3;->b:Lstudio/guild/preview/MainActivity;

    invoke-static/range {v1 .. v7}, Lstudio/guild/preview/MainActivity;->H(Landroid/widget/EditText;Landroid/widget/LinearLayout;Lstudio/guild/preview/MainActivity;Landroid/widget/TextView;Landroid/widget/CheckBox;Landroid/content/SharedPreferences;Lo/p4;)V

    sget-object v0, Lo/q6;->c:Lo/q6;

    return-object v0

    :pswitch_25
    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v2, p0, Lo/s3;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v0

    if-nez v0, :cond_37

    invoke-virtual {v2}, Lstudio/guild/preview/MainActivity;->G()V

    goto/16 :goto_f6

    :cond_37
    iget-object v0, p0, Lo/s3;->e:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Lo/m4;

    iget-boolean v0, v6, Lo/m4;->a:Z

    if-eqz v0, :cond_42

    goto/16 :goto_f6

    :cond_42
    const/4 v0, 0x1

    iput-boolean v0, v6, Lo/m4;->a:Z

    iget-object v0, p0, Lo/s3;->f:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Lo/m4;

    const/4 v0, 0x0

    iput-boolean v0, v8, Lo/m4;->a:Z

    iget-object v7, p0, Lo/s3;->d:Lo/p4;

    iget-object v1, v7, Lo/p4;->a:Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "installBtn"

    if-eqz v1, :cond_103

    check-cast v1, Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, v7, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_ff

    check-cast v0, Landroid/widget/Button;

    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "mod_installing_btn"

    const-string v4, "Installing Modules..."

    invoke-static {v1, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lo/s3;->g:Ljava/lang/Object;

    move-object v9, v0

    check-cast v9, Lo/p4;

    iget-object v0, v9, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_f9

    check-cast v0, Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const-string v0, "mod_extracting_lbl"

    const-string v1, "Inspecting Python packages & attesting device..."

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v5, p0, Lo/s3;->c:Landroid/widget/TextView;

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v0, v2, Lstudio/guild/preview/MainActivity;->c:I

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v1, p0, Lo/s3;->h:Ljava/lang/Object;

    move-object v4, v1

    check-cast v4, Ljava/util/LinkedHashMap;

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const-string v11, "ram_engine"

    invoke-static {v10, v11}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_c8

    sget-object v10, Lo/a;->a:Lo/a;

    const-string v10, "mod_waiting"

    const-string v11, "Attesting..."

    :goto_c3
    invoke-static {v10, v11}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    goto :goto_cf

    :cond_c8
    sget-object v10, Lo/a;->a:Lo/a;

    const-string v10, "mod_installing_badge"

    const-string v11, "Checking..."

    goto :goto_c3

    :goto_cf
    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_9d

    :cond_d6
    new-instance v3, Lo/a4;

    invoke-direct {v3, v6, v2, v5}, Lo/a4;-><init>(Lo/m4;Lstudio/guild/preview/MainActivity;Landroid/widget/TextView;)V

    iget-object v0, v2, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    const-wide/16 v10, 0xfa

    invoke-virtual {v0, v3, v10, v11}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    sget-object v0, Lo/n0;->a:Lo/n0;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "getApplicationContext(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v10, Lo/s2;

    move-object v1, v10

    invoke-direct/range {v1 .. v9}, Lo/s2;-><init>(Lstudio/guild/preview/MainActivity;Lo/a4;Ljava/util/LinkedHashMap;Landroid/widget/TextView;Lo/m4;Lo/p4;Lo/m4;Lo/p4;)V

    invoke-static {v0, v10}, Lo/n0;->g(Landroid/content/Context;Lkotlin/jvm/functions/Function2;)V

    :goto_f6
    sget-object v0, Lo/q6;->c:Lo/q6;

    return-object v0

    :cond_f9
    const-string v0, "continueBtn"

    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    throw v3

    :cond_ff
    invoke-static {v4}, Lo/a1;->m(Ljava/lang/String;)V

    throw v3

    :cond_103
    invoke-static {v4}, Lo/a1;->m(Ljava/lang/String;)V

    throw v3

    nop

    :pswitch_data_108
    .packed-switch 0x0
        :pswitch_25
    .end packed-switch
.end method
