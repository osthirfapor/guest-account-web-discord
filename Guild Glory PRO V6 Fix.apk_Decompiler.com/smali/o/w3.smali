###### Class o.w3 (o.w3)
.class public final Lo/w3;
.super Landroid/graphics/drawable/Drawable;
.source "SourceFile"


# instance fields
.field public final a:F

.field public final b:F

.field public c:F

.field public final d:[I

.field public final e:Landroid/graphics/Paint;

.field public final f:Landroid/graphics/Paint;

.field public final g:Landroid/graphics/Paint;

.field public final h:Landroid/graphics/RectF;

.field public final i:Landroid/graphics/Matrix;

.field public j:Landroid/graphics/SweepGradient;

.field public k:I

.field public l:I


# direct methods
.method public constructor <init>(FF)V
    .registers 6

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    iput p1, p0, Lo/w3;->a:F

    iput p2, p0, Lo/w3;->b:F

    const/4 p1, 0x6

    new-array p1, p1, [I

    fill-array-data p1, :array_50

    iput-object p1, p0, Lo/w3;->d:[I

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lo/w3;->e:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v2, 0x40066666    # 2.1f

    mul-float/2addr v2, p2

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/16 v2, 0x5f

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iput-object p1, p0, Lo/w3;->f:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iput-object p1, p0, Lo/w3;->g:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lo/w3;->h:Landroid/graphics/RectF;

    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lo/w3;->i:Landroid/graphics/Matrix;

    const/4 p1, -0x1

    iput p1, p0, Lo/w3;->k:I

    iput p1, p0, Lo/w3;->l:I

    return-void

    :array_50
    .array-data 4
        -0xff0a01
        -0x84d001
        -0xd16d
        -0x2a00
        -0xff005d
        -0xff0a01
    .end array-data
.end method


# virtual methods
.method public final draw(Landroid/graphics/Canvas;)V
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "canvas"

    invoke-static {v2, v1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    const-string v3, "getBounds(...)"

    invoke-static {v3, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v4

    if-lez v3, :cond_b0

    if-gtz v4, :cond_20

    goto/16 :goto_b0

    :cond_20
    iget-object v5, v0, Lo/w3;->f:Landroid/graphics/Paint;

    iget-object v6, v0, Lo/w3;->g:Landroid/graphics/Paint;

    iget-object v7, v0, Lo/w3;->e:Landroid/graphics/Paint;

    if-lez v3, :cond_6c

    if-lez v4, :cond_6c

    iget v8, v0, Lo/w3;->k:I

    if-ne v3, v8, :cond_33

    iget v8, v0, Lo/w3;->l:I

    if-ne v4, v8, :cond_33

    goto :goto_6c

    :cond_33
    iput v3, v0, Lo/w3;->k:I

    iput v4, v0, Lo/w3;->l:I

    new-instance v8, Landroid/graphics/LinearGradient;

    int-to-float v3, v3

    int-to-float v4, v4

    const v9, -0xf4ddc7

    const v10, -0xdeeec6

    const v11, -0xf3d4d4

    filled-new-array {v9, v10, v11}, [I

    move-result-object v14

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v11, 0x0

    const/4 v15, 0x0

    const/4 v10, 0x0

    move-object v9, v8

    move v12, v3

    move v13, v4

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    new-instance v8, Landroid/graphics/SweepGradient;

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v3, v9

    div-float/2addr v4, v9

    iget-object v9, v0, Lo/w3;->d:[I

    const/4 v10, 0x0

    invoke-direct {v8, v3, v4, v9, v10}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    iput-object v8, v0, Lo/w3;->j:Landroid/graphics/SweepGradient;

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v3, v0, Lo/w3;->j:Landroid/graphics/SweepGradient;

    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :cond_6c
    :goto_6c
    iget v3, v0, Lo/w3;->b:F

    const v4, 0x3f933333    # 1.15f

    mul-float/2addr v3, v4

    iget-object v4, v0, Lo/w3;->h:Landroid/graphics/RectF;

    iget v8, v2, Landroid/graphics/Rect;->left:I

    int-to-float v8, v8

    add-float/2addr v8, v3

    iget v9, v2, Landroid/graphics/Rect;->top:I

    int-to-float v9, v9

    add-float/2addr v9, v3

    iget v10, v2, Landroid/graphics/Rect;->right:I

    int-to-float v10, v10

    sub-float/2addr v10, v3

    iget v11, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v11, v11

    sub-float/2addr v11, v3

    invoke-virtual {v4, v8, v9, v10, v11}, Landroid/graphics/RectF;->set(FFFF)V

    iget v8, v0, Lo/w3;->a:F

    sub-float/2addr v8, v3

    const/high16 v3, 0x40800000    # 4.0f

    cmpg-float v9, v8, v3

    if-gez v9, :cond_91

    move v8, v3

    :cond_91
    iget-object v3, v0, Lo/w3;->j:Landroid/graphics/SweepGradient;

    if-eqz v3, :cond_a7

    iget-object v9, v0, Lo/w3;->i:Landroid/graphics/Matrix;

    iget v10, v0, Lo/w3;->c:F

    invoke-virtual {v2}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v11

    invoke-virtual {v2}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v2

    invoke-virtual {v9, v10, v11, v2}, Landroid/graphics/Matrix;->setRotate(FFF)V

    invoke-virtual {v3, v9}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    :cond_a7
    invoke-virtual {v1, v4, v8, v8, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-virtual {v1, v4, v8, v8, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-virtual {v1, v4, v8, v8, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_b0
    :goto_b0
    return-void
.end method

.method public final getOpacity()I
    .registers 2

    const/4 v0, -0x3

    return v0
.end method

.method public final setAlpha(I)V
    .registers 3

    iget-object v0, p0, Lo/w3;->e:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lo/w3;->g:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lo/w3;->f:Landroid/graphics/Paint;

    mul-int/lit8 p1, p1, 0x5f

    div-int/lit16 p1, p1, 0xff

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public final setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    iget-object v0, p0, Lo/w3;->e:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v0, p0, Lo/w3;->g:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v0, p0, Lo/w3;->f:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
