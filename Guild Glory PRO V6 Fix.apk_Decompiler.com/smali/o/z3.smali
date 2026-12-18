###### Class o.z3 (o.z3)
.class public final Lo/z3;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final b:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Lstudio/guild/preview/MainActivity;)V
    .registers 4

    const/4 v0, 0x3

    iput v0, p0, Lo/z3;->a:I

    .line 24
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 25
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 26
    iget v1, p1, Lstudio/guild/preview/MainActivity;->c:I

    .line 27
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 28
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v1, 0x2

    .line 29
    invoke-virtual {p1, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 30
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 31
    sget-object p1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 32
    iput-object v0, p0, Lo/z3;->b:Landroid/graphics/Paint;

    return-void
.end method

.method public constructor <init>(Lstudio/guild/preview/MainActivity;II)V
    .registers 5

    iput p3, p0, Lo/z3;->a:I

    packed-switch p3, :pswitch_data_78

    .line 1
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2
    new-instance p3, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 3
    invoke-virtual {p3, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 4
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p3, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 p2, 0x2

    .line 5
    invoke-virtual {p1, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p3, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 6
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p3, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 7
    sget-object p1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p3, p1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 8
    iput-object p3, p0, Lo/z3;->b:Landroid/graphics/Paint;

    return-void

    .line 9
    :pswitch_2c
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 10
    new-instance p3, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 11
    invoke-virtual {p3, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 12
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p3, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 p2, 0x2

    .line 13
    invoke-virtual {p1, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p3, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 14
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p3, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 15
    sget-object p1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p3, p1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 16
    iput-object p3, p0, Lo/z3;->b:Landroid/graphics/Paint;

    return-void

    .line 17
    :pswitch_53
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 18
    new-instance p3, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 19
    invoke-virtual {p3, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 20
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p3, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 21
    invoke-virtual {p1, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p1

    const/4 p2, 0x2

    if-ge p1, p2, :cond_6c

    move p1, p2

    :cond_6c
    int-to-float p1, p1

    invoke-virtual {p3, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 22
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p3, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 23
    iput-object p3, p0, Lo/z3;->b:Landroid/graphics/Paint;

    return-void

    :pswitch_data_78
    .packed-switch 0x1
        :pswitch_53
        :pswitch_2c
    .end packed-switch
.end method


# virtual methods
.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    iget v0, p0, Lo/z3;->a:I

    packed-switch v0, :pswitch_data_130

    const-string v0, "canvas"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f428f5c    # 0.76f

    mul-float v4, v0, v2

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v2, v1

    const v3, 0x3e851eb8    # 0.26f

    mul-float v6, v0, v3

    iget-object v9, p0, Lo/z3;->b:Landroid/graphics/Paint;

    move-object v3, p1

    move v5, v2

    move v7, v2

    move-object v8, v9

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    const v4, 0x3ef5c28f    # 0.48f

    mul-float/2addr v4, v0

    const v5, 0x3e8a3d71    # 0.27f

    mul-float/2addr v5, v1

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    const v5, 0x3e75c28f    # 0.24f

    mul-float/2addr v0, v5

    invoke-virtual {v3, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    const v0, 0x3f3ae148    # 0.73f

    mul-float/2addr v1, v0

    invoke-virtual {v3, v4, v1}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {p1, v3, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void

    :pswitch_4f
    const-string v0, "canvas"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    const v3, 0x3ec28f5c    # 0.38f

    mul-float/2addr v3, v0

    const v4, 0x3e851eb8    # 0.26f

    mul-float/2addr v4, v1

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    const v4, 0x3f23d70a    # 0.64f

    mul-float/2addr v0, v4

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, v1

    invoke-virtual {v2, v0, v4}, Landroid/graphics/Path;->lineTo(FF)V

    const v0, 0x3f3d70a4    # 0.74f

    mul-float/2addr v1, v0

    invoke-virtual {v2, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lo/z3;->b:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void

    :pswitch_88
    const-string v0, "canvas"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v2, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float v4, v0, v3

    div-float v11, v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    div-float/2addr v0, v3

    sub-float/2addr v0, v2

    const/4 v1, 0x0

    cmpg-float v2, v0, v1

    if-gtz v2, :cond_b0

    goto :goto_f5

    :cond_b0
    iget-object v2, p0, Lo/z3;->b:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v11, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v3, 0x3eeb851f    # 0.46f

    mul-float/2addr v3, v0

    sub-float v6, v4, v3

    sub-float v7, v11, v0

    add-float v8, v4, v3

    add-float v9, v11, v0

    move-object v5, p1

    move-object v10, v2

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawOval(FFFFLandroid/graphics/Paint;)V

    sub-float v6, v4, v0

    add-float v8, v4, v0

    move v7, v11

    move v9, v11

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v3, v0

    mul-float/2addr v0, v0

    mul-float v5, v3, v3

    sub-float/2addr v0, v5

    cmpg-float v5, v0, v1

    if-gez v5, :cond_db

    goto :goto_dc

    :cond_db
    move v1, v0

    :goto_dc
    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    sub-float v1, v4, v0

    sub-float v9, v11, v3

    add-float/2addr v0, v4

    move-object v5, p1

    move v6, v1

    move v7, v9

    move v8, v0

    move-object v10, v2

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v9, v11, v3

    move v7, v9

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :goto_f5
    return-void

    :pswitch_f6
    const-string v0, "canvas"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    const v3, 0x3e6147ae    # 0.22f

    mul-float/2addr v3, v0

    const v4, 0x3eb851ec    # 0.36f

    mul-float/2addr v4, v1

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v3, v0

    const v5, 0x3f28f5c3    # 0.66f

    mul-float/2addr v1, v5

    invoke-virtual {v2, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    const v1, 0x3f47ae14    # 0.78f

    mul-float/2addr v0, v1

    invoke-virtual {v2, v0, v4}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lo/z3;->b:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void

    nop

    :pswitch_data_130
    .packed-switch 0x0
        :pswitch_f6
        :pswitch_88
        :pswitch_4f
    .end packed-switch
.end method
