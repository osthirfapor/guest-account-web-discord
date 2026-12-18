###### Class o.d4 (o.d4)
.class public final Lo/d4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/TextWatcher;


# instance fields
.field public final synthetic a:Ljava/util/ArrayList;

.field public final synthetic b:Lo/p4;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Landroid/widget/TextView;

.field public final synthetic e:Ljava/lang/String;

.field public final synthetic f:Landroid/widget/TextView;

.field public final synthetic g:Lstudio/guild/preview/MainActivity;

.field public final synthetic h:Z

.field public final synthetic i:Lo/p4;

.field public final synthetic j:Ljava/util/LinkedHashSet;


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;Lo/p4;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;Lstudio/guild/preview/MainActivity;ZLo/p4;Ljava/util/LinkedHashSet;)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/d4;->a:Ljava/util/ArrayList;

    iput-object p2, p0, Lo/d4;->b:Lo/p4;

    iput-object p3, p0, Lo/d4;->c:Ljava/lang/String;

    iput-object p4, p0, Lo/d4;->d:Landroid/widget/TextView;

    iput-object p5, p0, Lo/d4;->e:Ljava/lang/String;

    iput-object p6, p0, Lo/d4;->f:Landroid/widget/TextView;

    iput-object p7, p0, Lo/d4;->g:Lstudio/guild/preview/MainActivity;

    iput-boolean p8, p0, Lo/d4;->h:Z

    iput-object p9, p0, Lo/d4;->i:Lo/p4;

    iput-object p10, p0, Lo/d4;->j:Ljava/util/LinkedHashSet;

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
    .registers 15

    iget-object v0, p0, Lo/d4;->a:Ljava/util/ArrayList;

    iget-object v1, p0, Lo/d4;->b:Lo/p4;

    iget-object v2, p0, Lo/d4;->c:Ljava/lang/String;

    iget-object v3, p0, Lo/d4;->d:Landroid/widget/TextView;

    iget-object v5, p0, Lo/d4;->f:Landroid/widget/TextView;

    iget-object v8, p0, Lo/d4;->i:Lo/p4;

    iget-object v9, p0, Lo/d4;->j:Ljava/util/LinkedHashSet;

    iget-object v4, p0, Lo/d4;->e:Ljava/lang/String;

    iget-object v6, p0, Lo/d4;->g:Lstudio/guild/preview/MainActivity;

    iget-boolean v7, p0, Lo/d4;->h:Z

    invoke-static/range {v0 .. v9}, Lstudio/guild/preview/MainActivity;->j0(Ljava/util/List;Lo/p4;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;Lstudio/guild/preview/MainActivity;ZLo/p4;Ljava/util/Set;)Z

    return-void
.end method
