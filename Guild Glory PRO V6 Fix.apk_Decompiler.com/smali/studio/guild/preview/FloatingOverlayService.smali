###### Class studio.guild.preview.FloatingOverlayService (studio.guild.preview.FloatingOverlayService)
.class public final Lstudio/guild/preview/FloatingOverlayService;
.super Landroid/app/Service;
.source "SourceFile"


# static fields
.field public static volatile x:Z


# instance fields
.field public a:Landroid/view/WindowManager;

.field public b:Landroid/widget/LinearLayout;

.field public c:Landroid/widget/FrameLayout;

.field public d:Landroid/view/WindowManager$LayoutParams;

.field public e:Landroid/view/WindowManager$LayoutParams;

.field public f:Landroid/view/View;

.field public g:Landroid/widget/TextView;

.field public h:Landroid/widget/TextView;

.field public i:Landroid/widget/TextView;

.field public j:Landroid/widget/TextView;

.field public k:Landroid/widget/TextView;

.field public l:Landroid/widget/TextView;

.field public m:Landroid/widget/Button;

.field public volatile n:Z

.field public final o:Landroid/os/Handler;

.field public final p:Lo/j;

.field public final q:I

.field public final r:I

.field public final s:I

.field public final t:I

.field public final u:I

.field public final v:I

.field public final w:I


