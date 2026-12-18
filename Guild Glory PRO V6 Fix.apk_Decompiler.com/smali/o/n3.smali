###### Class o.n3 (o.n3)
.class public final synthetic Lo/n3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Landroid/widget/FrameLayout;Landroid/widget/TextView;Lstudio/guild/preview/MainActivity;Landroid/view/View;)V
    .registers 7

    .line 1
    const/4 v0, 0x1

    iput v0, p0, Lo/n3;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/n3;->c:Ljava/lang/Object;

    iput-object p2, p0, Lo/n3;->d:Ljava/lang/Object;

    iput-object p3, p0, Lo/n3;->e:Ljava/lang/Object;

    iput-object p4, p0, Lo/n3;->b:Lstudio/guild/preview/MainActivity;

    iput-object p5, p0, Lo/n3;->f:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Lo/m4;Lo/p4;Lo/p4;Lkotlin/jvm/functions/Function0;)V
    .registers 7

    .line 2
    const/4 v0, 0x0

    iput v0, p0, Lo/n3;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/n3;->b:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/n3;->c:Ljava/lang/Object;

    iput-object p3, p0, Lo/n3;->d:Ljava/lang/Object;

    iput-object p4, p0, Lo/n3;->e:Ljava/lang/Object;

    iput-object p5, p0, Lo/n3;->f:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    const/4 v0, 0x0

    iget v1, p0, Lo/n3;->a:I

    packed-switch v1, :pswitch_data_98

    sget-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v1, p0, Lo/n3;->c:Ljava/lang/Object;

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v3, 0x1a4

    invoke-virtual {v1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    iget-object v1, p0, Lo/n3;->d:Ljava/lang/Object;

    check-cast v1, Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v3, 0x12c

    invoke-virtual {v1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    iget-object v1, p0, Lo/n3;->e:Ljava/lang/Object;

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    const/16 v1, 0xc8

    iget-object v2, p0, Lo/n3;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v2, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    filled-new-array {v0, v1}, [I

    move-result-object v1

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v1

    const-wide/16 v2, 0x3b6

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v2, Lo/i1;

    iget-object v3, p0, Lo/n3;->f:Ljava/lang/Object;

    check-cast v3, Landroid/view/View;

    invoke-direct {v2, v0, v3}, Lo/i1;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :pswitch_71
    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/n3;->c:Ljava/lang/Object;

    check-cast v0, Lo/m4;

    iget-boolean v0, v0, Lo/m4;->a:Z

    iget-object v1, p0, Lo/n3;->d:Ljava/lang/Object;

    check-cast v1, Lo/p4;

    iget-object v1, v1, Lo/p4;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lo/n3;->e:Ljava/lang/Object;

    check-cast v2, Lo/p4;

    iget-object v2, v2, Lo/p4;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lo/n3;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v3, v1, v2, v0}, Lstudio/guild/preview/MainActivity;->d1(Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object v0, p0, Lo/n3;->f:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    if-eqz v0, :cond_97

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_97
    return-void

    :pswitch_data_98
    .packed-switch 0x0
        :pswitch_71
    .end packed-switch
.end method
