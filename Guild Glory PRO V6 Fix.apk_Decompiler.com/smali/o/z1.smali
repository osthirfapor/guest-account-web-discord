###### Class o.z1 (o.z1)
.class public final synthetic Lo/z1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Lstudio/guild/preview/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lo/p4;Lstudio/guild/preview/MainActivity;I)V
    .registers 4

    .line 1
    iput p3, p0, Lo/z1;->a:I

    iput-object p1, p0, Lo/z1;->b:Ljava/lang/Object;

    iput-object p2, p0, Lo/z1;->c:Lstudio/guild/preview/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Lorg/json/JSONObject;)V
    .registers 4

    .line 2
    const/4 v0, 0x2

    iput v0, p0, Lo/z1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/z1;->c:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/z1;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 18

    move-object/from16 v0, p0

    const/4 v1, 0x0

    const-string v2, "dialog"

    const/4 v3, 0x0

    const/4 v4, 0x1

    iget v5, v0, Lo/z1;->a:I

    packed-switch v5, :pswitch_data_1d6

    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/z1;->c:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_194

    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_1e

    goto/16 :goto_194

    :cond_1e
    iget-object v2, v0, Lo/z1;->b:Ljava/lang/Object;

    check-cast v2, Lorg/json/JSONObject;

    const-string v5, "guild_id"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v5, "name"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v5, "region"

    const-string v6, "IND"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v14

    const v5, -0x7b9756

    const/16 v6, 0x16

    invoke-virtual {v1, v5, v6}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v5

    invoke-virtual {v14, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v5, 0x14

    invoke-virtual {v1, v14, v5}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    const/16 v15, 0xa

    invoke-virtual {v1, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v14, v5}, Landroid/view/View;->setElevation(F)V

    sget-object v5, Lo/a;->a:Lo/a;

    const-string v5, "guild_edit_kicker"

    const-string v6, "EDIT GUILD"

    invoke-static {v5, v6}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v10, 0x1

    const/16 v8, 0xc

    iget v9, v1, Lstudio/guild/preview/MainActivity;->c:I

    move-object v5, v1

    move-object v6, v14

    invoke-virtual/range {v5 .. v10}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v5, "guild_edit_title"

    const-string v6, "Rename guild"

    invoke-static {v5, v6}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x16

    iget v9, v1, Lstudio/guild/preview/MainActivity;->d:I

    move-object v5, v1

    move-object v6, v14

    invoke-virtual/range {v5 .. v10}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v5, "guild_uid_srv"

    filled-new-array {v11, v13}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const/4 v10, 0x0

    const/16 v8, 0xd

    iget v9, v1, Lstudio/guild/preview/MainActivity;->e:I

    move-object v5, v1

    move-object v6, v14

    invoke-virtual/range {v5 .. v10}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/16 v13, 0x8

    invoke-virtual {v1, v14, v13}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v5, "guild_name_hint"

    const-string v6, "Guild Name (letters/numbers)"

    invoke-static {v5, v6}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v14, v5, v4}, Lstudio/guild/preview/MainActivity;->D(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v8

    new-instance v5, Lo/v2;

    invoke-direct {v5, v4}, Lo/v2;-><init>(I)V

    new-array v6, v4, [Landroid/text/InputFilter;

    aput-object v5, v6, v3

    invoke-virtual {v8, v6}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v14, v15}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v12, Lo/p4;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    new-instance v15, Landroid/widget/Button;

    invoke-direct {v15, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v5, "guild_save_name"

    const-string v6, "Save Name"

    const/high16 v7, 0x41700000    # 15.0f

    invoke-static {v5, v6, v15, v3, v7}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    iget v10, v1, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v15, v10}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v15, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v7, 0xc

    invoke-virtual {v1, v7}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v5

    invoke-virtual {v15, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Lo/k3;

    move-object v5, v6

    move-object v4, v6

    move-object v6, v1

    move v13, v7

    move-object v7, v12

    move-object v13, v9

    move-object v9, v15

    move/from16 v16, v10

    move-object v10, v11

    invoke-direct/range {v5 .. v10}, Lo/k3;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;Landroid/widget/EditText;Landroid/widget/Button;Ljava/lang/String;)V

    invoke-virtual {v15, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x2e

    invoke-virtual {v1, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v15, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "invalid"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    if-eqz v4, :cond_14a

    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v7, "guild_change_id_btn"

    const-string v8, "Change Guild ID"

    invoke-static {v7, v8, v4, v3, v5}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    const/16 v7, 0x38

    const/16 v8, 0xd9

    const/16 v9, 0xff

    invoke-static {v7, v8, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-static {v7, v8, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    const/16 v8, 0xc

    invoke-virtual {v1, v7, v8}, Lstudio/guild/preview/MainActivity;->I0(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Lo/l3;

    invoke-direct {v7, v1, v12, v2, v3}, Lo/l3;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;Lorg/json/JSONObject;I)V

    invoke-virtual {v4, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x2c

    invoke-virtual {v1, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    invoke-direct {v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0x8

    invoke-virtual {v1, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    iput v8, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v14, v4, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_14c

    :cond_14a
    const/16 v7, 0x8

    :goto_14c
    invoke-virtual {v1, v14, v7}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v4, "btn_cancel"

    const-string v7, "Cancel"

    invoke-static {v4, v7, v2, v3, v5}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    iget v3, v1, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    move/from16 v3, v16

    const/16 v4, 0xc

    invoke-virtual {v1, v3, v4}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const v4, -0xaebda2

    invoke-virtual {v3, v5, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Lo/m1;

    const/4 v4, 0x7

    invoke-direct {v3, v12, v4}, Lo/m1;-><init>(Lo/p4;I)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x2a

    invoke-virtual {v1, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v14, v2}, Lstudio/guild/preview/MainActivity;->Y0(Landroid/widget/LinearLayout;Z)Landroid/app/AlertDialog;

    move-result-object v1

    iput-object v1, v12, Lo/p4;->a:Ljava/lang/Object;

    :cond_194
    :goto_194
    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_197
    sget-boolean v3, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v3, v0, Lo/z1;->b:Ljava/lang/Object;

    check-cast v3, Lo/p4;

    iget-object v3, v3, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v3, :cond_1b2

    check-cast v3, Landroid/app/AlertDialog;

    invoke-virtual {v3}, Landroid/app/Dialog;->dismiss()V

    iget-object v1, v0, Lo/z1;->c:Lstudio/guild/preview/MainActivity;

    invoke-static {v1}, Lstudio/guild/preview/SecureRuntime;->howToUseAppUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->m0(Ljava/lang/String;)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :cond_1b2
    invoke-static {v2}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_1b6
    sget-boolean v3, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v3, v0, Lo/z1;->b:Ljava/lang/Object;

    check-cast v3, Lo/p4;

    iget-object v3, v3, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v3, :cond_1d1

    check-cast v3, Landroid/app/AlertDialog;

    invoke-virtual {v3}, Landroid/app/Dialog;->dismiss()V

    iget-object v1, v0, Lo/z1;->c:Lstudio/guild/preview/MainActivity;

    invoke-static {v1}, Lstudio/guild/preview/SecureRuntime;->howToGetKeyUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->m0(Ljava/lang/String;)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :cond_1d1
    invoke-static {v2}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    nop

    :pswitch_data_1d6
    .packed-switch 0x0
        :pswitch_1b6
        :pswitch_197
    .end packed-switch
.end method

###### Class o.k3 (o.k3)
.class public final synthetic Lo/k3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lstudio/guild/preview/MainActivity;

.field public final synthetic b:Lo/p4;

.field public final synthetic c:Landroid/widget/EditText;

.field public final synthetic d:Landroid/widget/Button;

.field public final synthetic e:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Lo/p4;Landroid/widget/EditText;Landroid/widget/Button;Ljava/lang/String;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/k3;->a:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/k3;->b:Lo/p4;

    iput-object p3, p0, Lo/k3;->c:Landroid/widget/EditText;

    iput-object p4, p0, Lo/k3;->d:Landroid/widget/Button;

    iput-object p5, p0, Lo/k3;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 8

    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/k3;->a:Lstudio/guild/preview/MainActivity;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v0

    iget-object v1, p0, Lo/k3;->b:Lo/p4;

    if-nez v0, :cond_23

    iget-object v0, v1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_1c

    check-cast v0, Landroid/app/AlertDialog;

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    invoke-virtual {p1}, Lstudio/guild/preview/MainActivity;->G()V

    goto :goto_78

    :cond_1c
    const-string p1, "dialog"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1

    :cond_23
    iget-object v0, p0, Lo/k3;->c:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_49

    sget-object p1, Lo/a;->a:Lo/a;

    const-string p1, "guild_err_name"

    const-string v1, "Enter a guild name"

    invoke-static {p1, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setError(Ljava/lang/CharSequence;)V

    goto :goto_78

    :cond_49
    iget-object v0, p0, Lo/k3;->d:Landroid/widget/Button;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    const v3, 0x3f19999a    # 0.6f

    invoke-virtual {v0, v3}, Landroid/view/View;->setAlpha(F)V

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "old_guild_id"

    iget-object v5, p0, Lo/k3;->e:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "name"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "put(...)"

    invoke-static {v3, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v3, Lo/f3;

    const/4 v4, 0x1

    invoke-direct {v3, v0, p1, v1, v4}, Lo/f3;-><init>(Landroid/widget/Button;Lstudio/guild/preview/MainActivity;Lo/p4;I)V

    const-string v0, "edit_guild"

    invoke-virtual {p1, v0, v2, v3}, Lstudio/guild/preview/MainActivity;->q(Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    :goto_78
    return-void
.end method
