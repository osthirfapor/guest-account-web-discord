###### Class o.w1 (o.w1)
.class public final synthetic Lo/w1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;I)V
    .registers 3

    .line 1
    iput p2, p0, Lo/w1;->a:I

    iput-object p1, p0, Lo/w1;->b:Lstudio/guild/preview/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;II)V
    .registers 4

    .line 2
    iput p3, p0, Lo/w1;->a:I

    iput-object p1, p0, Lo/w1;->b:Lstudio/guild/preview/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 22

    move-object/from16 v0, p0

    const/4 v7, -0x2

    const-string v8, "clear_logs"

    const/16 v12, 0x12

    const/16 v13, 0xc

    const/16 v14, 0xa

    const/16 v15, 0x10

    const/4 v9, 0x0

    const/4 v2, 0x4

    const/4 v10, 0x1

    iget v3, v0, Lo/w1;->a:I

    packed-switch v3, :pswitch_data_6d8

    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/w1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->e1()V

    return-void

    :pswitch_1d
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/w1;->b:Lstudio/guild/preview/MainActivity;

    invoke-static {v1}, Lstudio/guild/preview/SecureRuntime;->tgChannel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->m0(Ljava/lang/String;)V

    return-void

    :pswitch_29
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/w1;->b:Lstudio/guild/preview/MainActivity;

    invoke-static {v1}, Lstudio/guild/preview/SecureRuntime;->tgContact2(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->m0(Ljava/lang/String;)V

    return-void

    :pswitch_35
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/w1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->U0()V

    return-void

    :pswitch_3d
    iget-object v1, v0, Lo/w1;->b:Lstudio/guild/preview/MainActivity;

    iget-object v3, v1, Lstudio/guild/preview/MainActivity;->o:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    new-instance v3, Lo/t1;

    invoke-direct {v3, v1, v2}, Lo/t1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v1, v8, v2, v3}, Lstudio/guild/preview/MainActivity;->q(Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    return-void

    :pswitch_52
    sget-boolean v3, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v3, v0, Lo/w1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v8

    if-nez v8, :cond_64

    invoke-virtual {v3}, Lstudio/guild/preview/MainActivity;->G()V

    goto/16 :goto_2c7

    :cond_64
    iput-boolean v10, v3, Lstudio/guild/preview/MainActivity;->l:Z

    iget-object v8, v3, Lstudio/guild/preview/MainActivity;->p:Ljava/util/LinkedHashMap;

    invoke-virtual {v8}, Ljava/util/LinkedHashMap;->clear()V

    iget-object v8, v3, Lstudio/guild/preview/MainActivity;->q:Ljava/util/LinkedHashMap;

    invoke-virtual {v8}, Ljava/util/LinkedHashMap;->clear()V

    iget-object v8, v3, Lstudio/guild/preview/MainActivity;->r:Ljava/util/LinkedHashMap;

    invoke-virtual {v8}, Ljava/util/LinkedHashMap;->clear()V

    iget-object v8, v3, Lstudio/guild/preview/MainActivity;->s:Ljava/util/LinkedHashMap;

    invoke-virtual {v8}, Ljava/util/LinkedHashMap;->clear()V

    iget-object v8, v3, Lstudio/guild/preview/MainActivity;->t:Ljava/util/LinkedHashMap;

    invoke-virtual {v8}, Ljava/util/LinkedHashMap;->clear()V

    const/4 v8, 0x0

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->w:Landroid/widget/TextView;

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->x:Landroid/widget/TextView;

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->y:Landroid/widget/TextView;

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->z:Landroid/widget/TextView;

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->A:Landroid/widget/TextView;

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->B:Landroid/widget/Button;

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->C:Landroid/widget/Button;

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->N:Landroid/widget/LinearLayout;

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->O:Landroid/widget/ProgressBar;

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->P:Landroid/widget/TextView;

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->Q:Landroid/widget/TextView;

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->E:Landroid/widget/TextView;

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->F:Landroid/widget/TextView;

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->G:Landroid/widget/TextView;

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->H:Landroid/widget/TextView;

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->I:Landroid/widget/TextView;

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->J:Landroid/widget/TextView;

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->K:Landroid/widget/TextView;

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->L:Landroid/widget/TextView;

    iput-object v8, v3, Lstudio/guild/preview/MainActivity;->M:Landroid/widget/LinearLayout;

    iput-boolean v10, v3, Lstudio/guild/preview/MainActivity;->v:Z

    invoke-virtual {v3}, Lstudio/guild/preview/MainActivity;->y0()V

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v8, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v3, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v3, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v3, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v3, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {v8, v11, v4, v5, v1}, Landroid/view/View;->setPadding(IIII)V

    iget v1, v3, Lstudio/guild/preview/MainActivity;->b:I

    invoke-virtual {v8, v1}, Landroid/view/View;->setBackgroundColor(I)V

    sget-object v4, Lo/a;->a:Lo/a;

    const-string v4, "btn_back"

    const-string v5, "<  Back"

    invoke-static {v4, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget v5, v3, Lstudio/guild/preview/MainActivity;->c:I

    invoke-virtual {v3, v4, v15, v5, v10}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    const/4 v14, 0x6

    invoke-virtual {v3, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v3, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v3, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-virtual {v4, v11, v15, v6, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v6, Lo/w1;

    invoke-direct {v6, v3, v2}, Lo/w1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v8, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string v2, "logs_title"

    const-string v4, "Live Match Logs"

    invoke-static {v2, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v4, v3, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {v3, v2, v12, v4, v10}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v6, v9, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v2, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "btn_clear"

    const-string v11, "Clear"

    invoke-static {v6, v11}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextSize(F)V

    iget v11, v3, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget v12, v3, Lstudio/guild/preview/MainActivity;->a:I

    const/16 v13, 0x8

    invoke-virtual {v3, v12, v13}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v3, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    const v10, -0xaebda2

    invoke-virtual {v13, v15, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v2, v13}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v10, 0xc

    invoke-virtual {v3, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-virtual {v3, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v3, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v3, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v2, v13, v15, v6, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v6, Lo/w1;

    const/4 v10, 0x5

    invoke-direct {v6, v3, v10}, Lo/w1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v2, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v8, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v3}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v2

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v6, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v8, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/16 v6, 0x18

    const/16 v8, 0xd

    const/16 v10, 0x10

    invoke-static {v10, v8, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/view/View;->setBackgroundColor(I)V

    const-string v6, ""

    invoke-virtual {v3, v6, v8, v4, v9}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v8, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v8, 0x3

    invoke-virtual {v6, v8}, Landroid/view/View;->setTextDirection(I)V

    const/4 v8, 0x5

    invoke-virtual {v6, v8}, Landroid/view/View;->setTextAlignment(I)V

    const/16 v8, 0xe

    invoke-virtual {v3, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v3, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-virtual {v3, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v3, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-virtual {v6, v10, v13, v15, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v8, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v6, v3, Lstudio/guild/preview/MainActivity;->u:Landroid/widget/TextView;

    invoke-virtual {v3}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v6

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v8, v10, v9, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v2, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v6, 0x10

    invoke-static {v3, v9, v6}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v6

    const/16 v8, 0xc

    invoke-virtual {v3, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    const/16 v13, 0xa

    invoke-virtual {v3, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v3, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    invoke-virtual {v3, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-virtual {v6, v10, v15, v7, v8}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v6, v1}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v7, "logs_top"

    const-string v8, "Top"

    const/high16 v10, 0x41500000    # 13.0f

    invoke-static {v7, v8, v1, v9, v10}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v3, v12, v13}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    const/4 v7, 0x1

    invoke-virtual {v3, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    const v10, -0xaebda2

    invoke-virtual {v4, v8, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Lo/k2;

    invoke-direct {v4, v3, v2, v7}, Lo/k2;-><init>(Landroid/view/KeyEvent$Callback;Ljava/lang/Object;I)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Lo/p4;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v8, "logs_follow_on"

    const-string v10, "Follow: ON"

    const/high16 v13, 0x41500000    # 13.0f

    invoke-static {v8, v10, v7, v9, v13}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v8, 0xa

    invoke-virtual {v3, v12, v8}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    const/4 v8, 0x1

    invoke-virtual {v3, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-virtual {v10, v8, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v7, v10}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v8, Lo/f1;

    const/4 v10, 0x2

    invoke-direct {v8, v3, v7, v2, v10}, Lo/f1;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/Object;Landroid/view/ViewGroup;I)V

    invoke-virtual {v7, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object v7, v4, Lo/p4;->a:Ljava/lang/Object;

    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v8, "logs_bottom"

    const-string v10, "Bottom"

    const/high16 v13, 0x41500000    # 13.0f

    invoke-static {v8, v10, v7, v9, v13}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v8, 0xa

    invoke-virtual {v3, v5, v8}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v7, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v5, Lo/f1;

    const/4 v8, 0x3

    invoke-direct {v5, v3, v4, v2, v8}, Lo/f1;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/Object;Landroid/view/ViewGroup;I)V

    invoke-virtual {v7, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x2a

    invoke-virtual {v3, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v2, v9, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-virtual {v2, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v6, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, v4, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v1, :cond_2c8

    check-cast v1, Landroid/widget/Button;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v3, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const v8, 0x3fb33333    # 1.4f

    invoke-direct {v2, v9, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v6, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v3, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v9, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v7, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v3}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v3}, Lstudio/guild/preview/MainActivity;->w0()V

    :goto_2c7
    return-void

    :cond_2c8
    const-string v1, "followBtn"

    invoke-static {v1}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 v1, 0x0

    throw v1

    :pswitch_2cf
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/w1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lo/l1;

    const/4 v3, 0x1

    invoke-direct {v2, v1, v3}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->q1(Lkotlin/jvm/functions/Function0;)V

    return-void

    :pswitch_2e0
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/w1;->b:Lstudio/guild/preview/MainActivity;

    invoke-static {v1}, Lstudio/guild/preview/SecureRuntime;->tgChannel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->m0(Ljava/lang/String;)V

    return-void

    :pswitch_2ec
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/w1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lo/l1;

    const/4 v3, 0x1

    invoke-direct {v2, v1, v3}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->q1(Lkotlin/jvm/functions/Function0;)V

    return-void

    :pswitch_2fd
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/w1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->e1()V

    return-void

    :pswitch_305
    iget-object v1, v0, Lo/w1;->b:Lstudio/guild/preview/MainActivity;

    iget-object v2, v1, Lstudio/guild/preview/MainActivity;->o:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    new-instance v2, Lo/t1;

    const/16 v3, 0x8

    invoke-direct {v2, v1, v3}, Lo/t1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v1, v8, v3, v2}, Lstudio/guild/preview/MainActivity;->q(Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    return-void

    :pswitch_31c
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/w1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->B0()V

    return-void

    :pswitch_324
    iget-object v1, v0, Lo/w1;->b:Lstudio/guild/preview/MainActivity;

    const-string v2, "Home"

    iput-object v2, v1, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->B0()V

    new-instance v2, Lo/l1;

    const/4 v3, 0x1

    invoke-direct {v2, v1, v3}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->q1(Lkotlin/jvm/functions/Function0;)V

    return-void

    :pswitch_337
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/w1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/guild/preview/MainActivity;->k1()Ljava/util/List;

    move-result-object v10

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-nez v3, :cond_55b

    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v3

    if-eqz v3, :cond_350

    goto/16 :goto_55b

    :cond_350
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_358

    goto/16 :goto_55b

    :cond_358
    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v11

    const v3, -0x7b9756

    const/16 v4, 0x16

    invoke-virtual {v1, v3, v4}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v3

    invoke-virtual {v11, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v11, v12}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    int-to-float v3, v4

    invoke-virtual {v11, v3}, Landroid/view/View;->setElevation(F)V

    sget-object v3, Lo/a;->a:Lo/a;

    const-string v3, "dash_picker_kicker"

    const-string v4, "DASHBOARD SELECTOR"

    invoke-static {v3, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x1

    const/16 v6, 0xb

    iget v7, v1, Lstudio/guild/preview/MainActivity;->c:I

    move-object v3, v1

    move-object v4, v11

    invoke-virtual/range {v3 .. v8}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v3, "dash_picker_title"

    const-string v4, "Choose Team to Run"

    invoke-static {v3, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x14

    iget v7, v1, Lstudio/guild/preview/MainActivity;->d:I

    move-object v3, v1

    move-object v4, v11

    invoke-virtual/range {v3 .. v8}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/16 v3, 0x8

    invoke-virtual {v1, v11, v3}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v6

    if-le v6, v2, :cond_3bb

    const/16 v6, 0x104

    invoke-virtual {v1, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    :goto_3b9
    const/4 v7, -0x1

    goto :goto_3bd

    :cond_3bb
    const/4 v6, -0x2

    goto :goto_3b9

    :goto_3bd
    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Lo/p4;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3cc
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    iget v7, v1, Lstudio/guild/preview/MainActivity;->e:I

    iget v8, v1, Lstudio/guild/preview/MainActivity;->a:I

    if-eqz v6, :cond_50e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    invoke-static {v6}, Lstudio/guild/preview/MainActivity;->i1(Lorg/json/JSONObject;)I

    move-result v10

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "Team "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v12, "name"

    invoke-virtual {v6, v12, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v12, "id"

    invoke-virtual {v6, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v12

    const-string v13, "region"

    const-string v14, "IND"

    invoke-virtual {v6, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "status"

    const-string v15, "IDLE"

    invoke-virtual {v6, v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "matches_started"

    invoke-virtual {v6, v15, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v15

    const-string v2, "matches_completed"

    invoke-virtual {v6, v2, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iget v6, v1, Lstudio/guild/preview/MainActivity;->D:I

    move-object/from16 v16, v5

    if-ne v12, v6, :cond_420

    const/16 v5, 0x10

    const/4 v6, 0x1

    goto :goto_423

    :cond_420
    move v6, v9

    const/16 v5, 0x10

    :goto_423
    invoke-static {v1, v9, v5}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v6, :cond_42c

    const v8, -0xc4d2b3

    :cond_42c
    const/16 v5, 0xe

    invoke-virtual {v1, v8, v5}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    const/4 v9, 0x1

    invoke-virtual {v1, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    iget v9, v1, Lstudio/guild/preview/MainActivity;->c:I

    move/from16 v17, v9

    if-eqz v6, :cond_43e

    goto :goto_441

    :cond_43e
    const v9, -0xaebda2

    :goto_441
    invoke-virtual {v8, v5, v9}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v5, 0xe

    invoke-virtual {v1, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    move-object/from16 v18, v11

    const/16 v9, 0xb

    invoke-virtual {v1, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    move-object/from16 v19, v4

    invoke-virtual {v1, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v1, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v0, v8, v11, v4, v5}, Landroid/view/View;->setPadding(IIII)V

    new-instance v4, Lo/r3;

    invoke-direct {v4, v3, v1, v12}, Lo/r3;-><init>(Lo/p4;Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "  \u00b7  "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget v8, v1, Lstudio/guild/preview/MainActivity;->d:I

    if-eqz v6, :cond_489

    move/from16 v9, v17

    goto :goto_48a

    :cond_489
    move v9, v8

    :goto_48a
    const/16 v6, 0xf

    const/4 v10, 0x1

    invoke-virtual {v1, v5, v6, v9, v10}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v5, Lo/a;->a:Lo/a;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v5, v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v5, "dash_picker_sub"

    invoke-static {v5, v2}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    const/16 v6, 0xc

    invoke-virtual {v1, v2, v6, v7, v5}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v5, 0x8

    invoke-virtual {v1, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, v4, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v14}, Lo/a1;->d(Ljava/lang/Object;)V

    const/4 v2, 0x1

    const/16 v4, 0xa

    invoke-virtual {v1, v14, v4, v8, v2}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-static {v14}, Lstudio/guild/preview/MainActivity;->c1(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2, v5}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    const/4 v4, 0x4

    invoke-virtual {v1, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    invoke-virtual {v1, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-virtual {v1, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v6, v2, v7, v8, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    move-object/from16 v4, v19

    invoke-virtual {v4, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v0, p0

    move-object/from16 v5, v16

    move-object/from16 v11, v18

    const/4 v2, 0x4

    const/4 v9, 0x0

    goto/16 :goto_3cc

    :cond_50e
    move-object v0, v11

    const/16 v5, 0x8

    invoke-virtual {v1, v0, v5}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    sget-object v4, Lo/a;->a:Lo/a;

    const-string v4, "btn_close"

    const-string v5, "Close"

    const/high16 v6, 0x41600000    # 14.0f

    const/4 v9, 0x0

    invoke-static {v4, v5, v2, v9, v6}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v4, 0xc

    invoke-virtual {v1, v8, v4}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const v7, -0xaebda2

    invoke-virtual {v4, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Lo/m1;

    const/16 v6, 0x8

    invoke-direct {v4, v3, v6}, Lo/m1;-><init>(Lo/p4;I)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x2a

    invoke-virtual {v1, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const/4 v7, -0x1

    invoke-direct {v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v0, v5}, Lstudio/guild/preview/MainActivity;->Y0(Landroid/widget/LinearLayout;Z)Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, v3, Lo/p4;->a:Ljava/lang/Object;

    :cond_55b
    :goto_55b
    return-void

    :pswitch_55c
    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    move-object/from16 v0, p0

    iget-object v7, v0, Lo/w1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v7}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_6ce

    invoke-virtual {v7}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_570

    goto/16 :goto_6ce

    :cond_570
    invoke-virtual {v7}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v8

    const v1, -0x859b67

    const/16 v2, 0x16

    invoke-virtual {v7, v1, v2}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x14

    invoke-virtual {v7, v8, v1}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    const/16 v1, 0xa

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    int-to-float v1, v2

    invoke-virtual {v8, v1}, Landroid/view/View;->setElevation(F)V

    invoke-static {v8}, Lstudio/guild/preview/MainActivity;->i(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v5, 0x28ffbb85

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const v4, 0x66ffbb85

    invoke-virtual {v3, v5, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Lo/b4;

    iget v9, v7, Lstudio/guild/preview/MainActivity;->c:I

    invoke-direct {v3, v7, v9}, Lo/b4;-><init>(Lstudio/guild/preview/MainActivity;I)V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v7, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v7, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const/16 v10, 0x11

    invoke-direct {v4, v5, v6, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x22

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0xa

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v2, Lo/a;->a:Lo/a;

    const-string v2, "timer_locked_kicker"

    const-string v3, "COMING SOON"

    invoke-static {v2, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    const/16 v4, 0xb

    invoke-virtual {v7, v2, v4, v9, v3}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    const v4, 0x22ffbb85

    const/16 v5, 0x63

    invoke-virtual {v7, v4, v5}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const v3, 0x55ffbb85

    invoke-virtual {v4, v5, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v3, 0xa

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const/4 v5, 0x4

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v2, v4, v6, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 v1, 0xc

    invoke-virtual {v7, v8, v1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v1, "timer_locked_title"

    const-string v2, "Auto Timer Coming Soon"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x1

    const/16 v4, 0x14

    iget v5, v7, Lstudio/guild/preview/MainActivity;->d:I

    move-object v1, v7

    move-object v2, v8

    invoke-virtual/range {v1 .. v6}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v1, "timer_locked_msg"

    const-string v2, "Auto Timer will be unlocked in the next update. We will enable it soon."

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x0

    const/16 v4, 0xe

    iget v5, v7, Lstudio/guild/preview/MainActivity;->e:I

    move-object v1, v7

    move-object v2, v8

    invoke-virtual/range {v1 .. v6}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/16 v1, 0x10

    invoke-virtual {v7, v8, v1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v1, Lo/p4;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v3, "btn_ok"

    const-string v4, "OK"

    const/high16 v5, 0x41700000    # 15.0f

    const/4 v6, 0x0

    invoke-static {v3, v4, v2, v6, v5}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget v3, v7, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/16 v5, 0x91

    const/16 v6, 0xff

    const/16 v10, 0xc6

    invoke-static {v6, v10, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    filled-new-array {v9, v5}, [I

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 v4, 0xe

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Lo/m1;

    const/16 v4, 0xb

    invoke-direct {v3, v1, v4}, Lo/m1;-><init>(Lo/p4;I)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Lo/s0;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Lo/s0;-><init>(I)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x2e

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v7, v8, v4}, Lstudio/guild/preview/MainActivity;->Y0(Landroid/widget/LinearLayout;Z)Landroid/app/AlertDialog;

    move-result-object v2

    iput-object v2, v1, Lo/p4;->a:Ljava/lang/Object;

    :cond_6ce
    :goto_6ce
    return-void

    :pswitch_6cf
    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, v0, Lo/w1;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->e1()V

    return-void

    nop

    :pswitch_data_6d8
    .packed-switch 0x0
        :pswitch_6cf
        :pswitch_55c
        :pswitch_337
        :pswitch_324
        :pswitch_31c
        :pswitch_305
        :pswitch_2fd
        :pswitch_2ec
        :pswitch_2e0
        :pswitch_2cf
        :pswitch_52
        :pswitch_3d
        :pswitch_35
        :pswitch_29
        :pswitch_1d
    .end packed-switch
.end method

###### Class o.r3 (o.r3)
.class public final synthetic Lo/r3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lstudio/guild/preview/MainActivity;

.field public final synthetic b:I

.field public final synthetic c:Lo/p4;


# direct methods
.method public synthetic constructor <init>(Lo/p4;Lstudio/guild/preview/MainActivity;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lo/r3;->a:Lstudio/guild/preview/MainActivity;

    iput p3, p0, Lo/r3;->b:I

    iput-object p1, p0, Lo/r3;->c:Lo/p4;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget-object p1, p0, Lo/r3;->a:Lstudio/guild/preview/MainActivity;

    iget v0, p0, Lo/r3;->b:I

    iget-object v1, p0, Lo/r3;->c:Lo/p4;

    sget-boolean v2, Lstudio/guild/preview/MainActivity;->z0:Z

    invoke-virtual {p1, v0}, Lstudio/guild/preview/MainActivity;->M0(I)V

    sget-object v2, Lo/n0;->a:Lo/n0;

    sput v0, Lo/n0;->l:I

    iget-object v1, v1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v1, :cond_37

    check-cast v1, Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    invoke-virtual {p1}, Lstudio/guild/preview/MainActivity;->v0()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "team_id"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "put(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Lo/t1;

    const/4 v2, 0x5

    invoke-direct {v1, p1, v2}, Lo/t1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    const-string v2, "select_team"

    invoke-virtual {p1, v2, v0, v1}, Lstudio/guild/preview/MainActivity;->q(Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    return-void

    :cond_37
    const-string p1, "dialog"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1
.end method
