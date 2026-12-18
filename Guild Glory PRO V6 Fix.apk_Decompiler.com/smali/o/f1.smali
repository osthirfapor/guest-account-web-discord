###### Class o.f1 (o.f1)
.class public final synthetic Lo/f1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lo/p4;Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V
    .registers 5

    .line 1
    const/4 v0, 0x4

    iput v0, p0, Lo/f1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/f1;->c:Ljava/lang/Object;

    iput-object p2, p0, Lo/f1;->d:Ljava/lang/Object;

    iput-object p3, p0, Lo/f1;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lo/p4;Lstudio/guild/preview/MainActivity;Lo/p4;)V
    .registers 5

    .line 2
    const/4 v0, 0x0

    iput v0, p0, Lo/f1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/f1;->c:Ljava/lang/Object;

    iput-object p2, p0, Lo/f1;->b:Ljava/lang/Object;

    iput-object p3, p0, Lo/f1;->d:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Ljava/lang/Object;Landroid/view/ViewGroup;I)V
    .registers 5

    .line 3
    iput p4, p0, Lo/f1;->a:I

    iput-object p1, p0, Lo/f1;->b:Ljava/lang/Object;

    iput-object p2, p0, Lo/f1;->c:Ljava/lang/Object;

    iput-object p3, p0, Lo/f1;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Ljava/lang/Object;Lo/p4;I)V
    .registers 5

    .line 4
    iput p4, p0, Lo/f1;->a:I

    iput-object p1, p0, Lo/f1;->b:Ljava/lang/Object;

    iput-object p2, p0, Lo/f1;->d:Ljava/lang/Object;

    iput-object p3, p0, Lo/f1;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 12

    const/16 p1, 0x82

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget v3, p0, Lo/f1;->a:I

    packed-switch v3, :pswitch_data_210

    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/f1;->b:Ljava/lang/Object;

    check-cast p1, Lstudio/guild/preview/MainActivity;

    const-string v3, "clipboard"

    invoke-virtual {p1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type android.content.ClipboardManager"

    invoke-static {v4, v3}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v3, Landroid/content/ClipboardManager;

    :try_start_1d
    invoke-virtual {v3}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v3
    :try_end_21
    .catchall {:try_start_1d .. :try_end_21} :catchall_22

    goto :goto_23

    :catchall_22
    move-object v3, v2

    :goto_23
    if-eqz v3, :cond_46

    invoke-virtual {v3}, Landroid/content/ClipData;->getItemCount()I

    move-result v4

    if-lez v4, :cond_46

    :try_start_2b
    invoke-virtual {v3, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v3

    if-eqz v3, :cond_46

    invoke-virtual {v3, p1}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_46

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_46

    invoke-static {v3}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_45
    .catchall {:try_start_2b .. :try_end_45} :catchall_46

    goto :goto_47

    :catchall_46
    :cond_46
    move-object v3, v2

    :goto_47
    if-eqz v3, :cond_7b

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_50

    goto :goto_7b

    :cond_50
    iget-object v0, p0, Lo/f1;->c:Ljava/lang/Object;

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setSelection(I)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setError(Ljava/lang/CharSequence;)V

    iget v0, p1, Lstudio/guild/preview/MainActivity;->a:I

    const/16 v2, 0xe

    invoke-virtual {p1, v0, v2}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p1

    const v1, -0x9aa88d

    invoke-virtual {v0, p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    iget-object p1, p0, Lo/f1;->d:Ljava/lang/Object;

    check-cast p1, Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_8c

    :cond_7b
    :goto_7b
    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "gate_clipboard_empty"

    const-string v2, "Clipboard is empty"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_8c
    return-void

    :pswitch_8d
    iget-object p1, p0, Lo/f1;->b:Ljava/lang/Object;

    check-cast p1, Lstudio/guild/preview/MainActivity;

    iget-object v3, p0, Lo/f1;->d:Ljava/lang/Object;

    check-cast v3, Lo/c1;

    iget-object v4, p0, Lo/f1;->c:Ljava/lang/Object;

    check-cast v4, Lo/p4;

    sget-boolean v5, Lstudio/guild/preview/MainActivity;->z0:Z

    sget-object v5, Lo/a;->a:Lo/a;

    iget-object v6, v3, Lo/c1;->a:Ljava/lang/String;

    monitor-enter v5

    :try_start_a0
    const-string v7, "context"

    invoke-static {v7, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v7, "code"

    invoke-static {v7, v6}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v6}, Lo/a;->b(Ljava/lang/String;)Lo/c1;

    move-result-object v6

    const-string v7, "preview"

    invoke-virtual {p1, v7, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    const-string v8, "preferred_lang"

    iget-object v9, v6, Lo/c1;->a:Ljava/lang/String;

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    const-string v8, "manual_lang_selected"

    invoke-interface {v7, v8, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object v1, Lo/a;->d:Ljava/lang/Object;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_dc

    const-string v1, "en"

    invoke-static {p1, v1}, Lo/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    sput-object v1, Lo/a;->d:Ljava/lang/Object;

    goto :goto_dc

    :catchall_da
    move-exception p1

    goto :goto_11c

    :cond_dc
    :goto_dc
    iget-object v1, v6, Lo/c1;->a:Ljava/lang/String;

    const-string v7, "en"

    invoke-static {v1, v7}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e9

    sget-object v1, Lo/a;->d:Ljava/lang/Object;

    goto :goto_ef

    :cond_e9
    iget-object v1, v6, Lo/c1;->a:Ljava/lang/String;

    invoke-static {p1, v1}, Lo/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    :goto_ef
    sput-object v1, Lo/a;->e:Ljava/util/Map;

    iget-object v1, v6, Lo/c1;->a:Ljava/lang/String;

    sput-object v1, Lo/a;->c:Ljava/lang/String;
    :try_end_f5
    .catchall {:try_start_a0 .. :try_end_f5} :catchall_da

    monitor-exit v5

    iget-object v1, v4, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v1, :cond_116

    check-cast v1, Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    const-string v1, "lang_changed_toast"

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

    :cond_116
    const-string p1, "dialog"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v2

    :goto_11c
    :try_start_11c
    monitor-exit v5
    :try_end_11d
    .catchall {:try_start_11c .. :try_end_11d} :catchall_da

    throw p1

    :pswitch_11e
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/f1;->c:Ljava/lang/Object;

    check-cast p1, Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_139

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lo/f1;->d:Ljava/lang/Object;

    check-cast p1, Lkotlin/jvm/functions/Function1;

    iget-object v0, p0, Lo/f1;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-interface {p1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_139
    const-string p1, "dialog"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v2

    :pswitch_13f
    iget-object v0, p0, Lo/f1;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/guild/preview/MainActivity;

    iput-boolean v1, v0, Lstudio/guild/preview/MainActivity;->v:Z

    iget-object v1, p0, Lo/f1;->c:Ljava/lang/Object;

    check-cast v1, Lo/p4;

    iget-object v3, v1, Lo/p4;->a:Ljava/lang/Object;

    const-string v4, "followBtn"

    if-eqz v3, :cond_175

    check-cast v3, Landroid/widget/Button;

    sget-object v5, Lo/a;->a:Lo/a;

    const-string v5, "logs_follow_on"

    const-string v6, "Follow: ON"

    invoke-static {v5, v6}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v1, :cond_171

    check-cast v1, Landroid/widget/Button;

    iget v0, v0, Lstudio/guild/preview/MainActivity;->c:I

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lo/f1;->d:Ljava/lang/Object;

    check-cast v0, Landroid/widget/ScrollView;

    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void

    :cond_171
    invoke-static {v4}, Lo/a1;->m(Ljava/lang/String;)V

    throw v2

    :cond_175
    invoke-static {v4}, Lo/a1;->m(Ljava/lang/String;)V

    throw v2

    :pswitch_179
    iget-object v0, p0, Lo/f1;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/guild/preview/MainActivity;

    iget-boolean v2, v0, Lstudio/guild/preview/MainActivity;->v:Z

    xor-int/2addr v1, v2

    iput-boolean v1, v0, Lstudio/guild/preview/MainActivity;->v:Z

    sget-object v1, Lo/a;->a:Lo/a;

    if-nez v2, :cond_18f

    const-string v1, "logs_follow_on"

    const-string v2, "Follow: ON"

    :goto_18a
    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_194

    :cond_18f
    const-string v1, "logs_follow_off"

    const-string v2, "Follow: OFF"

    goto :goto_18a

    :goto_194
    iget-object v2, p0, Lo/f1;->c:Ljava/lang/Object;

    check-cast v2, Landroid/widget/Button;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean v1, v0, Lstudio/guild/preview/MainActivity;->v:Z

    if-eqz v1, :cond_1a2

    iget v1, v0, Lstudio/guild/preview/MainActivity;->c:I

    goto :goto_1a4

    :cond_1a2
    iget v1, v0, Lstudio/guild/preview/MainActivity;->e:I

    :goto_1a4
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-boolean v0, v0, Lstudio/guild/preview/MainActivity;->v:Z

    if-eqz v0, :cond_1b2

    iget-object v0, p0, Lo/f1;->d:Ljava/lang/Object;

    check-cast v0, Landroid/widget/ScrollView;

    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    :cond_1b2
    return-void

    :pswitch_1b3
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "guild_id"

    iget-object v1, p0, Lo/f1;->d:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "put(...)"

    invoke-static {v0, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Lo/n1;

    iget-object v1, p0, Lo/f1;->c:Ljava/lang/Object;

    check-cast v1, Lo/p4;

    iget-object v2, p0, Lo/f1;->b:Ljava/lang/Object;

    check-cast v2, Lstudio/guild/preview/MainActivity;

    const/4 v3, 0x2

    invoke-direct {v0, v2, v1, v3}, Lo/n1;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/Object;I)V

    const-string v1, "select_guild"

    invoke-virtual {v2, v1, p1, v0}, Lstudio/guild/preview/MainActivity;->q(Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    return-void

    :pswitch_1dd
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/f1;->c:Ljava/lang/Object;

    check-cast p1, Lo/p4;

    iget-object v0, p1, Lo/p4;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_20f

    iget-object v0, p0, Lo/f1;->d:Ljava/lang/Object;

    check-cast v0, Lo/p4;

    iget-object v0, v0, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_209

    check-cast v0, Landroid/app/AlertDialog;

    iget-object v1, p0, Lo/f1;->b:Ljava/lang/Object;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Lstudio/guild/preview/MainActivity;->t0(Ljava/lang/String;)V

    goto :goto_20f

    :cond_209
    const-string p1, "dialog"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    throw v2

    :cond_20f
    :goto_20f
    return-void

    :pswitch_data_210
    .packed-switch 0x0
        :pswitch_1dd
        :pswitch_1b3
        :pswitch_179
        :pswitch_13f
        :pswitch_11e
        :pswitch_8d
    .end packed-switch
.end method
