###### Class o.y3 (o.y3)
.class public final Lo/y3;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field public a:F

.field public b:Landroid/animation/ValueAnimator;

.field public final c:Landroid/graphics/Paint;

.field public final d:Landroid/graphics/Path;

.field public final e:Landroid/graphics/RectF;

.field public final synthetic f:Lstudio/guild/preview/MainActivity;


# direct methods
.method public constructor <init>(Lstudio/guild/preview/MainActivity;)V
    .registers 3

    iput-object p1, p0, Lo/y3;->f:Lstudio/guild/preview/MainActivity;

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const p1, -0x414ccccd    # -0.35f

    iput p1, p0, Lo/y3;->a:F

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lo/y3;->c:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lo/y3;->d:Landroid/graphics/Path;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lo/y3;->e:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method public final onAttachedToWindow()V
    .registers 5

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_2a

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    const-wide/16 v2, 0xaf0

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    const-wide/16 v2, 0x258

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    new-instance v2, Lo/i1;

    invoke-direct {v2, v0, p0}, Lo/i1;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    iput-object v1, p0, Lo/y3;->b:Landroid/animation/ValueAnimator;

    return-void

    nop

    :array_2a
    .array-data 4
        -0x414ccccd    # -0.35f
        0x3faccccd    # 1.35f
    .end array-data
.end method

.method public final onDetachedFromWindow()V
    .registers 2

    iget-object v0, p0, Lo/y3;->b:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Lo/y3;->b:Landroid/animation/ValueAnimator;

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 18

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    const-string v1, "canvas"

    invoke-static {v1, v7}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v5, v1

    const/4 v1, 0x0

    cmpg-float v2, v4, v1

    if-lez v2, :cond_76

    cmpg-float v2, v5, v1

    if-gtz v2, :cond_20

    goto :goto_76

    :cond_20
    iget-object v2, v0, Lo/y3;->d:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    iget-object v3, v0, Lo/y3;->e:Landroid/graphics/RectF;

    invoke-virtual {v3, v1, v1, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v1, v0, Lo/y3;->f:Lstudio/guild/preview/MainActivity;

    const/16 v6, 0x14

    invoke-virtual {v1, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    int-to-float v1, v1

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v3, v1, v1, v6}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v7, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    const v1, 0x3e75c28f    # 0.24f

    mul-float/2addr v1, v4

    iget v2, v0, Lo/y3;->a:F

    mul-float/2addr v2, v4

    iget-object v6, v0, Lo/y3;->c:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    sub-float v9, v2, v1

    add-float v11, v2, v1

    const v1, 0x3f19999a    # 0.6f

    mul-float v12, v5, v1

    const v1, 0x32ffffff

    const v2, 0xffffff

    filled-new-array {v2, v1, v2}, [I

    move-result-object v13

    const/4 v1, 0x3

    new-array v14, v1, [F

    fill-array-data v14, :array_78

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    move-object v8, v3

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v3, 0x0

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :cond_76
    :goto_76
    return-void

    nop

    :array_78
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method
