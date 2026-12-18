###### Class o.k2 (o.k2)
.class public final synthetic Lo/k2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/view/KeyEvent$Callback;Ljava/lang/Object;I)V
    .registers 4

    .line 1
    iput p3, p0, Lo/k2;->a:I

    iput-object p1, p0, Lo/k2;->b:Ljava/lang/Object;

    iput-object p2, p0, Lo/k2;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lo/p4;Lkotlin/jvm/functions/Function0;)V
    .registers 4

    .line 2
    const/4 v0, 0x2

    iput v0, p0, Lo/k2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/k2;->c:Ljava/lang/Object;

    iput-object p2, p0, Lo/k2;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget p1, p0, Lo/k2;->a:I

    packed-switch p1, :pswitch_data_4e

    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/k2;->c:Ljava/lang/Object;

    check-cast p1, Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_1c

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lo/k2;->b:Ljava/lang/Object;

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void

    :cond_1c
    const-string p1, "dialog"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1

    :pswitch_23
    const/4 p1, 0x0

    iget-object v0, p0, Lo/k2;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/guild/preview/MainActivity;

    iput-boolean p1, v0, Lstudio/guild/preview/MainActivity;->v:Z

    const/16 p1, 0x21

    iget-object v0, p0, Lo/k2;->c:Ljava/lang/Object;

    check-cast v0, Landroid/widget/ScrollView;

    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void

    :pswitch_34
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/k2;->b:Ljava/lang/Object;

    check-cast p1, Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->clear()V

    iget-object p1, p0, Lo/k2;->c:Ljava/lang/Object;

    check-cast p1, Lo/p4;

    iget-object p1, p1, Lo/p4;->a:Ljava/lang/Object;

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_34
        :pswitch_23
    .end packed-switch
.end method
