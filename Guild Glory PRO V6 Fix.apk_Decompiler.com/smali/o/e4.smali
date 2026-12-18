###### Class o.e4 (o.e4)
.class public final Lo/e4;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final b:Landroid/graphics/Paint;

.field public final synthetic c:Lstudio/guild/preview/MainActivity;


# direct methods
.method public constructor <init>(Lstudio/guild/preview/MainActivity;I)V
    .registers 4

    iput p2, p0, Lo/e4;->a:I

    iput-object p1, p0, Lo/e4;->c:Lstudio/guild/preview/MainActivity;

    packed-switch p2, :pswitch_data_84

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v0, -0x1

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iput-object p2, p0, Lo/e4;->b:Landroid/graphics/Paint;

    return-void

    :pswitch_2a
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iget p1, p1, Lstudio/guild/preview/MainActivity;->c:I

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iput-object p2, p0, Lo/e4;->b:Landroid/graphics/Paint;

    return-void

    :pswitch_40
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iget v0, p1, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iput-object p2, p0, Lo/e4;->b:Landroid/graphics/Paint;

    return-void

    :pswitch_64
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iget v0, p1, Lstudio/guild/preview/MainActivity;->c:I

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iput-object p2, p0, Lo/e4;->b:Landroid/graphics/Paint;

    return-void

    nop

    :pswitch_data_84
    .packed-switch 0x1
        :pswitch_64
        :pswitch_40
        :pswitch_2a
    .end packed-switch
.end method


