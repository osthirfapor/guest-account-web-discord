###### Class o.i2 (o.i2)
.class public final synthetic Lo/i2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Lo/p4;

.field public final synthetic e:Ljava/lang/String;

.field public final synthetic f:Landroid/widget/TextView;

.field public final synthetic g:Ljava/lang/String;

.field public final synthetic h:Landroid/widget/TextView;

.field public final synthetic i:Z

.field public final synthetic j:Lo/p4;

.field public final synthetic k:Ljava/util/LinkedHashSet;

.field public final synthetic l:Ljava/io/Serializable;

.field public final synthetic m:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/util/ArrayList;Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Lo/d4;Lo/p4;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;ZLo/p4;Ljava/util/LinkedHashSet;)V
    .registers 14

    .line 1
    const/4 v0, 0x1

    iput v0, p0, Lo/i2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/i2;->l:Ljava/io/Serializable;

    iput-object p2, p0, Lo/i2;->b:Lstudio/guild/preview/MainActivity;

    iput-object p3, p0, Lo/i2;->c:Ljava/lang/Object;

    iput-object p4, p0, Lo/i2;->m:Ljava/lang/Object;

    iput-object p5, p0, Lo/i2;->d:Lo/p4;

    iput-object p6, p0, Lo/i2;->e:Ljava/lang/String;

    iput-object p7, p0, Lo/i2;->f:Landroid/widget/TextView;

    iput-object p8, p0, Lo/i2;->g:Ljava/lang/String;

    iput-object p9, p0, Lo/i2;->h:Landroid/widget/TextView;

    iput-boolean p10, p0, Lo/i2;->i:Z

    iput-object p11, p0, Lo/i2;->j:Lo/p4;

    iput-object p12, p0, Lo/i2;->k:Ljava/util/LinkedHashSet;

    return-void
.end method

.method public synthetic constructor <init>(Lo/p4;Ljava/lang/String;Lstudio/guild/preview/MainActivity;ZLandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Lo/p4;Landroid/widget/EditText;Ljava/util/LinkedHashSet;)V
    .registers 14

    .line 2
    const/4 v0, 0x0

    iput v0, p0, Lo/i2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/i2;->d:Lo/p4;

    iput-object p2, p0, Lo/i2;->e:Ljava/lang/String;

    iput-object p3, p0, Lo/i2;->b:Lstudio/guild/preview/MainActivity;

    iput-boolean p4, p0, Lo/i2;->i:Z

    iput-object p5, p0, Lo/i2;->f:Landroid/widget/TextView;

    iput-object p6, p0, Lo/i2;->h:Landroid/widget/TextView;

    iput-object p7, p0, Lo/i2;->c:Ljava/lang/Object;

    iput-object p8, p0, Lo/i2;->g:Ljava/lang/String;

    iput-object p9, p0, Lo/i2;->l:Ljava/io/Serializable;

    iput-object p10, p0, Lo/i2;->j:Lo/p4;

    iput-object p11, p0, Lo/i2;->m:Ljava/lang/Object;

    iput-object p12, p0, Lo/i2;->k:Ljava/util/LinkedHashSet;

    return-void
.end method

