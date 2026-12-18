###### Class o.r2 (o.r2)
.class public final synthetic Lo/r2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;II)V
    .registers 4

    iput p3, p0, Lo/r2;->a:I

    iput-object p1, p0, Lo/r2;->b:Lstudio/guild/preview/MainActivity;

    iput p2, p0, Lo/r2;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 29

    move-object/from16 v0, p0

    const/16 v2, 0x8

    const/4 v3, 0x1

    iget v4, v0, Lo/r2;->a:I

    packed-switch v4, :pswitch_data_430

    sget-boolean v4, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v4, v0, Lo/r2;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v5

    if-nez v5, :cond_1c

    invoke-virtual {v4}, Lstudio/guild/preview/MainActivity;->G()V

    goto/16 :goto_3e9

    :cond_1c
    invoke-static {}, Lstudio/guild/preview/MainActivity;->d()Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/4 v12, 0x0

    move v7, v12

    :goto_26
    iget v13, v0, Lo/r2;->c:I

    if-ge v7, v6, :cond_3a

    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "id"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    if-ne v9, v13, :cond_38

    :goto_36
    move-object v14, v8

    goto :goto_3c

    :cond_38
    add-int/2addr v7, v3

    goto :goto_26

    :cond_3a
    const/4 v8, 0x0

    goto :goto_36

    :goto_3c
    if-nez v14, :cond_47

    const-string v1, "Team"

    iput-object v1, v4, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    invoke-virtual {v4}, Lstudio/guild/preview/MainActivity;->B0()V

    goto/16 :goto_3e9

    :cond_47
    iput-boolean v3, v4, Lstudio/guild/preview/MainActivity;->l:Z

    invoke-virtual {v4}, Lstudio/guild/preview/MainActivity;->p0()V

    invoke-static {}, Lstudio/guild/preview/MainActivity;->c()Lorg/json/JSONObject;

    move-result-object v5

    invoke-static {v14}, Lstudio/guild/preview/MainActivity;->i1(Lorg/json/JSONObject;)I

    move-result v15

    const-string v6, "Guild"

    const-string v11, "name"

    if-eqz v5, :cond_62

    invoke-virtual {v5, v11, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_61

    goto :goto_62

    :cond_61
    move-object v6, v7

    :cond_62
    :goto_62
    const-string v7, "\u2014"

    const-string v8, "guild_id"

    if-eqz v5, :cond_70

    invoke-virtual {v5, v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_6f

    goto :goto_70

    :cond_6f
    move-object v7, v5

    :cond_70
    :goto_70
    invoke-virtual {v14, v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "IND"

    const-string v10, "region"

    invoke-virtual {v14, v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/16 v8, 0x10

    invoke-static {v4, v12, v8}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v7

    sget-object v16, Lo/a;->a:Lo/a;

    const-string v1, "btn_back_team"

    const-string v3, "Back to Team"

    invoke-static {v1, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lo/l1;

    invoke-direct {v3, v4, v2}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    invoke-virtual {v4, v1, v3}, Lstudio/guild/preview/MainActivity;->f1(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v4}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v8, -0x2

    invoke-direct {v3, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xa

    invoke-virtual {v4, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    iput v8, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v7, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v4}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v3, "team_details_title"

    invoke-static {v3, v8}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/16 v8, 0x1a

    move-object/from16 v20, v10

    iget v10, v4, Lstudio/guild/preview/MainActivity;->d:I

    const/4 v2, 0x1

    invoke-virtual {v4, v3, v8, v10, v2}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string v3, "team_guild_uid_srv"

    filled-new-array {v6, v5, v9}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3, v5}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0xe

    iget v8, v4, Lstudio/guild/preview/MainActivity;->c:I

    invoke-virtual {v4, v3, v5, v8, v2}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v2, v12, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v3, 0xa

    invoke-virtual {v4, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v1, v7, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v2, 0x73

    const/16 v3, 0x8a

    const/16 v7, 0xff

    invoke-static {v7, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    const/16 v3, 0x5f

    const/16 v5, 0xa5

    const/16 v6, 0x4b

    invoke-static {v5, v6, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    new-instance v19, Lo/d3;

    const/16 v22, 0x0

    move-object/from16 v5, v19

    move-object v6, v4

    move v7, v15

    move/from16 v24, v8

    move-object v8, v9

    move-object/from16 v25, v9

    move v9, v13

    move/from16 v27, v10

    move-object/from16 v26, v20

    move/from16 v10, v22

    invoke-direct/range {v5 .. v10}, Lo/d3;-><init>(Lstudio/guild/preview/MainActivity;ILjava/lang/String;II)V

    iget v8, v4, Lstudio/guild/preview/MainActivity;->b:I

    const/16 v10, 0x26

    const v6, 0x7f020002

    move-object v5, v4

    move v7, v2

    move v9, v3

    move-object v2, v11

    move-object/from16 v11, v19

    invoke-virtual/range {v5 .. v11}, Lstudio/guild/preview/MainActivity;->S(IIIIILkotlin/jvm/functions/Function0;)Landroid/widget/FrameLayout;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v4}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v4}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v3, 0xa

    invoke-virtual {v4, v1, v3}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    invoke-virtual {v4}, Lstudio/guild/preview/MainActivity;->r()Landroid/widget/LinearLayout;

    move-result-object v1

    const v3, -0x7d995a

    const/16 v5, 0x14

    invoke-virtual {v4, v3, v5}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x10

    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v10, "status"

    const-string v9, "IDLE"

    invoke-virtual {v14, v10, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v8, "optString(...)"

    invoke-static {v8, v5}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const/16 v6, 0xb

    move/from16 v7, v27

    const/4 v11, 0x1

    invoke-virtual {v4, v5, v6, v7, v11}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    const v6, -0xaebda2

    const/16 v7, 0x8

    invoke-virtual {v4, v6, v7}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v6, 0xa

    invoke-virtual {v4, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    const/4 v11, 0x4

    invoke-virtual {v4, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v4, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v4, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v5, v7, v12, v6, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v7, v4, Lstudio/guild/preview/MainActivity;->p:Ljava/util/LinkedHashMap;

    invoke-interface {v7, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 v3, 0x8

    invoke-virtual {v4, v1, v3}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v3, "matches_started"

    const/4 v5, 0x0

    invoke-virtual {v14, v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v6, "matches_completed"

    invoke-virtual {v14, v6, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v7, "groups_created"

    invoke-virtual {v14, v7, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v3, v6, v5}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "team_stats_line"

    invoke-static {v5, v3}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0xd

    move/from16 v6, v24

    const/4 v7, 0x1

    invoke-virtual {v4, v3, v5, v6, v7}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v6, v4, Lstudio/guild/preview/MainActivity;->q:Ljava/util/LinkedHashMap;

    invoke-interface {v6, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string v3, "uptime_sec"

    const/4 v5, 0x0

    invoke-virtual {v14, v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    div-int/lit16 v5, v3, 0xe10

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    div-int/lit8 v6, v3, 0x3c

    rem-int/lit8 v6, v6, 0x3c

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    rem-int/lit8 v3, v3, 0x3c

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v5, v6, v3}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v5, 0x3

    invoke-static {v3, v5}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%02d:%02d:%02d"

    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "fail_count"

    const/4 v6, 0x0

    invoke-virtual {v14, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5, v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "team_fail_up"

    invoke-static {v5, v3}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/16 v11, 0xc

    iget v12, v4, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v4, v3, v11, v12, v6}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v4, v1, v11}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, v4}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v7, "btn_play"

    const-string v11, "Play"

    move-object/from16 v19, v8

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {v7, v11, v5, v6, v8}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    iget v6, v4, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v11, 0xc

    invoke-virtual {v4, v11}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v8, Lo/v1;

    const/4 v11, 0x1

    invoke-direct {v8, v4, v13, v11}, Lo/v1;-><init>(Lstudio/guild/preview/MainActivity;II)V

    invoke-virtual {v5, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, v4}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v11, "btn_stop"

    move-object/from16 v21, v9

    const-string v9, "Stop"

    move-object/from16 v22, v10

    const/high16 v0, 0x41600000    # 14.0f

    const/4 v10, 0x0

    invoke-static {v11, v9, v8, v10, v0}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    const/16 v0, 0x82

    const/16 v9, 0xff

    invoke-static {v9, v0, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v0, 0xc

    invoke-virtual {v4, v6, v0}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    const/4 v0, 0x1

    invoke-virtual {v4, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    const/16 v0, 0xb9

    const/16 v9, 0x55

    invoke-static {v0, v9, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v6, v7, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v8, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Lo/w1;

    const/4 v6, 0x6

    invoke-direct {v0, v4, v13, v6}, Lo/w1;-><init>(Lstudio/guild/preview/MainActivity;II)V

    invoke-virtual {v8, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v6, v4, Lstudio/guild/preview/MainActivity;->s:Ljava/util/LinkedHashMap;

    invoke-interface {v6, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v6, v4, Lstudio/guild/preview/MainActivity;->t:Ljava/util/LinkedHashMap;

    invoke-interface {v6, v0, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v6, 0x2c

    invoke-virtual {v4, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    const/4 v9, -0x1

    invoke-direct {v0, v9, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v4, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-direct {v0, v9, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v8, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v4, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-direct {v0, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v4}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v6

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "team_accounts_hdr"

    invoke-static {v1, v0}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const/4 v10, 0x1

    const/16 v8, 0x12

    iget v9, v4, Lstudio/guild/preview/MainActivity;->d:I

    move-object v5, v4

    move-object/from16 v0, v19

    move-object/from16 v1, v21

    move-object/from16 v3, v22

    invoke-virtual/range {v5 .. v10}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    const-string v5, "members"

    invoke-virtual {v14, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    if-nez v5, :cond_327

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    :cond_327
    move-object v14, v5

    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v15

    const/4 v5, 0x0

    :goto_32d
    if-ge v5, v15, :cond_3dd

    invoke-virtual {v14, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    invoke-virtual {v4}, Lstudio/guild/preview/MainActivity;->r()Landroid/widget/LinearLayout;

    move-result-object v9

    const v6, -0x88a266

    const/16 v8, 0x10

    invoke-virtual {v4, v6, v8}, Lstudio/guild/preview/MainActivity;->I0(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v6

    invoke-virtual {v9, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v16, 0x1

    add-int/lit8 v7, v5, 0x1

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Guest "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const/16 v17, 0x1

    const/16 v18, 0x11

    iget v5, v4, Lstudio/guild/preview/MainActivity;->d:I

    move/from16 v19, v5

    move-object v5, v4

    move-object/from16 v20, v6

    move-object v6, v9

    move/from16 v21, v7

    move-object/from16 v7, v20

    move/from16 v20, v8

    move/from16 v8, v18

    move-object/from16 v18, v9

    move/from16 v9, v19

    move-object/from16 v19, v0

    move-object v0, v10

    move/from16 v10, v17

    invoke-virtual/range {v5 .. v10}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    sget-object v5, Lo/a;->a:Lo/a;

    const-string v5, "uid"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v9, v25

    move-object/from16 v10, v26

    invoke-virtual {v0, v10, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "team_uid_srv"

    invoke-static {v6, v5}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const/16 v17, 0x0

    const/16 v8, 0xd

    iget v6, v4, Lstudio/guild/preview/MainActivity;->c:I

    move-object v5, v4

    move/from16 v22, v6

    move-object/from16 v6, v18

    move-object/from16 v23, v9

    move/from16 v9, v22

    move-object/from16 v22, v10

    move/from16 v10, v17

    invoke-virtual/range {v5 .. v10}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "matches"

    const/4 v7, 0x0

    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v5, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v5, "team_acc_status"

    invoke-static {v5, v0}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/16 v5, 0xc

    invoke-virtual {v4, v0, v5, v12, v7}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v6, v18

    invoke-virtual {v6, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move-object/from16 v0, v19

    move/from16 v5, v21

    move-object/from16 v26, v22

    move-object/from16 v25, v23

    goto/16 :goto_32d

    :cond_3dd
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, v4, Lstudio/guild/preview/MainActivity;->r:Ljava/util/LinkedHashMap;

    invoke-interface {v1, v0, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v4}, Lstudio/guild/preview/MainActivity;->o1()V

    :goto_3e9
    sget-object v0, Lo/q6;->c:Lo/q6;

    return-object v0

    :pswitch_3ec
    iget-object v1, v0, Lo/r2;->b:Lstudio/guild/preview/MainActivity;

    iget v2, v0, Lo/r2;->c:I

    sget-boolean v3, Lstudio/guild/preview/MainActivity;->z0:Z

    invoke-virtual {v1, v2}, Lstudio/guild/preview/MainActivity;->M0(I)V

    sget-object v3, Lo/n0;->a:Lo/n0;

    sput v2, Lo/n0;->l:I

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "mc_timer_tid"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "mc_timer_start_ms"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-interface {v3, v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->C()V

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "getApplicationContext(...)"

    invoke-static {v4, v3}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v4, Lo/t1;

    const/4 v5, 0x6

    invoke-direct {v4, v1, v5}, Lo/t1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-static {v3, v2, v4}, Lo/n0;->h(Landroid/content/Context;ILkotlin/jvm/functions/Function1;)V

    invoke-virtual {v1}, Lstudio/guild/preview/MainActivity;->o1()V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    nop

    :pswitch_data_430
    .packed-switch 0x0
        :pswitch_3ec
    .end packed-switch
.end method
