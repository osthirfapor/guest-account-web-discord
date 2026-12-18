###### Class o.j0 (o.j0)
.class public final synthetic Lo/j0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 4

    iput p3, p0, Lo/j0;->a:I

    iput-object p1, p0, Lo/j0;->b:Ljava/lang/Object;

    iput-object p2, p0, Lo/j0;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 19

    move-object/from16 v1, p0

    const-string v2, "data"

    const-string v3, "ok"

    const-string v0, "getApplicationContext(...)"

    const-string v4, ""

    const/4 v5, 0x6

    const/4 v6, 0x3

    const/16 v7, 0xa

    const/4 v8, 0x2

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v11, 0x1

    iget v12, v1, Lo/j0;->a:I

    packed-switch v12, :pswitch_data_494

    iget-object v0, v1, Lo/j0;->b:Ljava/lang/Object;

    check-cast v0, Landroid/widget/TextView;

    iget-object v2, v1, Lo/j0;->c:Ljava/lang/Object;

    check-cast v2, Lstudio/guild/preview/MainActivity;

    sget-boolean v3, Lstudio/guild/preview/MainActivity;->z0:Z

    invoke-virtual {v2}, Lstudio/guild/preview/MainActivity;->e0()Z

    move-result v2

    if-nez v2, :cond_32

    sget-object v2, Lo/a;->a:Lo/a;

    const-string v2, "splash_mod_req"

    const-string v3, "Module installation required"

    invoke-static {v2, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_65

    :cond_32
    sget-object v2, Lo/n0;->a:Lo/n0;

    sget v2, Lo/n0;->j:I

    if-ne v2, v7, :cond_43

    sget-object v2, Lo/a;->a:Lo/a;

    const-string v2, "splash_err"

    const-string v3, "Runtime error"

    invoke-static {v2, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_65

    :cond_43
    sget v2, Lo/n0;->j:I

    if-eq v2, v8, :cond_5b

    sget v2, Lo/n0;->j:I

    if-eq v2, v6, :cond_5b

    sget v2, Lo/n0;->j:I

    if-ne v2, v9, :cond_50

    goto :goto_5b

    :cond_50
    sget-object v2, Lo/a;->a:Lo/a;

    const-string v2, "splash_ready"

    const-string v3, "Ready"

    invoke-static {v2, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_65

    :cond_5b
    :goto_5b
    sget-object v2, Lo/a;->a:Lo/a;

    const-string v2, "splash_prep"

    const-string v3, "Preparing engine in RAM..."

    invoke-static {v2, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_65
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :pswitch_69
    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, v1, Lo/j0;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_90

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-nez v2, :cond_90

    iget-object v2, v1, Lo/j0;->c:Ljava/lang/Object;

    check-cast v2, Lo/m4;

    iget-boolean v2, v2, Lo/m4;->a:Z

    if-eqz v2, :cond_90

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v2

    if-nez v2, :cond_8d

    invoke-virtual {v0}, Lstudio/guild/preview/MainActivity;->G()V

    goto :goto_90

    :cond_8d
    invoke-virtual {v0}, Lstudio/guild/preview/MainActivity;->B0()V

    :cond_90
    :goto_90
    return-void

    :pswitch_91
    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, v1, Lo/j0;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_b0

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_b0

    iget-object v0, v1, Lo/j0;->c:Ljava/lang/Object;

    check-cast v0, Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_b0

    :try_start_ad
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_b0
    .catchall {:try_start_ad .. :try_end_b0} :catchall_b0

    :catchall_b0
    :cond_b0
    return-void

    :pswitch_b1
    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, v1, Lo/j0;->b:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/functions/Function1;

    iget-object v2, v1, Lo/j0;->c:Ljava/lang/Object;

    check-cast v2, Lorg/json/JSONObject;

    invoke-interface {v0, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_bf
    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, v1, Lo/j0;->b:Ljava/lang/Object;

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    iget-object v3, v1, Lo/j0;->c:Ljava/lang/Object;

    check-cast v3, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v3, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    int-to-float v3, v3

    neg-float v3, v3

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v3, 0x37

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    new-instance v3, Lo/u0;

    invoke-direct {v3, v8, v0}, Lo/u0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    :pswitch_ea
    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, v1, Lo/j0;->c:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lo/a1;->d(Ljava/lang/Object;)V

    iget-object v2, v1, Lo/j0;->b:Ljava/lang/Object;

    check-cast v2, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-nez v3, :cond_256

    invoke-virtual {v2}, Landroid/app/Activity;->isDestroyed()Z

    move-result v3

    if-eqz v3, :cond_105

    goto/16 :goto_256

    :cond_105
    iget-object v3, v2, Lstudio/guild/preview/MainActivity;->n0:Landroid/app/AlertDialog;

    if-eqz v3, :cond_111

    invoke-virtual {v3}, Landroid/app/Dialog;->isShowing()Z

    move-result v3

    if-ne v3, v11, :cond_111

    goto/16 :goto_256

    :cond_111
    invoke-static {v0}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_133

    invoke-static {}, Lstudio/guild/preview/MainActivity;->c()Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_124

    const-string v3, "guild_id"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_125

    :cond_124
    const/4 v0, 0x0

    :goto_125
    if-nez v0, :cond_128

    goto :goto_129

    :cond_128
    move-object v4, v0

    :goto_129
    invoke-static {v4}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_132

    const-string v0, "-"

    goto :goto_133

    :cond_132
    move-object v0, v4

    :cond_133
    :goto_133
    const/16 v3, 0x34

    const/16 v4, 0xe3

    const/16 v6, 0x9a

    invoke-static {v3, v4, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    invoke-virtual {v2}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v15

    const/16 v12, 0x16

    invoke-virtual {v2, v8, v12}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v12

    invoke-virtual {v15, v12}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v12, 0x14

    invoke-virtual {v2, v15, v12}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    invoke-virtual {v2, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v15, v12}, Landroid/view/View;->setElevation(F)V

    invoke-static {v15}, Lstudio/guild/preview/MainActivity;->i(Landroid/view/View;)V

    sget-object v12, Lo/a;->a:Lo/a;

    const-string v12, "guild_req_kicker"

    const-string v13, "GUILD JOIN REQUEST SENT"

    invoke-static {v12, v13}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const/16 v13, 0xb

    invoke-virtual {v2, v12, v13, v8, v11}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v12

    const/16 v13, 0x26

    invoke-static {v13, v3, v4, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v13

    const/16 v14, 0x63

    invoke-virtual {v2, v13, v14}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v2, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    const/16 v5, 0x78

    invoke-static {v5, v3, v4, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {v13, v14, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v12, v13}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {v2, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v2, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v2, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v12, v3, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v12, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v3, 0xc

    invoke-virtual {v2, v15, v3}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v3, "guild_req_title"

    const-string v4, "Join Request Sent!"

    invoke-static {v3, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const/16 v17, 0x1

    const/16 v3, 0x14

    iget v4, v2, Lstudio/guild/preview/MainActivity;->d:I

    move-object v12, v2

    move-object v13, v15

    move-object v5, v15

    move v15, v3

    move/from16 v16, v4

    invoke-virtual/range {v12 .. v17}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v3, "guild_req_msg"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v3, v0}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    const/16 v17, 0x0

    const/16 v15, 0xe

    iget v0, v2, Lstudio/guild/preview/MainActivity;->e:I

    move-object v12, v2

    move-object v13, v5

    move/from16 v16, v0

    invoke-virtual/range {v12 .. v17}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/16 v0, 0x10

    invoke-virtual {v2, v5, v0}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v0, Lo/p4;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v4, "btn_ok"

    const-string v6, "OK"

    const/high16 v7, 0x41700000    # 15.0f

    invoke-static {v4, v6, v3, v10, v7}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget v4, v2, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    sget-object v6, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/16 v7, 0xb9

    const/16 v10, 0x70

    const/16 v12, 0xf0

    invoke-static {v10, v12, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    filled-new-array {v8, v7}, [I

    move-result-object v7

    invoke-direct {v4, v6, v7}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 v6, 0xe

    invoke-virtual {v2, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Lo/m1;

    invoke-direct {v4, v0, v9}, Lo/m1;-><init>(Lo/p4;I)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Lo/s0;

    invoke-direct {v4, v11}, Lo/s0;-><init>(I)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x2e

    invoke-virtual {v2, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const/4 v7, -0x1

    invoke-direct {v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v5, v11}, Lstudio/guild/preview/MainActivity;->Y0(Landroid/widget/LinearLayout;Z)Landroid/app/AlertDialog;

    move-result-object v3

    iput-object v3, v0, Lo/p4;->a:Ljava/lang/Object;

    new-instance v4, Lo/j1;

    invoke-direct {v4, v2, v0, v11}, Lo/j1;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;I)V

    invoke-virtual {v3, v4}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v0, v0, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_24f

    check-cast v0, Landroid/app/AlertDialog;

    iput-object v0, v2, Lstudio/guild/preview/MainActivity;->n0:Landroid/app/AlertDialog;

    goto :goto_256

    :cond_24f
    const-string v0, "dlg"

    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_256
    :goto_256
    return-void

    :pswitch_257
    iget-object v2, v1, Lo/j0;->b:Ljava/lang/Object;

    check-cast v2, Lstudio/guild/preview/MainActivity;

    iget-object v3, v1, Lo/j0;->c:Ljava/lang/Object;

    check-cast v3, Lo/f3;

    sget-boolean v5, Lstudio/guild/preview/MainActivity;->z0:Z

    sget-object v12, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v0, v5}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v12, v5}, Lstudio/guild/preview/SecureRuntime;->checkAppStatusDirect(Landroid/content/Context;)Lo/f5;

    move-result-object v5

    instance-of v7, v5, Lo/e5;

    const-string v15, "Integrity violation: "

    if-eqz v7, :cond_296

    sput-boolean v11, Lstudio/guild/preview/MainActivity;->C0:Z

    check-cast v5, Lo/e5;

    iget-object v0, v5, Lo/e5;->b:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lstudio/guild/preview/MainActivity;->D0:Ljava/lang/String;

    sput-boolean v10, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, v2, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v2, Lo/u2;

    invoke-direct {v2, v3, v10}, Lo/u2;-><init>(Lo/f3;I)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_378

    :cond_296
    instance-of v7, v5, Lo/b5;

    if-eqz v7, :cond_2b6

    sput-boolean v11, Lstudio/guild/preview/MainActivity;->A0:Z

    check-cast v5, Lo/b5;

    iget-object v5, v5, Lo/b5;->b:Ljava/lang/String;

    invoke-static {v5}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_2b1

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v0, v5}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v5}, Lstudio/guild/preview/SecureRuntime;->tgChannelUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    :cond_2b1
    sput-object v5, Lstudio/guild/preview/MainActivity;->B0:Ljava/lang/String;

    sput-boolean v10, Lstudio/guild/preview/MainActivity;->z0:Z

    goto :goto_2d6

    :cond_2b6
    instance-of v7, v5, Lo/d5;

    if-eqz v7, :cond_2bd

    sput-boolean v10, Lstudio/guild/preview/MainActivity;->A0:Z

    goto :goto_2d6

    :cond_2bd
    instance-of v5, v5, Lo/c5;

    if-eqz v5, :cond_37f

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v0, v5}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v5}, Lstudio/guild/preview/SecureRuntime;->checkIntegrity(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_2d6

    sput-boolean v11, Lstudio/guild/preview/MainActivity;->C0:Z

    const-string v5, "Integrity check failed"

    sput-object v5, Lstudio/guild/preview/MainActivity;->D0:Ljava/lang/String;

    sput-boolean v10, Lstudio/guild/preview/MainActivity;->z0:Z

    :cond_2d6
    :goto_2d6
    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v13

    invoke-static {v0, v13}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v14, 0x0

    const/4 v5, 0x1

    const/16 v16, 0x2

    const/16 v17, 0x0

    move-object v7, v15

    move v15, v5

    invoke-static/range {v12 .. v17}, Lstudio/guild/preview/SecureRuntime;->attestAndSync$default(Lstudio/guild/preview/SecureRuntime;Landroid/content/Context;ZZILjava/lang/Object;)Lo/b6;

    move-result-object v5

    instance-of v12, v5, Lo/x5;

    if-eqz v12, :cond_303

    sput-boolean v11, Lstudio/guild/preview/MainActivity;->C0:Z

    check-cast v5, Lo/x5;

    iget-object v0, v5, Lo/x5;->a:Ljava/lang/String;

    sput-object v0, Lstudio/guild/preview/MainActivity;->D0:Ljava/lang/String;

    sput-boolean v10, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, v2, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v2, Lo/u2;

    invoke-direct {v2, v3, v11}, Lo/u2;-><init>(Lo/f3;I)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_378

    :cond_303
    instance-of v12, v5, Lo/z5;

    if-eqz v12, :cond_328

    sput-boolean v11, Lstudio/guild/preview/MainActivity;->C0:Z

    check-cast v5, Lo/z5;

    iget-object v0, v5, Lo/z5;->b:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lstudio/guild/preview/MainActivity;->D0:Ljava/lang/String;

    sput-boolean v10, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, v2, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v2, Lo/u2;

    invoke-direct {v2, v3, v8}, Lo/u2;-><init>(Lo/f3;I)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_378

    :cond_328
    instance-of v7, v5, Lo/a6;

    if-eqz v7, :cond_352

    sput-boolean v11, Lstudio/guild/preview/MainActivity;->A0:Z

    check-cast v5, Lo/a6;

    iget-object v4, v5, Lo/a6;->b:Ljava/lang/String;

    invoke-static {v4}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_343

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v0, v4}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v4}, Lstudio/guild/preview/SecureRuntime;->tgChannelUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    :cond_343
    sput-object v4, Lstudio/guild/preview/MainActivity;->B0:Ljava/lang/String;

    sput-boolean v10, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, v2, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v2, Lo/u2;

    invoke-direct {v2, v3, v6}, Lo/u2;-><init>(Lo/f3;I)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_378

    :cond_352
    instance-of v0, v5, Lstudio/guild/preview/a;

    if-eqz v0, :cond_367

    sput-boolean v10, Lstudio/guild/preview/MainActivity;->C0:Z

    sput-object v4, Lstudio/guild/preview/MainActivity;->D0:Ljava/lang/String;

    sput-boolean v10, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, v2, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v2, Lo/u2;

    invoke-direct {v2, v3, v9}, Lo/u2;-><init>(Lo/f3;I)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_378

    :cond_367
    instance-of v0, v5, Lo/y5;

    if-eqz v0, :cond_379

    sput-boolean v10, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, v2, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v2, Lo/u2;

    const/4 v4, 0x5

    invoke-direct {v2, v3, v4}, Lo/u2;-><init>(Lo/f3;I)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_378
    return-void

    :cond_379
    new-instance v0, Lo/i4;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_37f
    new-instance v0, Lo/i4;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :pswitch_385
    sget-boolean v0, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    iget-object v0, v1, Lo/j0;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/guild/preview/FloatingOverlayService;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v2, v1, Lo/j0;->c:Ljava/lang/Object;

    check-cast v2, Lo/x4;

    iget-object v2, v2, Lo/x4;->a:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Verification check failed: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v10}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :pswitch_3ab
    iget-object v2, v1, Lo/j0;->b:Ljava/lang/Object;

    check-cast v2, Lstudio/guild/preview/FloatingOverlayService;

    iget-object v3, v1, Lo/j0;->c:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    sget-boolean v4, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3, v11}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v0, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Landroid/content/Intent;

    const-class v3, Lstudio/guild/preview/BotForegroundService;

    invoke-direct {v0, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "studio.guild.preview.ACTION_STOP"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    :try_start_3d3
    sget-boolean v4, Lstudio/guild/preview/BotForegroundService;->j:Z

    if-eqz v4, :cond_3db

    invoke-virtual {v2, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_3ec

    :cond_3db
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_3e3
    .catchall {:try_start_3d3 .. :try_end_3e3} :catchall_3e4

    goto :goto_3ec

    :catchall_3e4
    :try_start_3e4
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_3ec
    .catchall {:try_start_3e4 .. :try_end_3ec} :catchall_3ec

    :catchall_3ec
    :goto_3ec
    return-void

    :pswitch_3ed
    iget-object v0, v1, Lo/j0;->b:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Landroid/content/Context;

    iget-object v0, v1, Lo/j0;->c:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Lkotlin/jvm/functions/Function1;

    :try_start_3f7
    sget-object v0, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-virtual {v0}, Lstudio/guild/preview/SecureRuntime;->resetSession()Lorg/json/JSONObject;

    move-result-object v0
    :try_end_3fd
    .catchall {:try_start_3f7 .. :try_end_3fd} :catchall_3fe

    goto :goto_416

    :catchall_3fe
    move-exception v0

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v7, v3, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_410

    const-string v0, "Stop failed"

    :cond_410
    const-string v8, "error"

    invoke-virtual {v7, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    :goto_416
    :try_start_416
    sget-object v12, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-virtual {v12}, Lstudio/guild/preview/SecureRuntime;->getActiveEngineVersion()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_43f

    invoke-static {v4}, Lo/a1;->d(Ljava/lang/Object;)V

    const-string v14, "get_state"

    const/16 v16, 0x4

    const/16 v17, 0x0

    const/4 v15, 0x0

    move-object v13, v4

    invoke-static/range {v12 .. v17}, Lstudio/guild/preview/SecureRuntime;->call$default(Lstudio/guild/preview/SecureRuntime;Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v7, v3, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_43f

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_43f

    sput-object v2, Lo/n0;->m:Lorg/json/JSONObject;
    :try_end_43f
    .catchall {:try_start_416 .. :try_end_43f} :catchall_43f

    :catchall_43f
    :cond_43f
    sget-boolean v2, Lstudio/guild/preview/BotForegroundService;->j:Z

    invoke-static {v4}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-static {v4}, Lo/q6;->b(Landroid/content/Context;)V

    sget-object v2, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v3, "engine_ready"

    invoke-virtual {v2, v3, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_452

    goto :goto_453

    :cond_452
    move v5, v11

    :goto_453
    sput v5, Lo/n0;->j:I

    if-eqz v6, :cond_45d

    invoke-static {v0}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-interface {v6, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_45d
    return-void

    :pswitch_45e
    iget-object v0, v1, Lo/j0;->b:Ljava/lang/Object;

    move-object v5, v0

    check-cast v5, Landroid/content/Context;

    iget-object v0, v1, Lo/j0;->c:Ljava/lang/Object;

    check-cast v0, Lo/r0;

    :try_start_467
    sget-object v4, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    invoke-static {v5}, Lo/a1;->d(Ljava/lang/Object;)V

    const-string v6, "get_state"

    const/4 v8, 0x4

    const/4 v9, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lstudio/guild/preview/SecureRuntime;->call$default(Lstudio/guild/preview/SecureRuntime;Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4, v3, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_488

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_488

    sput-object v2, Lo/n0;->m:Lorg/json/JSONObject;

    sget-object v2, Lo/n0;->a:Lo/n0;

    invoke-static {}, Lo/n0;->f()V

    :cond_488
    sget-object v2, Lo/n0;->m:Lorg/json/JSONObject;

    invoke-virtual {v0, v2}, Lo/r0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_48d
    .catchall {:try_start_467 .. :try_end_48d} :catchall_48d

    :catchall_48d
    sget-object v0, Lo/n0;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v10}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    nop

    :pswitch_data_494
    .packed-switch 0x0
        :pswitch_45e
        :pswitch_3ed
        :pswitch_3ab
        :pswitch_385
        :pswitch_257
        :pswitch_ea
        :pswitch_bf
        :pswitch_b1
        :pswitch_91
        :pswitch_69
    .end packed-switch
.end method

###### Class o.u2 (o.u2)
.class public final synthetic Lo/u2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lo/f3;


# direct methods
.method public synthetic constructor <init>(Lo/f3;I)V
    .registers 3

    iput p2, p0, Lo/u2;->a:I

    iput-object p1, p0, Lo/u2;->b:Lo/f3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    const-string v0, ""

    iget v1, p0, Lo/u2;->a:I

    packed-switch v1, :pswitch_data_4c

    iget-object v0, p0, Lo/u2;->b:Lo/f3;

    sget-boolean v1, Lstudio/guild/preview/MainActivity;->A0:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sget-object v2, Lstudio/guild/preview/MainActivity;->B0:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lo/f3;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_15
    iget-object v0, p0, Lo/u2;->b:Lo/f3;

    sget-boolean v1, Lstudio/guild/preview/MainActivity;->A0:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sget-object v2, Lstudio/guild/preview/MainActivity;->B0:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lo/f3;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_23
    iget-object v0, p0, Lo/u2;->b:Lo/f3;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v2, Lstudio/guild/preview/MainActivity;->B0:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lo/f3;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_2d
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v2, p0, Lo/u2;->b:Lo/f3;

    invoke-virtual {v2, v1, v0}, Lo/f3;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_37
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v2, p0, Lo/u2;->b:Lo/f3;

    invoke-virtual {v2, v1, v0}, Lo/f3;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_41
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v2, p0, Lo/u2;->b:Lo/f3;

    invoke-virtual {v2, v1, v0}, Lo/f3;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_4c
    .packed-switch 0x0
        :pswitch_41
        :pswitch_37
        :pswitch_2d
        :pswitch_23
        :pswitch_15
    .end packed-switch
.end method