.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;ZLjava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Lo/p4;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;Lo/p4;Ljava/util/LinkedHashSet;)V
    .registers 14

    .line 3
    const/4 v0, 0x2

    iput v0, p0, Lo/i2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/i2;->b:Lstudio/guild/preview/MainActivity;

    iput-boolean p2, p0, Lo/i2;->i:Z

    iput-object p3, p0, Lo/i2;->e:Ljava/lang/String;

    iput-object p4, p0, Lo/i2;->g:Ljava/lang/String;

    iput-object p5, p0, Lo/i2;->c:Ljava/lang/Object;

    iput-object p6, p0, Lo/i2;->d:Lo/p4;

    iput-object p7, p0, Lo/i2;->l:Ljava/io/Serializable;

    iput-object p8, p0, Lo/i2;->f:Landroid/widget/TextView;

    iput-object p9, p0, Lo/i2;->m:Ljava/lang/Object;

    iput-object p10, p0, Lo/i2;->h:Landroid/widget/TextView;

    iput-object p11, p0, Lo/i2;->j:Lo/p4;

    iput-object p12, p0, Lo/i2;->k:Ljava/util/LinkedHashSet;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 26

    move-object/from16 v0, p0

    const/4 v1, 0x0

    const/16 v2, 0xc

    const/4 v3, 0x0

    iget v4, v0, Lo/i2;->a:I

    packed-switch v4, :pswitch_data_374

    sget-boolean v4, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v4, v0, Lo/i2;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v5

    if-nez v5, :cond_1d

    invoke-virtual {v4}, Lstudio/guild/preview/MainActivity;->G()V

    goto/16 :goto_13d

    :cond_1d
    iget-boolean v15, v0, Lo/i2;->i:Z

    iget-object v14, v0, Lo/i2;->e:Ljava/lang/String;

    if-eqz v15, :cond_30

    invoke-static {v14}, Lo/a1;->d(Ljava/lang/Object;)V

    iget-object v1, v0, Lo/i2;->g:Ljava/lang/String;

    invoke-static {v1}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-virtual {v4, v14, v1}, Lstudio/guild/preview/MainActivity;->S0(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_13d

    :cond_30
    invoke-virtual {v4}, Lstudio/guild/preview/MainActivity;->x()I

    move-result v5

    if-lez v5, :cond_56

    invoke-static {v5}, Lstudio/guild/preview/MainActivity;->E(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Wait "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " before creating another team"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto/16 :goto_13d

    :cond_56
    iget-object v5, v0, Lo/i2;->c:Ljava/lang/Object;

    move-object/from16 v16, v5

    check-cast v16, Ljava/util/ArrayList;

    iget-object v13, v0, Lo/i2;->d:Lo/p4;

    iget-object v5, v0, Lo/i2;->l:Ljava/io/Serializable;

    move-object/from16 v17, v5

    check-cast v17, Ljava/lang/String;

    iget-object v12, v0, Lo/i2;->f:Landroid/widget/TextView;

    iget-object v11, v0, Lo/i2;->h:Landroid/widget/TextView;

    iget-object v10, v0, Lo/i2;->j:Lo/p4;

    iget-object v9, v0, Lo/i2;->k:Ljava/util/LinkedHashSet;

    iget-object v5, v0, Lo/i2;->m:Ljava/lang/Object;

    move-object/from16 v18, v5

    check-cast v18, Ljava/lang/String;

    move-object/from16 v5, v16

    move-object v6, v13

    move-object/from16 v7, v17

    move-object v8, v12

    move-object/from16 v19, v9

    move-object/from16 v9, v18

    move-object/from16 v20, v10

    move-object v10, v11

    move-object/from16 v21, v11

    move-object v11, v4

    move-object/from16 v22, v12

    move v12, v15

    move-object/from16 v23, v13

    move-object/from16 v13, v20

    move-object/from16 v24, v14

    move-object/from16 v14, v19

    invoke-static/range {v5 .. v14}, Lstudio/guild/preview/MainActivity;->j0(Ljava/util/List;Lo/p4;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;Lstudio/guild/preview/MainActivity;ZLo/p4;Ljava/util/Set;)Z

    move-result v5

    if-nez v5, :cond_95

    goto/16 :goto_13d

    :cond_95
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual/range {v16 .. v16}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_9e
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_df

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lo/j4;

    iget-object v8, v7, Lo/j4;->a:Ljava/lang/Object;

    check-cast v8, Landroid/widget/EditText;

    iget-object v7, v7, Lo/j4;->b:Ljava/lang/Object;

    check-cast v7, Landroid/widget/EditText;

    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v8}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v10, "uid"

    invoke-virtual {v9, v10, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v7}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v9, "password"

    invoke-virtual {v8, v9, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_9e

    :cond_df
    sget-boolean v6, Lstudio/guild/preview/BotForegroundService;->j:Z

    sget-object v6, Lo/a;->a:Lo/a;

    const-string v6, "imp_verifying_bg"

    const-string v7, "Verifying accounts in background..."

    invoke-static {v6, v7}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6, v1, v2}, Lo/q6;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v1, "imp_checking_toast"

    filled-new-array/range {v24 .. v24}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "guild_id"

    move-object/from16 v3, v24

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "region"

    move-object/from16 v9, v23

    iget-object v6, v9, Lo/p4;->a:Ljava/lang/Object;

    invoke-virtual {v1, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "records"

    invoke-virtual {v1, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "put(...)"

    invoke-static {v2, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v2, Lo/c3;

    move-object v5, v2

    move-object v6, v4

    move-object v7, v3

    move-object/from16 v8, v16

    move-object/from16 v10, v17

    move-object/from16 v11, v22

    move-object/from16 v12, v18

    move-object/from16 v13, v21

    move v14, v15

    move-object/from16 v15, v20

    move-object/from16 v16, v19

    invoke-direct/range {v5 .. v16}, Lo/c3;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/util/ArrayList;Lo/p4;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;ZLo/p4;Ljava/util/LinkedHashSet;)V

    const-string v3, "create_team_manual"

    invoke-virtual {v4, v3, v1, v2}, Lstudio/guild/preview/MainActivity;->q(Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    :goto_13d
    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_140
    iget-object v1, v0, Lo/i2;->l:Ljava/io/Serializable;

    move-object v2, v1

    check-cast v2, Ljava/util/ArrayList;

    iget-object v1, v0, Lo/i2;->c:Ljava/lang/Object;

    move-object v4, v1

    check-cast v4, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lo/i2;->m:Ljava/lang/Object;

    move-object v5, v1

    check-cast v5, Lo/d4;

    iget-object v6, v0, Lo/i2;->d:Lo/p4;

    iget-object v7, v0, Lo/i2;->e:Ljava/lang/String;

    iget-object v8, v0, Lo/i2;->f:Landroid/widget/TextView;

    iget-object v10, v0, Lo/i2;->h:Landroid/widget/TextView;

    iget-object v12, v0, Lo/i2;->j:Lo/p4;

    iget-object v13, v0, Lo/i2;->k:Ljava/util/LinkedHashSet;

    iget-object v3, v0, Lo/i2;->b:Lstudio/guild/preview/MainActivity;

    iget-object v9, v0, Lo/i2;->g:Ljava/lang/String;

    iget-boolean v11, v0, Lo/i2;->i:Z

    invoke-static/range {v2 .. v13}, Lstudio/guild/preview/MainActivity;->h0(Ljava/util/ArrayList;Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Lo/d4;Lo/p4;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;ZLo/p4;Ljava/util/LinkedHashSet;)V

    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1

    :pswitch_167
    iget-object v4, v0, Lo/i2;->m:Ljava/lang/Object;

    check-cast v4, Landroid/widget/EditText;

    iget-object v5, v0, Lo/i2;->k:Ljava/util/LinkedHashSet;

    invoke-static {v4, v5}, Lstudio/guild/preview/MainActivity;->i0(Landroid/widget/EditText;Ljava/util/LinkedHashSet;)Lo/p6;

    move-result-object v4

    iget-object v5, v4, Lo/p6;->a:Ljava/io/Serializable;

    check-cast v5, Ljava/util/List;

    iget-object v6, v0, Lo/i2;->d:Lo/p4;

    iget-object v7, v6, Lo/p4;->a:Ljava/lang/Object;

    iget-object v8, v0, Lo/i2;->e:Ljava/lang/String;

    invoke-static {v7, v8}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    iget-object v9, v0, Lo/i2;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v9}, Lstudio/guild/preview/MainActivity;->x()I

    move-result v10

    const/16 v11, 0xeb

    const/16 v12, 0xaf

    const/16 v13, 0x78

    invoke-static {v13, v11, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v11

    const/16 v12, 0xff

    const/16 v13, 0xc3

    const/16 v14, 0x6e

    invoke-static {v12, v13, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v13

    const/16 v14, 0x82

    invoke-static {v12, v14, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v12

    iget-object v14, v0, Lo/i2;->f:Landroid/widget/TextView;

    iget-object v15, v0, Lo/i2;->h:Landroid/widget/TextView;

    iget-object v3, v0, Lo/i2;->c:Ljava/lang/Object;

    check-cast v3, Landroid/widget/LinearLayout;

    iget-boolean v1, v0, Lo/i2;->i:Z

    iget v2, v9, Lstudio/guild/preview/MainActivity;->a:I

    move/from16 v20, v11

    iget v11, v9, Lstudio/guild/preview/MainActivity;->e:I

    if-eqz v1, :cond_1dc

    invoke-virtual {v14, v12}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "guild_invalid_locked_btn"

    const-string v4, "Invalid Guild ID \u2014 Fix Required"

    invoke-static {v1, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v15, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v1, "Change or delete the invalid Guild ID first."

    invoke-virtual {v15, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0xc

    invoke-virtual {v9, v2, v1}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v9, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v1, v2, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_2f7

    :cond_1dc
    if-nez v7, :cond_217

    invoke-virtual {v14, v13}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v1, Lo/a;->a:Lo/a;

    iget-object v1, v6, Lo/p4;->a:Ljava/lang/Object;

    filled-new-array {v1, v8}, [Ljava/lang/Object;

    move-result-object v1

    const-string v4, "imp_paste_mismatch"

    invoke-static {v4, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v15, v11}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v1, v0, Lo/i2;->g:Ljava/lang/String;

    filled-new-array {v8, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v4, "imp_paste_switch_srv"

    invoke-static {v4, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0xc

    invoke-virtual {v9, v2, v1}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v9, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v1, v2, v13}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_2f7

    :cond_217
    if-lez v10, :cond_244

    invoke-virtual {v14, v13}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {v10}, Lstudio/guild/preview/MainActivity;->E(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "Cooldown: Wait "

    invoke-virtual {v4, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v15, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v1, "Team creation is locked for 5 minutes after creating a team."

    invoke-virtual {v15, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0xc

    invoke-virtual {v9, v2, v1}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v9, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v1, v2, v13}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_2f7

    :cond_244
    iget-object v1, v4, Lo/p6;->b:Ljava/lang/String;

    if-eqz v1, :cond_271

    invoke-virtual {v14, v12}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v4, Lo/a;->a:Lo/a;

    const-string v4, "imp_paste_bad_fmt"

    const-string v5, "Invalid format detected"

    invoke-static {v4, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v15, v12}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v15, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0xc

    invoke-virtual {v9, v2, v1}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v9, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v1, v2, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_2f7

    :cond_271
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2aa

    invoke-virtual {v14, v11}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "imp_paste_wait_short"

    const-string v4, "Waiting for accounts... (4, 8, 12, 16...)"

    invoke-static {v1, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v15, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v1, "imp_paste_fmt_hint"

    const-string v4, "Format: UID:PASSWORD \u2014 tap Paste from Clipboard or type above."

    invoke-static {v1, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0xc

    invoke-virtual {v9, v2, v1}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v9, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    const v4, -0xa5b395

    invoke-virtual {v1, v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2f7

    :cond_2aa
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v1

    rem-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_2f9

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v1

    rem-int/lit8 v1, v1, 0x4

    rsub-int/lit8 v1, v1, 0x4

    invoke-virtual {v14, v13}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v4, Lo/a;->a:Lo/a;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v4, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v4, "imp_paste_add_more"

    invoke-static {v4, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v15, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v1, "imp_paste_multiples"

    const-string v4, "Accounts must be in multiples of 4 (4, 8, 12, 16...)."

    invoke-static {v1, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0xc

    invoke-virtual {v9, v2, v1}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v9, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v1, v2, v13}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_2f7
    const/4 v3, 0x0

    goto :goto_347

    :cond_2f9
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v1

    div-int/lit8 v1, v1, 0x4

    move/from16 v4, v20

    invoke-virtual {v14, v4}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v7, Lo/a;->a:Lo/a;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v5, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v5, "imp_paste_verified"

    invoke-static {v5, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v15, v11}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v1, v6, Lo/p4;->a:Ljava/lang/Object;

    iget-object v5, v0, Lo/i2;->l:Ljava/io/Serializable;

    check-cast v5, Ljava/lang/String;

    filled-new-array {v1, v5}, [Ljava/lang/Object;

    move-result-object v1

    const-string v5, "imp_paste_tap_create"

    invoke-static {v5, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0xc

    invoke-virtual {v9, v2, v1}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v9, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v1, v5, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    move v3, v2

    :goto_347
    iget-object v1, v0, Lo/i2;->j:Lo/p4;

    iget-object v2, v1, Lo/p4;->a:Ljava/lang/Object;

    const-string v4, "pasteCreateBtn"

    if-eqz v2, :cond_36f

    check-cast v2, Landroid/widget/Button;

    invoke-virtual {v2, v3}, Landroid/view/View;->setEnabled(Z)V

    iget-object v1, v1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v1, :cond_36a

    check-cast v1, Landroid/widget/Button;

    if-eqz v3, :cond_35f

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_362

    :cond_35f
    const v2, 0x3ecccccd    # 0.4f

    :goto_362
    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :cond_36a
    invoke-static {v4}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 v1, 0x0

    throw v1

    :cond_36f
    const/4 v1, 0x0

    invoke-static {v4}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :pswitch_data_374
    .packed-switch 0x0
        :pswitch_167
        :pswitch_140
    .end packed-switch
.end method

###### Class o.c3 (o.c3)
.class public final synthetic Lo/c3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic a:Lstudio/guild/preview/MainActivity;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/util/ArrayList;

.field public final synthetic d:Lo/p4;

.field public final synthetic e:Ljava/lang/String;

.field public final synthetic f:Landroid/widget/TextView;

.field public final synthetic g:Ljava/lang/String;

.field public final synthetic h:Landroid/widget/TextView;

.field public final synthetic i:Z

.field public final synthetic j:Lo/p4;

.field public final synthetic k:Ljava/util/LinkedHashSet;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/util/ArrayList;Lo/p4;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;ZLo/p4;Ljava/util/LinkedHashSet;)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/c3;->a:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/c3;->b:Ljava/lang/String;

    iput-object p3, p0, Lo/c3;->c:Ljava/util/ArrayList;

    iput-object p4, p0, Lo/c3;->d:Lo/p4;

    iput-object p5, p0, Lo/c3;->e:Ljava/lang/String;

    iput-object p6, p0, Lo/c3;->f:Landroid/widget/TextView;

    iput-object p7, p0, Lo/c3;->g:Ljava/lang/String;

    iput-object p8, p0, Lo/c3;->h:Landroid/widget/TextView;

    iput-boolean p9, p0, Lo/c3;->i:Z

    iput-object p10, p0, Lo/c3;->j:Lo/p4;

    iput-object p11, p0, Lo/c3;->k:Ljava/util/LinkedHashSet;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 22

    move-object/from16 v0, p0

    iget-object v11, v0, Lo/c3;->a:Lstudio/guild/preview/MainActivity;

    iget-object v1, v0, Lo/c3;->b:Ljava/lang/String;

    iget-object v2, v0, Lo/c3;->c:Ljava/util/ArrayList;

    iget-object v3, v0, Lo/c3;->d:Lo/p4;

    iget-object v4, v0, Lo/c3;->e:Ljava/lang/String;

    iget-object v5, v0, Lo/c3;->f:Landroid/widget/TextView;

    iget-object v6, v0, Lo/c3;->g:Ljava/lang/String;

    iget-object v7, v0, Lo/c3;->h:Landroid/widget/TextView;

    iget-boolean v8, v0, Lo/c3;->i:Z

    iget-object v9, v0, Lo/c3;->j:Lo/p4;

    iget-object v10, v0, Lo/c3;->k:Ljava/util/LinkedHashSet;

    move-object/from16 v12, p1

    check-cast v12, Lorg/json/JSONObject;

    sget-boolean v13, Lstudio/guild/preview/MainActivity;->z0:Z

    const-string v13, "res"

    invoke-static {v13, v12}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v13, "ok"

    const/4 v14, 0x0

    invoke-virtual {v12, v13, v14}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v13

    if-eqz v13, :cond_35

    const-string v1, "Team"

    iput-object v1, v11, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    invoke-virtual {v11}, Lstudio/guild/preview/MainActivity;->B0()V

    goto/16 :goto_b7

    :cond_35
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v13, Lo/n0;->a:Lo/n0;

    sget-object v13, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v15, "running_team_id"

    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_4d

    sget v13, Lo/n0;->i:I

    if-gtz v13, :cond_4d

    sget-boolean v13, Lstudio/guild/preview/BotForegroundService;->j:Z

    invoke-static {v11}, Lo/q6;->b(Landroid/content/Context;)V

    :cond_4d
    const-string v13, "invalid_guild"

    invoke-virtual {v12, v13, v14}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v13

    const-string v15, "error"

    if-eqz v13, :cond_69

    invoke-static {v1}, Lo/a1;->d(Ljava/lang/Object;)V

    const-string v2, ""

    invoke-virtual {v12, v15, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "optString(...)"

    invoke-static {v3, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v11, v1, v2}, Lstudio/guild/preview/MainActivity;->S0(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b7

    :cond_69
    const-string v1, "cooldown_sec"

    invoke-virtual {v12, v1, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    if-lez v13, :cond_9f

    invoke-virtual {v12, v1, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    move-object v13, v15

    int-to-long v14, v1

    const-wide/16 v18, 0x3e8

    mul-long v14, v14, v18

    add-long v14, v14, v16

    iput-wide v14, v11, Lstudio/guild/preview/MainActivity;->U:J

    invoke-virtual {v11}, Lstudio/guild/preview/MainActivity;->m1()V

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v11

    invoke-static/range {v1 .. v10}, Lstudio/guild/preview/MainActivity;->j0(Ljava/util/List;Lo/p4;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;Lstudio/guild/preview/MainActivity;ZLo/p4;Ljava/util/Set;)Z

    const-string v1, "Wait for cooldown"

    invoke-virtual {v12, v13, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v11, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto :goto_b7

    :cond_9f
    move-object v13, v15

    invoke-virtual {v11, v12}, Lstudio/guild/preview/MainActivity;->Q(Lorg/json/JSONObject;)Z

    move-result v1

    if-nez v1, :cond_b7

    const-string v1, "Error"

    invoke-virtual {v12, v13, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v11, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    invoke-virtual {v11, v2}, Lstudio/guild/preview/MainActivity;->R0(Z)V

    :cond_b7
    :goto_b7
    sget-object v1, Lo/q6;->c:Lo/q6;

    return-object v1
.end method
