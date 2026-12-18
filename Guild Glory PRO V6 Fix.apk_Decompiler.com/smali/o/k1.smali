###### Class o.k1 (o.k1)
.class public final synthetic Lo/k1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;I)V
    .registers 4

    iput p3, p0, Lo/k1;->a:I

    iput-object p1, p0, Lo/k1;->b:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/k1;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 17

    move-object/from16 v0, p0

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget v3, v0, Lo/k1;->a:I

    packed-switch v3, :pswitch_data_270

    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/k1;->c:Ljava/lang/String;

    invoke-static {v1}, Lo/a1;->d(Ljava/lang/Object;)V

    iget-object v2, v0, Lo/k1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v2, v1}, Lstudio/guild/preview/MainActivity;->t0(Ljava/lang/String;)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_18
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/k1;->c:Ljava/lang/String;

    iget-object v3, v0, Lo/k1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Lo/k1;

    invoke-direct {v4, v3, v1, v2}, Lo/k1;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;I)V

    invoke-virtual {v3, v4}, Lstudio/guild/preview/MainActivity;->q1(Lkotlin/jvm/functions/Function0;)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_2c
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/k1;->c:Ljava/lang/String;

    iget-object v2, v0, Lo/k1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v2, v1}, Lstudio/guild/preview/MainActivity;->t0(Ljava/lang/String;)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_38
    iget-object v1, v0, Lo/k1;->c:Ljava/lang/String;

    iget-object v2, v0, Lo/k1;->b:Lstudio/guild/preview/MainActivity;

    iput-object v1, v2, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    invoke-virtual {v2}, Lstudio/guild/preview/MainActivity;->B0()V

    sget-object v1, Lo/n0;->a:Lo/n0;

    invoke-static {}, Lo/n0;->d()Z

    move-result v1

    if-eqz v1, :cond_66

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "action"

    const-string v4, "tab_switch"

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "put(...)"

    invoke-static {v3, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v3, Lo/t1;

    const/4 v4, 0x7

    invoke-direct {v3, v2, v4}, Lo/t1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    const-string v4, "verify_action_access"

    invoke-virtual {v2, v4, v1, v3}, Lstudio/guild/preview/MainActivity;->q(Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    :cond_66
    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_69
    sget-boolean v3, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v3, v0, Lo/k1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v3}, Landroid/app/Activity;->isFinishing()Z

    move-result v4

    if-nez v4, :cond_26d

    invoke-virtual {v3}, Landroid/app/Activity;->isDestroyed()Z

    move-result v4

    if-eqz v4, :cond_7b

    goto/16 :goto_26d

    :cond_7b
    invoke-virtual {v3}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v11

    const v4, -0x7b9756

    const/16 v5, 0x16

    invoke-virtual {v3, v4, v5}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v4

    invoke-virtual {v11, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v4, 0x14

    invoke-virtual {v3, v11, v4}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v11, v4}, Landroid/view/View;->setElevation(F)V

    sget-object v4, Lo/a;->a:Lo/a;

    const-string v4, "guild_new_kicker"

    const-string v5, "NEW GUILD"

    invoke-static {v4, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v9, 0x1

    const/16 v7, 0xc

    iget v8, v3, Lstudio/guild/preview/MainActivity;->c:I

    move-object v4, v3

    move-object v5, v11

    invoke-virtual/range {v4 .. v9}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v4, "guild_new_title"

    const-string v5, "Create a guild"

    invoke-static {v4, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x16

    iget v8, v3, Lstudio/guild/preview/MainActivity;->d:I

    move-object v4, v3

    move-object v5, v11

    invoke-virtual/range {v4 .. v9}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/16 v12, 0x8

    invoke-virtual {v3, v11, v12}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v4, "guild_name_hint"

    const-string v5, "Guild Name (letters/numbers)"

    invoke-static {v4, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v11, v4, v1}, Lstudio/guild/preview/MainActivity;->D(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v10

    new-instance v4, Lo/v2;

    invoke-direct {v4, v1}, Lo/v2;-><init>(I)V

    new-array v5, v1, [Landroid/text/InputFilter;

    aput-object v4, v5, v2

    invoke-virtual {v10, v5}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    const-string v4, "guild_uid_hint"

    const-string v5, "Guild UID (numbers only)"

    invoke-static {v4, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v11, v4}, Lstudio/guild/preview/MainActivity;->f0(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v13

    const-string v4, "guild_select_srv"

    const-string v5, "Select Server"

    invoke-static {v4, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v9, 0x1

    const/16 v7, 0xd

    iget v8, v3, Lstudio/guild/preview/MainActivity;->e:I

    move-object v4, v3

    move-object v5, v11

    invoke-virtual/range {v4 .. v9}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    new-instance v14, Lo/p4;

    invoke-direct {v14}, Ljava/lang/Object;-><init>()V

    iget-object v4, v0, Lo/k1;->c:Ljava/lang/String;

    invoke-static {v4}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "toUpperCase(...)"

    invoke-static {v5, v4}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v4}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_11c

    const-string v4, "IND"

    :cond_11c
    iput-object v4, v14, Lo/p4;->a:Ljava/lang/Object;

    const/16 v4, 0x10

    invoke-static {v3, v2, v4}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v4

    iget v15, v3, Lstudio/guild/preview/MainActivity;->a:I

    const/16 v9, 0xc

    invoke-virtual {v3, v15, v9}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const v7, -0x9aa88d

    invoke-virtual {v5, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v5, 0xe

    invoke-virtual {v3, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const/16 v7, 0xb

    invoke-virtual {v3, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-virtual {v3, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v3, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v4, v6, v8, v9, v5}, Landroid/view/View;->setPadding(IIII)V

    iget-object v5, v14, Lo/p4;->a:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3, v5}, Lstudio/guild/preview/MainActivity;->K0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget v6, v3, Lstudio/guild/preview/MainActivity;->d:I

    const/16 v8, 0xf

    invoke-virtual {v3, v5, v8, v6, v1}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    iget-object v6, v14, Lo/p4;->a:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v3, v6, v7, v15, v1}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    iget-object v7, v14, Lo/p4;->a:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v3, v7}, Lstudio/guild/preview/MainActivity;->J0(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v3, v7, v12}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v7, 0x9

    invoke-virtual {v3, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    const/4 v1, 0x4

    invoke-virtual {v3, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-virtual {v3, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    invoke-virtual {v3, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {v6, v9, v8, v7, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v1, v2, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    invoke-virtual {v1, v7}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v4, v5, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    invoke-virtual {v1, v7}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v4, v6, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lo/z3;

    iget v7, v3, Lstudio/guild/preview/MainActivity;->c:I

    invoke-direct {v1, v3, v7, v2}, Lo/z3;-><init>(Lstudio/guild/preview/MainActivity;II)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0xf

    invoke-virtual {v3, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v3, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-direct {v7, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lo/a2;

    invoke-direct {v1, v3, v14, v5, v6}, Lo/a2;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v4, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v1, v12, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v4, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0xe

    invoke-virtual {v3, v11, v1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v1, Lo/p4;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v9, Landroid/widget/Button;

    invoke-direct {v9, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v4, "guild_create_btn"

    const-string v5, "Create Guild"

    const/high16 v6, 0x41700000    # 15.0f

    invoke-static {v4, v5, v9, v2, v6}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    invoke-virtual {v9, v15}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v8, 0xc

    invoke-virtual {v3, v8}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v4

    invoke-virtual {v9, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Lo/b2;

    move-object v4, v7

    move-object v5, v3

    move-object v6, v1

    move-object v2, v7

    move-object v7, v10

    move v10, v8

    move-object v8, v13

    move v13, v10

    move-object v10, v9

    move-object v13, v10

    move-object v10, v14

    invoke-direct/range {v4 .. v10}, Lo/b2;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/Button;Lo/p4;)V

    invoke-virtual {v13, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x2e

    invoke-virtual {v3, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-direct {v2, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v13, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v2, 0x8

    invoke-virtual {v3, v11, v2}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v4, "btn_cancel"

    const-string v5, "Cancel"

    const/high16 v6, 0x41600000    # 14.0f

    const/4 v7, 0x0

    invoke-static {v4, v5, v2, v7, v6}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    iget v4, v3, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v4, 0xc

    invoke-virtual {v3, v15, v4}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const v5, -0xaebda2

    invoke-virtual {v4, v6, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Lo/m1;

    const/4 v5, 0x2

    invoke-direct {v4, v1, v5}, Lo/m1;-><init>(Lo/p4;I)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x2a

    invoke-virtual {v3, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-direct {v4, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x1

    invoke-virtual {v3, v11, v2}, Lstudio/guild/preview/MainActivity;->Y0(Landroid/widget/LinearLayout;Z)Landroid/app/AlertDialog;

    move-result-object v2

    iput-object v2, v1, Lo/p4;->a:Ljava/lang/Object;

    :cond_26d
    :goto_26d
    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_data_270
    .packed-switch 0x0
        :pswitch_69
        :pswitch_38
        :pswitch_2c
        :pswitch_18
    .end packed-switch
.end method

###### Class o.b2 (o.b2)
.class public final synthetic Lo/b2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lstudio/guild/preview/MainActivity;

.field public final synthetic b:Lo/p4;

.field public final synthetic c:Landroid/widget/EditText;

.field public final synthetic d:Landroid/widget/EditText;

.field public final synthetic e:Landroid/widget/Button;

.field public final synthetic f:Lo/p4;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Lo/p4;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/Button;Lo/p4;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/b2;->a:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/b2;->b:Lo/p4;

    iput-object p3, p0, Lo/b2;->c:Landroid/widget/EditText;

    iput-object p4, p0, Lo/b2;->d:Landroid/widget/EditText;

    iput-object p5, p0, Lo/b2;->e:Landroid/widget/Button;

    iput-object p6, p0, Lo/b2;->f:Lo/p4;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 9

    const/4 p1, 0x0

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/b2;->a:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v1

    iget-object v2, p0, Lo/b2;->b:Lo/p4;

    if-nez v1, :cond_25

    iget-object p1, v2, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_1e

    check-cast p1, Landroid/app/AlertDialog;

    invoke-static {p1}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    invoke-virtual {v0}, Lstudio/guild/preview/MainActivity;->G()V

    goto/16 :goto_bd

    :cond_1e
    const-string p1, "dialog"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1

    :cond_25
    iget-object v1, p0, Lo/b2;->c:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lo/b2;->d:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_5d

    sget-object p1, Lo/a;->a:Lo/a;

    const-string p1, "guild_err_name"

    const-string v0, "Enter a guild name"

    invoke-static {p1, v0}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setError(Ljava/lang/CharSequence;)V

    goto :goto_bd

    :cond_5d
    const-string v1, "[0-9]+"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    const-string v6, "compile(...)"

    invoke-static {v6, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v6, "input"

    invoke-static {v6, v5}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v1, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-nez v1, :cond_85

    sget-object p1, Lo/a;->a:Lo/a;

    const-string p1, "guild_err_uid"

    const-string v0, "Enter a numeric Guild UID"

    invoke-static {p1, v0}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setError(Ljava/lang/CharSequence;)V

    goto :goto_bd

    :cond_85
    iget-object v1, p0, Lo/b2;->e:Landroid/widget/Button;

    invoke-virtual {v1, p1}, Landroid/view/View;->setEnabled(Z)V

    const v4, 0x3f19999a    # 0.6f

    invoke-virtual {v1, v4}, Landroid/view/View;->setAlpha(F)V

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->A0(Lstudio/guild/preview/MainActivity;)V

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "name"

    invoke-virtual {v4, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "guild_id"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    iget-object v4, p0, Lo/b2;->f:Lo/p4;

    iget-object v4, v4, Lo/p4;->a:Ljava/lang/Object;

    const-string v5, "region"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "put(...)"

    invoke-static {v4, v3}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v4, Lo/f3;

    invoke-direct {v4, v1, v0, v2, p1}, Lo/f3;-><init>(Landroid/widget/Button;Lstudio/guild/preview/MainActivity;Lo/p4;I)V

    const-string p1, "create_guild"

    invoke-virtual {v0, p1, v3, v4}, Lstudio/guild/preview/MainActivity;->q(Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    :goto_bd
    return-void
.end method
