###### Class o.l1 (o.l1)
.class public final synthetic Lo/l1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/content/ContextWrapper;


# direct methods
.method public synthetic constructor <init>(Landroid/content/ContextWrapper;I)V
    .registers 3

    iput p2, p0, Lo/l1;->a:I

    iput-object p1, p0, Lo/l1;->b:Landroid/content/ContextWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 54

    move-object/from16 v0, p0

    const/high16 v2, 0x3f800000    # 1.0f

    const-string v3, "invalid_reason"

    const-string v4, "Guild"

    const-string v5, "name"

    const/16 v12, 0x10

    const-string v13, ""

    const-string v14, "invalid"

    const-string v15, "IND"

    const-string v8, "region"

    const-string v7, "guild_id"

    const/4 v9, 0x3

    const/4 v10, 0x0

    const/4 v11, 0x1

    iget v6, v0, Lo/l1;->a:I

    packed-switch v6, :pswitch_data_1076

    sget-boolean v1, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/FloatingOverlayService;

    invoke-virtual {v1}, Lstudio/guild/preview/FloatingOverlayService;->l()V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_2a
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    const-string v2, "preview"

    invoke-virtual {v1, v2, v10}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    return-object v1

    :pswitch_37
    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    iget-object v1, v1, Lstudio/guild/preview/MainActivity;->d0:Landroid/app/AlertDialog;

    if-eqz v1, :cond_42

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    :cond_42
    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_45
    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    iget-object v2, v1, Lstudio/guild/preview/MainActivity;->d0:Landroid/app/AlertDialog;

    if-eqz v2, :cond_50

    invoke-virtual {v2}, Landroid/app/Dialog;->dismiss()V

    :cond_50
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.PRIVATE_DNS_SETTINGS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.settings.WIRELESS_SETTINGS"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.settings.SETTINGS"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    filled-new-array {v2, v3, v4}, [Landroid/content/Intent;

    move-result-object v2

    invoke-static {v2}, Lo/m;->t([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :catchall_71
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_81

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/Intent;

    :try_start_7d
    invoke-virtual {v1, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_80
    .catchall {:try_start_7d .. :try_end_80} :catchall_71

    goto :goto_8a

    :cond_81
    const-string v2, "Open Settings > Network & Internet > Private DNS"

    invoke-static {v1, v2, v11}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    :goto_8a
    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_8d
    iget-object v6, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v6, Lstudio/guild/preview/MainActivity;

    sget-boolean v20, Lstudio/guild/preview/MainActivity;->z0:Z

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v20

    if-nez v20, :cond_a1

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->G()V

    goto/16 :goto_95b

    :cond_a1
    invoke-static {}, Lstudio/guild/preview/MainActivity;->c()Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_ac

    invoke-static {v6}, Lstudio/guild/preview/MainActivity;->y(Lstudio/guild/preview/MainActivity;)V

    goto/16 :goto_95b

    :cond_ac
    iput-boolean v11, v6, Lstudio/guild/preview/MainActivity;->l:Z

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->p0()V

    invoke-virtual {v1, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v8, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v14, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v8

    invoke-virtual {v1, v3, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v10, v12}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v14

    sget-object v15, Lo/a;->a:Lo/a;

    const-string v15, "btn_back_team"

    const-string v12, "Back to Team"

    invoke-static {v15, v12}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-instance v15, Lo/l1;

    invoke-direct {v15, v6, v9}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    invoke-virtual {v6, v12, v15}, Lstudio/guild/preview/MainActivity;->f1(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;

    move-result-object v12

    invoke-virtual {v14, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v12, Landroid/view/View;

    invoke-direct {v12, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v10, v11, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v12, v15}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " \u00b7 "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    iget v15, v6, Lstudio/guild/preview/MainActivity;->a:I

    const/16 v9, 0xb

    invoke-virtual {v6, v12, v9, v15, v11}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v12

    invoke-static {v7}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-virtual {v6, v7}, Lstudio/guild/preview/MainActivity;->J0(Ljava/lang/String;)I

    move-result v9

    const/16 v15, 0x63

    invoke-virtual {v6, v9, v15}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v12, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v9, 0xa

    invoke-virtual {v6, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    const/4 v2, 0x5

    invoke-virtual {v6, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v6, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v6, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v12, v15, v10, v11, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v9, 0x1

    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v9, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v11, 0x8

    invoke-virtual {v6, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v9, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v14, v12, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v9

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v11, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v12, 0xc

    invoke-virtual {v6, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    iput v15, v11, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v9, v14, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v9, Lo/n0;->a:Lo/n0;

    sget-object v9, Lo/n0;->m:Lorg/json/JSONObject;

    invoke-virtual {v6, v9}, Lstudio/guild/preview/MainActivity;->g1(Lorg/json/JSONObject;)V

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v21

    const-string v9, "imp_title"

    const-string v11, "Build your roster"

    invoke-static {v9, v11}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    iget v9, v6, Lstudio/guild/preview/MainActivity;->d:I

    const/16 v25, 0x1

    const/16 v23, 0x1c

    move-object/from16 v20, v6

    move/from16 v24, v9

    invoke-virtual/range {v20 .. v25}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v21

    const-string v9, "imp_target_guild"

    filled-new-array {v4, v7, v5}, [Ljava/lang/Object;

    move-result-object v11

    invoke-static {v9, v11}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v22

    iget v9, v6, Lstudio/guild/preview/MainActivity;->c:I

    const/16 v23, 0xe

    move/from16 v24, v9

    invoke-virtual/range {v20 .. v25}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v21

    const-string v9, "imp_desc"

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v11

    invoke-static {v9, v11}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v22

    iget v9, v6, Lstudio/guild/preview/MainActivity;->e:I

    const/16 v25, 0x0

    const/16 v23, 0xd

    move-object/from16 v20, v6

    move/from16 v24, v9

    invoke-virtual/range {v20 .. v25}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v9

    const/16 v11, 0xa

    invoke-virtual {v6, v9, v11}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const/16 v12, 0x82

    const/16 v14, 0x6e

    const/16 v15, 0x46

    if-eqz v8, :cond_26f

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v9

    const/16 v2, 0x3c

    const/16 v11, 0xc3

    const/16 v10, 0x2d

    invoke-static {v2, v11, v10, v15}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    const/16 v10, 0xe

    invoke-virtual {v6, v2, v10}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    const/4 v11, 0x1

    invoke-virtual {v6, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    const/16 v11, 0xff

    invoke-static {v11, v14, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    invoke-virtual {v2, v15, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v9, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v2, 0xe

    invoke-virtual {v6, v9, v2}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    const/16 v2, 0x8c

    const/16 v10, 0x78

    invoke-static {v11, v10, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    const-string v10, "INVALID GUILD ID \u2014 BUILD TEAM LOCKED"

    const/4 v11, 0x1

    const/16 v15, 0xc

    invoke-virtual {v6, v10, v15, v2, v11}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v2, 0x4

    invoke-virtual {v6, v9, v2}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    iget v2, v6, Lstudio/guild/preview/MainActivity;->d:I

    const-string v10, "Both Manual Entry and Paste Version are disabled until you change this invalid Guild ID or delete the guild."

    const/16 v11, 0xd

    const/4 v15, 0x0

    invoke-virtual {v6, v10, v11, v2, v15}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v15}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v9, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 v2, 0xa

    invoke-virtual {v6, v9, v2}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v10, "guild_change_id_btn"

    const-string v11, "Change Guild ID"

    const/high16 v14, 0x41600000    # 14.0f

    invoke-static {v10, v11, v2, v15, v14}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    iget v10, v6, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v10, 0xc

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v11

    invoke-virtual {v2, v11}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v10, Lo/l2;

    invoke-direct {v10, v15, v1, v6}, Lo/l2;-><init>(ILorg/json/JSONObject;Lstudio/guild/preview/MainActivity;)V

    invoke-virtual {v2, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Lo/s0;

    const/4 v10, 0x1

    invoke-direct {v1, v10}, Lo/s0;-><init>(I)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x2a

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    const/4 v10, -0x1

    invoke-direct {v1, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v2, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v10, 0xa

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    iput v11, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v9, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_26f
    const/16 v1, 0xc8

    const/16 v2, 0x7d

    const/16 v9, 0xff

    invoke-static {v9, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    const/16 v2, 0xd

    const/4 v9, 0x1

    invoke-virtual {v6, v13, v2, v1, v9}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    iget v2, v6, Lstudio/guild/preview/MainActivity;->b:I

    const/16 v10, 0xc

    invoke-virtual {v6, v2, v10}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v6, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    const/16 v9, 0xb4

    const/16 v14, 0x46

    invoke-static {v9, v12, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    invoke-virtual {v2, v11, v9}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    const/16 v9, 0x9

    invoke-virtual {v6, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v6, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v1, v2, v11, v12, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    const/4 v10, 0x0

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    iput-object v1, v6, Lstudio/guild/preview/MainActivity;->T:Landroid/widget/TextView;

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v10

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/4 v14, -0x1

    invoke-direct {v11, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v10, v1, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->m1()V

    new-instance v1, Lo/p4;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v7, v1, Lo/p4;->a:Ljava/lang/Object;

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->r()Landroid/widget/LinearLayout;

    move-result-object v2

    const-string v10, "imp_team_srv"

    const-string v11, "TEAM SERVER"

    invoke-static {v10, v11}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    iget v10, v6, Lstudio/guild/preview/MainActivity;->c:I

    const/16 v25, 0x1

    const/16 v23, 0xc

    move-object/from16 v20, v6

    move-object/from16 v21, v2

    move/from16 v24, v10

    invoke-virtual/range {v20 .. v25}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/4 v10, 0x0

    const/16 v11, 0x10

    invoke-static {v6, v10, v11}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v12

    iget v10, v6, Lstudio/guild/preview/MainActivity;->a:I

    const/16 v11, 0xc

    invoke-virtual {v6, v10, v11}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    const/4 v11, 0x1

    invoke-virtual {v6, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    const v11, -0x9aa88d

    invoke-virtual {v10, v14, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v12, v10}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v10, 0xe

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    const/16 v15, 0xb

    invoke-virtual {v6, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v6, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v12, v14, v11, v9, v10}, Landroid/view/View;->setPadding(IIII)V

    iget-object v9, v1, Lo/p4;->a:Ljava/lang/Object;

    const-string v10, "element"

    invoke-static {v10, v9}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v6, v9}, Lstudio/guild/preview/MainActivity;->K0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget v11, v6, Lstudio/guild/preview/MainActivity;->d:I

    const/16 v14, 0xf

    const/4 v15, 0x1

    invoke-virtual {v6, v9, v14, v11, v15}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v9

    iget-object v11, v1, Lo/p4;->a:Ljava/lang/Object;

    invoke-static {v10, v11}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v11, Ljava/lang/String;

    iget v14, v6, Lstudio/guild/preview/MainActivity;->a:I

    const/16 v0, 0xb

    invoke-virtual {v6, v11, v0, v14, v15}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    iget-object v11, v1, Lo/p4;->a:Ljava/lang/Object;

    invoke-static {v10, v11}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v6, v11}, Lstudio/guild/preview/MainActivity;->J0(Ljava/lang/String;)I

    move-result v10

    const/16 v11, 0x8

    invoke-virtual {v6, v10, v11}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v0, v10}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v10, 0x9

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    const/4 v15, 0x4

    invoke-virtual {v6, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v6, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v0, v14, v11, v10, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/4 v14, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v10, v14, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v14, 0x8

    invoke-virtual {v6, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v10, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v12, v9, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v12, v0, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget v10, v6, Lstudio/guild/preview/MainActivity;->c:I

    new-instance v11, Lo/z3;

    const/4 v14, 0x0

    invoke-direct {v11, v6, v10, v14}, Lo/z3;-><init>(Lstudio/guild/preview/MainActivity;II)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v15, 0xf

    invoke-virtual {v6, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    invoke-virtual {v6, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-direct {v10, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v11, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v10, 0xa0

    const/16 v11, 0x6e

    const/16 v14, 0xff

    invoke-static {v14, v10, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    const/16 v11, 0xd

    const/4 v14, 0x0

    invoke-virtual {v6, v13, v11, v10, v14}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v10

    new-instance v11, Landroid/widget/Button;

    invoke-direct {v11, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v15, "imp_change_guild"

    move-object/from16 v42, v3

    const-string v3, "Change Guild"

    move-object/from16 v43, v5

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v15, v3, v11, v14, v5}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget v3, v6, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget v3, v6, Lstudio/guild/preview/MainActivity;->c:I

    const/16 v5, 0xc

    invoke-virtual {v6, v3, v5}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v11, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v3, 0x8

    invoke-virtual {v11, v3}, Landroid/view/View;->setVisibility(I)V

    new-instance v3, Lo/w1;

    const/4 v5, 0x3

    invoke-direct {v3, v6, v5}, Lo/w1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v11, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-static {}, Lstudio/guild/preview/MainActivity;->d()Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v14

    const/4 v15, 0x0

    :goto_408
    if-ge v15, v14, :cond_44e

    move/from16 v20, v14

    invoke-virtual {v5, v15}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    move-object/from16 v21, v5

    const-string v5, "members"

    invoke-virtual {v14, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    if-nez v5, :cond_41f

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    :cond_41f
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v14

    move-object/from16 v44, v2

    const/4 v2, 0x0

    :goto_426
    if-ge v2, v14, :cond_445

    move/from16 v22, v14

    invoke-virtual {v5, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    move-object/from16 v23, v5

    const-string v5, "uid"

    invoke-virtual {v14, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v14, "optString(...)"

    invoke-static {v14, v5}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v3, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v5, 0x1

    add-int/2addr v2, v5

    move/from16 v14, v22

    move-object/from16 v5, v23

    goto :goto_426

    :cond_445
    const/4 v5, 0x1

    add-int/2addr v15, v5

    move/from16 v14, v20

    move-object/from16 v5, v21

    move-object/from16 v2, v44

    goto :goto_408

    :cond_44e
    move-object/from16 v44, v2

    new-instance v2, Lo/p4;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    const-string v5, "manual"

    iput-object v5, v2, Lo/p4;->a:Ljava/lang/Object;

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x0

    invoke-virtual {v5, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v14, v6, Lstudio/guild/preview/MainActivity;->b:I

    const/16 v15, 0xe

    invoke-virtual {v6, v14, v15}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    move-object/from16 v45, v12

    const/4 v15, 0x1

    invoke-virtual {v6, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    const v15, -0xa5b395

    invoke-virtual {v14, v12, v15}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v5, v14}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v12, 0x5

    invoke-virtual {v6, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    invoke-virtual {v6, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    move-object/from16 v46, v0

    invoke-virtual {v6, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v0

    move-object/from16 v47, v9

    invoke-virtual {v6, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v5, v14, v15, v0, v9}, Landroid/view/View;->setPadding(IIII)V

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setAllCaps(Z)V

    sget-object v12, Lo/a;->a:Lo/a;

    const-string v12, "imp_manual_tab"

    const-string v14, "Manual Entry"

    invoke-static {v12, v14}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v12, 0x41600000    # 14.0f

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v14, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v15, Landroid/widget/Button;

    invoke-direct {v15, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v15, v9}, Landroid/widget/TextView;->setAllCaps(Z)V

    const-string v9, "imp_paste_tab"

    const-string v12, "Paste Version"

    invoke-static {v9, v12}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v9, 0x41600000    # 14.0f

    invoke-virtual {v15, v9}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v15, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v16, v14

    const/16 v12, 0x2a

    invoke-virtual {v6, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    move-object/from16 v48, v11

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    invoke-direct {v9, v12, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v14, 0x5

    invoke-virtual {v6, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    invoke-virtual {v9, v14}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v5, v0, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0x2a

    invoke-virtual {v6, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    invoke-direct {v9, v12, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v15, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v9

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/4 v14, -0x1

    invoke-direct {v11, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v12, 0xa

    invoke-virtual {v6, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    iput v14, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v12, 0xc

    invoke-virtual {v6, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    iput v14, v11, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v9, v5, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v9

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v11

    invoke-virtual {v11, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v11

    const/16 v12, 0x8

    invoke-virtual {v11, v12}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v12

    invoke-virtual {v12, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v12

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v17, v12

    iget v12, v6, Lstudio/guild/preview/MainActivity;->c:I

    move-object/from16 v49, v3

    move/from16 v50, v8

    const/4 v3, 0x1

    const/16 v8, 0xe

    invoke-virtual {v6, v13, v8, v12, v3}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v12

    new-instance v3, Lo/p4;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    new-instance v8, Lo/p4;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    new-instance v13, Lo/p4;

    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    move-object/from16 v51, v13

    new-instance v13, Lo/p4;

    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    move-object/from16 v52, v8

    new-instance v8, Lo/m2;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    iput-object v8, v13, Lo/p4;->a:Ljava/lang/Object;

    new-instance v8, Lo/o2;

    move-object/from16 v20, v8

    move-object/from16 v21, v2

    move-object/from16 v22, v1

    move-object/from16 v23, v7

    move-object/from16 v24, v5

    move-object/from16 v25, v9

    move-object/from16 v26, v11

    move-object/from16 v27, v0

    move-object/from16 v28, v6

    move-object/from16 v29, v15

    move-object/from16 v30, v14

    move-object/from16 v31, v10

    move-object/from16 v32, v4

    move-object/from16 v33, v12

    move/from16 v34, v50

    move-object/from16 v35, v3

    move-object/from16 v36, v49

    invoke-direct/range {v20 .. v36}, Lo/o2;-><init>(Lo/p4;Lo/p4;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/Button;Lstudio/guild/preview/MainActivity;Landroid/widget/Button;Ljava/util/ArrayList;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;ZLo/p4;Ljava/util/LinkedHashSet;)V

    invoke-virtual {v0, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v8, Lo/p2;

    move-object/from16 v20, v8

    move-object/from16 v22, v13

    move-object/from16 v23, v1

    move-object/from16 v24, v7

    move-object/from16 v25, v5

    move-object/from16 v26, v9

    move-object/from16 v27, v11

    move-object/from16 v28, v0

    move-object/from16 v29, v6

    move-object/from16 v30, v15

    invoke-direct/range {v20 .. v30}, Lo/p2;-><init>(Lo/p4;Lo/p4;Lo/p4;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/Button;Lstudio/guild/preview/MainActivity;Landroid/widget/Button;)V

    invoke-virtual {v15, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v8, Lo/q2;

    move-object/from16 v20, v8

    move-object/from16 v21, v48

    move-object/from16 v22, v0

    move-object/from16 v23, v15

    move-object/from16 v24, v5

    move-object/from16 v25, v9

    move-object/from16 v26, v11

    move-object/from16 v27, v47

    move-object/from16 v28, v46

    move-object/from16 v29, v10

    move-object/from16 v30, v12

    move-object/from16 v31, v7

    move-object/from16 v33, v14

    move-object/from16 v34, v49

    move-object/from16 v35, v1

    move-object/from16 v36, v52

    move-object/from16 v37, v13

    move-object/from16 v38, v2

    move-object/from16 v39, v3

    move-object/from16 v40, v6

    move/from16 v41, v50

    invoke-direct/range {v20 .. v41}, Lo/q2;-><init>(Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/LinkedHashSet;Lo/p4;Lo/p4;Lo/p4;Lo/p4;Lo/p4;Lstudio/guild/preview/MainActivity;Z)V

    move-object/from16 v33, v15

    move-object/from16 v15, v45

    invoke-virtual {v15, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v34, v0

    move-object/from16 v37, v2

    const/4 v0, -0x2

    const/4 v2, -0x1

    invoke-direct {v8, v2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v0, v44

    invoke-virtual {v0, v15, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v15, 0x2c

    invoke-virtual {v6, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-direct {v8, v2, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xa

    invoke-virtual {v6, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    iput v15, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    move-object/from16 v2, v48

    invoke-virtual {v0, v2, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lo/d4;

    move-object/from16 v20, v0

    move-object/from16 v21, v14

    move-object/from16 v22, v1

    move-object/from16 v23, v7

    move-object/from16 v24, v10

    move-object/from16 v25, v4

    move-object/from16 v26, v12

    move-object/from16 v27, v6

    move/from16 v28, v50

    move-object/from16 v29, v3

    move-object/from16 v30, v49

    invoke-direct/range {v20 .. v30}, Lo/d4;-><init>(Ljava/util/ArrayList;Lo/p4;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;Lstudio/guild/preview/MainActivity;ZLo/p4;Ljava/util/LinkedHashSet;)V

    iget-object v8, v1, Lo/p4;->a:Ljava/lang/Object;

    move-object v15, v8

    check-cast v15, Ljava/lang/String;

    iput-object v15, v6, Lstudio/guild/preview/MainActivity;->S:Ljava/lang/String;

    const-string v15, "home_auto_create"

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v15, v8}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    new-instance v15, Lo/f2;

    invoke-direct {v15, v1, v7, v6}, Lo/f2;-><init>(Lo/p4;Ljava/lang/String;Lstudio/guild/preview/MainActivity;)V

    const/4 v2, 0x0

    invoke-virtual {v6, v9, v8, v2, v15}, Lstudio/guild/preview/MainActivity;->a(Landroid/widget/LinearLayout;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v8

    move-object/from16 v2, v52

    iput-object v8, v2, Lo/p4;->a:Ljava/lang/Object;

    iput-object v8, v6, Lstudio/guild/preview/MainActivity;->R:Landroid/widget/Button;

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->m1()V

    move-object/from16 v8, v17

    invoke-virtual {v9, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string v15, "imp_add_four"

    move-object/from16 v52, v2

    const-string v2, "+   Add another four accounts"

    invoke-static {v15, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v15, Lo/i2;

    move-object/from16 v20, v15

    move-object/from16 v21, v14

    move-object/from16 v22, v6

    move-object/from16 v23, v8

    move-object/from16 v24, v0

    move-object/from16 v25, v1

    move-object/from16 v26, v7

    move-object/from16 v27, v10

    move-object/from16 v28, v4

    move-object/from16 v29, v12

    move/from16 v30, v50

    move-object/from16 v31, v3

    move-object/from16 v32, v49

    invoke-direct/range {v20 .. v32}, Lo/i2;-><init>(Ljava/util/ArrayList;Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Lo/d4;Lo/p4;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;ZLo/p4;Ljava/util/LinkedHashSet;)V

    move-object/from16 v17, v5

    const/4 v5, 0x0

    invoke-virtual {v6, v9, v2, v5, v15}, Lstudio/guild/preview/MainActivity;->a(Landroid/widget/LinearLayout;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    invoke-virtual {v9, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 v2, 0xa

    invoke-virtual {v6, v9, v2}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v2, "imp_check_create"

    const-string v5, "Check & Create Teams"

    invoke-static {v2, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v35, v0

    new-instance v0, Lo/i2;

    move-object/from16 v20, v0

    move-object/from16 v21, v6

    move/from16 v22, v50

    move-object/from16 v23, v43

    move-object/from16 v24, v42

    move-object/from16 v25, v14

    move-object/from16 v26, v1

    move-object/from16 v27, v7

    move-object/from16 v28, v10

    move-object/from16 v29, v4

    move-object/from16 v30, v12

    move-object/from16 v31, v3

    move-object/from16 v32, v49

    invoke-direct/range {v20 .. v32}, Lo/i2;-><init>(Lstudio/guild/preview/MainActivity;ZLjava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Lo/p4;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;Lo/p4;Ljava/util/LinkedHashSet;)V

    move-object/from16 v36, v12

    const/4 v12, 0x1

    invoke-virtual {v6, v9, v15, v12, v0}, Lstudio/guild/preview/MainActivity;->a(Landroid/widget/LinearLayout;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v0

    iput-object v0, v3, Lo/p4;->a:Ljava/lang/Object;

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v0

    iget v15, v6, Lstudio/guild/preview/MainActivity;->b:I

    move-object/from16 v38, v9

    const/16 v9, 0x12

    invoke-virtual {v6, v15, v9}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v6, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    const v12, -0xa5b395

    invoke-virtual {v9, v15, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v9, 0x10

    invoke-virtual {v6, v0, v9}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    invoke-virtual {v11, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string v9, "imp_paste_hdr"

    const-string v12, "PASTE ACCOUNTS (UID:PASSWORD)"

    invoke-static {v9, v12}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    iget v9, v6, Lstudio/guild/preview/MainActivity;->c:I

    const/16 v25, 0x1

    const/16 v23, 0xc

    move-object/from16 v20, v6

    move-object/from16 v21, v0

    move/from16 v24, v9

    invoke-virtual/range {v20 .. v25}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v9, "imp_paste_desc"

    const-string v12, "Enter or paste accounts in multiples of 4 (4, 8, 12, 16...). One UID:PASSWORD per line."

    invoke-static {v9, v12}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    iget v9, v6, Lstudio/guild/preview/MainActivity;->e:I

    const/16 v25, 0x0

    const/16 v23, 0xd

    move-object/from16 v20, v6

    move-object/from16 v21, v0

    move/from16 v24, v9

    invoke-virtual/range {v20 .. v25}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/16 v9, 0xa

    invoke-virtual {v6, v0, v9}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x0

    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v15, Landroid/widget/Button;

    invoke-direct {v15, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v15, v12}, Landroid/widget/TextView;->setAllCaps(Z)V

    const-string v12, "imp_paste_clip"

    move-object/from16 v19, v3

    const-string v3, "Paste from Clipboard"

    invoke-static {v12, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v15, v3}, Landroid/widget/TextView;->setTextSize(F)V

    move-object/from16 v12, v16

    invoke-virtual {v15, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget v12, v6, Lstudio/guild/preview/MainActivity;->c:I

    const/16 v3, 0xa

    invoke-virtual {v6, v12, v3}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v15, v12}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget v3, v6, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v15, v3}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x0

    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setAllCaps(Z)V

    const-string v12, "btn_clear"

    move-object/from16 v39, v10

    const-string v10, "Clear"

    invoke-static {v12, v10}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v10, 0x41500000    # 13.0f

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setTextSize(F)V

    iget v10, v6, Lstudio/guild/preview/MainActivity;->a:I

    const/16 v12, 0xa

    invoke-virtual {v6, v10, v12}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    move-object/from16 v40, v8

    const/4 v12, 0x1

    invoke-virtual {v6, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    const v12, -0x9aa88d

    invoke-virtual {v10, v8, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v10}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget v8, v6, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x26

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    const/high16 v10, 0x40000000    # 2.0f

    move-object/from16 v41, v14

    const/4 v14, 0x0

    invoke-direct {v8, v14, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v10, 0x8

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v8, v10}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v9, v15, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x26

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v8, v14, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v3, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 v8, 0xa

    invoke-virtual {v6, v0, v8}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v8, Landroid/widget/EditText;

    invoke-direct {v8, v6}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v9, "1000000001:PASS_EXAMPLE_1\n1000000002:PASS_EXAMPLE_2\n1000000003:PASS_EXAMPLE_3\n1000000004:PASS_EXAMPLE_4"

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    const/4 v9, 0x7

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setMinLines(I)V

    const/16 v9, 0xe

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setMaxLines(I)V

    const v9, 0x800033

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setGravity(I)V

    const v9, 0xa0001

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setInputType(I)V

    sget-object v9, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v9, 0x41500000    # 13.0f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    iget v9, v6, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v9, 0xd0

    const/16 v10, 0xca

    const/16 v12, 0xb9

    const/16 v14, 0x78

    invoke-static {v14, v10, v12, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setHintTextColor(I)V

    iget v9, v6, Lstudio/guild/preview/MainActivity;->a:I

    const/16 v10, 0xe

    invoke-virtual {v6, v9, v10}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    const/4 v12, 0x1

    invoke-virtual {v6, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    const v12, -0x9aa88d

    invoke-virtual {v9, v14, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    const/16 v12, 0xc

    invoke-virtual {v6, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    move-object/from16 v16, v3

    invoke-virtual {v6, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {v8, v9, v14, v10, v3}, Landroid/view/View;->setPadding(IIII)V

    const/4 v3, 0x2

    invoke-virtual {v8, v3}, Landroid/view/View;->setImportantForAutofill(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/4 v10, -0x1

    invoke-direct {v3, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v8, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v3, 0xa

    invoke-virtual {v6, v0, v3}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    invoke-virtual {v6}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v3

    iget v9, v6, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v6, v9, v12}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    const/4 v10, 0x1

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    const v10, -0xa5b395

    invoke-virtual {v9, v14, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v3, v12}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    const-string v9, "imp_paste_wait"

    const-string v10, "Waiting for accounts... Format: UID:PASSWORD (4, 8, 12, 16...)"

    invoke-static {v9, v10}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget v10, v6, Lstudio/guild/preview/MainActivity;->e:I

    const/4 v12, 0x1

    const/16 v14, 0xd

    invoke-virtual {v6, v9, v14, v10, v12}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v9

    const-string v10, "imp_paste_ex"

    const-string v12, "Example: 1000000001:PASS_EXAMPLE_1"

    invoke-static {v10, v12}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iget v12, v6, Lstudio/guild/preview/MainActivity;->e:I

    move-object/from16 v18, v15

    const/4 v14, 0x0

    const/16 v15, 0xc

    invoke-virtual {v6, v10, v15, v12, v14}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v3, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v6, v11, v15}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    invoke-static {v2, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lo/h2;

    move-object/from16 v20, v2

    move-object/from16 v21, v6

    move/from16 v22, v50

    move-object/from16 v23, v43

    move-object/from16 v24, v42

    move-object/from16 v25, v13

    move-object/from16 v26, v1

    move-object/from16 v27, v8

    move-object/from16 v28, v49

    invoke-direct/range {v20 .. v28}, Lo/h2;-><init>(Lstudio/guild/preview/MainActivity;ZLjava/lang/String;Ljava/lang/String;Lo/p4;Lo/p4;Landroid/widget/EditText;Ljava/util/LinkedHashSet;)V

    const/4 v5, 0x1

    invoke-virtual {v6, v11, v0, v5, v2}, Lstudio/guild/preview/MainActivity;->a(Landroid/widget/LinearLayout;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v0

    move-object/from16 v2, v51

    iput-object v0, v2, Lo/p4;->a:Ljava/lang/Object;

    new-instance v0, Lo/i2;

    move-object/from16 v20, v0

    move-object/from16 v21, v1

    move-object/from16 v22, v7

    move-object/from16 v23, v6

    move/from16 v24, v50

    move-object/from16 v25, v9

    move-object/from16 v26, v10

    move-object/from16 v27, v3

    move-object/from16 v28, v4

    move-object/from16 v29, v43

    move-object/from16 v30, v2

    move-object/from16 v31, v8

    move-object/from16 v32, v49

    invoke-direct/range {v20 .. v32}, Lo/i2;-><init>(Lo/p4;Ljava/lang/String;Lstudio/guild/preview/MainActivity;ZLandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Lo/p4;Landroid/widget/EditText;Ljava/util/LinkedHashSet;)V

    iput-object v0, v13, Lo/p4;->a:Ljava/lang/Object;

    new-instance v0, Lo/c4;

    invoke-direct {v0, v13}, Lo/c4;-><init>(Lo/p4;)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    if-eqz v50, :cond_8dd

    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Landroid/view/View;->setEnabled(Z)V

    move-object/from16 v2, v18

    invoke-virtual {v2, v0}, Landroid/view/View;->setEnabled(Z)V

    const v0, 0x3ecccccd    # 0.4f

    invoke-virtual {v2, v0}, Landroid/view/View;->setAlpha(F)V

    goto :goto_8df

    :cond_8dd
    move-object/from16 v2, v18

    :goto_8df
    new-instance v0, Lo/j2;

    move-object/from16 v20, v0

    move/from16 v21, v50

    move-object/from16 v22, v6

    move-object/from16 v23, v43

    move-object/from16 v24, v42

    move-object/from16 v25, v8

    move-object/from16 v26, v13

    invoke-direct/range {v20 .. v26}, Lo/j2;-><init>(ZLstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/EditText;Lo/p4;)V

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lo/k2;

    const/4 v2, 0x0

    invoke-direct {v0, v8, v13, v2}, Lo/k2;-><init>(Landroid/view/KeyEvent$Callback;Ljava/lang/Object;I)V

    move-object/from16 v2, v16

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object/from16 v20, v41

    move-object/from16 v21, v6

    move-object/from16 v22, v40

    move-object/from16 v23, v35

    move-object/from16 v24, v1

    move-object/from16 v25, v7

    move-object/from16 v26, v39

    move-object/from16 v27, v4

    move-object/from16 v28, v36

    move/from16 v29, v50

    move-object/from16 v30, v19

    move-object/from16 v31, v49

    invoke-static/range {v20 .. v31}, Lstudio/guild/preview/MainActivity;->h0(Ljava/util/ArrayList;Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Lo/d4;Lo/p4;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;ZLo/p4;Ljava/util/LinkedHashSet;)V

    move-object/from16 v20, v1

    move-object/from16 v21, v7

    move-object/from16 v22, v17

    move-object/from16 v23, v38

    move-object/from16 v24, v11

    move-object/from16 v25, v37

    move-object/from16 v26, v34

    move-object/from16 v27, v6

    move-object/from16 v28, v33

    invoke-static/range {v20 .. v28}, Lstudio/guild/preview/MainActivity;->k0(Lo/p4;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lo/p4;Landroid/widget/Button;Lstudio/guild/preview/MainActivity;Landroid/widget/Button;)V

    move-object/from16 v20, v48

    move-object/from16 v21, v34

    move-object/from16 v22, v33

    move-object/from16 v23, v17

    move-object/from16 v24, v38

    move-object/from16 v25, v11

    move-object/from16 v26, v47

    move-object/from16 v27, v46

    move-object/from16 v28, v39

    move-object/from16 v29, v36

    move-object/from16 v30, v7

    move-object/from16 v31, v4

    move-object/from16 v32, v41

    move-object/from16 v33, v49

    move-object/from16 v34, v1

    move-object/from16 v35, v52

    move-object/from16 v36, v13

    move-object/from16 v38, v19

    move-object/from16 v39, v6

    move/from16 v40, v50

    invoke-static/range {v20 .. v40}, Lstudio/guild/preview/MainActivity;->l0(Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/LinkedHashSet;Lo/p4;Lo/p4;Lo/p4;Lo/p4;Lo/p4;Lstudio/guild/preview/MainActivity;Z)V

    :goto_95b
    sget-object v0, Lo/q6;->c:Lo/q6;

    return-object v0

    :pswitch_95e
    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    move-object/from16 v0, p0

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-static {v1}, Lstudio/guild/preview/SecureRuntime;->tgContact1(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->m0(Ljava/lang/String;)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_970
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-static {v1}, Lstudio/guild/preview/SecureRuntime;->tgContact2(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->m0(Ljava/lang/String;)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_980
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-static {v1}, Lstudio/guild/preview/SecureRuntime;->howToUseAppUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->m0(Ljava/lang/String;)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_990
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-static {v1}, Lstudio/guild/preview/SecureRuntime;->howToGetKeyUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->m0(Ljava/lang/String;)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_9a0
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-static {v1}, Lstudio/guild/preview/SecureRuntime;->getKeyUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->n0(Ljava/lang/String;)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_9b0
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v2

    if-nez v2, :cond_9c3

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->G()V

    goto :goto_9c6

    :cond_9c3
    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->B0()V

    :goto_9c6
    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_9c9
    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    sget-boolean v2, Lstudio/guild/preview/MainActivity;->z0:Z

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v2

    if-nez v2, :cond_9dd

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->G()V

    goto/16 :goto_b2a

    :cond_9dd
    invoke-static {}, Lstudio/guild/preview/MainActivity;->c()Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_9e8

    invoke-static {v1}, Lstudio/guild/preview/MainActivity;->y(Lstudio/guild/preview/MainActivity;)V

    goto/16 :goto_b2a

    :cond_9e8
    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v2, v14, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_a04

    invoke-static {v4}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-virtual {v2, v3, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "optString(...)"

    invoke-static {v3, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v1, v4, v2}, Lstudio/guild/preview/MainActivity;->S0(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_b2a

    :cond_a04
    sget-object v3, Lo/n0;->a:Lo/n0;

    sget-object v3, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v5, "active_guild_incomplete_team"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->x()I

    move-result v5

    if-nez v3, :cond_a3a

    if-lez v5, :cond_a3a

    invoke-static {v5}, Lstudio/guild/preview/MainActivity;->E(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Wait "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " before creating another team"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    invoke-static {v1, v2, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->m1()V

    goto/16 :goto_b2a

    :cond_a3a
    const/4 v5, 0x0

    invoke-virtual {v2, v8, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v13, v1, Lstudio/guild/preview/MainActivity;->W:Ljava/lang/String;

    iput-boolean v5, v1, Lstudio/guild/preview/MainActivity;->X:Z

    iget-object v6, v1, Lstudio/guild/preview/MainActivity;->N:Landroid/widget/LinearLayout;

    if-eqz v6, :cond_a5f

    invoke-virtual {v6, v5}, Landroid/view/View;->setVisibility(I)V

    iget v9, v1, Lstudio/guild/preview/MainActivity;->b:I

    const/16 v10, 0x10

    invoke-virtual {v1, v9, v10}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    const/4 v10, 0x1

    invoke-virtual {v1, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    iget v10, v1, Lstudio/guild/preview/MainActivity;->c:I

    invoke-virtual {v9, v11, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v6, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_a5f
    iget-object v6, v1, Lstudio/guild/preview/MainActivity;->O:Landroid/widget/ProgressBar;

    if-eqz v6, :cond_a66

    invoke-virtual {v6, v5}, Landroid/view/View;->setVisibility(I)V

    :cond_a66
    iget-object v6, v1, Lstudio/guild/preview/MainActivity;->P:Landroid/widget/TextView;

    if-eqz v6, :cond_a6f

    iget v9, v1, Lstudio/guild/preview/MainActivity;->c:I

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_a6f
    if-eqz v3, :cond_a79

    const-string v6, "count"

    invoke-virtual {v3, v6, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    const/4 v5, 0x1

    goto :goto_a7b

    :cond_a79
    const/4 v5, 0x1

    const/4 v6, 0x0

    :goto_a7b
    add-int/lit8 v11, v6, 0x1

    const/4 v9, 0x4

    invoke-static {v11, v5, v9}, Lo/a1;->i(III)I

    move-result v10

    iget-object v5, v1, Lstudio/guild/preview/MainActivity;->P:Landroid/widget/TextView;

    if-eqz v5, :cond_ab8

    if-eqz v3, :cond_aa4

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v11, "Resuming Team ("

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "/4 \u2192 Creating #"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ")..."

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_ab5

    :cond_aa4
    sget-object v3, Lo/a;->a:Lo/a;

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v3

    const-string v6, "home_creating_progress"

    invoke-static {v6, v3}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    :goto_ab5
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_ab8
    iget-object v3, v1, Lstudio/guild/preview/MainActivity;->Q:Landroid/widget/TextView;

    if-eqz v3, :cond_ac0

    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    :cond_ac0
    iget-object v3, v1, Lstudio/guild/preview/MainActivity;->Q:Landroid/widget/TextView;

    if-eqz v3, :cond_ad7

    sget-object v5, Lo/a;->a:Lo/a;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "home_generating_guest"

    invoke-static {v6, v5}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_ad7
    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->C()V

    sget-boolean v3, Lstudio/guild/preview/BotForegroundService;->j:Z

    sget-object v3, Lo/a;->a:Lo/a;

    const-string v3, "notif_running_bg"

    const-string v5, "Running in background..."

    invoke-static {v3, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "notif_creating_acc"

    invoke-static {v6, v5}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v3, v5, v9}, Lo/q6;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v3, "home_creating_toast"

    filled-new-array {v2, v4}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3, v5}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    invoke-static {v1, v3, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v3, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "put(...)"

    invoke-static {v3, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v3, Lo/o1;

    const/4 v5, 0x1

    invoke-direct {v3, v1, v4, v5}, Lo/o1;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;I)V

    const-string v4, "auto_create_team"

    invoke-virtual {v1, v4, v2, v3}, Lstudio/guild/preview/MainActivity;->q(Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    :goto_b2a
    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_b2d
    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    const/4 v2, 0x0

    sput-boolean v2, Lstudio/guild/preview/MainActivity;->z0:Z

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->v()V

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->G()V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_b3d
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-static {v1}, Lstudio/guild/preview/SecureRuntime;->tgContact1(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->m0(Ljava/lang/String;)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_b4d
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-static {v1}, Lstudio/guild/preview/SecureRuntime;->tgContact2(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->m0(Ljava/lang/String;)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_b5d
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-static {v1}, Lstudio/guild/preview/SecureRuntime;->howToUseAppUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->m0(Ljava/lang/String;)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_b6d
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-static {v1}, Lstudio/guild/preview/SecureRuntime;->howToGetKeyUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->m0(Ljava/lang/String;)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_b7d
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_c9e

    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_b91

    goto/16 :goto_c9e

    :cond_b91
    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v8

    const v2, -0x7b9756

    const/16 v3, 0x14

    invoke-virtual {v1, v2, v3}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v2, 0x12

    invoke-virtual {v1, v8, v2}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v8, v2}, Landroid/view/View;->setElevation(F)V

    sget-object v2, Lo/a;->a:Lo/a;

    const-string v2, "mod_status_kicker"

    const-string v3, "MODULES & 100% RAM ENGINE"

    invoke-static {v2, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x1

    const/16 v5, 0xc

    iget v6, v1, Lstudio/guild/preview/MainActivity;->c:I

    move-object v2, v1

    move-object v3, v8

    invoke-virtual/range {v2 .. v7}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v2, "mod_status_title"

    const-string v3, "Runtime Verification"

    invoke-static {v2, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x12

    iget v6, v1, Lstudio/guild/preview/MainActivity;->d:I

    move-object v2, v1

    move-object v3, v8

    invoke-virtual/range {v2 .. v7}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v2, "mod_inspecting"

    const-string v3, "Inspecting device modules & RAM loader..."

    invoke-static {v2, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xd

    iget v4, v1, Lstudio/guild/preview/MainActivity;->e:I

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v3, v4, v5}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v8, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 v3, 0xe

    invoke-virtual {v1, v8, v3}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v3, Lo/p4;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    new-instance v6, Landroid/widget/Button;

    invoke-direct {v6, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v7, "mod_reinstall_btn"

    const-string v9, "Re-install Modules"

    const/high16 v10, 0x41600000    # 14.0f

    invoke-static {v7, v9, v6, v5, v10}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    iget v5, v1, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v7, 0xc

    invoke-virtual {v1, v7}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Lo/g1;

    const/4 v9, 0x3

    invoke-direct {v7, v3, v1, v9}, Lo/g1;-><init>(Lo/p4;Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x2e

    invoke-virtual {v1, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    const/4 v10, -0x1

    invoke-direct {v7, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v6, 0x8

    invoke-virtual {v1, v8, v6}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v6, Landroid/widget/Button;

    invoke-direct {v6, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v7, "btn_close"

    const-string v9, "Close"

    const/4 v10, 0x0

    const/high16 v11, 0x41600000    # 14.0f

    invoke-static {v7, v9, v6, v10, v11}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v4, 0xc

    invoke-virtual {v1, v5, v4}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    const v5, -0xaebda2

    invoke-virtual {v4, v7, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v6, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Lo/m1;

    invoke-direct {v4, v3, v10}, Lo/m1;-><init>(Lo/p4;I)V

    invoke-virtual {v6, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x2a

    invoke-virtual {v1, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const/4 v7, -0x1

    invoke-direct {v4, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v6, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v4, 0x1

    invoke-virtual {v1, v8, v4}, Lstudio/guild/preview/MainActivity;->Y0(Landroid/widget/LinearLayout;Z)Landroid/app/AlertDialog;

    move-result-object v4

    iput-object v4, v3, Lo/p4;->a:Ljava/lang/Object;

    sget-object v3, Lo/n0;->a:Lo/n0;

    invoke-static {}, Lo/n0;->d()Z

    move-result v3

    if-eqz v3, :cond_c90

    new-instance v3, Lo/n1;

    invoke-direct {v3, v2, v1}, Lo/n1;-><init>(Landroid/widget/TextView;Lstudio/guild/preview/MainActivity;)V

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "verify_runtime"

    invoke-virtual {v1, v4, v2, v3}, Lstudio/guild/preview/MainActivity;->q(Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    goto :goto_c9e

    :cond_c90
    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->e0()Z

    move-result v1

    if-eqz v1, :cond_c99

    const-string v1, "Runtime is currently booting into RAM. Tap Re-install Modules to re-verify setup."

    goto :goto_c9b

    :cond_c99
    const-string v1, "Modules are not installed yet. Tap Re-install Modules to set up device packages."

    :goto_c9b
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_c9e
    :goto_c9e
    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_ca1
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->t(Z)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_cae
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->U0()V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_cba
    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-static {v1}, Lstudio/guild/preview/MainActivity;->y(Lstudio/guild/preview/MainActivity;)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_cc4
    const-string v1, "Team"

    iget-object v2, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v2, Lstudio/guild/preview/MainActivity;

    iput-object v1, v2, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    invoke-virtual {v2}, Lstudio/guild/preview/MainActivity;->B0()V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_cd2
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->T()V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_cde
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lo/l1;

    const/16 v3, 0x12

    invoke-direct {v2, v1, v3}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->q1(Lkotlin/jvm/functions/Function0;)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_cf4
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->finishAffinity()V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_d00
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-static {v1}, Lstudio/guild/preview/SecureRuntime;->tgContact2(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->m0(Ljava/lang/String;)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_d10
    const-string v1, "Team"

    iget-object v2, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v2, Lstudio/guild/preview/MainActivity;

    iput-object v1, v2, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    invoke-virtual {v2}, Lstudio/guild/preview/MainActivity;->B0()V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_d1e
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lo/l1;

    const/16 v3, 0x12

    invoke-direct {v2, v1, v3}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->q1(Lkotlin/jvm/functions/Function0;)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_d34
    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    sget-boolean v2, Lstudio/guild/preview/MainActivity;->z0:Z

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_1050

    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_d48

    goto/16 :goto_1050

    :cond_d48
    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v2

    if-nez v2, :cond_d53

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->G()V

    goto/16 :goto_1050

    :cond_d53
    invoke-static {}, Lstudio/guild/preview/MainActivity;->P()Lorg/json/JSONArray;

    move-result-object v2

    sget-object v3, Lo/n0;->a:Lo/n0;

    sget-object v3, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v6, "active_guild_id"

    invoke-virtual {v3, v6, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lstudio/guild/preview/MainActivity;->d()Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v9

    const v10, -0x7b9756

    const/16 v11, 0x16

    invoke-virtual {v1, v10, v11}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v10, 0x12

    invoke-virtual {v1, v9, v10}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    const/16 v10, 0xa

    invoke-virtual {v1, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    int-to-float v10, v11

    invoke-virtual {v9, v10}, Landroid/view/View;->setElevation(F)V

    sget-object v10, Lo/a;->a:Lo/a;

    const-string v10, "guild_kicker"

    const-string v11, "YOUR GUILDS"

    invoke-static {v10, v11}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    iget v10, v1, Lstudio/guild/preview/MainActivity;->c:I

    const/16 v25, 0x1

    const/16 v23, 0xc

    move-object/from16 v20, v1

    move-object/from16 v21, v9

    move/from16 v24, v10

    invoke-virtual/range {v20 .. v25}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v10, "guild_title"

    const-string v11, "Select, edit, or add a guild"

    invoke-static {v10, v11}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    iget v10, v1, Lstudio/guild/preview/MainActivity;->d:I

    const/16 v23, 0x14

    move/from16 v24, v10

    invoke-virtual/range {v20 .. v25}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/16 v10, 0x8

    invoke-virtual {v1, v9, v10}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v10, Landroid/widget/ScrollView;

    invoke-direct {v10, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0xfa

    invoke-virtual {v1, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    const/4 v0, -0x1

    invoke-direct {v12, v0, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lo/p4;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-nez v10, :cond_df0

    const-string v10, "guild_none"

    const-string v12, "No guilds created yet."

    invoke-static {v10, v12}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iget v12, v1, Lstudio/guild/preview/MainActivity;->e:I

    move-object/from16 v19, v9

    const/16 v9, 0xe

    const/4 v13, 0x0

    invoke-virtual {v1, v10, v9, v12, v13}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v11, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_df2

    :cond_df0
    move-object/from16 v19, v9

    :goto_df2
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v9

    const/4 v10, 0x0

    :goto_df7
    if-ge v10, v9, :cond_fc0

    invoke-virtual {v2, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    if-nez v13, :cond_e16

    move-object/from16 v21, v2

    move-object/from16 v24, v3

    move-object/from16 v22, v4

    move-object/from16 v25, v5

    move-object/from16 v36, v6

    move-object/from16 v37, v7

    move-object/from16 v35, v8

    move/from16 v23, v9

    move-object/from16 v38, v15

    const/4 v2, 0x1

    const/16 v3, 0x8

    goto/16 :goto_fab

    :cond_e16
    invoke-virtual {v13, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v21, v2

    invoke-virtual {v13, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v22, v4

    invoke-virtual {v13, v8, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v23

    move-object/from16 v24, v3

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v3

    move-object/from16 v25, v5

    const/4 v5, 0x0

    invoke-static {v5, v3}, Lo/a1;->p(II)Lo/z0;

    move-result-object v3

    instance-of v5, v3, Ljava/util/Collection;

    if-eqz v5, :cond_e4d

    move-object v5, v3

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_e4d

    move-object/from16 v36, v6

    move-object/from16 v35, v8

    const/4 v3, 0x0

    const/4 v5, 0x0

    :goto_e4a
    const/16 v8, 0x10

    goto :goto_e85

    :cond_e4d
    invoke-virtual {v3}, Lo/x0;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move-object/from16 v35, v8

    const/4 v5, 0x0

    :cond_e54
    :goto_e54
    move-object v8, v3

    check-cast v8, Lo/y0;

    iget-boolean v8, v8, Lo/y0;->c:Z

    if-eqz v8, :cond_e81

    move-object v8, v3

    check-cast v8, Lo/y0;

    invoke-virtual {v8}, Lo/y0;->a()I

    move-result v8

    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_e6d

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_e6e

    :cond_e6d
    const/4 v8, 0x0

    :goto_e6e
    invoke-static {v8, v2}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e54

    const/4 v8, 0x1

    add-int/2addr v5, v8

    if-ltz v5, :cond_e79

    goto :goto_e54

    :cond_e79
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "Count overflow has happened."

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e81
    move-object/from16 v36, v6

    const/4 v3, 0x0

    goto :goto_e4a

    :goto_e85
    invoke-static {v1, v3, v8}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v6

    if-eqz v23, :cond_e91

    const v3, -0xc4d2b3

    :goto_e8e
    const/16 v8, 0xe

    goto :goto_e94

    :cond_e91
    iget v3, v1, Lstudio/guild/preview/MainActivity;->a:I

    goto :goto_e8e

    :goto_e94
    invoke-virtual {v1, v3, v8}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    move-object/from16 v37, v7

    const/4 v8, 0x1

    invoke-virtual {v1, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    if-eqz v23, :cond_ea4

    iget v8, v1, Lstudio/guild/preview/MainActivity;->c:I

    goto :goto_ea7

    :cond_ea4
    const v8, -0xaebda2

    :goto_ea7
    invoke-virtual {v3, v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v6, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v3, 0xc

    invoke-virtual {v1, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    move/from16 v23, v9

    invoke-virtual {v1, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    move-object/from16 v38, v15

    invoke-virtual {v1, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v6, v7, v8, v9, v15}, Landroid/view/View;->setPadding(IIII)V

    new-instance v3, Lo/f1;

    const/4 v7, 0x1

    invoke-direct {v3, v1, v2, v0, v7}, Lo/f1;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/Object;Lo/p4;I)V

    invoke-virtual {v6, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-static {v12}, Lo/a1;->d(Ljava/lang/Object;)V

    const/16 v8, 0xf

    iget v9, v1, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {v1, v12, v8, v9, v7}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v7, Lo/a;->a:Lo/a;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v2, v7, v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v7, "guild_teams_count"

    invoke-static {v7, v4}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    iget v7, v1, Lstudio/guild/preview/MainActivity;->e:I

    const/4 v8, 0x0

    const/16 v9, 0xb

    invoke-virtual {v1, v4, v9, v7, v8}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v4, v8, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v8, 0x8

    invoke-virtual {v1, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v4, v9}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v6, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget v3, v1, Lstudio/guild/preview/MainActivity;->c:I

    iget v4, v1, Lstudio/guild/preview/MainActivity;->b:I

    new-instance v8, Lo/f2;

    invoke-direct {v8, v1, v0, v13}, Lo/f2;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;Lorg/json/JSONObject;)V

    const v32, -0x9aa88d

    const/16 v33, 0x20

    const v29, 0x7f020003

    move-object/from16 v28, v1

    move/from16 v30, v3

    move/from16 v31, v4

    move-object/from16 v34, v8

    invoke-virtual/range {v28 .. v34}, Lstudio/guild/preview/MainActivity;->S(IIIIILkotlin/jvm/functions/Function0;)Landroid/widget/FrameLayout;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    const-string v8, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams"

    invoke-static {v8, v4}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, 0x6

    invoke-virtual {v1, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v6, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v3, 0x0

    invoke-virtual {v13, v14, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_f51

    if-lez v5, :cond_f51

    const/4 v3, 0x1

    goto :goto_f52

    :cond_f51
    const/4 v3, 0x0

    :goto_f52
    const/16 v4, 0x8a

    const/16 v8, 0xff

    const/16 v9, 0x73

    invoke-static {v8, v9, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    iget v8, v1, Lstudio/guild/preview/MainActivity;->b:I

    const/16 v9, 0x58

    const/16 v13, 0x91

    const/16 v15, 0x46

    invoke-static {v13, v15, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    new-instance v13, Lo/g2;

    move-object/from16 v28, v13

    move/from16 v29, v3

    move-object/from16 v30, v1

    move-object/from16 v31, v12

    move-object/from16 v32, v2

    move/from16 v33, v5

    move-object/from16 v34, v0

    invoke-direct/range {v28 .. v34}, Lo/g2;-><init>(ZLstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;ILo/p4;)V

    const v29, 0x7f020002

    const/16 v33, 0x20

    move-object/from16 v28, v1

    move/from16 v30, v4

    move/from16 v31, v8

    move/from16 v32, v9

    move-object/from16 v34, v13

    invoke-virtual/range {v28 .. v34}, Lstudio/guild/preview/MainActivity;->S(IIIIILkotlin/jvm/functions/Function0;)Landroid/widget/FrameLayout;

    move-result-object v2

    if-eqz v3, :cond_f96

    const v3, 0x3e99999a    # 0.3f

    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    :cond_f96
    invoke-virtual {v6, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v11, v6, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x1

    :goto_fab
    add-int/2addr v10, v2

    move-object/from16 v2, v21

    move-object/from16 v4, v22

    move/from16 v9, v23

    move-object/from16 v3, v24

    move-object/from16 v5, v25

    move-object/from16 v8, v35

    move-object/from16 v6, v36

    move-object/from16 v7, v37

    move-object/from16 v15, v38

    goto/16 :goto_df7

    :cond_fc0
    move-object/from16 v2, v19

    const/16 v3, 0x8

    invoke-virtual {v1, v2, v3}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    sget-object v4, Lo/a;->a:Lo/a;

    const-string v4, "guild_create_new"

    const-string v5, "+  Create New Guild"

    const/high16 v6, 0x41700000    # 15.0f

    const/4 v7, 0x0

    invoke-static {v4, v5, v3, v7, v6}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    iget v4, v1, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v4, 0xc

    invoke-virtual {v1, v4}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Lo/g1;

    const/4 v5, 0x6

    invoke-direct {v4, v0, v1, v5}, Lo/g1;-><init>(Lo/p4;Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x2e

    invoke-virtual {v1, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v3, 0x8

    invoke-virtual {v1, v2, v3}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v4, "btn_close"

    const-string v5, "Close"

    const/4 v6, 0x0

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v4, v5, v3, v6, v7}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    iget v4, v1, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    iget v4, v1, Lstudio/guild/preview/MainActivity;->a:I

    const/16 v5, 0xc

    invoke-virtual {v1, v4, v5}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const v7, -0xaebda2

    invoke-virtual {v4, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Lo/m1;

    const/4 v6, 0x3

    invoke-direct {v4, v0, v6}, Lo/m1;-><init>(Lo/p4;I)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x2a

    invoke-virtual {v1, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const/4 v7, -0x1

    invoke-direct {v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v2, v5}, Lstudio/guild/preview/MainActivity;->Y0(Landroid/widget/LinearLayout;Z)Landroid/app/AlertDialog;

    move-result-object v1

    iput-object v1, v0, Lo/p4;->a:Ljava/lang/Object;

    :cond_1050
    :goto_1050
    sget-object v0, Lo/q6;->c:Lo/q6;

    return-object v0

    :pswitch_1053
    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    sget-object v0, Lo/n0;->a:Lo/n0;

    move-object/from16 v0, p0

    iget-object v1, v0, Lo/l1;->b:Landroid/content/ContextWrapper;

    check-cast v1, Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getApplicationContext(...)"

    invoke-static {v3, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v3, Lo/t1;

    const/16 v4, 0xa

    invoke-direct {v3, v1, v4}, Lo/t1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-static {v2, v3}, Lo/n0;->g(Landroid/content/Context;Lkotlin/jvm/functions/Function2;)V

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->B0()V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_data_1076
    .packed-switch 0x0
        :pswitch_1053
        :pswitch_d34
        :pswitch_d1e
        :pswitch_d10
        :pswitch_d00
        :pswitch_cf4
        :pswitch_cde
        :pswitch_cd2
        :pswitch_cc4
        :pswitch_cba
        :pswitch_cae
        :pswitch_ca1
        :pswitch_b7d
        :pswitch_b6d
        :pswitch_b5d
        :pswitch_b4d
        :pswitch_b3d
        :pswitch_b2d
        :pswitch_9c9
        :pswitch_9b0
        :pswitch_9a0
        :pswitch_990
        :pswitch_980
        :pswitch_970
        :pswitch_95e
        :pswitch_8d
        :pswitch_45
        :pswitch_37
        :pswitch_2a
    .end packed-switch
.end method

###### Class o.g2 (o.g2)
.class public final synthetic Lo/g2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:I

.field public final synthetic f:Lo/p4;


# direct methods
.method public synthetic constructor <init>(ZLstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;ILo/p4;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lo/g2;->a:Z

    iput-object p2, p0, Lo/g2;->b:Lstudio/guild/preview/MainActivity;

    iput-object p3, p0, Lo/g2;->c:Ljava/lang/String;

    iput-object p4, p0, Lo/g2;->d:Ljava/lang/String;

    iput p5, p0, Lo/g2;->e:I

    iput-object p6, p0, Lo/g2;->f:Lo/p4;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-boolean v0, p0, Lo/g2;->a:Z

    iget-object v1, p0, Lo/g2;->b:Lstudio/guild/preview/MainActivity;

    if-eqz v0, :cond_13

    const-string v0, "Invalid guild with team(s) cannot be deleted \u2014 tap Edit -> Change Guild ID"

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_45

    :cond_13
    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "guild_del_tag"

    const-string v2, "DELETE GUILD"

    invoke-static {v0, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lo/g2;->c:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "guild_del_title"

    invoke-static {v4, v3}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lo/g2;->e:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v5, p0, Lo/g2;->d:Ljava/lang/String;

    filled-new-array {v5, v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v6, "guild_del_desc"

    invoke-static {v6, v4}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lo/h3;

    iget-object v7, p0, Lo/g2;->f:Lo/p4;

    invoke-direct {v6, v1, v5, v7, v2}, Lo/h3;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Lo/p4;Ljava/lang/String;)V

    invoke-static {v1, v0, v3, v4, v6}, Lstudio/guild/preview/MainActivity;->P0(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    :goto_45
    sget-object v0, Lo/q6;->c:Lo/q6;

    return-object v0
.end method

###### Class o.h3 (o.h3)
.class public final synthetic Lo/h3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic a:Lstudio/guild/preview/MainActivity;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Lo/p4;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Lo/p4;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/h3;->a:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/h3;->b:Ljava/lang/String;

    iput-object p3, p0, Lo/h3;->c:Lo/p4;

    iput-object p4, p0, Lo/h3;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "guild_id"

    iget-object v4, p0, Lo/h3;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "put(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Lo/f0;

    iget-object v5, p0, Lo/h3;->c:Lo/p4;

    iget-object v6, p0, Lo/h3;->d:Ljava/lang/String;

    iget-object v8, p0, Lo/h3;->a:Lstudio/guild/preview/MainActivity;

    const/4 v7, 0x4

    move-object v2, v1

    move-object v3, v8

    invoke-direct/range {v2 .. v7}, Lo/f0;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Lo/p4;Ljava/lang/Object;I)V

    const-string v2, "delete_guild"

    invoke-virtual {v8, v2, v0, v1}, Lstudio/guild/preview/MainActivity;->q(Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    sget-object v0, Lo/q6;->c:Lo/q6;

    return-object v0
.end method

###### Class o.h2 (o.h2)
.class public final synthetic Lo/h2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic a:Lstudio/guild/preview/MainActivity;

.field public final synthetic b:Z

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Lo/p4;

.field public final synthetic f:Lo/p4;

.field public final synthetic g:Landroid/widget/EditText;

.field public final synthetic h:Ljava/util/LinkedHashSet;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;ZLjava/lang/String;Ljava/lang/String;Lo/p4;Lo/p4;Landroid/widget/EditText;Ljava/util/LinkedHashSet;)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/h2;->a:Lstudio/guild/preview/MainActivity;

    iput-boolean p2, p0, Lo/h2;->b:Z

    iput-object p3, p0, Lo/h2;->c:Ljava/lang/String;

    iput-object p4, p0, Lo/h2;->d:Ljava/lang/String;

    iput-object p5, p0, Lo/h2;->e:Lo/p4;

    iput-object p6, p0, Lo/h2;->f:Lo/p4;

    iput-object p7, p0, Lo/h2;->g:Landroid/widget/EditText;

    iput-object p8, p0, Lo/h2;->h:Ljava/util/LinkedHashSet;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 13

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/h2;->a:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {v0}, Lstudio/guild/preview/MainActivity;->G()V

    goto/16 :goto_f7

    :cond_12
    iget-boolean v1, p0, Lo/h2;->b:Z

    iget-object v4, p0, Lo/h2;->c:Ljava/lang/String;

    if-eqz v1, :cond_25

    invoke-static {v4}, Lo/a1;->d(Ljava/lang/Object;)V

    iget-object v1, p0, Lo/h2;->d:Ljava/lang/String;

    invoke-static {v1}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-virtual {v0, v4, v1}, Lstudio/guild/preview/MainActivity;->S0(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_f7

    :cond_25
    invoke-virtual {v0}, Lstudio/guild/preview/MainActivity;->x()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_4c

    invoke-static {v1}, Lstudio/guild/preview/MainActivity;->E(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Wait "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " before creating another team"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_f7

    :cond_4c
    iget-object v5, p0, Lo/h2;->e:Lo/p4;

    iget-object v1, v5, Lo/p4;->a:Ljava/lang/Object;

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_60

    goto/16 :goto_f7

    :cond_60
    iget-object v3, p0, Lo/h2;->g:Landroid/widget/EditText;

    iget-object v1, p0, Lo/h2;->h:Ljava/util/LinkedHashSet;

    invoke-static {v3, v1}, Lstudio/guild/preview/MainActivity;->i0(Landroid/widget/EditText;Ljava/util/LinkedHashSet;)Lo/p6;

    move-result-object v1

    iget-object v1, v1, Lo/p6;->a:Ljava/io/Serializable;

    check-cast v1, Ljava/util/List;

    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_75
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_9e

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lo/j4;

    iget-object v9, v8, Lo/j4;->a:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v8, v8, Lo/j4;->b:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    const-string v11, "uid"

    invoke-virtual {v10, v11, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v9

    const-string v10, "password"

    invoke-virtual {v9, v10, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_75

    :cond_9e
    sget-boolean v7, Lstudio/guild/preview/BotForegroundService;->j:Z

    sget-object v7, Lo/a;->a:Lo/a;

    const-string v7, "imp_verifying_bg"

    const-string v8, "Verifying accounts in background..."

    invoke-static {v7, v8}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xc

    const/4 v9, 0x0

    invoke-static {v0, v7, v9, v8}, Lo/q6;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1, v4}, [Ljava/lang/Object;

    move-result-object v1

    const-string v7, "imp_checking_n_toast"

    invoke-static {v7, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "guild_id"

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    iget-object v2, p0, Lo/h2;->f:Lo/p4;

    iget-object v2, v2, Lo/p4;->a:Ljava/lang/Object;

    const-string v7, "region"

    invoke-virtual {v1, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "records"

    invoke-virtual {v1, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v1, "put(...)"

    invoke-static {v1, v7}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v8, Lo/f0;

    const/4 v6, 0x2

    move-object v1, v8

    move-object v2, v3

    move-object v3, v0

    invoke-direct/range {v1 .. v6}, Lo/f0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const-string v1, "create_team_manual"

    invoke-virtual {v0, v1, v7, v8}, Lstudio/guild/preview/MainActivity;->q(Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    :goto_f7
    sget-object v0, Lo/q6;->c:Lo/q6;

    return-object v0
.end method

###### Class o.j2 (o.j2)
.class public final synthetic Lo/j2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Landroid/widget/EditText;

.field public final synthetic f:Lo/p4;


# direct methods
.method public synthetic constructor <init>(ZLstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/EditText;Lo/p4;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lo/j2;->a:Z

    iput-object p2, p0, Lo/j2;->b:Lstudio/guild/preview/MainActivity;

    iput-object p3, p0, Lo/j2;->c:Ljava/lang/String;

    iput-object p4, p0, Lo/j2;->d:Ljava/lang/String;

    iput-object p5, p0, Lo/j2;->e:Landroid/widget/EditText;

    iput-object p6, p0, Lo/j2;->f:Lo/p4;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 7

    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-boolean p1, p0, Lo/j2;->a:Z

    iget-object v0, p0, Lo/j2;->b:Lstudio/guild/preview/MainActivity;

    if-eqz p1, :cond_17

    iget-object p1, p0, Lo/j2;->c:Ljava/lang/String;

    invoke-static {p1}, Lo/a1;->d(Ljava/lang/Object;)V

    iget-object v1, p0, Lo/j2;->d:Ljava/lang/String;

    invoke-static {v1}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-virtual {v0, p1, v1}, Lstudio/guild/preview/MainActivity;->S0(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_b6

    :cond_17
    const-string p1, "clipboard"

    invoke-virtual {v0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string v1, "null cannot be cast to non-null type android.content.ClipboardManager"

    invoke-static {v1, p1}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast p1, Landroid/content/ClipboardManager;

    const/4 v1, 0x0

    :try_start_25
    invoke-virtual {p1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object p1
    :try_end_29
    .catchall {:try_start_25 .. :try_end_29} :catchall_2a

    goto :goto_2b

    :catchall_2a
    move-object p1, v1

    :goto_2b
    const/4 v2, 0x0

    const-string v3, ""

    if-eqz p1, :cond_4a

    invoke-virtual {p1}, Landroid/content/ClipData;->getItemCount()I

    move-result v4

    if-lez v4, :cond_4a

    :try_start_36
    invoke-virtual {p1, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p1

    if-eqz p1, :cond_46

    invoke-virtual {p1, v0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_46

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_46
    .catchall {:try_start_36 .. :try_end_46} :catchall_4a

    :cond_46
    if-nez v1, :cond_49

    goto :goto_4a

    :cond_49
    move-object v3, v1

    :catchall_4a
    :cond_4a
    :goto_4a
    invoke-static {v3}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_62

    sget-object p1, Lo/a;->a:Lo/a;

    const-string p1, "gate_clipboard_empty"

    const-string v1, "Clipboard is empty"

    invoke-static {p1, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_b6

    :cond_62
    iget-object p1, p0, Lo/j2;->e:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_83

    invoke-static {v3}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9f

    :cond_83
    invoke-static {v3}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_9f
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    iget-object p1, p0, Lo/j2;->f:Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :goto_b6
    return-void
.end method

###### Class o.o2 (o.o2)
.class public final synthetic Lo/o2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lo/p4;

.field public final synthetic b:Lo/p4;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Landroid/widget/LinearLayout;

.field public final synthetic e:Landroid/widget/LinearLayout;

.field public final synthetic f:Landroid/widget/LinearLayout;

.field public final synthetic g:Landroid/widget/Button;

.field public final synthetic h:Lstudio/guild/preview/MainActivity;

.field public final synthetic i:Landroid/widget/Button;

.field public final synthetic j:Ljava/util/ArrayList;

.field public final synthetic k:Landroid/widget/TextView;

.field public final synthetic l:Ljava/lang/String;

.field public final synthetic m:Landroid/widget/TextView;

.field public final synthetic n:Z

.field public final synthetic o:Lo/p4;

.field public final synthetic p:Ljava/util/LinkedHashSet;


# direct methods
.method public synthetic constructor <init>(Lo/p4;Lo/p4;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/Button;Lstudio/guild/preview/MainActivity;Landroid/widget/Button;Ljava/util/ArrayList;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;ZLo/p4;Ljava/util/LinkedHashSet;)V
    .registers 19

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, Lo/o2;->a:Lo/p4;

    move-object v1, p2

    iput-object v1, v0, Lo/o2;->b:Lo/p4;

    move-object v1, p3

    iput-object v1, v0, Lo/o2;->c:Ljava/lang/String;

    move-object v1, p4

    iput-object v1, v0, Lo/o2;->d:Landroid/widget/LinearLayout;

    move-object v1, p5

    iput-object v1, v0, Lo/o2;->e:Landroid/widget/LinearLayout;

    move-object v1, p6

    iput-object v1, v0, Lo/o2;->f:Landroid/widget/LinearLayout;

    move-object v1, p7

    iput-object v1, v0, Lo/o2;->g:Landroid/widget/Button;

    move-object v1, p8

    iput-object v1, v0, Lo/o2;->h:Lstudio/guild/preview/MainActivity;

    move-object v1, p9

    iput-object v1, v0, Lo/o2;->i:Landroid/widget/Button;

    move-object v1, p10

    iput-object v1, v0, Lo/o2;->j:Ljava/util/ArrayList;

    move-object v1, p11

    iput-object v1, v0, Lo/o2;->k:Landroid/widget/TextView;

    move-object v1, p12

    iput-object v1, v0, Lo/o2;->l:Ljava/lang/String;

    move-object v1, p13

    iput-object v1, v0, Lo/o2;->m:Landroid/widget/TextView;

    move/from16 v1, p14

    iput-boolean v1, v0, Lo/o2;->n:Z

    move-object/from16 v1, p15

    iput-object v1, v0, Lo/o2;->o:Lo/p4;

    move-object/from16 v1, p16

    iput-object v1, v0, Lo/o2;->p:Ljava/util/LinkedHashSet;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 20

    move-object/from16 v0, p0

    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v7, v0, Lo/o2;->a:Lo/p4;

    const-string v1, "manual"

    iput-object v1, v7, Lo/p4;->a:Ljava/lang/Object;

    iget-object v1, v0, Lo/o2;->b:Lo/p4;

    iget-object v11, v0, Lo/o2;->c:Ljava/lang/String;

    iget-object v4, v0, Lo/o2;->d:Landroid/widget/LinearLayout;

    iget-object v5, v0, Lo/o2;->e:Landroid/widget/LinearLayout;

    iget-object v6, v0, Lo/o2;->f:Landroid/widget/LinearLayout;

    iget-object v8, v0, Lo/o2;->g:Landroid/widget/Button;

    iget-object v10, v0, Lo/o2;->i:Landroid/widget/Button;

    iget-object v14, v0, Lo/o2;->h:Lstudio/guild/preview/MainActivity;

    move-object v2, v1

    move-object v3, v11

    move-object v9, v14

    invoke-static/range {v2 .. v10}, Lstudio/guild/preview/MainActivity;->k0(Lo/p4;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lo/p4;Landroid/widget/Button;Lstudio/guild/preview/MainActivity;Landroid/widget/Button;)V

    iget-object v8, v0, Lo/o2;->j:Ljava/util/ArrayList;

    iget-object v2, v0, Lo/o2;->k:Landroid/widget/TextView;

    iget-object v13, v0, Lo/o2;->m:Landroid/widget/TextView;

    iget-object v3, v0, Lo/o2;->o:Lo/p4;

    iget-object v4, v0, Lo/o2;->p:Ljava/util/LinkedHashSet;

    iget-object v12, v0, Lo/o2;->l:Ljava/lang/String;

    iget-boolean v15, v0, Lo/o2;->n:Z

    move-object v9, v1

    move-object v10, v11

    move-object v11, v2

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    invoke-static/range {v8 .. v17}, Lstudio/guild/preview/MainActivity;->j0(Ljava/util/List;Lo/p4;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;Lstudio/guild/preview/MainActivity;ZLo/p4;Ljava/util/Set;)Z

    return-void
.end method

###### Class o.p2 (o.p2)
.class public final synthetic Lo/p2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lo/p4;

.field public final synthetic b:Lo/p4;

.field public final synthetic c:Lo/p4;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Landroid/widget/LinearLayout;

.field public final synthetic f:Landroid/widget/LinearLayout;

.field public final synthetic g:Landroid/widget/LinearLayout;

.field public final synthetic h:Landroid/widget/Button;

.field public final synthetic i:Lstudio/guild/preview/MainActivity;

.field public final synthetic j:Landroid/widget/Button;


# direct methods
.method public synthetic constructor <init>(Lo/p4;Lo/p4;Lo/p4;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/Button;Lstudio/guild/preview/MainActivity;Landroid/widget/Button;)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/p2;->a:Lo/p4;

    iput-object p2, p0, Lo/p2;->b:Lo/p4;

    iput-object p3, p0, Lo/p2;->c:Lo/p4;

    iput-object p4, p0, Lo/p2;->d:Ljava/lang/String;

    iput-object p5, p0, Lo/p2;->e:Landroid/widget/LinearLayout;

    iput-object p6, p0, Lo/p2;->f:Landroid/widget/LinearLayout;

    iput-object p7, p0, Lo/p2;->g:Landroid/widget/LinearLayout;

    iput-object p8, p0, Lo/p2;->h:Landroid/widget/Button;

    iput-object p9, p0, Lo/p2;->i:Lstudio/guild/preview/MainActivity;

    iput-object p10, p0, Lo/p2;->j:Landroid/widget/Button;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 11

    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v5, p0, Lo/p2;->a:Lo/p4;

    const-string p1, "paste"

    iput-object p1, v5, Lo/p4;->a:Ljava/lang/Object;

    iget-object v0, p0, Lo/p2;->c:Lo/p4;

    iget-object v1, p0, Lo/p2;->d:Ljava/lang/String;

    iget-object v2, p0, Lo/p2;->e:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lo/p2;->f:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lo/p2;->g:Landroid/widget/LinearLayout;

    iget-object v6, p0, Lo/p2;->h:Landroid/widget/Button;

    iget-object v8, p0, Lo/p2;->j:Landroid/widget/Button;

    iget-object v7, p0, Lo/p2;->i:Lstudio/guild/preview/MainActivity;

    invoke-static/range {v0 .. v8}, Lstudio/guild/preview/MainActivity;->k0(Lo/p4;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lo/p4;Landroid/widget/Button;Lstudio/guild/preview/MainActivity;Landroid/widget/Button;)V

    iget-object p1, p0, Lo/p2;->b:Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

###### Class o.q2 (o.q2)
.class public final synthetic Lo/q2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lstudio/guild/preview/MainActivity;

.field public final synthetic b:Lo/p4;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Landroid/widget/TextView;

.field public final synthetic e:Landroid/widget/TextView;

.field public final synthetic f:Lo/p4;

.field public final synthetic g:Landroid/widget/Button;

.field public final synthetic h:Lo/p4;

.field public final synthetic i:Landroid/widget/LinearLayout;

.field public final synthetic j:Landroid/widget/LinearLayout;

.field public final synthetic k:Landroid/widget/LinearLayout;

.field public final synthetic l:Lo/p4;

.field public final synthetic m:Landroid/widget/Button;

.field public final synthetic n:Landroid/widget/Button;

.field public final synthetic o:Ljava/util/ArrayList;

.field public final synthetic p:Landroid/widget/TextView;

.field public final synthetic q:Ljava/lang/String;

.field public final synthetic r:Landroid/widget/TextView;

.field public final synthetic s:Z

.field public final synthetic t:Lo/p4;

.field public final synthetic u:Ljava/util/LinkedHashSet;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/LinkedHashSet;Lo/p4;Lo/p4;Lo/p4;Lo/p4;Lo/p4;Lstudio/guild/preview/MainActivity;Z)V
    .registers 24

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object/from16 v1, p20

    iput-object v1, v0, Lo/q2;->a:Lstudio/guild/preview/MainActivity;

    move-object/from16 v1, p15

    iput-object v1, v0, Lo/q2;->b:Lo/p4;

    move-object v1, p11

    iput-object v1, v0, Lo/q2;->c:Ljava/lang/String;

    move-object v1, p7

    iput-object v1, v0, Lo/q2;->d:Landroid/widget/TextView;

    move-object v1, p8

    iput-object v1, v0, Lo/q2;->e:Landroid/widget/TextView;

    move-object/from16 v1, p16

    iput-object v1, v0, Lo/q2;->f:Lo/p4;

    move-object v1, p1

    iput-object v1, v0, Lo/q2;->g:Landroid/widget/Button;

    move-object/from16 v1, p17

    iput-object v1, v0, Lo/q2;->h:Lo/p4;

    move-object v1, p4

    iput-object v1, v0, Lo/q2;->i:Landroid/widget/LinearLayout;

    move-object v1, p5

    iput-object v1, v0, Lo/q2;->j:Landroid/widget/LinearLayout;

    move-object v1, p6

    iput-object v1, v0, Lo/q2;->k:Landroid/widget/LinearLayout;

    move-object/from16 v1, p18

    iput-object v1, v0, Lo/q2;->l:Lo/p4;

    move-object v1, p2

    iput-object v1, v0, Lo/q2;->m:Landroid/widget/Button;

    move-object v1, p3

    iput-object v1, v0, Lo/q2;->n:Landroid/widget/Button;

    move-object v1, p13

    iput-object v1, v0, Lo/q2;->o:Ljava/util/ArrayList;

    move-object v1, p9

    iput-object v1, v0, Lo/q2;->p:Landroid/widget/TextView;

    move-object v1, p12

    iput-object v1, v0, Lo/q2;->q:Ljava/lang/String;

    move-object v1, p10

    iput-object v1, v0, Lo/q2;->r:Landroid/widget/TextView;

    move/from16 v1, p21

    iput-boolean v1, v0, Lo/q2;->s:Z

    move-object/from16 v1, p19

    iput-object v1, v0, Lo/q2;->t:Lo/p4;

    move-object/from16 v1, p14

    iput-object v1, v0, Lo/q2;->u:Ljava/util/LinkedHashSet;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 29

    move-object/from16 v0, p0

    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/q2;->b:Lo/p4;

    move-object/from16 v17, v1

    iget-object v1, v1, Lo/p4;->a:Ljava/lang/Object;

    const-string v2, "element"

    invoke-static {v2, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v1, Ljava/lang/String;

    sget-object v2, Lo/a;->a:Lo/a;

    const-string v2, "srv_select_team"

    const-string v3, "Select Team Server"

    invoke-static {v2, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    new-instance v12, Lo/x2;

    move-object v2, v12

    iget-object v13, v0, Lo/q2;->c:Ljava/lang/String;

    iget-object v9, v0, Lo/q2;->d:Landroid/widget/TextView;

    iget-object v10, v0, Lo/q2;->e:Landroid/widget/TextView;

    iget-object v3, v0, Lo/q2;->f:Lo/p4;

    move-object/from16 v18, v3

    iget-object v3, v0, Lo/q2;->g:Landroid/widget/Button;

    iget-object v4, v0, Lo/q2;->h:Lo/p4;

    move-object/from16 v19, v4

    iget-object v6, v0, Lo/q2;->i:Landroid/widget/LinearLayout;

    iget-object v7, v0, Lo/q2;->j:Landroid/widget/LinearLayout;

    iget-object v8, v0, Lo/q2;->k:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lo/q2;->l:Lo/p4;

    move-object/from16 v20, v4

    iget-object v4, v0, Lo/q2;->m:Landroid/widget/Button;

    iget-object v5, v0, Lo/q2;->n:Landroid/widget/Button;

    iget-object v15, v0, Lo/q2;->o:Ljava/util/ArrayList;

    iget-object v11, v0, Lo/q2;->p:Landroid/widget/TextView;

    move-object/from16 p1, v12

    iget-object v12, v0, Lo/q2;->r:Landroid/widget/TextView;

    move-object/from16 v24, p1

    move-object/from16 p1, v14

    iget-object v14, v0, Lo/q2;->t:Lo/p4;

    move-object/from16 v21, v14

    iget-object v14, v0, Lo/q2;->u:Ljava/util/LinkedHashSet;

    move-object/from16 v16, v14

    iget-object v14, v0, Lo/q2;->a:Lstudio/guild/preview/MainActivity;

    move-object/from16 v22, v14

    move-object/from16 v23, v14

    iget-object v14, v0, Lo/q2;->q:Ljava/lang/String;

    move-object/from16 v25, p1

    move-object/from16 v26, v23

    move-object/from16 p1, v1

    iget-boolean v1, v0, Lo/q2;->s:Z

    move/from16 v23, v1

    invoke-direct/range {v2 .. v23}, Lo/x2;-><init>(Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/LinkedHashSet;Lo/p4;Lo/p4;Lo/p4;Lo/p4;Lo/p4;Lstudio/guild/preview/MainActivity;Z)V

    move-object/from16 v1, p1

    move-object/from16 v3, v24

    move-object/from16 v2, v25

    move-object/from16 v4, v26

    invoke-virtual {v4, v1, v2, v3}, Lstudio/guild/preview/MainActivity;->V0(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

###### Class o.x2 (o.x2)
.class public final synthetic Lo/x2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic a:Lo/p4;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Landroid/widget/TextView;

.field public final synthetic d:Lstudio/guild/preview/MainActivity;

.field public final synthetic e:Landroid/widget/TextView;

.field public final synthetic f:Lo/p4;

.field public final synthetic g:Landroid/widget/Button;

.field public final synthetic h:Lo/p4;

.field public final synthetic i:Landroid/widget/LinearLayout;

.field public final synthetic j:Landroid/widget/LinearLayout;

.field public final synthetic k:Landroid/widget/LinearLayout;

.field public final synthetic l:Lo/p4;

.field public final synthetic m:Landroid/widget/Button;

.field public final synthetic n:Landroid/widget/Button;

.field public final synthetic o:Ljava/util/ArrayList;

.field public final synthetic p:Landroid/widget/TextView;

.field public final synthetic q:Ljava/lang/String;

.field public final synthetic r:Landroid/widget/TextView;

.field public final synthetic s:Z

.field public final synthetic t:Lo/p4;

.field public final synthetic u:Ljava/util/LinkedHashSet;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/LinkedHashSet;Lo/p4;Lo/p4;Lo/p4;Lo/p4;Lo/p4;Lstudio/guild/preview/MainActivity;Z)V
    .registers 24

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object/from16 v1, p15

    iput-object v1, v0, Lo/x2;->a:Lo/p4;

    move-object v1, p11

    iput-object v1, v0, Lo/x2;->b:Ljava/lang/String;

    move-object v1, p7

    iput-object v1, v0, Lo/x2;->c:Landroid/widget/TextView;

    move-object/from16 v1, p20

    iput-object v1, v0, Lo/x2;->d:Lstudio/guild/preview/MainActivity;

    move-object v1, p8

    iput-object v1, v0, Lo/x2;->e:Landroid/widget/TextView;

    move-object/from16 v1, p16

    iput-object v1, v0, Lo/x2;->f:Lo/p4;

    move-object v1, p1

    iput-object v1, v0, Lo/x2;->g:Landroid/widget/Button;

    move-object/from16 v1, p17

    iput-object v1, v0, Lo/x2;->h:Lo/p4;

    move-object v1, p4

    iput-object v1, v0, Lo/x2;->i:Landroid/widget/LinearLayout;

    move-object v1, p5

    iput-object v1, v0, Lo/x2;->j:Landroid/widget/LinearLayout;

    move-object v1, p6

    iput-object v1, v0, Lo/x2;->k:Landroid/widget/LinearLayout;

    move-object/from16 v1, p18

    iput-object v1, v0, Lo/x2;->l:Lo/p4;

    move-object v1, p2

    iput-object v1, v0, Lo/x2;->m:Landroid/widget/Button;

    move-object v1, p3

    iput-object v1, v0, Lo/x2;->n:Landroid/widget/Button;

    move-object v1, p13

    iput-object v1, v0, Lo/x2;->o:Ljava/util/ArrayList;

    move-object v1, p9

    iput-object v1, v0, Lo/x2;->p:Landroid/widget/TextView;

    move-object v1, p12

    iput-object v1, v0, Lo/x2;->q:Ljava/lang/String;

    move-object v1, p10

    iput-object v1, v0, Lo/x2;->r:Landroid/widget/TextView;

    move/from16 v1, p21

    iput-boolean v1, v0, Lo/x2;->s:Z

    move-object/from16 v1, p19

    iput-object v1, v0, Lo/x2;->t:Lo/p4;

    move-object/from16 v1, p14

    iput-object v1, v0, Lo/x2;->u:Ljava/util/LinkedHashSet;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    sget-boolean v2, Lstudio/guild/preview/MainActivity;->z0:Z

    const-string v2, "picked"

    invoke-static {v2, v1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v2, v0, Lo/x2;->a:Lo/p4;

    move-object/from16 v17, v2

    iput-object v1, v2, Lo/p4;->a:Ljava/lang/Object;

    iget-object v13, v0, Lo/x2;->b:Ljava/lang/String;

    iget-object v9, v0, Lo/x2;->c:Landroid/widget/TextView;

    iget-object v10, v0, Lo/x2;->e:Landroid/widget/TextView;

    iget-object v1, v0, Lo/x2;->f:Lo/p4;

    move-object/from16 v18, v1

    iget-object v3, v0, Lo/x2;->g:Landroid/widget/Button;

    iget-object v1, v0, Lo/x2;->h:Lo/p4;

    move-object/from16 v19, v1

    iget-object v6, v0, Lo/x2;->i:Landroid/widget/LinearLayout;

    iget-object v7, v0, Lo/x2;->j:Landroid/widget/LinearLayout;

    iget-object v8, v0, Lo/x2;->k:Landroid/widget/LinearLayout;

    iget-object v1, v0, Lo/x2;->l:Lo/p4;

    move-object/from16 v20, v1

    iget-object v4, v0, Lo/x2;->m:Landroid/widget/Button;

    iget-object v5, v0, Lo/x2;->n:Landroid/widget/Button;

    iget-object v15, v0, Lo/x2;->o:Ljava/util/ArrayList;

    iget-object v11, v0, Lo/x2;->p:Landroid/widget/TextView;

    iget-object v12, v0, Lo/x2;->r:Landroid/widget/TextView;

    iget-object v1, v0, Lo/x2;->t:Lo/p4;

    move-object/from16 v21, v1

    iget-object v1, v0, Lo/x2;->u:Ljava/util/LinkedHashSet;

    move-object/from16 v16, v1

    iget-object v1, v0, Lo/x2;->d:Lstudio/guild/preview/MainActivity;

    move-object/from16 v22, v1

    iget-object v14, v0, Lo/x2;->q:Ljava/lang/String;

    iget-boolean v1, v0, Lo/x2;->s:Z

    move/from16 v23, v1

    invoke-static/range {v3 .. v23}, Lstudio/guild/preview/MainActivity;->l0(Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/LinkedHashSet;Lo/p4;Lo/p4;Lo/p4;Lo/p4;Lo/p4;Lstudio/guild/preview/MainActivity;Z)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1
.end method