# direct methods
.method public constructor <init>()V
    .registers 6

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lstudio/guild/preview/FloatingOverlayService;->o:Landroid/os/Handler;

    new-instance v0, Lo/j;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lo/j;-><init>(Landroid/content/ContextWrapper;I)V

    iput-object v0, p0, Lstudio/guild/preview/FloatingOverlayService;->p:Lo/j;

    const/16 v0, 0xff

    const/16 v1, 0xbb

    const/16 v2, 0x85

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    iput v1, p0, Lstudio/guild/preview/FloatingOverlayService;->q:I

    const/16 v1, 0xf3

    const/16 v2, 0xfd

    const/16 v3, 0xf5

    invoke-static {v2, v3, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    iput v1, p0, Lstudio/guild/preview/FloatingOverlayService;->r:I

    const/16 v1, 0xc6

    const/16 v2, 0xb4

    const/16 v3, 0xd0

    invoke-static {v1, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    iput v2, p0, Lstudio/guild/preview/FloatingOverlayService;->s:I

    const/16 v2, 0x9a

    const/16 v3, 0x34

    const/16 v4, 0xe3

    invoke-static {v3, v4, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    iput v2, p0, Lstudio/guild/preview/FloatingOverlayService;->t:I

    const/16 v2, 0x38

    const/16 v3, 0xd9

    invoke-static {v2, v3, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    iput v2, p0, Lstudio/guild/preview/FloatingOverlayService;->u:I

    const/16 v2, 0x5f

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    iput v1, p0, Lstudio/guild/preview/FloatingOverlayService;->v:I

    const/16 v1, 0xd4

    const/16 v2, 0xa8

    invoke-static {v1, v2, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    iput v0, p0, Lstudio/guild/preview/FloatingOverlayService;->w:I

    return-void
.end method

.method public static final b(Lstudio/guild/preview/FloatingOverlayService;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IZ)Landroid/widget/TextView;
    .registers 11

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v3

    invoke-virtual {p0, v2}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, v1, v2}, Landroid/view/View;->setPadding(IIII)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41280000    # 10.5f

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextSize(F)V

    iget p2, p0, Lstudio/guild/preview/FloatingOverlayService;->s:I

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p2, 0x1

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p3, 0x41300000    # 11.0f

    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v3, p4}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object p3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    const p3, 0x800005

    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setGravity(I)V

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p4, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p3, v1, p4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v1, 0x6

    invoke-virtual {p0, v1}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, v2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, p4, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p3, v1, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p5, :cond_87

    new-instance p3, Landroid/view/View;

    invoke-direct {p3, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const p0, 0x1effffff

    invoke-virtual {p3, p0}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p3, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_87
    return-object v3
.end method

.method public static final c(Lstudio/guild/preview/FloatingOverlayService;Ljava/lang/String;)Landroid/widget/Button;
    .registers 5

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/high16 v1, 0x41280000    # 10.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget v1, p0, Lstudio/guild/preview/FloatingOverlayService;->r:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMinWidth(I)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setMinimumWidth(I)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setMinimumHeight(I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    const/4 v1, 0x6

    invoke-virtual {p0, v1}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v2

    invoke-virtual {p0, v1}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result p0

    invoke-virtual {v0, v2, p1, p0, p1}, Landroid/view/View;->setPadding(IIII)V

    new-instance p0, Lo/s0;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lo/s0;-><init>(I)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object v0
.end method

.method public static f(Lorg/json/JSONArray;I)Lorg/json/JSONObject;
    .registers 8

    const/4 v0, 0x0

    if-gtz p1, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_1f

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_12

    goto :goto_1c

    :cond_12
    const-string v4, "id"

    const/4 v5, -0x1

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, p1, :cond_1c

    return-object v3

    :cond_1c
    :goto_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_1f
    return-object v0
.end method

.method public static g(Lorg/json/JSONArray;Ljava/lang/String;)Z
    .registers 7

    invoke-static {p1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    move v2, v1

    :goto_d
    if-ge v2, v0, :cond_37

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_16

    goto :goto_34

    :cond_16
    const-string v4, "guild_id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_34

    const-string p0, "invalid"

    invoke-virtual {v3, p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_32

    const-string p0, "rejoin_pending"

    invoke-virtual {v3, p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_33

    :cond_32
    const/4 v1, 0x1

    :cond_33
    return v1

    :cond_34
    :goto_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_37
    return v1
.end method

.method public static j(Lorg/json/JSONObject;)I
    .registers 12

    const-string v0, "running_team_id"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, -0x1

    if-eqz v1, :cond_b

    move v0, v2

    goto :goto_f

    :cond_b
    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    :goto_f
    if-lez v0, :cond_12

    return v0

    :cond_12
    const-string v0, "teams"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_1f

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :cond_1f
    const-string v1, "active_guild_id"

    const-string v3, ""

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "live_summary"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "selected_team_id"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_37

    move v4, v2

    goto :goto_3b

    :cond_37
    invoke-virtual {p0, v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    :goto_3b
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    sget-object v5, Lo/n0;->a:Lo/n0;

    sget v5, Lo/n0;->l:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v3, :cond_57

    const-string v6, "team_id"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_52

    goto :goto_57

    :cond_52
    invoke-virtual {v3, v6, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    goto :goto_58

    :cond_57
    :goto_57
    move v3, v2

    :goto_58
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v4, v5, v3}, [Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lo/m;->t([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_68
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v5, "guild_id"

    const-string v6, "id"

    const/4 v7, 0x0

    if-eqz v4, :cond_af

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    if-lez v4, :cond_68

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v8

    :goto_83
    if-ge v7, v8, :cond_68

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_8c

    goto :goto_ac

    :cond_8c
    invoke-virtual {v9, v6, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    if-ne v10, v4, :cond_ac

    invoke-static {p0, v9}, Lstudio/guild/preview/FloatingOverlayService;->k(Lorg/json/JSONObject;Lorg/json/JSONObject;)Z

    move-result v10

    if-eqz v10, :cond_ac

    invoke-static {v1}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-static {v1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_ab

    invoke-virtual {v9, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_ac

    :cond_ab
    return v4

    :cond_ac
    :goto_ac
    add-int/lit8 v7, v7, 0x1

    goto :goto_83

    :cond_af
    invoke-static {v1}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-static {v1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_e0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    move v4, v7

    :goto_bd
    if-ge v4, v3, :cond_e0

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_c6

    goto :goto_dd

    :cond_c6
    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_dd

    invoke-static {p0, v8}, Lstudio/guild/preview/FloatingOverlayService;->k(Lorg/json/JSONObject;Lorg/json/JSONObject;)Z

    move-result v9

    if-eqz v9, :cond_dd

    invoke-virtual {v8, v6, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    if-lez v8, :cond_dd

    return v8

    :cond_dd
    :goto_dd
    add-int/lit8 v4, v4, 0x1

    goto :goto_bd

    :cond_e0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    :goto_e4
    if-ge v7, v1, :cond_fd

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_ed

    goto :goto_fa

    :cond_ed
    invoke-virtual {v3, v6, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-lez v4, :cond_fa

    invoke-static {p0, v3}, Lstudio/guild/preview/FloatingOverlayService;->k(Lorg/json/JSONObject;Lorg/json/JSONObject;)Z

    move-result v3

    if-eqz v3, :cond_fa

    return v4

    :cond_fa
    :goto_fa
    add-int/lit8 v7, v7, 0x1

    goto :goto_e4

    :cond_fd
    return v2
.end method

.method public static final k(Lorg/json/JSONObject;Lorg/json/JSONObject;)Z
    .registers 9

    const-string v0, "incomplete"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_a

    return v1

    :cond_a
    const-string v0, "guild_id"

    const-string v2, ""

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "optString(...)"

    invoke-static {v3, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v2}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1e

    goto :goto_53

    :cond_1e
    const-string v3, "guilds"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-nez p0, :cond_27

    goto :goto_53

    :cond_27
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    move v4, v1

    :goto_2c
    if-ge v4, v3, :cond_53

    invoke-virtual {p0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_35

    goto :goto_50

    :cond_35
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v2}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_50

    const-string p0, "invalid"

    invoke-virtual {v5, p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_4f

    const-string p0, "rejoin_pending"

    invoke-virtual {v5, p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_53

    :cond_4f
    return v1

    :cond_50
    :goto_50
    add-int/lit8 v4, v4, 0x1

    goto :goto_2c

    :cond_53
    :goto_53
    const-string p0, "members"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_62

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p0

    const/4 p1, 0x4

    if-lt p0, p1, :cond_63

    :cond_62
    const/4 v1, 0x1

    :cond_63
    return v1
.end method


# virtual methods
.method public final a(Landroid/view/ViewGroup;Landroid/view/WindowManager$LayoutParams;Lkotlin/jvm/functions/Function0;)V
    .registers 15

    new-instance v1, Lo/o4;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v3, Lo/o4;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    new-instance v4, Lo/n4;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    new-instance v5, Lo/n4;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    new-instance v6, Lo/m4;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    new-instance v10, Lo/t0;

    move-object v0, v10

    move-object v2, p2

    move-object v7, p0

    move-object v8, p1

    move-object v9, p3

    invoke-direct/range {v0 .. v9}, Lo/t0;-><init>(Lo/o4;Landroid/view/WindowManager$LayoutParams;Lo/o4;Lo/n4;Lo/n4;Lo/m4;Lstudio/guild/preview/FloatingOverlayService;Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {p1, v10}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public final d(IIIII)Landroid/graphics/drawable/LayerDrawable;
    .registers 25

    move-object/from16 v0, p0

    move/from16 v1, p4

    invoke-virtual {v0, v1}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v2

    int-to-float v2, v2

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    filled-new-array/range {p1 .. p2}, [I

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v5

    move/from16 v6, p3

    invoke-virtual {v3, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    sget-object v6, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/16 v7, 0xff

    move/from16 v8, p5

    invoke-static {v8, v7, v7, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    const/4 v8, 0x0

    filled-new-array {v7, v8}, [I

    move-result-object v7

    invoke-direct {v5, v6, v7}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/4 v6, 0x4

    invoke-virtual {v0, v6}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v0, v6}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v0, v6}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v0, v6}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v11

    int-to-float v11, v11

    const/16 v12, 0x8

    new-array v12, v12, [F

    aput v2, v12, v8

    aput v2, v12, v4

    const/4 v8, 0x2

    aput v2, v12, v8

    const/4 v8, 0x3

    aput v2, v12, v8

    aput v7, v12, v6

    const/4 v2, 0x5

    aput v9, v12, v2

    const/4 v2, 0x6

    aput v10, v12, v2

    const/4 v6, 0x7

    aput v11, v12, v6

    invoke-virtual {v5, v12}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    new-instance v6, Landroid/graphics/drawable/LayerDrawable;

    filled-new-array {v3, v5}, [Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-direct {v6, v3}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v4}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v15

    invoke-virtual {v0, v4}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v16

    invoke-virtual {v0, v4}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v17

    if-ge v1, v2, :cond_7e

    move v1, v2

    :cond_7e
    invoke-virtual {v0, v1}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v18

    const/4 v14, 0x1

    move-object v13, v6

    invoke-virtual/range {v13 .. v18}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    return-object v6
.end method

.method public final e(I)I
    .registers 3

    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method public final h()Landroid/graphics/drawable/LayerDrawable;
    .registers 11

    const/16 v0, 0x2a

    const/16 v1, 0xf5

    const/16 v2, 0xc4

    const/16 v3, 0x7e

    invoke-static {v1, v0, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    const/16 v0, 0x54

    const/16 v2, 0x14

    const/16 v3, 0x86

    invoke-static {v1, v2, v3, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    const/16 v0, 0xd7

    const/16 v1, 0x76

    const/16 v2, 0xff

    const/16 v3, 0xc2

    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    const/16 v8, 0x9

    const/16 v9, 0x40

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Lstudio/guild/preview/FloatingOverlayService;->d(IIIII)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v0

    return-object v0
.end method

.method public final i(Landroid/view/ViewGroup;)V
    .registers 3

    if-eqz p1, :cond_17

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_17

    :try_start_8
    iget-object v0, p0, Lstudio/guild/preview/FloatingOverlayService;->a:Landroid/view/WindowManager;

    if-eqz v0, :cond_10

    invoke-interface {v0, p1}, Landroid/view/ViewManager;->removeView(Landroid/view/View;)V

    goto :goto_17

    :cond_10
    const-string p1, "wm"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1
    :try_end_17
    .catchall {:try_start_8 .. :try_end_17} :catchall_17

    :catchall_17
    :cond_17
    :goto_17
    return-void
.end method

.method public final l()V
    .registers 4

    iget-object v0, p0, Lstudio/guild/preview/FloatingOverlayService;->c:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Lstudio/guild/preview/FloatingOverlayService;->i(Landroid/view/ViewGroup;)V

    iget-object v0, p0, Lstudio/guild/preview/FloatingOverlayService;->b:Landroid/widget/LinearLayout;

    if-nez v0, :cond_a

    return-void

    :cond_a
    iget-object v1, p0, Lstudio/guild/preview/FloatingOverlayService;->d:Landroid/view/WindowManager$LayoutParams;

    if-nez v1, :cond_f

    return-void

    :cond_f
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_24

    :try_start_15
    iget-object v2, p0, Lstudio/guild/preview/FloatingOverlayService;->a:Landroid/view/WindowManager;

    if-eqz v2, :cond_1d

    invoke-interface {v2, v0, v1}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_24

    :cond_1d
    const-string v0, "wm"

    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
    :try_end_24
    .catchall {:try_start_15 .. :try_end_24} :catchall_24

    :catchall_24
    :cond_24
    :goto_24
    invoke-virtual {p0}, Lstudio/guild/preview/FloatingOverlayService;->n()V

    return-void
.end method

.method public final m()Landroid/graphics/drawable/LayerDrawable;
    .registers 11

    const/16 v0, 0xec

    const/16 v1, 0xf5

    const/16 v2, 0x4e

    const/16 v3, 0x60

    invoke-static {v1, v0, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    const/16 v0, 0x38

    const/16 v2, 0xa8

    const/16 v3, 0x22

    invoke-static {v1, v2, v3, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    const/16 v0, 0xd7

    const/16 v1, 0xff

    const/16 v2, 0x94

    const/16 v3, 0xa4

    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    const/16 v8, 0x9

    const/16 v9, 0x3c

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Lstudio/guild/preview/FloatingOverlayService;->d(IIIII)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v0

    return-object v0
.end method

.method public final n()V
    .registers 31

    move-object/from16 v0, p0

    sget-object v2, Lo/n0;->a:Lo/n0;

    sget-object v2, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v3, "engine"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "live_summary"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "teams"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    if-nez v5, :cond_1f

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    :cond_1f
    const-string v6, "guilds"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    if-nez v6, :cond_2c

    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    :cond_2c
    const-string v7, "running_team_id"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v8

    const/4 v9, -0x1

    if-eqz v8, :cond_37

    move v7, v9

    goto :goto_3b

    :cond_37
    invoke-virtual {v2, v7, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    :goto_3b
    sget v8, Lo/n0;->i:I

    const/4 v10, 0x4

    const/4 v11, 0x2

    if-lez v8, :cond_55

    sget v13, Lo/n0;->j:I

    if-eq v13, v11, :cond_53

    sget v13, Lo/n0;->j:I

    const/4 v14, 0x3

    if-eq v13, v14, :cond_53

    sget v13, Lo/n0;->j:I

    if-eq v13, v10, :cond_53

    sget v13, Lo/n0;->j:I

    const/4 v14, 0x7

    if-ne v13, v14, :cond_55

    :cond_53
    const/4 v13, 0x1

    goto :goto_56

    :cond_55
    const/4 v13, 0x0

    :goto_56
    sget v14, Lo/n0;->j:I

    const/16 v15, 0x9

    if-ne v14, v15, :cond_5e

    const/4 v14, 0x1

    goto :goto_5f

    :cond_5e
    const/4 v14, 0x0

    :goto_5f
    if-lez v7, :cond_63

    move v8, v7

    goto :goto_67

    :cond_63
    if-eqz v13, :cond_66

    goto :goto_67

    :cond_66
    move v8, v9

    :goto_67
    const-string v15, "active_guild_id"

    const-string v11, ""

    invoke-virtual {v2, v15, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    if-lez v8, :cond_73

    move v1, v8

    goto :goto_79

    :cond_73
    invoke-static {v2}, Lstudio/guild/preview/FloatingOverlayService;->j(Lorg/json/JSONObject;)I

    move-result v16

    move/from16 v1, v16

    :goto_79
    invoke-static {v5, v1}, Lstudio/guild/preview/FloatingOverlayService;->f(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_86

    const-string v5, "id"

    invoke-virtual {v1, v5, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    goto :goto_87

    :cond_86
    move v5, v8

    :goto_87
    if-eqz v4, :cond_96

    const-string v10, "team_id"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v17

    if-nez v17, :cond_96

    invoke-virtual {v4, v10, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    goto :goto_97

    :cond_96
    move v10, v9

    :goto_97
    if-eqz v4, :cond_a7

    if-lez v7, :cond_9d

    if-eq v10, v7, :cond_a5

    :cond_9d
    if-lez v5, :cond_a1

    if-eq v10, v5, :cond_a5

    :cond_a1
    if-nez v1, :cond_a7

    if-gtz v8, :cond_a7

    :cond_a5
    const/4 v10, 0x1

    goto :goto_a8

    :cond_a7
    const/4 v10, 0x0

    :goto_a8
    const-string v9, "match_started"

    const-string v12, "matches_started"

    if-eqz v10, :cond_c9

    invoke-static {v4}, Lo/a1;->d(Ljava/lang/Object;)V

    move-object/from16 v19, v15

    const/4 v15, 0x0

    invoke-virtual {v4, v9, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    if-eqz v1, :cond_c1

    invoke-virtual {v1, v12, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    move/from16 v12, v18

    goto :goto_c2

    :cond_c1
    move v12, v15

    :goto_c2
    invoke-static {v9, v12}, Ljava/lang/Math;->max(II)I

    move-result v18

    :goto_c6
    move/from16 v9, v18

    goto :goto_e2

    :cond_c9
    move-object/from16 v19, v15

    const/4 v15, 0x0

    if-eqz v1, :cond_d3

    invoke-virtual {v1, v12, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    goto :goto_c6

    :cond_d3
    if-eqz v4, :cond_da

    invoke-virtual {v4, v9, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    goto :goto_c6

    :cond_da
    if-eqz v3, :cond_e1

    invoke-virtual {v3, v12, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    goto :goto_c6

    :cond_e1
    move v9, v15

    :goto_e2
    const-string v12, "match_complete"

    const-string v15, "matches_completed"

    if-eqz v10, :cond_103

    invoke-static {v4}, Lo/a1;->d(Ljava/lang/Object;)V

    move/from16 v20, v14

    const/4 v14, 0x0

    invoke-virtual {v4, v12, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    if-eqz v1, :cond_fb

    invoke-virtual {v1, v15, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    move/from16 v15, v18

    goto :goto_fc

    :cond_fb
    move v15, v14

    :goto_fc
    invoke-static {v12, v15}, Ljava/lang/Math;->max(II)I

    move-result v18

    :goto_100
    move/from16 v12, v18

    goto :goto_11c

    :cond_103
    move/from16 v20, v14

    const/4 v14, 0x0

    if-eqz v1, :cond_10d

    invoke-virtual {v1, v15, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    goto :goto_100

    :cond_10d
    if-eqz v4, :cond_114

    invoke-virtual {v4, v12, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    goto :goto_100

    :cond_114
    if-eqz v3, :cond_11b

    invoke-virtual {v3, v15, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    goto :goto_100

    :cond_11b
    move v12, v14

    :goto_11c
    const-string v15, "groups_created"

    if-eqz v10, :cond_13a

    invoke-static {v4}, Lo/a1;->d(Ljava/lang/Object;)V

    move/from16 v21, v9

    invoke-virtual {v4, v15, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    if-eqz v1, :cond_132

    invoke-virtual {v1, v15, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    move/from16 v15, v18

    goto :goto_133

    :cond_132
    move v15, v14

    :goto_133
    invoke-static {v9, v15}, Ljava/lang/Math;->max(II)I

    move-result v18

    :goto_137
    move/from16 v9, v18

    goto :goto_152

    :cond_13a
    move/from16 v21, v9

    if-eqz v1, :cond_143

    invoke-virtual {v1, v15, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    goto :goto_137

    :cond_143
    if-eqz v4, :cond_14a

    invoke-virtual {v4, v15, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    goto :goto_137

    :cond_14a
    if-eqz v3, :cond_151

    invoke-virtual {v3, v15, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    goto :goto_137

    :cond_151
    move v9, v14

    :goto_152
    const-string v15, "uptime_sec"

    if-eqz v10, :cond_16c

    invoke-static {v4}, Lo/a1;->d(Ljava/lang/Object;)V

    if-eqz v1, :cond_162

    invoke-virtual {v1, v15, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    move/from16 v3, v18

    goto :goto_163

    :cond_162
    move v3, v14

    :goto_163
    invoke-virtual {v4, v15, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    :goto_167
    move/from16 v22, v9

    :goto_169
    move/from16 v3, v18

    goto :goto_191

    :cond_16c
    if-eqz v1, :cond_173

    invoke-virtual {v1, v15, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    goto :goto_167

    :cond_173
    const-string v14, "uptime"

    move/from16 v22, v9

    const/4 v9, 0x0

    if-eqz v4, :cond_189

    if-eqz v3, :cond_183

    invoke-virtual {v3, v14, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    move/from16 v3, v18

    goto :goto_184

    :cond_183
    move v3, v9

    :goto_184
    invoke-virtual {v4, v15, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    goto :goto_169

    :cond_189
    if-eqz v3, :cond_190

    invoke-virtual {v3, v14, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    goto :goto_191

    :cond_190
    const/4 v3, 0x0

    :goto_191
    if-eqz v10, :cond_1bb

    invoke-static {v4}, Lo/a1;->d(Ljava/lang/Object;)V

    const-string v9, "total_bots"

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_1bb

    const/4 v10, 0x4

    invoke-virtual {v4, v9, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    const/4 v10, 0x1

    if-ge v9, v10, :cond_1a8

    const/4 v10, 0x1

    goto :goto_1a9

    :cond_1a8
    move v10, v9

    :goto_1a9
    if-lez v8, :cond_1ad

    move v9, v10

    goto :goto_1b4

    :cond_1ad
    const-string v9, "online_bots"

    const/4 v14, 0x0

    invoke-virtual {v4, v9, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    :goto_1b4
    move/from16 v29, v10

    move v10, v9

    move/from16 v9, v29

    goto/16 :goto_231

    :cond_1bb
    const/4 v10, 0x4

    if-eqz v1, :cond_22c

    const-string v9, "members"

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    if-eqz v9, :cond_229

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v10

    const/4 v14, 0x1

    if-ge v10, v14, :cond_1ce

    const/4 v10, 0x1

    :cond_1ce
    if-lez v8, :cond_1d3

    :goto_1d0
    move v9, v10

    goto/16 :goto_231

    :cond_1d3
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v14

    move/from16 v16, v10

    const/4 v10, 0x0

    const/4 v15, 0x0

    :goto_1db
    if-ge v10, v14, :cond_225

    move/from16 v23, v14

    invoke-virtual {v9, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    move-object/from16 v24, v9

    if-eqz v14, :cond_1ef

    const-string v9, "status"

    invoke-virtual {v14, v9, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_1f0

    :cond_1ef
    move-object v9, v11

    :cond_1f0
    invoke-virtual {v9}, Ljava/lang/String;->hashCode()I

    move-result v14

    sparse-switch v14, :sswitch_data_624

    goto :goto_21c

    :sswitch_1f8
    const-string v14, "IN_MATCH"

    invoke-virtual {v9, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_21c

    :cond_200
    const/4 v9, 0x1

    goto :goto_21e

    :sswitch_202
    const-string v14, "SEARCHING"

    invoke-virtual {v9, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_200

    goto :goto_21c

    :sswitch_20b
    const-string v14, "IN_TEAM"

    invoke-virtual {v9, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_200

    goto :goto_21c

    :sswitch_214
    const-string v14, "ONLINE"

    invoke-virtual {v9, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_200

    :cond_21c
    :goto_21c
    const/4 v9, 0x1

    goto :goto_21f

    :goto_21e
    add-int/2addr v15, v9

    :goto_21f
    add-int/2addr v10, v9

    move/from16 v14, v23

    move-object/from16 v9, v24

    goto :goto_1db

    :cond_225
    move v10, v15

    move/from16 v9, v16

    goto :goto_231

    :cond_229
    if-lez v8, :cond_22f

    goto :goto_22e

    :cond_22c
    if-lez v8, :cond_22f

    :goto_22e
    goto :goto_1d0

    :cond_22f
    move v9, v10

    const/4 v10, 0x0

    :goto_231
    const-string v15, "guild_id"

    if-eqz v1, :cond_24a

    invoke-virtual {v1, v15, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    if-eqz v16, :cond_24a

    invoke-static/range {v16 .. v16}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v23

    if-nez v23, :cond_242

    goto :goto_244

    :cond_242
    const/16 v16, 0x0

    :goto_244
    if-nez v16, :cond_247

    goto :goto_24a

    :cond_247
    move-object/from16 v2, v16

    goto :goto_275

    :cond_24a
    :goto_24a
    if-lez v7, :cond_253

    const-string v14, "running_guild_id"

    invoke-virtual {v2, v14, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_254

    :cond_253
    move-object v2, v11

    :goto_254
    invoke-static {v2}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-static {v2}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_25e

    goto :goto_25f

    :cond_25e
    const/4 v2, 0x0

    :goto_25f
    if-nez v2, :cond_275

    if-eqz v4, :cond_270

    invoke-virtual {v4, v15, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_270

    invoke-static {v2}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_270

    goto :goto_271

    :cond_270
    const/4 v2, 0x0

    :goto_271
    if-nez v2, :cond_275

    move-object/from16 v2, v19

    :cond_275
    :goto_275
    invoke-static {v2}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-static {v2}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v4

    const-string v14, "optString(...)"

    move/from16 v23, v9

    const-string v9, "name"

    if-nez v4, :cond_2c4

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v4

    move/from16 v24, v10

    const/4 v10, 0x0

    :goto_28b
    if-ge v10, v4, :cond_2c1

    move/from16 v25, v4

    invoke-virtual {v6, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_299

    move-object/from16 v26, v6

    :cond_297
    const/4 v4, 0x1

    goto :goto_2bb

    :cond_299
    move-object/from16 v26, v6

    invoke-virtual {v4, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v2}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_297

    invoke-virtual {v4, v9, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v14, v4}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v4}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_297

    goto :goto_2d1

    :goto_2bb
    add-int/2addr v10, v4

    move/from16 v4, v25

    move-object/from16 v6, v26

    goto :goto_28b

    :cond_2c1
    move-object/from16 v26, v6

    goto :goto_2c8

    :cond_2c4
    move-object/from16 v26, v6

    move/from16 v24, v10

    :goto_2c8
    invoke-static {v2}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2d0

    const-string v2, "No Guild"

    :cond_2d0
    move-object v4, v2

    :goto_2d1
    const-string v2, "Team "

    if-eqz v1, :cond_303

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v9, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v14, v6}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v6}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_314

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_314

    :cond_303
    if-lez v8, :cond_312

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_314

    :cond_312
    const-string v6, "No Team"

    :cond_314
    :goto_314
    iget-object v2, v0, Lstudio/guild/preview/FloatingOverlayService;->g:Landroid/widget/TextView;

    if-eqz v2, :cond_61d

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v0, Lstudio/guild/preview/FloatingOverlayService;->h:Landroid/widget/TextView;

    const-string v4, "teamTxt"

    if-eqz v2, :cond_618

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v0, Lstudio/guild/preview/FloatingOverlayService;->h:Landroid/widget/TextView;

    if-eqz v2, :cond_613

    if-lez v7, :cond_32d

    iget v4, v0, Lstudio/guild/preview/FloatingOverlayService;->t:I

    goto :goto_334

    :cond_32d
    if-eqz v13, :cond_332

    iget v4, v0, Lstudio/guild/preview/FloatingOverlayService;->v:I

    goto :goto_334

    :cond_332
    iget v4, v0, Lstudio/guild/preview/FloatingOverlayService;->u:I

    :goto_334
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v2, "START"

    const-string v4, "RUN"

    if-lez v7, :cond_33f

    move-object v5, v4

    goto :goto_345

    :cond_33f
    if-eqz v13, :cond_343

    move-object v5, v2

    goto :goto_345

    :cond_343
    const-string v5, "IDLE"

    :goto_345
    iget-object v6, v0, Lstudio/guild/preview/FloatingOverlayService;->f:Landroid/view/View;

    const-string v7, "statusDot"

    if-eqz v6, :cond_60e

    invoke-virtual {v6}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6, v5}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_383

    iget-object v6, v0, Lstudio/guild/preview/FloatingOverlayService;->f:Landroid/view/View;

    if-eqz v6, :cond_38a

    invoke-virtual {v6, v5}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v6, v0, Lstudio/guild/preview/FloatingOverlayService;->f:Landroid/view/View;

    if-eqz v6, :cond_385

    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v9, 0x1

    invoke-virtual {v7, v9}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_372

    iget v2, v0, Lstudio/guild/preview/FloatingOverlayService;->t:I

    goto :goto_37d

    :cond_372
    invoke-virtual {v5, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_37b

    iget v2, v0, Lstudio/guild/preview/FloatingOverlayService;->v:I

    goto :goto_37d

    :cond_37b
    iget v2, v0, Lstudio/guild/preview/FloatingOverlayService;->s:I

    :goto_37d
    invoke-virtual {v7, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_383
    const/4 v2, 0x0

    goto :goto_38f

    :cond_385
    invoke-static {v7}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 v2, 0x0

    throw v2

    :cond_38a
    const/4 v2, 0x0

    invoke-static {v7}, Lo/a1;->m(Ljava/lang/String;)V

    throw v2

    :goto_38f
    const-string v4, "completedValTxt"

    if-lez v12, :cond_3a6

    iget-object v3, v0, Lstudio/guild/preview/FloatingOverlayService;->j:Landroid/widget/TextView;

    if-eqz v3, :cond_3a2

    iget v5, v0, Lstudio/guild/preview/FloatingOverlayService;->t:I

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    goto/16 :goto_42f

    :cond_3a2
    invoke-static {v4}, Lo/a1;->m(Ljava/lang/String;)V

    throw v2

    :cond_3a6
    if-lez v8, :cond_424

    const-string v2, "preview"

    const/4 v5, 0x0

    invoke-virtual {v0, v2, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v5, "mc_timer_tid"

    const/4 v6, -0x1

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    const-string v7, "mc_timer_start_ms"

    const-wide/16 v9, 0x0

    invoke-interface {v2, v7, v9, v10}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v12

    const-wide/16 v27, 0x3e8

    const/16 v14, 0x21c

    if-ne v6, v8, :cond_3c8

    cmp-long v6, v12, v9

    if-gtz v6, :cond_3e5

    :cond_3c8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    const/4 v6, 0x0

    invoke-static {v3, v6, v14}, Lo/a1;->i(III)I

    move-result v3

    int-to-long v12, v3

    mul-long v12, v12, v27

    sub-long v12, v9, v12

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v5, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v7, v12, v13}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_3e5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v12

    div-long v2, v2, v27

    long-to-int v2, v2

    if-gez v2, :cond_3f0

    const/4 v2, 0x0

    :cond_3f0
    rsub-int v2, v2, 0x21c

    if-gez v2, :cond_3f5

    const/4 v2, 0x0

    :cond_3f5
    iget-object v3, v0, Lstudio/guild/preview/FloatingOverlayService;->j:Landroid/widget/TextView;

    if-eqz v3, :cond_41f

    if-lez v2, :cond_3fe

    iget v5, v0, Lstudio/guild/preview/FloatingOverlayService;->w:I

    goto :goto_400

    :cond_3fe
    iget v5, v0, Lstudio/guild/preview/FloatingOverlayService;->v:I

    :goto_400
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    div-int/lit8 v3, v2, 0x3c

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    rem-int/lit8 v2, v2, 0x3c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    const-string v3, "0 \u00b7 %02d:%02d"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_42f

    :cond_41f
    invoke-static {v4}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 v1, 0x0

    throw v1

    :cond_424
    iget-object v2, v0, Lstudio/guild/preview/FloatingOverlayService;->j:Landroid/widget/TextView;

    if-eqz v2, :cond_609

    iget v3, v0, Lstudio/guild/preview/FloatingOverlayService;->s:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v3, "0 (Min 09:00)"

    :goto_42f
    iget-object v2, v0, Lstudio/guild/preview/FloatingOverlayService;->i:Landroid/widget/TextView;

    if-eqz v2, :cond_602

    invoke-static/range {v21 .. v21}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v0, Lstudio/guild/preview/FloatingOverlayService;->j:Landroid/widget/TextView;

    if-eqz v2, :cond_5fd

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v0, Lstudio/guild/preview/FloatingOverlayService;->k:Landroid/widget/TextView;

    if-eqz v2, :cond_5f6

    invoke-static/range {v22 .. v22}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v0, Lstudio/guild/preview/FloatingOverlayService;->l:Landroid/widget/TextView;

    const-string v3, "onlineValTxt"

    if-eqz v2, :cond_5f1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v10, v24

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v5, v23

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v0, Lstudio/guild/preview/FloatingOverlayService;->l:Landroid/widget/TextView;

    if-eqz v2, :cond_5ec

    if-lez v8, :cond_478

    if-lt v10, v5, :cond_478

    iget v3, v0, Lstudio/guild/preview/FloatingOverlayService;->t:I

    goto :goto_47f

    :cond_478
    if-lez v10, :cond_47d

    iget v3, v0, Lstudio/guild/preview/FloatingOverlayService;->u:I

    goto :goto_47f

    :cond_47d
    iget v3, v0, Lstudio/guild/preview/FloatingOverlayService;->s:I

    :goto_47f
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz v1, :cond_497

    invoke-virtual {v1, v15, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_497

    invoke-static {v1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_491

    goto :goto_492

    :cond_491
    const/4 v1, 0x0

    :goto_492
    if-nez v1, :cond_495

    goto :goto_497

    :cond_495
    move-object v15, v1

    goto :goto_499

    :cond_497
    :goto_497
    move-object/from16 v15, v19

    :goto_499
    invoke-static {v15}, Lo/a1;->d(Ljava/lang/Object;)V

    move-object/from16 v6, v26

    invoke-static {v6, v15}, Lstudio/guild/preview/FloatingOverlayService;->g(Lorg/json/JSONArray;Ljava/lang/String;)Z

    move-result v1

    const-string v2, "LOCKED"

    const-string v3, "STOP"

    const-string v4, "STOPPING"

    if-eqz v20, :cond_4ac

    move-object v1, v4

    goto :goto_4b6

    :cond_4ac
    if-lez v8, :cond_4b0

    move-object v1, v3

    goto :goto_4b6

    :cond_4b0
    if-eqz v1, :cond_4b4

    move-object v1, v2

    goto :goto_4b6

    :cond_4b4
    const-string v1, "PLAY"

    :goto_4b6
    iget-object v5, v0, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    const-string v6, "toggleBtn"

    if-eqz v5, :cond_5e7

    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5, v1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5e6

    iget-object v5, v0, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    if-eqz v5, :cond_5e1

    invoke-virtual {v5, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v5

    const v7, -0x79d6d8f6

    const/high16 v8, 0x3f800000    # 1.0f

    if-eq v5, v7, :cond_568

    const v2, -0x6b17578c

    if-eq v5, v2, :cond_525

    const v2, 0x270002

    if-eq v5, v2, :cond_4e4

    goto/16 :goto_56e

    :cond_4e4
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4ec

    goto/16 :goto_56e

    :cond_4ec
    iget-object v1, v0, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    if-eqz v1, :cond_520

    const-string v2, "\u25a0 Stop"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    if-eqz v1, :cond_51b

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/FloatingOverlayService;->m()Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, v0, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    if-eqz v1, :cond_516

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/View;->setEnabled(Z)V

    iget-object v1, v0, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    if-eqz v1, :cond_511

    invoke-virtual {v1, v8}, Landroid/view/View;->setAlpha(F)V

    goto/16 :goto_5e6

    :cond_511
    invoke-static {v6}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 v1, 0x0

    throw v1

    :cond_516
    const/4 v1, 0x0

    invoke-static {v6}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_51b
    const/4 v1, 0x0

    invoke-static {v6}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_520
    const/4 v1, 0x0

    invoke-static {v6}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_525
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_52c

    goto :goto_56e

    :cond_52c
    iget-object v1, v0, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    if-eqz v1, :cond_563

    const-string v2, "Stopping..."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    if-eqz v1, :cond_55e

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/FloatingOverlayService;->m()Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, v0, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    if-eqz v1, :cond_559

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setEnabled(Z)V

    iget-object v1, v0, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    if-eqz v1, :cond_554

    const v2, 0x3f266666    # 0.65f

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    goto/16 :goto_5e6

    :cond_554
    invoke-static {v6}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 v1, 0x0

    throw v1

    :cond_559
    const/4 v1, 0x0

    invoke-static {v6}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_55e
    const/4 v1, 0x0

    invoke-static {v6}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_563
    const/4 v1, 0x0

    invoke-static {v6}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_568
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5a6

    :goto_56e
    iget-object v1, v0, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    if-eqz v1, :cond_5a1

    const-string v2, "\u25b6 Play"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    if-eqz v1, :cond_59c

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/FloatingOverlayService;->h()Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, v0, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    if-eqz v1, :cond_597

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/View;->setEnabled(Z)V

    iget-object v1, v0, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    if-eqz v1, :cond_592

    invoke-virtual {v1, v8}, Landroid/view/View;->setAlpha(F)V

    goto :goto_5e6

    :cond_592
    invoke-static {v6}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 v1, 0x0

    throw v1

    :cond_597
    const/4 v1, 0x0

    invoke-static {v6}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_59c
    const/4 v1, 0x0

    invoke-static {v6}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_5a1
    const/4 v1, 0x0

    invoke-static {v6}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_5a6
    iget-object v1, v0, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    if-eqz v1, :cond_5dc

    const-string v2, "Guild Locked"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    if-eqz v1, :cond_5d7

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/FloatingOverlayService;->m()Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, v0, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    if-eqz v1, :cond_5d2

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setEnabled(Z)V

    iget-object v1, v0, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    if-eqz v1, :cond_5cd

    const v2, 0x3ed70a3d    # 0.42f

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    goto :goto_5e6

    :cond_5cd
    invoke-static {v6}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 v1, 0x0

    throw v1

    :cond_5d2
    const/4 v1, 0x0

    invoke-static {v6}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_5d7
    const/4 v1, 0x0

    invoke-static {v6}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_5dc
    const/4 v1, 0x0

    invoke-static {v6}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_5e1
    const/4 v1, 0x0

    invoke-static {v6}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_5e6
    :goto_5e6
    return-void

    :cond_5e7
    const/4 v1, 0x0

    invoke-static {v6}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_5ec
    const/4 v1, 0x0

    invoke-static {v3}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_5f1
    const/4 v1, 0x0

    invoke-static {v3}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_5f6
    const/4 v1, 0x0

    const-string v2, "groupsValTxt"

    invoke-static {v2}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_5fd
    const/4 v1, 0x0

    invoke-static {v4}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_602
    const/4 v1, 0x0

    const-string v2, "startedValTxt"

    invoke-static {v2}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_609
    const/4 v1, 0x0

    invoke-static {v4}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_60e
    const/4 v1, 0x0

    invoke-static {v7}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_613
    const/4 v1, 0x0

    invoke-static {v4}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_618
    const/4 v1, 0x0

    invoke-static {v4}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_61d
    const/4 v1, 0x0

    const-string v2, "guildTxt"

    invoke-static {v2}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :sswitch_data_624
    .sparse-switch
        -0x74c255ad -> :sswitch_214
        -0x5fdd26c9 -> :sswitch_20b
        0x1015811a -> :sswitch_202
        0x63d41e0b -> :sswitch_1f8
    .end sparse-switch
.end method

.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public final onCreate()V
    .registers 25

    move-object/from16 v6, p0

    invoke-super/range {p0 .. p0}, Landroid/app/Service;->onCreate()V

    const/4 v7, 0x1

    sput-boolean v7, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    const-string v0, "window"

    invoke-virtual {v6, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {v1, v0}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, v6, Lstudio/guild/preview/FloatingOverlayService;->a:Landroid/view/WindowManager;

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0xb

    invoke-virtual {v6, v9}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v0

    const/16 v10, 0x9

    invoke-virtual {v6, v10}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v1

    invoke-virtual {v6, v9}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v2

    const/16 v11, 0xa

    invoke-virtual {v6, v11}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v3

    invoke-virtual {v8, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    const/16 v0, 0x4a

    const/16 v12, 0xf4

    const/16 v13, 0x30

    const/16 v14, 0x22

    invoke-static {v12, v13, v14, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    const/16 v0, 0xe

    const/16 v2, 0xf6

    const/16 v15, 0x14

    invoke-static {v2, v15, v0, v14}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    const/16 v0, 0x82

    const/16 v3, 0xe0

    const/16 v5, 0xe1

    const/16 v4, 0xa6

    invoke-static {v5, v4, v0, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    const/16 v4, 0xf

    const/16 v16, 0x2c

    move-object/from16 v0, p0

    move v13, v5

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/FloatingOverlayService;->d(IIIII)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v5, 0xc

    invoke-virtual {v6, v5}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v8, v0}, Landroid/view/View;->setElevation(F)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x7f020000

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v12, 0x11

    invoke-virtual {v6, v12}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v2

    invoke-virtual {v6, v12}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v5

    invoke-direct {v1, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v5, 0x6

    invoke-virtual {v6, v5}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v4, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v1, v7}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    iget v2, v6, Lstudio/guild/preview/FloatingOverlayService;->s:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iput-object v0, v6, Lstudio/guild/preview/FloatingOverlayService;->f:Landroid/view/View;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x7

    invoke-virtual {v6, v2}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v15

    invoke-virtual {v6, v2}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v9

    invoke-direct {v1, v15, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v9, 0x5

    invoke-virtual {v6, v9}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v15

    invoke-virtual {v1, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v4, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v15, "getApplicationContext(...)"

    invoke-static {v15, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v1}, Lstudio/guild/preview/SecureRuntime;->appTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41380000    # 11.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget v1, v6, Lstudio/guild/preview/FloatingOverlayService;->q:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v15, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v9, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v5}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v4, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v7}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v3, v7}, Landroid/view/View;->setFocusable(Z)V

    const-string v0, "Close overlay"

    invoke-virtual {v3, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    const/16 v0, 0x3e

    const/16 v2, 0x58

    const/16 v11, 0xaa

    const/16 v5, 0xc3

    invoke-static {v11, v5, v0, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    const/16 v5, 0x84

    const/16 v0, 0x36

    invoke-static {v11, v5, v14, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v21

    const/16 v0, 0x88

    const/16 v5, 0xd2

    const/16 v14, 0xff

    const/16 v13, 0x9e

    invoke-static {v5, v14, v0, v13}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    const/16 v13, 0x8

    const/16 v23, 0x30

    move-object/from16 v0, p0

    move-object v14, v1

    move v1, v2

    const/16 v7, 0x10

    const/4 v11, 0x7

    move/from16 v2, v21

    move-object v7, v3

    const/4 v10, 0x0

    move v3, v5

    move-object v5, v4

    move v4, v13

    move-object v10, v5

    const/16 v13, 0xc

    move/from16 v5, v23

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/FloatingOverlayService;->d(IIIII)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v1, 0x7f020001

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v6, v13}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v2

    invoke-virtual {v6, v13}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v3

    invoke-direct {v1, v2, v3, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v7, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lo/s0;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lo/s0;-><init>(I)V

    invoke-virtual {v7, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v0, Lo/o0;

    const/4 v1, 0x0

    invoke-direct {v0, v6, v1}, Lo/o0;-><init>(Lstudio/guild/preview/FloatingOverlayService;I)V

    invoke-virtual {v7, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x16

    invoke-virtual {v6, v13}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v1

    invoke-virtual {v6, v13}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v7, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v0, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v11}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v8, v10, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x10

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v0, 0x9

    invoke-virtual {v6, v0}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v1

    const/4 v5, 0x6

    invoke-virtual {v6, v5}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v2

    invoke-virtual {v6, v0}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v3

    invoke-virtual {v6, v5}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v0

    invoke-virtual {v10, v1, v2, v3, v0}, Landroid/view/View;->setPadding(IIII)V

    const/16 v0, 0x29

    const/16 v1, 0x54

    const/16 v4, 0xbe

    const/16 v2, 0x38

    invoke-static {v4, v2, v0, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    const/16 v0, 0x19

    const/16 v3, 0x23

    invoke-static {v4, v3, v0, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    const/16 v0, 0x66

    const/16 v3, 0xba

    const/16 v4, 0xaa

    const/16 v5, 0x84

    invoke-static {v4, v5, v0, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    const/16 v4, 0xa

    const/16 v5, 0x24

    move-object/from16 v0, p0

    const/16 v12, 0xbe

    const/4 v13, 0x6

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/FloatingOverlayService;->d(IIIII)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "No Guild"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget v2, v6, Lstudio/guild/preview/FloatingOverlayService;->r:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iput-object v0, v6, Lstudio/guild/preview/FloatingOverlayService;->g:Landroid/widget/TextView;

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "No Team"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget v1, v6, Lstudio/guild/preview/FloatingOverlayService;->u:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    iput-object v0, v6, Lstudio/guild/preview/FloatingOverlayService;->h:Landroid/widget/TextView;

    iget-object v0, v6, Lstudio/guild/preview/FloatingOverlayService;->g:Landroid/widget/TextView;

    const/4 v14, 0x0

    if-eqz v0, :cond_50d

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v2, 0xa

    invoke-virtual {v6, v2}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v10, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v6, Lstudio/guild/preview/FloatingOverlayService;->h:Landroid/widget/TextView;

    if-eqz v0, :cond_507

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v13}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v8, v10, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x9

    invoke-virtual {v6, v0}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v1

    invoke-virtual {v6, v13}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v2

    invoke-virtual {v6, v0}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v0

    invoke-virtual {v6, v13}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v3

    invoke-virtual {v10, v1, v2, v0, v3}, Landroid/view/View;->setPadding(IIII)V

    const/16 v0, 0x13

    const/16 v1, 0x2c

    const/16 v2, 0xd7

    const/16 v3, 0x1b

    invoke-static {v2, v3, v0, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    const/16 v0, 0x1c

    const/16 v2, 0xb

    const/16 v3, 0xe1

    const/16 v4, 0x10

    invoke-static {v3, v4, v2, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    const/16 v0, 0x56

    const/16 v3, 0xa0

    const/16 v4, 0x96

    const/16 v5, 0x70

    invoke-static {v4, v5, v0, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    const/16 v4, 0xb

    const/16 v5, 0x1c

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/FloatingOverlayService;->d(IIIII)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget v4, v6, Lstudio/guild/preview/FloatingOverlayService;->q:I

    const/4 v5, 0x1

    const-string v2, "Started"

    const-string v3, "0"

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-static/range {v0 .. v5}, Lstudio/guild/preview/FloatingOverlayService;->b(Lstudio/guild/preview/FloatingOverlayService;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lstudio/guild/preview/FloatingOverlayService;->i:Landroid/widget/TextView;

    iget v4, v6, Lstudio/guild/preview/FloatingOverlayService;->w:I

    const/4 v5, 0x1

    const-string v2, "Completed"

    const-string v3, "0 (Min 09:00)"

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-static/range {v0 .. v5}, Lstudio/guild/preview/FloatingOverlayService;->b(Lstudio/guild/preview/FloatingOverlayService;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lstudio/guild/preview/FloatingOverlayService;->j:Landroid/widget/TextView;

    iget v4, v6, Lstudio/guild/preview/FloatingOverlayService;->u:I

    const/4 v5, 0x1

    const-string v2, "Groups"

    const-string v3, "0"

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-static/range {v0 .. v5}, Lstudio/guild/preview/FloatingOverlayService;->b(Lstudio/guild/preview/FloatingOverlayService;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lstudio/guild/preview/FloatingOverlayService;->k:Landroid/widget/TextView;

    iget v4, v6, Lstudio/guild/preview/FloatingOverlayService;->s:I

    const-string v3, "0/4"

    const/4 v5, 0x0

    const-string v2, "Online"

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-static/range {v0 .. v5}, Lstudio/guild/preview/FloatingOverlayService;->b(Lstudio/guild/preview/FloatingOverlayService;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lstudio/guild/preview/FloatingOverlayService;->l:Landroid/widget/TextView;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v11}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v8, v10, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x10

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v0, "\u25b6 Play"

    invoke-static {v6, v0}, Lstudio/guild/preview/FloatingOverlayService;->c(Lstudio/guild/preview/FloatingOverlayService;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    const-string v1, "PLAY"

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/FloatingOverlayService;->h()Landroid/graphics/drawable/LayerDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Lo/o0;

    const/4 v2, 0x1

    invoke-direct {v1, v6, v2}, Lo/o0;-><init>(Lstudio/guild/preview/FloatingOverlayService;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object v0, v6, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    const-string v0, "Hide"

    invoke-static {v6, v0}, Lstudio/guild/preview/FloatingOverlayService;->c(Lstudio/guild/preview/FloatingOverlayService;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v11

    const/16 v0, 0x3a

    const/16 v1, 0x6c

    const/16 v13, 0xeb

    const/16 v2, 0x4c

    invoke-static {v13, v2, v0, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    const/16 v0, 0x2d

    const/16 v2, 0x21

    const/16 v15, 0x44

    invoke-static {v13, v0, v2, v15}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    const/16 v0, 0x8e

    const/16 v3, 0x72

    const/16 v4, 0xc0

    invoke-static {v12, v0, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    const/16 v4, 0x9

    const/16 v5, 0x2c

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/FloatingOverlayService;->d(IIIII)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Lo/o0;

    const/4 v1, 0x2

    invoke-direct {v0, v6, v1}, Lo/o0;-><init>(Lstudio/guild/preview/FloatingOverlayService;I)V

    invoke-virtual {v11, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v12, Landroid/widget/FrameLayout;

    invoke-direct {v12, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v12, v0}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v12, v0}, Landroid/view/View;->setFocusable(Z)V

    const-string v0, "Telegram Channel"

    invoke-virtual {v12, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    const/16 v0, 0x2a

    const/16 v1, 0x22

    invoke-static {v13, v0, v1, v15}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    const/16 v2, 0x12

    const/16 v3, 0xf0

    const/16 v4, 0x16

    invoke-static {v3, v4, v2, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    const/16 v0, 0xd6

    const/16 v3, 0xe1

    const/16 v4, 0xff

    invoke-static {v3, v15, v0, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    const/16 v4, 0x9

    const/16 v5, 0x38

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/FloatingOverlayService;->d(IIIII)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v1, 0x7f020006

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x14

    invoke-virtual {v6, v2}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v3

    invoke-virtual {v6, v2}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v2

    const/16 v4, 0x11

    invoke-direct {v1, v3, v2, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v12, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lo/s0;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lo/s0;-><init>(I)V

    invoke-virtual {v12, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v0, Lo/o0;

    const/4 v1, 0x3

    invoke-direct {v0, v6, v1}, Lo/o0;-><init>(Lstudio/guild/preview/FloatingOverlayService;I)V

    invoke-virtual {v12, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v6, Lstudio/guild/preview/FloatingOverlayService;->m:Landroid/widget/Button;

    if-eqz v0, :cond_501

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x1e

    invoke-virtual {v6, v2}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v3

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v1, v4, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v3, 0x5

    invoke-virtual {v6, v3}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v13

    invoke-virtual {v1, v13}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v10, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v6, v2}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v1

    invoke-direct {v0, v4, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v3}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v10, v11, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v6, v2}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v1

    invoke-virtual {v6, v2}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v12, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v0, 0xdc

    invoke-virtual {v6, v0}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v18

    const/16 v0, 0x10

    invoke-virtual {v6, v0}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v1

    const/16 v0, 0x5a

    invoke-virtual {v6, v0}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v0

    new-instance v2, Landroid/view/WindowManager$LayoutParams;

    const/16 v20, 0x7f6

    const/16 v21, 0x108

    const/16 v22, -0x3

    move-object/from16 v17, v2

    move/from16 v19, v9

    invoke-direct/range {v17 .. v22}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const v3, 0x800033

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {v6, v8, v2, v14}, Lstudio/guild/preview/FloatingOverlayService;->a(Landroid/view/ViewGroup;Landroid/view/WindowManager$LayoutParams;Lkotlin/jvm/functions/Function0;)V

    iput-object v8, v6, Lstudio/guild/preview/FloatingOverlayService;->b:Landroid/widget/LinearLayout;

    iput-object v2, v6, Lstudio/guild/preview/FloatingOverlayService;->d:Landroid/view/WindowManager$LayoutParams;

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x8

    invoke-virtual {v6, v1}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v2

    invoke-virtual {v6, v1}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v4

    invoke-virtual {v6, v1}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v5

    invoke-virtual {v6, v1}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v1

    invoke-virtual {v0, v2, v4, v5, v1}, Landroid/view/View;->setPadding(IIII)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/16 v4, 0x34

    const/16 v5, 0x25

    const/16 v8, 0x50

    const/16 v9, 0xf4

    invoke-static {v9, v4, v5, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    const/16 v5, 0x28

    const/16 v8, 0x18

    const/16 v10, 0x11

    invoke-static {v9, v8, v10, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    filled-new-array {v4, v5}, [I

    move-result-object v4

    invoke-direct {v1, v2, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/4 v2, 0x2

    invoke-virtual {v6, v2}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v2

    iget v4, v6, Lstudio/guild/preview/FloatingOverlayService;->q:I

    invoke-virtual {v1, v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0xa

    invoke-virtual {v6, v1}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setElevation(F)V

    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/high16 v2, 0x7f020000

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0x30

    invoke-virtual {v6, v1}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v9

    const/16 v1, 0x10

    invoke-virtual {v6, v1}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v1

    const/16 v2, 0x78

    invoke-virtual {v6, v2}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v2

    new-instance v4, Landroid/view/WindowManager$LayoutParams;

    const/16 v10, 0x7f6

    const/16 v11, 0x108

    const/4 v12, -0x3

    move-object v7, v4

    move v8, v9

    invoke-direct/range {v7 .. v12}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput v3, v4, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iput v1, v4, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v2, v4, Landroid/view/WindowManager$LayoutParams;->y:I

    new-instance v1, Lo/l1;

    const/16 v2, 0x1d

    invoke-direct {v1, v6, v2}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    invoke-virtual {v6, v0, v4, v1}, Lstudio/guild/preview/FloatingOverlayService;->a(Landroid/view/ViewGroup;Landroid/view/WindowManager$LayoutParams;Lkotlin/jvm/functions/Function0;)V

    iput-object v0, v6, Lstudio/guild/preview/FloatingOverlayService;->c:Landroid/widget/FrameLayout;

    iput-object v4, v6, Lstudio/guild/preview/FloatingOverlayService;->e:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/FloatingOverlayService;->l()V

    iget-object v0, v6, Lstudio/guild/preview/FloatingOverlayService;->o:Landroid/os/Handler;

    iget-object v1, v6, Lstudio/guild/preview/FloatingOverlayService;->p:Lo/j;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_501
    const-string v0, "toggleBtn"

    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    throw v14

    :cond_507
    const-string v0, "teamTxt"

    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    throw v14

    :cond_50d
    const-string v0, "guildTxt"

    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    throw v14
.end method

.method public final onDestroy()V
    .registers 3

    const/4 v0, 0x0

    sput-boolean v0, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    iget-object v0, p0, Lstudio/guild/preview/FloatingOverlayService;->o:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lstudio/guild/preview/FloatingOverlayService;->b:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lstudio/guild/preview/FloatingOverlayService;->i(Landroid/view/ViewGroup;)V

    iget-object v0, p0, Lstudio/guild/preview/FloatingOverlayService;->c:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Lstudio/guild/preview/FloatingOverlayService;->i(Landroid/view/ViewGroup;)V

    iput-object v1, p0, Lstudio/guild/preview/FloatingOverlayService;->b:Landroid/widget/LinearLayout;

    iput-object v1, p0, Lstudio/guild/preview/FloatingOverlayService;->c:Landroid/widget/FrameLayout;

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

###### Class o.o0 (o.o0)
.class public final synthetic Lo/o0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/FloatingOverlayService;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/FloatingOverlayService;I)V
    .registers 3

    iput p2, p0, Lo/o0;->a:I

    iput-object p1, p0, Lo/o0;->b:Lstudio/guild/preview/FloatingOverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 11

    const-string p1, ""

    const-string v0, "getApplicationContext(...)"

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget v3, p0, Lo/o0;->a:I

    packed-switch v3, :pswitch_data_19a

    sget-boolean v1, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    iget-object v1, p0, Lo/o0;->b:Lstudio/guild/preview/FloatingOverlayService;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_12
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v0, v3}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v3}, Lstudio/guild/preview/SecureRuntime;->tgChannel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_25
    .catchall {:try_start_12 .. :try_end_25} :catchall_25

    :catchall_25
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_39

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "Telegram link unavailable"

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_61

    :cond_39
    :try_start_39
    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v3, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_4c
    .catchall {:try_start_39 .. :try_end_4c} :catchall_4d

    goto :goto_61

    :catchall_4d
    move-exception p1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_5a

    const-string p1, "Cannot open Telegram"

    :cond_5a
    invoke-static {v0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_61
    return-void

    :pswitch_62
    iget-object p1, p0, Lo/o0;->b:Lstudio/guild/preview/FloatingOverlayService;

    iget-object v0, p1, Lstudio/guild/preview/FloatingOverlayService;->b:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Lstudio/guild/preview/FloatingOverlayService;->i(Landroid/view/ViewGroup;)V

    iget-object v0, p1, Lstudio/guild/preview/FloatingOverlayService;->c:Landroid/widget/FrameLayout;

    if-nez v0, :cond_6e

    goto :goto_88

    :cond_6e
    iget-object v1, p1, Lstudio/guild/preview/FloatingOverlayService;->e:Landroid/view/WindowManager$LayoutParams;

    if-nez v1, :cond_73

    goto :goto_88

    :cond_73
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_88

    :try_start_79
    iget-object p1, p1, Lstudio/guild/preview/FloatingOverlayService;->a:Landroid/view/WindowManager;

    if-eqz p1, :cond_81

    invoke-interface {p1, v0, v1}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_88

    :cond_81
    const-string p1, "wm"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1
    :try_end_88
    .catchall {:try_start_79 .. :try_end_88} :catchall_88

    :catchall_88
    :cond_88
    :goto_88
    return-void

    :pswitch_89
    iget-object v3, p0, Lo/o0;->b:Lstudio/guild/preview/FloatingOverlayService;

    sget-boolean v4, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lo/n0;->a:Lo/n0;

    sget v4, Lo/n0;->j:I

    const/16 v5, 0x9

    if-eq v4, v5, :cond_191

    iget-boolean v4, v3, Lstudio/guild/preview/FloatingOverlayService;->n:Z

    if-eqz v4, :cond_9e

    goto/16 :goto_191

    :cond_9e
    sget-object v4, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v5, "running_team_id"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, -0x1

    if-eqz v6, :cond_aa

    goto :goto_ae

    :cond_aa
    invoke-virtual {v4, v5, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    :goto_ae
    sget v5, Lo/n0;->i:I

    if-lez v5, :cond_c8

    sget v5, Lo/n0;->j:I

    const/4 v6, 0x2

    if-eq v5, v6, :cond_c6

    sget v5, Lo/n0;->j:I

    const/4 v6, 0x3

    if-eq v5, v6, :cond_c6

    sget v5, Lo/n0;->j:I

    const/4 v6, 0x4

    if-eq v5, v6, :cond_c6

    sget v5, Lo/n0;->j:I

    const/4 v6, 0x7

    if-ne v5, v6, :cond_c8

    :cond_c6
    move v5, v1

    goto :goto_c9

    :cond_c8
    move v5, v2

    :goto_c9
    if-gtz v7, :cond_d0

    if-eqz v5, :cond_ce

    goto :goto_d0

    :cond_ce
    move v5, v2

    goto :goto_d1

    :cond_d0
    :goto_d0
    move v5, v1

    :goto_d1
    const-string v6, "preview"

    invoke-virtual {v3, v6, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    if-eqz v5, :cond_10d

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v4, "mc_timer_tid"

    invoke-interface {p1, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v4, "mc_timer_start_ms"

    invoke-interface {p1, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {v0, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Lo/r0;

    invoke-direct {v0, v3, v1}, Lo/r0;-><init>(Lstudio/guild/preview/FloatingOverlayService;I)V

    invoke-static {p1, v0}, Lo/n0;->i(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lo/u0;

    invoke-direct {v0, v2, v3}, Lo/u0;-><init>(ILjava/lang/Object;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    invoke-virtual {v3}, Lstudio/guild/preview/FloatingOverlayService;->n()V

    goto/16 :goto_191

    :cond_10d
    const-string v0, "guilds"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_11a

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :cond_11a
    invoke-static {v4}, Lstudio/guild/preview/FloatingOverlayService;->j(Lorg/json/JSONObject;)I

    move-result v5

    const-string v7, "Guild ID invalid or needs Re-join \u2014 fix in app first"

    if-gtz v5, :cond_143

    const-string v1, "active_guild_id"

    invoke-virtual {v4, v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-static {v0, p1}, Lstudio/guild/preview/FloatingOverlayService;->g(Lorg/json/JSONArray;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_132

    goto :goto_134

    :cond_132
    const-string v7, "No team found \u2014 create a team in app first"

    :goto_134
    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v7, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    invoke-virtual {v3}, Lstudio/guild/preview/FloatingOverlayService;->n()V

    goto :goto_191

    :cond_143
    const-string v8, "teams"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    if-nez v4, :cond_150

    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    :cond_150
    invoke-static {v4, v5}, Lstudio/guild/preview/FloatingOverlayService;->f(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_160

    const-string v8, "guild_id"

    invoke-virtual {v4, v8, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_15f

    goto :goto_160

    :cond_15f
    move-object p1, v4

    :cond_160
    :goto_160
    invoke-static {v0, p1}, Lstudio/guild/preview/FloatingOverlayService;->g(Lorg/json/JSONArray;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_175

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v7, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    invoke-virtual {v3}, Lstudio/guild/preview/FloatingOverlayService;->n()V

    goto :goto_191

    :cond_175
    iput-boolean v1, v3, Lstudio/guild/preview/FloatingOverlayService;->n:Z

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "Verifying access..."

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lo/l0;

    invoke-direct {v0, v3, v5, v6, v1}, Lo/l0;-><init>(Ljava/lang/Object;ILjava/lang/Object;I)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :cond_191
    :goto_191
    return-void

    :pswitch_192
    sget-boolean p1, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    iget-object p1, p0, Lo/o0;->b:Lstudio/guild/preview/FloatingOverlayService;

    invoke-virtual {p1}, Landroid/app/Service;->stopSelf()V

    return-void

    :pswitch_data_19a
    .packed-switch 0x0
        :pswitch_192
        :pswitch_89
        :pswitch_62
    .end packed-switch
.end method

###### Class o.t0 (o.t0)
.class public final synthetic Lo/t0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic a:Lo/o4;

.field public final synthetic b:Landroid/view/WindowManager$LayoutParams;

.field public final synthetic c:Lo/o4;

.field public final synthetic d:Lo/n4;

.field public final synthetic e:Lo/n4;

.field public final synthetic f:Lo/m4;

.field public final synthetic g:Lstudio/guild/preview/FloatingOverlayService;

.field public final synthetic h:Landroid/view/ViewGroup;

.field public final synthetic i:Lkotlin/jvm/functions/Function0;


# direct methods
.method public synthetic constructor <init>(Lo/o4;Landroid/view/WindowManager$LayoutParams;Lo/o4;Lo/n4;Lo/n4;Lo/m4;Lstudio/guild/preview/FloatingOverlayService;Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function0;)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/t0;->a:Lo/o4;

    iput-object p2, p0, Lo/t0;->b:Landroid/view/WindowManager$LayoutParams;

    iput-object p3, p0, Lo/t0;->c:Lo/o4;

    iput-object p4, p0, Lo/t0;->d:Lo/n4;

    iput-object p5, p0, Lo/t0;->e:Lo/n4;

    iput-object p6, p0, Lo/t0;->f:Lo/m4;

    iput-object p7, p0, Lo/t0;->g:Lstudio/guild/preview/FloatingOverlayService;

    iput-object p8, p0, Lo/t0;->h:Landroid/view/ViewGroup;

    iput-object p9, p0, Lo/t0;->i:Lkotlin/jvm/functions/Function0;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 14

    iget-object p1, p0, Lo/t0;->h:Landroid/view/ViewGroup;

    sget-boolean v0, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    iget-object v1, p0, Lo/t0;->a:Lo/o4;

    iget-object v2, p0, Lo/t0;->b:Landroid/view/WindowManager$LayoutParams;

    iget-object v3, p0, Lo/t0;->c:Lo/o4;

    iget-object v4, p0, Lo/t0;->d:Lo/n4;

    iget-object v5, p0, Lo/t0;->e:Lo/n4;

    iget-object v6, p0, Lo/t0;->f:Lo/m4;

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v0, :cond_73

    if-eq v0, v8, :cond_67

    const/4 v9, 0x2

    if-eq v0, v9, :cond_1f

    goto/16 :goto_8a

    :cond_1f
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v4, v4, Lo/n4;->a:F

    sub-float/2addr v0, v4

    float-to-int v0, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v4, v5, Lo/n4;->a:F

    sub-float/2addr p2, v4

    float-to-int p2, p2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v4

    iget-object v5, p0, Lo/t0;->g:Lstudio/guild/preview/FloatingOverlayService;

    const/4 v9, 0x4

    invoke-virtual {v5, v9}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v10

    if-gt v4, v10, :cond_46

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v4

    invoke-virtual {v5, v9}, Lstudio/guild/preview/FloatingOverlayService;->e(I)I

    move-result v9

    if-le v4, v9, :cond_48

    :cond_46
    iput-boolean v8, v6, Lo/m4;->a:Z

    :cond_48
    iget v1, v1, Lo/o4;->a:I

    add-int/2addr v1, v0

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v0, v3, Lo/o4;->a:I

    add-int/2addr v0, p2

    if-gez v0, :cond_53

    goto :goto_54

    :cond_53
    move v7, v0

    :goto_54
    iput v7, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    :try_start_56
    iget-object p2, v5, Lstudio/guild/preview/FloatingOverlayService;->a:Landroid/view/WindowManager;

    if-eqz p2, :cond_5e

    invoke-interface {p2, p1, v2}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_65

    :cond_5e
    const-string p1, "wm"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1
    :try_end_65
    .catchall {:try_start_56 .. :try_end_65} :catchall_65

    :catchall_65
    :cond_65
    :goto_65
    move v7, v8

    goto :goto_8a

    :cond_67
    iget-boolean p1, v6, Lo/m4;->a:Z

    if-nez p1, :cond_65

    iget-object p1, p0, Lo/t0;->i:Lkotlin/jvm/functions/Function0;

    if-eqz p1, :cond_65

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    goto :goto_65

    :cond_73
    iget p1, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, v1, Lo/o4;->a:I

    iget p1, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, v3, Lo/o4;->a:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, v4, Lo/n4;->a:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, v5, Lo/n4;->a:F

    iput-boolean v7, v6, Lo/m4;->a:Z

    goto :goto_65

    :goto_8a
    return v7
.end method
