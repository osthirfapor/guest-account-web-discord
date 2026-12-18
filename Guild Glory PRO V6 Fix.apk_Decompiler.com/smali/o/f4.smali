###### Class o.f4 (o.f4)
.class public final Lo/f4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/TextWatcher;


# instance fields
.field public final synthetic a:Landroid/widget/LinearLayout;

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Ljava/lang/String;

.field public final synthetic f:Lo/p4;

.field public final synthetic g:Lkotlin/jvm/functions/Function1;


# direct methods
.method public constructor <init>(Landroid/widget/LinearLayout;Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lo/p4;Lkotlin/jvm/functions/Function1;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/f4;->a:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lo/f4;->b:Lstudio/guild/preview/MainActivity;

    iput-object p3, p0, Lo/f4;->c:Ljava/lang/String;

    iput-object p4, p0, Lo/f4;->d:Ljava/lang/String;

    iput-object p5, p0, Lo/f4;->e:Ljava/lang/String;

    iput-object p6, p0, Lo/f4;->f:Lo/p4;

    iput-object p7, p0, Lo/f4;->g:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public final afterTextChanged(Landroid/text/Editable;)V
    .registers 2

    return-void
.end method

.method public final beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method public final onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 13

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_9

    goto :goto_b

    :cond_9
    :goto_9
    move-object v7, p1

    goto :goto_e

    :cond_b
    :goto_b
    const-string p1, ""

    goto :goto_9

    :goto_e
    iget-object v0, p0, Lo/f4;->a:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lo/f4;->d:Ljava/lang/String;

    iget-object v4, p0, Lo/f4;->e:Ljava/lang/String;

    iget-object v5, p0, Lo/f4;->f:Lo/p4;

    iget-object v6, p0, Lo/f4;->g:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lo/f4;->b:Lstudio/guild/preview/MainActivity;

    iget-object v2, p0, Lo/f4;->c:Ljava/lang/String;

    invoke-static/range {v0 .. v7}, Lstudio/guild/preview/MainActivity;->W0(Landroid/widget/LinearLayout;Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lo/p4;Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V

    return-void
.end method