# virtual methods
.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    iget v1, v0, Lo/e4;->a:I

    packed-switch v1, :pswitch_data_1e2

    const-string v1, "canvas"

    invoke-static {v1, v9}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v4, v1, v3

    mul-float/2addr v3, v2

    invoke-virtual {v9, v4, v3}, Landroid/graphics/Canvas;->translate(FF)V

    const/high16 v3, 0x420c0000    # 35.0f

    invoke-virtual {v9, v3}, Landroid/graphics/Canvas;->rotate(F)V

    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    neg-float v4, v2

    const v5, 0x3e99999a    # 0.3f

    mul-float/2addr v5, v4

    const/4 v6, 0x0

    invoke-virtual {v3, v6, v5}, Landroid/graphics/Path;->moveTo(FF)V

    const v7, 0x3e23d70a    # 0.16f

    mul-float v8, v1, v7

    const v10, 0x3da3d70a    # 0.08f

    mul-float/2addr v10, v4

    const v11, 0x3e051eb8    # 0.13f

    mul-float v12, v1, v11

    mul-float v13, v2, v7

    invoke-virtual {v3, v8, v10, v12, v13}, Landroid/graphics/Path;->quadTo(FFFF)V

    neg-float v8, v1

    mul-float/2addr v11, v8

    invoke-virtual {v3, v11, v13}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float/2addr v7, v8

    invoke-virtual {v3, v7, v10, v6, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    iget-object v5, v0, Lo/e4;->b:Landroid/graphics/Paint;

    invoke-virtual {v9, v3, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    const v7, 0x3d4ccccd    # 0.05f

    mul-float/2addr v7, v2

    invoke-virtual {v3, v11, v7}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v10, 0x3e800000    # 0.25f

    mul-float v11, v8, v10

    const v14, 0x3e6147ae    # 0.22f

    mul-float/2addr v2, v14

    invoke-virtual {v3, v11, v2}, Landroid/graphics/Path;->lineTo(FF)V

    const v11, 0x3de147ae    # 0.11f

    mul-float/2addr v8, v11

    invoke-virtual {v3, v8, v13}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    new-instance v8, Landroid/graphics/Path;

    invoke-direct {v8}, Landroid/graphics/Path;-><init>()V

    invoke-virtual {v8, v12, v7}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float/2addr v10, v1

    invoke-virtual {v8, v10, v2}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float/2addr v11, v1

    invoke-virtual {v8, v11, v13}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v8}, Landroid/graphics/Path;->close()V

    invoke-virtual {v9, v3, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {v9, v8, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v2, -0xd3dbc6

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3d23d70a    # 0.04f

    mul-float/2addr v4, v2

    const v2, 0x3d6147ae    # 0.055f

    mul-float/2addr v1, v2

    invoke-virtual {v9, v6, v4, v1, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lo/e4;->c:Lstudio/guild/preview/MainActivity;

    iget v1, v1, Lstudio/guild/preview/MainActivity;->c:I

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    :pswitch_b3
    const-string v1, "canvas"

    invoke-static {v1, v9}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v10, v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v11, v1

    const v12, 0x3e19999a    # 0.15f

    mul-float v2, v10, v12

    const/high16 v1, 0x3e800000    # 0.25f

    mul-float v3, v11, v1

    const v1, 0x3f3851ec    # 0.72f

    mul-float v4, v10, v1

    const v13, 0x3f59999a    # 0.85f

    mul-float v5, v11, v13

    iget-object v1, v0, Lo/e4;->c:Lstudio/guild/preview/MainActivity;

    const/4 v6, 0x3

    invoke-virtual {v1, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v1, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    int-to-float v8, v1

    iget-object v14, v0, Lo/e4;->b:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v6, v7

    move v7, v8

    move-object v8, v14

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    const v1, 0x3ee66666    # 0.45f

    mul-float v2, v10, v1

    const v1, 0x3f0ccccd    # 0.55f

    mul-float v3, v11, v1

    mul-float v7, v10, v13

    mul-float v8, v11, v12

    move-object/from16 v1, p1

    move v4, v7

    move v5, v8

    move-object v6, v14

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v1, 0x3f147ae1    # 0.58f

    mul-float v2, v10, v1

    move-object/from16 v1, p1

    move v3, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v1, 0x3ed70a3d    # 0.42f

    mul-float v5, v11, v1

    move-object/from16 v1, p1

    move v2, v7

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void

    :pswitch_11c
    const-string v1, "canvas"

    invoke-static {v1, v9}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v10, v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v11, v1

    const v12, 0x3e99999a    # 0.3f

    mul-float v2, v10, v12

    const v13, 0x3e0f5c29    # 0.14f

    mul-float v3, v11, v13

    const v1, 0x3f570a3d    # 0.84f

    mul-float v4, v10, v1

    const v1, 0x3f333333    # 0.7f

    mul-float v5, v11, v1

    iget-object v14, v0, Lo/e4;->c:Lstudio/guild/preview/MainActivity;

    const/4 v15, 0x3

    invoke-virtual {v14, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    int-to-float v6, v1

    invoke-virtual {v14, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    int-to-float v7, v1

    iget-object v8, v0, Lo/e4;->b:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move-object/from16 v16, v8

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    mul-float v2, v10, v13

    mul-float v3, v11, v12

    const v1, 0x3f2e147b    # 0.68f

    mul-float v4, v10, v1

    const v1, 0x3f5c28f6    # 0.86f

    mul-float v5, v11, v1

    invoke-virtual {v14, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    int-to-float v6, v1

    invoke-virtual {v14, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    int-to-float v7, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    return-void

    :pswitch_176
    const-string v1, "canvas"

    invoke-static {v1, v9}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v10, v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v11, v1

    const v1, 0x3e0f5c29    # 0.14f

    mul-float v2, v10, v1

    const/high16 v1, 0x3e800000    # 0.25f

    mul-float v3, v11, v1

    const v1, 0x3f3851ec    # 0.72f

    mul-float v4, v10, v1

    const v12, 0x3f59999a    # 0.85f

    mul-float v5, v11, v12

    iget-object v1, v0, Lo/e4;->c:Lstudio/guild/preview/MainActivity;

    const/4 v6, 0x3

    invoke-virtual {v1, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v1, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    int-to-float v8, v1

    iget-object v13, v0, Lo/e4;->b:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v6, v7

    move v7, v8

    move-object v8, v13

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    const v1, 0x3ee66666    # 0.45f

    mul-float v2, v10, v1

    const v1, 0x3f0ccccd    # 0.55f

    mul-float v3, v11, v1

    mul-float v7, v10, v12

    const v1, 0x3e19999a    # 0.15f

    mul-float v8, v11, v1

    move-object/from16 v1, p1

    move v4, v7

    move v5, v8

    move-object v6, v13

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v1, 0x3f147ae1    # 0.58f

    mul-float v2, v10, v1

    move-object/from16 v1, p1

    move v3, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v1, 0x3ed70a3d    # 0.42f

    mul-float v5, v11, v1

    move-object/from16 v1, p1

    move v2, v7

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void

    :pswitch_data_1e2
    .packed-switch 0x0
        :pswitch_176
        :pswitch_11c
        :pswitch_b3
    .end packed-switch
.end method
