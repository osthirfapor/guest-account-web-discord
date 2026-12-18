###### Class o.a4 (o.a4)
.class public final Lo/a4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lo/m4;

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lo/m4;Lstudio/guild/preview/MainActivity;Landroid/widget/TextView;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/a4;->a:Lo/m4;

    iput-object p2, p0, Lo/a4;->b:Lstudio/guild/preview/MainActivity;

    iput-object p3, p0, Lo/a4;->c:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    const/4 v0, 0x1

    iget-object v1, p0, Lo/a4;->a:Lo/m4;

    iget-boolean v1, v1, Lo/m4;->a:Z

    if-eqz v1, :cond_6d

    iget-object v1, p0, Lo/a4;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_6d

    iget-object v1, p0, Lo/a4;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_18

    goto :goto_6d

    :cond_18
    iget-object v1, p0, Lo/a4;->c:Landroid/widget/TextView;

    sget-object v2, Lo/n0;->a:Lo/n0;

    sget v2, Lo/n0;->j:I

    if-eqz v2, :cond_6b

    sub-int/2addr v2, v0

    if-eq v2, v0, :cond_54

    const/4 v0, 0x2

    if-eq v2, v0, :cond_49

    const/4 v0, 0x3

    if-eq v2, v0, :cond_3e

    const/4 v0, 0x4

    if-eq v2, v0, :cond_33

    iget-object v0, p0, Lo/a4;->c:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_5e

    :cond_33
    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "mod_phase_deps"

    const-string v2, "Verifying device Python dependencies..."

    invoke-static {v0, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5e

    :cond_3e
    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "mod_phase_init"

    const-string v2, "Starting Python & extracting modules (first boot takes ~30-60s)..."

    invoke-static {v0, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5e

    :cond_49
    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "mod_phase_dl"

    const-string v2, "Downloading encrypted RAM engine from VPS..."

    invoke-static {v0, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5e

    :cond_54
    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "mod_phase_prep"

    const-string v2, "Preparing runtime & verifying device..."

    invoke-static {v0, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_5e
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lo/a4;->b:Lstudio/guild/preview/MainActivity;

    iget-object v0, v0, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    const-wide/16 v1, 0x1c2

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_6b
    const/4 v0, 0x0

    throw v0

    :cond_6d
    :goto_6d
    return-void
.end method
