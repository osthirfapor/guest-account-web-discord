###### Class o.d (o.d)
.class public abstract synthetic Lo/d;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static bridge synthetic a(Landroid/graphics/Insets;)I
    .registers 1

    iget p0, p0, Landroid/graphics/Insets;->top:I

    return p0
.end method

.method public static bridge synthetic b(Lstudio/guild/preview/BotForegroundService;Landroid/app/Notification;)V
    .registers 4

    const/16 v0, 0x1b59

    const/4 v1, 0x1

    invoke-virtual {p0, v0, p1, v1}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;I)V

    return-void
.end method

.method public static bridge synthetic c(Landroid/graphics/Insets;)I
    .registers 1

    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    return p0
.end method
