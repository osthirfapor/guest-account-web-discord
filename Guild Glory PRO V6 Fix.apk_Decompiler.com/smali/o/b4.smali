###### Class o.b4 (o.b4)
.class public final Lo/b4;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field public final a:Landroid/graphics/Paint;

.field public final b:Landroid/graphics/Paint;

.field public final c:Landroid/graphics/RectF;

.field public final d:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Lstudio/guild/preview/MainActivity;I)V
    .registers 6

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p1

    const/4 v2, 0x3

    if-ge p1, v2, :cond_1a

    move p1, v2

    :cond_1a
    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iput-object v0, p0, Lo/b4;->a:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iput-object p1, p0, Lo/b4;->b:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lo/b4;->c:Landroid/graphics/RectF;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lo/b4;->d:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    const-string v0, "canvas"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-lez v3, :cond_5b

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_1c

    goto :goto_5b

    :cond_1c
    const v2, 0x3f2e147b    # 0.68f

    mul-float/2addr v2, v0

    sub-float v3, v0, v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    const v5, 0x3ee147ae    # 0.44f

    mul-float/2addr v5, v1

    iget-object v6, p0, Lo/b4;->c:Landroid/graphics/RectF;

    add-float v7, v3, v2

    const v8, 0x3f666666    # 0.9f

    mul-float/2addr v8, v1

    invoke-virtual {v6, v3, v5, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3e0f5c29    # 0.14f

    mul-float v7, v0, v3

    iget-object v8, p0, Lo/b4;->b:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7, v7, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v6, 0x3f0f5c29    # 0.56f

    mul-float/2addr v2, v6

    sub-float/2addr v0, v2

    div-float/2addr v0, v4

    iget-object v7, p0, Lo/b4;->d:Landroid/graphics/RectF;

    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v4, v1

    add-float/2addr v2, v0

    mul-float/2addr v1, v3

    add-float/2addr v1, v5

    invoke-virtual {v7, v0, v4, v2, v1}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v11, p0, Lo/b4;->a:Landroid/graphics/Paint;

    const/high16 v8, 0x43340000    # 180.0f

    const/high16 v9, 0x43340000    # 180.0f

    const/4 v10, 0x0

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    :cond_5b
    :goto_5b
    return-void
.end method
