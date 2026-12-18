###### Class o.r1 (o.r1)
.class public final synthetic Lo/r1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;I)V
    .registers 3

    iput p2, p0, Lo/r1;->a:I

    iput-object p1, p0, Lo/r1;->b:Lstudio/guild/preview/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 17

    move-object/from16 v0, p0

    const/16 v2, 0xd

    const/4 v4, 0x0

    const/4 v5, 0x1

    iget v6, v0, Lo/r1;->a:I

    packed-switch v6, :pswitch_data_2ea

    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/r1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1, v4}, Lstudio/guild/preview/MainActivity;->R0(Z)V

    return-void

    :pswitch_13
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/r1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1, v4}, Lstudio/guild/preview/MainActivity;->R0(Z)V

    return-void

    :pswitch_1b
    iget-object v1, v0, Lo/r1;->b:Lstudio/guild/preview/MainActivity;

    sget-boolean v3, Lstudio/guild/preview/MainActivity;->z0:Z

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-nez v3, :cond_85

    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v3

    if-eqz v3, :cond_2c

    goto :goto_85

    :cond_2c
    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Landroid/view/View;->setAlpha(F)V

    sget-boolean v3, Lstudio/guild/preview/MainActivity;->C0:Z

    if-eqz v3, :cond_42

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->G()V

    sget-object v3, Lstudio/guild/preview/MainActivity;->D0:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lstudio/guild/preview/MainActivity;->Q0(Ljava/lang/String;)V

    goto :goto_69

    :cond_42
    sget-boolean v3, Lstudio/guild/preview/MainActivity;->A0:Z

    if-eqz v3, :cond_4f

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->G()V

    sget-object v3, Lstudio/guild/preview/MainActivity;->B0:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lstudio/guild/preview/MainActivity;->Z0(Ljava/lang/String;)V

    goto :goto_69

    :cond_4f
    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v3

    if-nez v3, :cond_59

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->G()V

    goto :goto_69

    :cond_59
    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->e0()Z

    move-result v3

    if-nez v3, :cond_63

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->T()V

    goto :goto_69

    :cond_63
    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->n()V

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->B0()V

    :goto_69
    iget-object v3, v1, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    iget-object v4, v1, Lstudio/guild/preview/MainActivity;->v0:Lo/j;

    const-wide/16 v6, 0x3e8

    invoke-virtual {v3, v4, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-boolean v3, v1, Lstudio/guild/preview/MainActivity;->c0:Z

    if-eqz v3, :cond_77

    goto :goto_85

    :cond_77
    iput-boolean v5, v1, Lstudio/guild/preview/MainActivity;->c0:Z

    iget-object v3, v1, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v4, Lo/r1;

    invoke-direct {v4, v1, v2}, Lo/r1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    const-wide/16 v1, 0x1f4

    invoke-virtual {v3, v4, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_85
    :goto_85
    return-void

    :pswitch_86
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/r1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->B0()V

    return-void

    :pswitch_8e
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/r1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_a7

    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-nez v2, :cond_a7

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v2

    if-eqz v2, :cond_a7

    invoke-virtual {v1, v5}, Lstudio/guild/preview/MainActivity;->O0(Z)V

    :cond_a7
    return-void

    :pswitch_a8
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/r1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1, v4}, Lstudio/guild/preview/MainActivity;->t(Z)V

    return-void

    :pswitch_b0
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/r1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v2

    if-eqz v2, :cond_c4

    iget-boolean v2, v1, Lstudio/guild/preview/MainActivity;->l:Z

    if-nez v2, :cond_c4

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->B0()V

    :cond_c4
    return-void

    :pswitch_c5
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/r1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_e0

    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-nez v2, :cond_e0

    iget-object v2, v1, Lstudio/guild/preview/MainActivity;->w0:Landroid/widget/ImageView;

    if-eqz v2, :cond_da

    goto :goto_db

    :cond_da
    const/4 v2, 0x0

    :goto_db
    if-eqz v2, :cond_e0

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->n1(Landroid/widget/ImageView;)V

    :cond_e0
    return-void

    :pswitch_e1
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/r1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_f4

    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-nez v2, :cond_f4

    invoke-static {v1}, Lstudio/guild/preview/MainActivity;->y(Lstudio/guild/preview/MainActivity;)V

    :cond_f4
    return-void

    :pswitch_f5
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/r1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1, v4}, Lstudio/guild/preview/MainActivity;->R0(Z)V

    return-void

    :pswitch_fd
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/r1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_110

    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-nez v2, :cond_110

    invoke-static {v1}, Lstudio/guild/preview/MainActivity;->y(Lstudio/guild/preview/MainActivity;)V

    :cond_110
    return-void

    :pswitch_111
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/r1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v2

    if-eqz v2, :cond_125

    iget-boolean v2, v1, Lstudio/guild/preview/MainActivity;->l:Z

    if-nez v2, :cond_125

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->B0()V

    :cond_125
    return-void

    :pswitch_126
    sget-boolean v6, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v6, v0, Lo/r1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v6}, Landroid/app/Activity;->isFinishing()Z

    move-result v7

    if-nez v7, :cond_2cc

    invoke-virtual {v6}, Landroid/app/Activity;->isDestroyed()Z

    move-result v7

    if-eqz v7, :cond_138

    goto/16 :goto_2cc

    :cond_138
    iget-boolean v7, v6, Lstudio/guild/preview/MainActivity;->e0:Z

    if-eqz v7, :cond_13e

    goto/16 :goto_2cc

    :cond_13e
    iget-object v7, v6, Lstudio/guild/preview/MainActivity;->f0:Landroid/app/AlertDialog;

    if-eqz v7, :cond_14a

    invoke-virtual {v7}, Landroid/app/Dialog;->isShowing()Z

    move-result v7

    if-ne v7, v5, :cond_14a

    goto/16 :goto_2cc

    :cond_14a
    iget-object v7, v6, Lstudio/guild/preview/MainActivity;->s0:Landroid/app/AlertDialog;

    if-eqz v7, :cond_156

    invoke-virtual {v7}, Landroid/app/Dialog;->isShowing()Z

    move-result v7

    if-ne v7, v5, :cond_156

    goto/16 :goto_2cc

    :cond_156
    iput-boolean v5, v6, Lstudio/guild/preview/MainActivity;->e0:Z

    invoke-virtual {v6}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    const-string v8, "getApplicationContext(...)"

    invoke-static {v8, v7}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v7}, Lstudio/guild/preview/SecureRuntime;->tgChannel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v8

    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v9, 0x2a

    const/16 v10, 0xab

    const/16 v11, 0xee

    invoke-static {v9, v10, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v12

    const/16 v13, 0x16

    invoke-virtual {v6, v12, v13}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v12

    invoke-virtual {v8, v12}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v8, v13}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    new-instance v12, Landroid/widget/ImageView;

    invoke-direct {v12, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v13, 0x7f020006

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v15, 0x36

    invoke-virtual {v6, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {v6, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-direct {v14, v1, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xc

    invoke-virtual {v6, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    iput v15, v14, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v8, v12, v14}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v12, Lo/a;->a:Lo/a;

    const-string v12, "gate_tg_join"

    const-string v14, "Join Telegram Channel"

    invoke-static {v12, v14}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const/16 v13, 0x13

    iget v3, v6, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {v6, v15, v13, v3, v5}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v13

    const/16 v15, 0x11

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v8, v13}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v13, 0x6

    invoke-virtual {v6, v8, v13}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    invoke-static {v6}, Lstudio/guild/preview/SecureRuntime;->tgChannelLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v13

    const/16 v1, 0xff

    const/16 v9, 0x38

    const/16 v10, 0xd9

    invoke-static {v9, v10, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v6, v13, v2, v1, v5}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v15}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v8, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 v1, 0x10

    invoke-virtual {v6, v8, v1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    invoke-static {v6, v4, v15}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v9, 0x2a

    const/16 v10, 0xab

    invoke-static {v9, v10, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    const/16 v10, 0xe

    invoke-virtual {v6, v9, v10}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v2, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    const/16 v11, 0xc

    invoke-virtual {v6, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-virtual {v6, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {v6, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v2, v9, v13, v1, v11}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v2, v5}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v2, v5}, Landroid/view/View;->setFocusable(Z)V

    new-instance v1, Lo/c2;

    const/4 v9, 0x2

    invoke-direct {v1, v6, v7, v9}, Lo/c2;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;I)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Lo/s0;

    invoke-direct {v1, v5}, Lo/s0;-><init>(I)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v7, 0x7f020006

    invoke-virtual {v1, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x14

    invoke-virtual {v6, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v6, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-direct {v7, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v9, 0x8

    invoke-virtual {v6, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v7, v11}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v2, v1, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v12, v14}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1, v10, v3, v5}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v5, -0x2

    invoke-direct {v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v6}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v8}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    invoke-static {v8}, Lstudio/guild/preview/MainActivity;->i(Landroid/view/View;)V

    invoke-virtual {v1, v4}, Landroid/app/Dialog;->setCancelable(Z)V

    invoke-virtual {v1, v4}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    new-instance v2, Lo/e2;

    const/4 v3, 0x2

    invoke-direct {v2, v6, v1, v3}, Lo/e2;-><init>(Lstudio/guild/preview/MainActivity;Landroid/app/AlertDialog;I)V

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_291

    const v4, 0x106000d

    invoke-virtual {v2, v4}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    invoke-virtual {v2, v3}, Landroid/view/Window;->addFlags(I)V

    const/high16 v3, 0x3f400000    # 0.75f

    invoke-virtual {v2, v3}, Landroid/view/Window;->setDimAmount(F)V

    :cond_291
    invoke-static {v8}, Lstudio/guild/preview/MainActivity;->f(Landroid/widget/LinearLayout;)V

    iput-object v1, v6, Lstudio/guild/preview/MainActivity;->f0:Landroid/app/AlertDialog;

    invoke-virtual {v6}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_2be

    invoke-virtual {v6}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-nez v2, :cond_2be

    :try_start_2a2
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_2be

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v3, v3

    const v4, 0x3f6147ae    # 0.88f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {v2, v3, v5}, Landroid/view/Window;->setLayout(II)V
    :try_end_2be
    .catchall {:try_start_2a2 .. :try_end_2be} :catchall_2be

    :catchall_2be
    :cond_2be
    iget-object v2, v6, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v3, Lo/j0;

    const/16 v4, 0x8

    invoke-direct {v3, v6, v1, v4}, Lo/j0;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    const-wide/16 v4, 0x1388

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2cc
    :goto_2cc
    return-void

    :pswitch_2cd
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/r1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_2e0

    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-nez v2, :cond_2e0

    invoke-virtual {v1, v5}, Lstudio/guild/preview/MainActivity;->O0(Z)V

    :cond_2e0
    return-void

    :pswitch_2e1
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/r1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1, v5}, Lstudio/guild/preview/MainActivity;->R0(Z)V

    return-void

    nop

    :pswitch_data_2ea
    .packed-switch 0x0
        :pswitch_2e1
        :pswitch_2cd
        :pswitch_126
        :pswitch_111
        :pswitch_fd
        :pswitch_f5
        :pswitch_e1
        :pswitch_c5
        :pswitch_b0
        :pswitch_a8
        :pswitch_8e
        :pswitch_86
        :pswitch_1b
        :pswitch_13
    .end packed-switch
.end method
