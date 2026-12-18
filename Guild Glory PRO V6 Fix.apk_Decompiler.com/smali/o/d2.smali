###### Class o.d2 (o.d2)
.class public final synthetic Lo/d2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# virtual methods
.method public final onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .registers 4

    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    const/4 p1, 0x4

    if-ne p2, p1, :cond_7

    const/4 p1, 0x1

    goto :goto_8

    :cond_7
    const/4 p1, 0x0

    :goto_8
    return p1
.end method
