###### Class studio.guild.preview.MainActivity (studio.guild.preview.MainActivity)
.class public final Lstudio/guild/preview/MainActivity;
.super Landroid/app/Activity;
.source "SourceFile"


# static fields
.field public static volatile A0:Z = false

.field public static volatile B0:Ljava/lang/String; = ""

.field public static volatile C0:Z = false

.field public static volatile D0:Ljava/lang/String; = ""

.field public static volatile E0:Z

.field public static volatile z0:Z


# instance fields
.field public A:Landroid/widget/TextView;

.field public B:Landroid/widget/Button;

.field public C:Landroid/widget/Button;

.field public D:I

.field public E:Landroid/widget/TextView;

.field public F:Landroid/widget/TextView;

.field public G:Landroid/widget/TextView;

.field public H:Landroid/widget/TextView;

.field public I:Landroid/widget/TextView;

.field public J:Landroid/widget/TextView;

.field public K:Landroid/widget/TextView;

.field public L:Landroid/widget/TextView;

.field public M:Landroid/widget/LinearLayout;

.field public N:Landroid/widget/LinearLayout;

.field public O:Landroid/widget/ProgressBar;

.field public P:Landroid/widget/TextView;

.field public Q:Landroid/widget/TextView;

.field public R:Landroid/widget/Button;

.field public S:Ljava/lang/String;

.field public T:Landroid/widget/TextView;

.field public U:J

.field public V:Ljava/lang/String;

.field public W:Ljava/lang/String;

.field public X:Z

.field public Y:Z

.field public Z:Z

.field public final a:I

.field public a0:Z

.field public final b:I

.field public b0:J

.field public final c:I

.field public c0:Z

.field public final d:I

.field public d0:Landroid/app/AlertDialog;

.field public final e:I

.field public e0:Z

.field public final f:Lo/o6;

.field public f0:Landroid/app/AlertDialog;

.field public final g:Landroid/os/Handler;

.field public g0:Landroid/app/AlertDialog;

.field public final h:Ljava/util/concurrent/ExecutorService;

.field public h0:Landroid/app/AlertDialog;

.field public i:Landroid/widget/LinearLayout;

.field public i0:Landroid/widget/EditText;

.field public j:Landroid/widget/LinearLayout;

.field public final j0:Ljava/util/List;

.field public k:Ljava/lang/String;

.field public k0:Z

.field public l:Z

.field public final l0:Lo/b;

.field public m:I

.field public m0:Ljava/lang/String;

.field public n:J

.field public n0:Landroid/app/AlertDialog;

.field public final o:Ljava/util/ArrayList;

.field public final o0:Ljava/util/HashSet;

.field public final p:Ljava/util/LinkedHashMap;

.field public p0:Landroid/app/AlertDialog;

.field public final q:Ljava/util/LinkedHashMap;

.field public final q0:Ljava/util/HashSet;

.field public final r:Ljava/util/LinkedHashMap;

.field public final r0:Ljava/util/List;

.field public final s:Ljava/util/LinkedHashMap;

.field public s0:Landroid/app/AlertDialog;

.field public final t:Ljava/util/LinkedHashMap;

.field public t0:Landroid/app/AlertDialog;

.field public u:Landroid/widget/TextView;

.field public final u0:Ljava/lang/String;

.field public v:Z

.field public final v0:Lo/j;

.field public w:Landroid/widget/TextView;

.field public w0:Landroid/widget/ImageView;

.field public x:Landroid/widget/TextView;

.field public x0:F

.field public y:Landroid/widget/TextView;

.field public y0:Ljava/lang/Boolean;

.field public z:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .registers 24

    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Landroid/app/Activity;-><init>()V

    const/16 v1, 0x20

    const/16 v2, 0x15

    const/16 v3, 0x11

    invoke-static {v2, v3, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    iput v1, v0, Lstudio/guild/preview/MainActivity;->a:I

    const/16 v1, 0x3a

    const/16 v2, 0x2c

    const/16 v3, 0x24

    invoke-static {v2, v3, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    iput v1, v0, Lstudio/guild/preview/MainActivity;->b:I

    const/16 v1, 0x85

    const/16 v2, 0xff

    const/16 v3, 0xbb

    invoke-static {v2, v3, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    iput v1, v0, Lstudio/guild/preview/MainActivity;->c:I

    const/16 v1, 0xf3

    const/16 v2, 0xfd

    const/16 v3, 0xf5

    invoke-static {v2, v3, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    iput v1, v0, Lstudio/guild/preview/MainActivity;->d:I

    const/16 v1, 0xd0

    const/16 v2, 0xca

    const/16 v3, 0xb9

    invoke-static {v2, v3, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    iput v1, v0, Lstudio/guild/preview/MainActivity;->e:I

    new-instance v1, Lo/l1;

    const/16 v2, 0x1c

    invoke-direct {v1, v0, v2}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    new-instance v2, Lo/o6;

    invoke-direct {v2, v1}, Lo/o6;-><init>(Lo/l1;)V

    iput-object v2, v0, Lstudio/guild/preview/MainActivity;->f:Lo/o6;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, v0, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iput-object v1, v0, Lstudio/guild/preview/MainActivity;->h:Ljava/util/concurrent/ExecutorService;

    const-string v1, "Home"

    iput-object v1, v0, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lstudio/guild/preview/MainActivity;->o:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, v0, Lstudio/guild/preview/MainActivity;->p:Ljava/util/LinkedHashMap;

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, v0, Lstudio/guild/preview/MainActivity;->q:Ljava/util/LinkedHashMap;

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, v0, Lstudio/guild/preview/MainActivity;->r:Ljava/util/LinkedHashMap;

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, v0, Lstudio/guild/preview/MainActivity;->s:Ljava/util/LinkedHashMap;

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, v0, Lstudio/guild/preview/MainActivity;->t:Ljava/util/LinkedHashMap;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lstudio/guild/preview/MainActivity;->v:Z

    const/4 v2, -0x1

    iput v2, v0, Lstudio/guild/preview/MainActivity;->D:I

    const-string v2, "IND"

    iput-object v2, v0, Lstudio/guild/preview/MainActivity;->S:Ljava/lang/String;

    const-string v3, ""

    iput-object v3, v0, Lstudio/guild/preview/MainActivity;->V:Ljava/lang/String;

    iput-object v3, v0, Lstudio/guild/preview/MainActivity;->W:Ljava/lang/String;

    new-instance v4, Lo/j4;

    const-string v3, "BD"

    const-string v5, "Bangladesh"

    invoke-direct {v4, v3, v5}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v5, Lo/j4;

    const-string v3, "India"

    invoke-direct {v5, v2, v3}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v6, Lo/j4;

    const-string v2, "ID"

    const-string v3, "Indonesia"

    invoke-direct {v6, v2, v3}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v7, Lo/j4;

    const-string v2, "SG"

    const-string v3, "Singapore"

    invoke-direct {v7, v2, v3}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v8, Lo/j4;

    const-string v2, "TH"

    const-string v3, "Thailand"

    invoke-direct {v8, v2, v3}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v9, Lo/j4;

    const-string v2, "MY"

    const-string v3, "Malaysia"

    invoke-direct {v9, v2, v3}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v10, Lo/j4;

    const-string v2, "VN"

    const-string v3, "Vietnam"

    invoke-direct {v10, v2, v3}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v11, Lo/j4;

    const-string v2, "PH"

    const-string v3, "Philippines"

    invoke-direct {v11, v2, v3}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v12, Lo/j4;

    const-string v2, "PK"

    const-string v3, "Pakistan"

    invoke-direct {v12, v2, v3}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v13, Lo/j4;

    const-string v2, "ME"

    const-string v3, "Middle East"

    invoke-direct {v13, v2, v3}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v14, Lo/j4;

    const-string v2, "BR"

    const-string v3, "Brazil"

    invoke-direct {v14, v2, v3}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v15, Lo/j4;

    const-string v2, "US"

    const-string v3, "United States"

    invoke-direct {v15, v2, v3}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v2, Lo/j4;

    const-string v3, "NA"

    move-object/from16 v22, v1

    const-string v1, "North America"

    invoke-direct {v2, v3, v1}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lo/j4;

    const-string v3, "SAC"

    const-string v0, "South America"

    invoke-direct {v1, v3, v0}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lo/j4;

    const-string v3, "TW"

    move-object/from16 v17, v1

    const-string v1, "Taiwan"

    invoke-direct {v0, v3, v1}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lo/j4;

    const-string v3, "RU"

    move-object/from16 v18, v0

    const-string v0, "Russia"

    invoke-direct {v1, v3, v0}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lo/j4;

    const-string v3, "CIS"

    invoke-direct {v0, v3, v3}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v3, Lo/j4;

    move-object/from16 v20, v0

    const-string v0, "EU"

    move-object/from16 v19, v1

    const-string v1, "Europe"

    invoke-direct {v3, v0, v1}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 v16, v2

    move-object/from16 v21, v3

    filled-new-array/range {v4 .. v21}, [Lo/j4;

    move-result-object v0

    invoke-static {v0}, Lo/m;->t([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    move-object/from16 v1, p0

    iput-object v0, v1, Lstudio/guild/preview/MainActivity;->j0:Ljava/util/List;

    new-instance v0, Lo/b;

    invoke-direct {v0}, Lo/b;-><init>()V

    iput-object v0, v1, Lstudio/guild/preview/MainActivity;->l0:Lo/b;

    move-object/from16 v0, v22

    iput-object v0, v1, Lstudio/guild/preview/MainActivity;->m0:Ljava/lang/String;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, v1, Lstudio/guild/preview/MainActivity;->o0:Ljava/util/HashSet;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, v1, Lstudio/guild/preview/MainActivity;->q0:Ljava/util/HashSet;

    new-instance v0, Lo/p6;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v3, "NextDNS"

    const-string v4, "c7c1e5.dns.nextdns.io"

    invoke-direct {v0, v3, v4, v2}, Lo/p6;-><init>(Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v2, Lo/p6;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v4, "Cloudflare"

    const-string v5, "one.one.one.one"

    invoke-direct {v2, v4, v5, v3}, Lo/p6;-><init>(Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v4, Lo/p6;

    const-string v5, "dns.adguard-dns.com"

    const-string v6, "AdGuard DNS"

    invoke-direct {v4, v6, v5, v3}, Lo/p6;-><init>(Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v5, Lo/p6;

    const-string v6, "dns.google"

    const-string v7, "Google DNS"

    invoke-direct {v5, v7, v6, v3}, Lo/p6;-><init>(Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v6, Lo/p6;

    const-string v7, "dns.quad9.net"

    const-string v8, "Quad9"

    invoke-direct {v6, v8, v7, v3}, Lo/p6;-><init>(Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/Object;)V

    filled-new-array {v0, v2, v4, v5, v6}, [Lo/p6;

    move-result-object v0

    invoke-static {v0}, Lo/m;->t([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lstudio/guild/preview/MainActivity;->r0:Ljava/util/List;

    const-string v0, "0.8.0"

    iput-object v0, v1, Lstudio/guild/preview/MainActivity;->u0:Ljava/lang/String;

    new-instance v0, Lo/j;

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lo/j;-><init>(Landroid/content/ContextWrapper;I)V

    iput-object v0, v1, Lstudio/guild/preview/MainActivity;->v0:Lo/j;

    return-void
.end method

.method public static A(Landroid/app/Dialog;)V
    .registers 2

    if-nez p0, :cond_3

    return-void

    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_c

    :catchall_c
    :cond_c
    return-void
.end method

.method public static A0(Lstudio/guild/preview/MainActivity;)V
    .registers 8

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    if-nez v0, :cond_8

    goto :goto_5d

    :cond_8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lstudio/guild/preview/MainActivity;->l0:Lo/b;

    monitor-enter v2

    :goto_f
    :try_start_f
    iget-object v3, p0, Lstudio/guild/preview/MainActivity;->l0:Lo/b;

    invoke-virtual {v3}, Lo/b;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_44

    iget-object v3, p0, Lstudio/guild/preview/MainActivity;->l0:Lo/b;

    invoke-virtual {v3}, Lo/b;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3c

    iget-object v4, v3, Lo/b;->b:[Ljava/lang/Object;

    iget v3, v3, Lo/b;->a:I

    aget-object v3, v4, v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    sub-long v3, v0, v3

    const-wide/32 v5, 0xea60

    cmp-long v3, v3, v5

    if-ltz v3, :cond_44

    iget-object v3, p0, Lstudio/guild/preview/MainActivity;->l0:Lo/b;

    invoke-virtual {v3}, Lo/b;->removeFirst()Ljava/lang/Object;

    goto :goto_f

    :catchall_3a
    move-exception p0

    goto :goto_5e

    :cond_3c
    new-instance p0, Ljava/util/NoSuchElementException;

    const-string v0, "ArrayDeque is empty."

    invoke-direct {p0, v0}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_44
    iget-object v3, p0, Lstudio/guild/preview/MainActivity;->l0:Lo/b;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v3, v0}, Lo/b;->addLast(Ljava/lang/Object;)V
    :try_end_4d
    .catchall {:try_start_f .. :try_end_4d} :catchall_3a

    monitor-exit v2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lo/w2;

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-direct {v1, p0, v2, v3}, Lo/w2;-><init>(Lstudio/guild/preview/MainActivity;Lkotlin/jvm/functions/Function0;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :goto_5d
    return-void

    :goto_5e
    monitor-exit v2

    throw p0
.end method

.method public static final C0(Landroid/widget/LinearLayout;Lstudio/guild/preview/MainActivity;)V
    .registers 5

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v1, 0x36d5bfff

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p1

    const/4 v2, -0x1

    invoke-direct {v1, v2, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public static final D0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;IILjava/lang/String;)Lo/j4;
    .registers 12

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0xe

    invoke-virtual {p0, p3, v1}, Lstudio/guild/preview/MainActivity;->N0(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setElevation(F)V

    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    const/16 v3, 0xa

    invoke-virtual {p0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {p0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v0, v2, v4, v1, v5}, Landroid/view/View;->setPadding(IIII)V

    const/16 v1, 0xb

    iget v2, p0, Lstudio/guild/preview/MainActivity;->e:I

    const/4 v4, 0x1

    invoke-virtual {p0, p2, v1, v2, v4}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v0, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string p2, "0"

    invoke-virtual {p0, p2, p4, p3, v4}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v0, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 p3, 0x0

    if-eqz p5, :cond_66

    invoke-virtual {p0, p5, v3, v2, v4}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p4

    invoke-virtual {p4, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {p4, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/4 p5, 0x2

    invoke-virtual {p0, p5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p0

    invoke-virtual {p4, p3, p0, p3, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, p4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_67

    :cond_66
    const/4 p4, 0x0

    :goto_67
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p5, -0x1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, p3, p5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v0, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p0, Lo/j4;

    invoke-direct {p0, p2, p4}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method public static E(I)Ljava/lang/String;
    .registers 2

    if-gez p0, :cond_3

    const/4 p0, 0x0

    :cond_3
    div-int/lit8 v0, p0, 0x3c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    rem-int/lit8 p0, p0, 0x3c

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%02d:%02d"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic E0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Lo/j4;
    .registers 10

    const/16 v4, 0x14

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    invoke-static/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->D0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;IILjava/lang/String;)Lo/j4;

    move-result-object p0

    return-object p0
.end method

.method public static final F0(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;
    .registers 10

    const/4 v0, 0x0

    const/16 v1, 0x11

    invoke-static {p0, v0, v1}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x73

    const/16 v3, 0x38

    const/16 v4, 0xd9

    const/16 v5, 0xff

    invoke-static {v2, v3, v4, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    const/16 v3, 0xc

    invoke-virtual {p0, v2, v3}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setElevation(F)V

    const/16 v2, 0xa

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/view/View;->setPadding(IIII)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setFocusable(Z)V

    new-instance v3, Lo/h1;

    const/4 v4, 0x0

    invoke-direct {v3, p3, v4}, Lo/h1;-><init>(Lkotlin/jvm/functions/Function0;I)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p3, Landroid/widget/ImageView;

    invoke-direct {p3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v3, 0x7f020006

    invoke-virtual {p3, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x12

    invoke-virtual {p0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {p0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x8

    invoke-virtual {p0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v1, p3, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object p3

    const/16 v3, 0xe

    iget v4, p0, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {p0, p1, v3, v4, v2}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 p1, 0xb

    iget v2, p0, Lstudio/guild/preview/MainActivity;->c:I

    invoke-virtual {p0, p2, p1, v2, v0}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v1, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object v1
.end method

.method public static final G0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;ILkotlin/jvm/functions/Function0;)V
    .registers 16

    const/4 v0, 0x0

    const/16 v1, 0x10

    invoke-static {p0, v0, v1}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0x38

    invoke-virtual {p0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setMinimumHeight(I)V

    const/4 v3, 0x4

    invoke-virtual {p0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-virtual {p0, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {p0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    invoke-virtual {p0, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-virtual {v2, v4, v6, v7, v8}, Landroid/view/View;->setPadding(IIII)V

    const/4 v4, 0x1

    if-eqz p6, :cond_38

    invoke-virtual {v2, v4}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setFocusable(Z)V

    new-instance v6, Lo/h1;

    const/4 v7, 0x4

    invoke-direct {v6, p6, v7}, Lo/h1;-><init>(Lkotlin/jvm/functions/Function0;I)V

    invoke-virtual {v2, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_38
    if-eqz p6, :cond_43

    new-instance v6, Lo/s0;

    const/4 v7, 0x1

    invoke-direct {v6, v7}, Lo/s0;-><init>(I)V

    invoke-virtual {v2, v6}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_43
    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v6

    iget v7, p0, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {p0, p2, v1, v7, v4}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v6, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v6, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p2, v0, p3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v2, v6, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p4, :cond_99

    const/16 p2, 0xc

    invoke-virtual {p0, p4, p2, p5, v4}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    iget p3, p0, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {p0, p3, v5}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    invoke-virtual {p0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p4

    const p5, -0xaebda2

    invoke-virtual {p3, p4, p5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 p3, 0xa

    invoke-virtual {p0, p3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p4

    invoke-virtual {p0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p5

    invoke-virtual {p0, p3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p3

    invoke-virtual {p0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p0

    invoke-virtual {p2, p4, p5, p3, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v2, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_ac

    :cond_99
    if-eqz p6, :cond_ac

    const p2, 0x22ffbb85

    const p3, 0x66ffbb85

    iget p4, p0, Lstudio/guild/preview/MainActivity;->c:I

    const/16 p5, 0x20

    invoke-virtual {p0, p4, p2, p3, p5}, Lstudio/guild/preview/MainActivity;->z0(IIII)Landroid/widget/FrameLayout;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_ac
    :goto_ac
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method public static final H(Landroid/widget/EditText;Landroid/widget/LinearLayout;Lstudio/guild/preview/MainActivity;Landroid/widget/TextView;Landroid/widget/CheckBox;Landroid/content/SharedPreferences;Lo/p4;)V
    .registers 16

    const/4 v0, 0x6

    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    const/16 v3, 0xe

    const/4 v5, 0x0

    const/16 v6, 0xff

    if-nez v1, :cond_7f

    iget p4, p2, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {p2, p4, v3}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p4

    invoke-virtual {p2, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p5

    const/16 p6, 0x6b

    const/16 v1, 0x86

    invoke-static {v6, p6, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p6

    invoke-virtual {p4, p5, p6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {p1, p4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p4

    invoke-virtual {p2, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p5

    int-to-float p5, p5

    invoke-virtual {p4, p5}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p4

    const-wide/16 p5, 0x37

    invoke-virtual {p4, p5, p6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p4

    new-instance p5, Lo/j0;

    invoke-direct {p5, p1, p2, v0}, Lo/j0;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p4, p5}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    sget-object p1, Lo/a;->a:Lo/a;

    const-string p1, "gate_err_empty_msg"

    const-string p4, "Key not entered! Please enter your access key."

    invoke-static {p1, p4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/16 p4, 0x6e

    const/16 p5, 0x82

    invoke-static {v6, p4, p5}, Landroid/graphics/Color;->rgb(III)I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p3, "gate_err_empty"

    const-string p4, "Enter key"

    invoke-static {p3, p4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Landroid/widget/TextView;->setError(Ljava/lang/CharSequence;)V

    invoke-static {p2, p1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_7f
    iget v0, p2, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {p2, v0, v3}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p2, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    const v2, -0x9aa88d

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const-string p1, "input_method"

    invoke-virtual {p2, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"

    invoke-static {v0, p1}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p0

    invoke-virtual {p1, p0, v5}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    invoke-virtual {p4}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v7

    invoke-interface {p5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-nez v7, :cond_b5

    const-string p1, "Key"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_b5
    const-string p1, "Remember"

    invoke-interface {p0, p1, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p0, p6, Lo/p4;->a:Ljava/lang/Object;

    const/4 p1, 0x0

    const-string p4, "authBtn"

    if-eqz p0, :cond_104

    check-cast p0, Landroid/widget/Button;

    invoke-virtual {p0, v5}, Landroid/view/View;->setEnabled(Z)V

    iget-object p0, p6, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p0, :cond_100

    check-cast p0, Landroid/widget/Button;

    const p1, 0x3f19999a    # 0.6f

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    const/16 p0, 0x38

    const/16 p1, 0xd9

    invoke-static {p0, p1, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object p0, Lo/a;->a:Lo/a;

    const-string p0, "gate_authorizing"

    const-string p1, "AUTHORIZING..."

    invoke-static {p0, p1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance p0, Ljava/lang/Thread;

    new-instance p1, Lo/y1;

    move-object v2, p1

    move-object v3, p2

    move-object v5, p5

    move-object v6, p3

    move-object v8, p6

    invoke-direct/range {v2 .. v8}, Lo/y1;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Landroid/content/SharedPreferences;Landroid/widget/TextView;ZLo/p4;)V

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    return-void

    :cond_100
    invoke-static {p4}, Lo/a1;->m(Ljava/lang/String;)V

    throw p1

    :cond_104
    invoke-static {p4}, Lo/a1;->m(Ljava/lang/String;)V

    throw p1
.end method

.method public static synthetic H0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;I)V
    .registers 13

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-static/range {v0 .. v6}, Lstudio/guild/preview/MainActivity;->G0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;ILkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method public static final I(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;
    .registers 11

    const/4 v0, 0x0

    const/16 v1, 0x11

    invoke-static {p0, v0, v1}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v1

    const v2, -0x94a97b

    const/16 v3, 0xc

    invoke-virtual {p0, v2, v3}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v2, 0xa

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const/16 v4, 0x9

    invoke-virtual {p0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {p0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v1, v3, v5, v6, v4}, Landroid/view/View;->setPadding(IIII)V

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setFocusable(Z)V

    new-instance v4, Lo/h1;

    const/4 v5, 0x1

    invoke-direct {v4, p3, v5}, Lo/h1;-><init>(Lkotlin/jvm/functions/Function0;I)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p3, Lo/s0;

    const/4 v4, 0x1

    invoke-direct {p3, v4}, Lo/s0;-><init>(I)V

    invoke-virtual {v1, p3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance p3, Landroid/widget/ImageView;

    invoke-direct {p3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v4, 0x7f020006

    invoke-virtual {p3, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x12

    invoke-virtual {p0, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {p0, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x8

    invoke-virtual {p0, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v1, p3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object p3

    const/16 v4, 0xff

    const/16 v5, 0x38

    const/16 v6, 0xd9

    invoke-static {v5, v6, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    const/16 v5, 0xd

    invoke-virtual {p0, p1, v5, v4, v3}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {p3, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget p1, p0, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {p0, p2, v2, p1, v0}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Landroid/view/View;->setTextDirection(I)V

    invoke-virtual {p3, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v1, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object v1
.end method

.method public static P()Lorg/json/JSONArray;
    .registers 2

    sget-object v0, Lo/n0;->a:Lo/n0;

    sget-object v0, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v1, "guilds"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_11

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :cond_11
    return-object v0
.end method

.method public static P0(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V
    .registers 16

    const/4 v0, 0x6

    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "btn_delete"

    const-string v2, "Delete"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_134

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_19

    goto/16 :goto_134

    :cond_19
    const/16 v2, 0xff

    const/16 v3, 0x6b

    const/16 v4, 0x86

    invoke-static {v2, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    const/16 v6, 0xcd

    const/16 v7, 0x41

    const/16 v8, 0x58

    invoke-static {v6, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v6

    const/16 v7, 0xb9

    const/16 v8, 0x55

    invoke-static {v7, v8, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    const/16 v8, 0x16

    invoke-virtual {p0, v7, v8}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v7, 0x14

    invoke-virtual {p0, v6, v7}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    const/16 v8, 0xa

    invoke-virtual {p0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v6, v9}, Landroid/view/View;->setElevation(F)V

    const/16 v9, 0xb

    const/4 v10, 0x1

    invoke-virtual {p0, p1, v9, v5, v10}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v5, 0x26

    invoke-static {v5, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    const/16 v3, 0x63

    invoke-virtual {p0, v2, v3}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    const/4 v3, 0x4

    invoke-virtual {p0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {p0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {p0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {p1, v2, v4, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, p1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, v6, v8}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    iget p1, p0, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {p0, p2, v7, p1, v10}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v6, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {p0, v6, v0}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const/16 p2, 0xe

    iget v2, p0, Lstudio/guild/preview/MainActivity;->e:I

    const/4 v3, 0x0

    invoke-virtual {p0, p3, p2, v2, v3}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v6, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 p2, 0x10

    invoke-virtual {p0, v6, p2}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance p2, Lo/p4;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v5, "btn_cancel"

    const-string v7, "Cancel"

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {v5, v7, v4, v3, v8}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget v2, p0, Lstudio/guild/preview/MainActivity;->a:I

    const/16 v5, 0xc

    invoke-virtual {p0, v2, v5}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {p0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const v7, -0xaebda2

    invoke-virtual {v2, v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v4, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Lo/m1;

    invoke-direct {v2, p2, v0}, Lo/m1;-><init>(Lo/p4;I)V

    invoke-virtual {v4, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setAllCaps(Z)V

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->O()Landroid/graphics/drawable/LayerDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p1, Lo/k2;

    invoke-direct {p1, p2, p4}, Lo/k2;-><init>(Lo/p4;Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p4, 0x2c

    invoke-virtual {p0, p4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p1, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {p3, v4, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, p4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p4

    invoke-direct {p1, v3, p4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p3, v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v6, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {p0, v6, v10}, Lstudio/guild/preview/MainActivity;->Y0(Landroid/widget/LinearLayout;Z)Landroid/app/AlertDialog;

    move-result-object p0

    iput-object p0, p2, Lo/p4;->a:Ljava/lang/Object;

    :cond_134
    :goto_134
    return-void
.end method

.method public static final U(Ljava/util/LinkedHashMap;Lorg/json/JSONObject;)V
    .registers 11

    if-nez p1, :cond_3

    return-void

    :cond_3
    const-string v0, "modules"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-nez p1, :cond_c

    return-void

    :cond_c
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_12
    if-ge v2, v0, :cond_7e

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_1b

    goto :goto_7b

    :cond_1b
    const-string v4, "name"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "installed"

    invoke-virtual {v3, v5, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    const-string v7, "version"

    const-string v8, ""

    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    if-eqz v4, :cond_7b

    if-eqz v6, :cond_56

    invoke-static {v3}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_4f

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4f

    const-string v5, "v"

    invoke-virtual {v5, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_60

    :cond_4f
    sget-object v3, Lo/a;->a:Lo/a;

    const-string v3, "mod_installed"

    const-string v5, "Installed"

    goto :goto_5c

    :cond_56
    sget-object v3, Lo/a;->a:Lo/a;

    const-string v3, "mod_missing"

    const-string v5, "Missing"

    :goto_5c
    invoke-static {v3, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_60
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v6, :cond_70

    const/16 v3, 0x9a

    const/16 v5, 0x34

    const/16 v6, 0xe3

    invoke-static {v5, v6, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    goto :goto_78

    :cond_70
    const/16 v3, 0xff

    const/16 v5, 0x6e

    invoke-static {v3, v5, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    :goto_78
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_7b
    :goto_7b
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_7e
    return-void
.end method

.method public static final V(Lstudio/guild/preview/MainActivity;ZLjava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .registers 14

    const/4 v0, 0x1

    invoke-static {p0, v0, v0}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v1

    iget v2, p0, Lstudio/guild/preview/MainActivity;->a:I

    const/16 v3, 0xa

    invoke-virtual {p0, v2, v3}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {p0, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const v5, -0xaebda2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x6

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-virtual {p0, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {p0, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v1, v4, v6, v2, v5}, Landroid/view/View;->setPadding(IIII)V

    const/16 v2, 0xb

    iget v4, p0, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {p0, p4, v2, v4, v0}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p4

    const/16 v2, 0x11

    invoke-virtual {p4, v2}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p4, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p4, 0x4

    invoke-virtual {p0, v1, p4}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    if-eqz p1, :cond_6f

    const-string p4, "ram_engine"

    invoke-static {p3, p4}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_68

    sget-object p4, Lo/a;->a:Lo/a;

    const-string p4, "mod_ram_pill"

    const-string v5, "100% RAM"

    :goto_63
    invoke-static {p4, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    goto :goto_79

    :cond_68
    sget-object p4, Lo/a;->a:Lo/a;

    const-string p4, "mod_installed"

    const-string v5, "Installed"

    goto :goto_63

    :cond_6f
    sget-object p4, Lo/a;->a:Lo/a;

    const-string p4, "mod_pending"

    const-string v5, "Pending"

    invoke-static {p4, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    :goto_79
    if-eqz p1, :cond_86

    const/16 p1, 0x9a

    const/16 v5, 0x34

    const/16 v8, 0xe3

    :goto_81
    invoke-static {v5, v8, p1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    goto :goto_8d

    :cond_86
    const/16 p1, 0x5a

    const/16 v5, 0xff

    const/16 v8, 0xb4

    goto :goto_81

    :goto_8d
    invoke-virtual {p0, p4, v3, p1, v0}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {p0, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-interface {p2, p3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method public static final W0(Landroid/widget/LinearLayout;Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lo/p4;Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p0 .. p0}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-static/range {p7 .. p7}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "toLowerCase(...)"

    invoke-static {v3, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v4, v1, Lstudio/guild/preview/MainActivity;->j0:Ljava/util/List;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_25
    :goto_25
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_61

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lo/j4;

    iget-object v8, v7, Lo/j4;->a:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v7, v7, Lo/j4;->b:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_41

    goto :goto_5d

    :cond_41
    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v8, v2}, Lo/e6;->w(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_5d

    invoke-virtual {v7, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v7, v2}, Lo/e6;->w(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_25

    :cond_5d
    :goto_5d
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_25

    :cond_61
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_7e

    sget-object v2, Lo/a;->a:Lo/a;

    const-string v2, "srv_no_match"

    const-string v4, "No matching server found."

    invoke-static {v2, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0xd

    iget v5, v1, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v1, v2, v4, v5, v3}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    :cond_7e
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_82
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_185

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lo/j4;

    iget-object v5, v4, Lo/j4;->a:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v4, v4, Lo/j4;->b:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-static/range {p2 .. p2}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "toUpperCase(...)"

    invoke-static {v7, v6}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v5, v6}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    move-object/from16 v7, p3

    invoke-static {v5, v7}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual {v1, v5}, Lstudio/guild/preview/MainActivity;->J0(Ljava/lang/String;)I

    move-result v9

    const/16 v10, 0x10

    invoke-static {v1, v3, v10}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v10

    iget v11, v1, Lstudio/guild/preview/MainActivity;->a:I

    if-eqz v6, :cond_c5

    const v12, -0xc4d2b3

    goto :goto_c6

    :cond_c5
    move v12, v11

    :goto_c6
    const/16 v13, 0xc

    invoke-virtual {v1, v12, v13}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    const/4 v14, 0x1

    invoke-virtual {v1, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    if-eqz v6, :cond_d5

    move v3, v9

    goto :goto_da

    :cond_d5
    const v16, -0xaebda2

    move/from16 v3, v16

    :goto_da
    invoke-virtual {v12, v15, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v10, v12}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const/16 v12, 0xa

    invoke-virtual {v1, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v1, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-virtual {v1, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    invoke-virtual {v10, v3, v15, v13, v14}, Landroid/view/View;->setPadding(IIII)V

    new-instance v3, Lo/f1;

    move-object/from16 v13, p5

    move-object/from16 v14, p6

    invoke-direct {v3, v13, v14, v5}, Lo/f1;-><init>(Lo/p4;Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V

    invoke-virtual {v10, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual/range {p1 .. p1}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v3

    if-eqz v6, :cond_109

    move v6, v9

    goto :goto_10b

    :cond_109
    iget v6, v1, Lstudio/guild/preview/MainActivity;->d:I

    :goto_10b
    const/16 v15, 0xf

    const/4 v12, 0x1

    invoke-virtual {v1, v4, v15, v6, v12}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 v4, 0xb

    if-eqz v8, :cond_138

    sget-object v6, Lo/a;->a:Lo/a;

    const-string v6, "srv_auto_ip_row"

    filled-new-array/range {p4 .. p4}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v6, v8}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/16 v8, 0x9a

    const/16 v12, 0x34

    const/16 v15, 0xe3

    invoke-static {v12, v15, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    const/4 v12, 0x0

    invoke-virtual {v1, v6, v4, v8, v12}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_139

    :cond_138
    const/4 v12, 0x0

    :goto_139
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v6, v12, v8, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v15, 0x8

    invoke-virtual {v1, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v6, v12}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v10, v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v3, 0x1

    invoke-virtual {v1, v5, v4, v11, v3}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v9, v15}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v4, 0xa

    invoke-virtual {v1, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const/4 v6, 0x4

    invoke-virtual {v1, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v1, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v1, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v3, v5, v9, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v10, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v4, 0x7

    invoke-virtual {v1, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v10, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v3, 0x0

    goto/16 :goto_82

    :cond_185
    return-void
.end method

.method public static X(Ljava/lang/String;)Lo/j4;
    .registers 8

    const-string v0, ""

    if-nez p0, :cond_5

    move-object p0, v0

    :cond_5
    invoke-static {p0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1b

    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lo/j4;

    invoke-direct {v1, p0, v0}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :cond_1b
    invoke-static {}, Lstudio/guild/preview/MainActivity;->P()Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_25
    if-ge v4, v2, :cond_79

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_2e

    goto :goto_76

    :cond_2e
    const-string v6, "guild_id"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, p0}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_76

    const-string p0, "invalid"

    invoke-virtual {v5, p0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_54

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "guild_invalid_play_lock"

    const-string v1, "Invalid Guild ID"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lo/j4;

    invoke-direct {v1, p0, v0}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :cond_54
    const-string p0, "rejoin_pending"

    invoke-virtual {v5, p0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_6e

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "guild_rejoin_play_lock"

    const-string v1, "Re-join Guild First"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lo/j4;

    invoke-direct {v1, p0, v0}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :cond_6e
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lo/j4;

    invoke-direct {v1, p0, v0}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :cond_76
    :goto_76
    add-int/lit8 v4, v4, 0x1

    goto :goto_25

    :cond_79
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lo/j4;

    invoke-direct {v1, p0, v0}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1
.end method

.method public static final X0(Lo/m4;Lo/m4;Lstudio/guild/preview/MainActivity;)V
    .registers 5

    iget-boolean p0, p0, Lo/m4;->a:Z

    if-eqz p0, :cond_36

    iget-boolean p0, p1, Lo/m4;->a:Z

    if-eqz p0, :cond_36

    invoke-virtual {p2}, Landroid/app/Activity;->isFinishing()Z

    move-result p0

    if-nez p0, :cond_36

    invoke-virtual {p2}, Landroid/app/Activity;->isDestroyed()Z

    move-result p0

    if-eqz p0, :cond_15

    goto :goto_36

    :cond_15
    invoke-virtual {p2}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xfa

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Lo/r1;

    const/16 v0, 0xc

    invoke-direct {p1, p2, v0}, Lo/r1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_36
    :goto_36
    return-void
.end method

.method public static synthetic Z(Lstudio/guild/preview/MainActivity;Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic b(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/Button;
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, p3}, Lstudio/guild/preview/MainActivity;->a(Landroid/widget/LinearLayout;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic b0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;II)V
    .registers 11

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    return-void
.end method

.method public static c()Lorg/json/JSONObject;
    .registers 7

    sget-object v0, Lo/n0;->a:Lo/n0;

    sget-object v0, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v1, "active_guild_id"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lstudio/guild/preview/MainActivity;->P()Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_16
    if-ge v4, v2, :cond_2c

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "guild_id"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v0}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_29

    return-object v5

    :cond_29
    add-int/lit8 v4, v4, 0x1

    goto :goto_16

    :cond_2c
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_37

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_38

    :cond_37
    const/4 v0, 0x0

    :goto_38
    return-object v0
.end method

.method public static c1(Ljava/lang/String;)I
    .registers 4

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x32

    const/16 v2, 0x91

    sparse-switch v0, :sswitch_data_7a

    goto :goto_6a

    :sswitch_c
    const-string v0, "STARTING"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_30

    goto :goto_6a

    :sswitch_15
    const-string v0, "IN_MATCH"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6e

    goto :goto_6a

    :sswitch_1e
    const-string v0, "SEARCHING"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6a

    goto :goto_6e

    :sswitch_27
    const-string v0, "CONNECTING"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_30

    goto :goto_6a

    :cond_30
    const/16 p0, 0xd2

    invoke-static {p0, v2, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    goto :goto_78

    :sswitch_37
    const-string v0, "INCOMPLETE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_40

    goto :goto_6a

    :cond_40
    const/16 p0, 0xe1

    invoke-static {p0, v2, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    goto :goto_78

    :sswitch_47
    const-string v0, "STOPPED"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_50

    goto :goto_6a

    :cond_50
    const/16 p0, 0xb9

    const/16 v0, 0x55

    invoke-static {p0, v0, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    goto :goto_78

    :sswitch_59
    const-string v0, "IN_TEAM"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6e

    goto :goto_6a

    :sswitch_62
    const-string v0, "ONLINE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6e

    :cond_6a
    :goto_6a
    const p0, -0xaebda2

    goto :goto_78

    :cond_6e
    :goto_6e
    const/16 p0, 0x6e

    const/16 v0, 0x2d

    const/16 v1, 0xa5

    invoke-static {v0, v1, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    :goto_78
    return p0

    nop

    :sswitch_data_7a
    .sparse-switch
        -0x74c255ad -> :sswitch_62
        -0x5fdd26c9 -> :sswitch_59
        -0x4584e253 -> :sswitch_47
        -0x1f49caa2 -> :sswitch_37
        -0x11519548 -> :sswitch_27
        0x1015811a -> :sswitch_1e
        0x63d41e0b -> :sswitch_15
        0x7d22d040 -> :sswitch_c
    .end sparse-switch
.end method

.method public static d()Lorg/json/JSONArray;
    .registers 2

    sget-object v0, Lo/n0;->a:Lo/n0;

    sget-object v0, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v1, "teams"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_11

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :cond_11
    return-object v0
.end method

.method public static d0(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "toUpperCase(...)"

    invoke-static {v0, p0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v1, "IND"

    const-string v2, "TW"

    sparse-switch v0, :sswitch_data_368

    goto/16 :goto_366

    :sswitch_20
    const-string v0, "YE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_364

    goto/16 :goto_366

    :sswitch_2a
    const-string v0, "VN"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34

    goto/16 :goto_366

    :cond_34
    move-object v1, v0

    goto/16 :goto_366

    :sswitch_37
    const-string v0, "VE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34c

    goto/16 :goto_366

    :sswitch_41
    const-string v0, "UZ"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_358

    goto/16 :goto_366

    :sswitch_4b
    const-string v0, "UY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34c

    goto/16 :goto_366

    :sswitch_55
    const-string v0, "US"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34

    goto/16 :goto_366

    :sswitch_5f
    const-string v0, "UA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_358

    goto/16 :goto_366

    :sswitch_69
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23b

    goto/16 :goto_366

    :sswitch_71
    const-string v0, "TR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_7b
    const-string v0, "TN"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_364

    goto/16 :goto_366

    :sswitch_85
    const-string v0, "TM"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_358

    goto/16 :goto_366

    :sswitch_8f
    const-string v0, "TJ"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_358

    goto/16 :goto_366

    :sswitch_99
    const-string v0, "TH"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34

    goto/16 :goto_366

    :sswitch_a3
    const-string v0, "SY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_364

    goto/16 :goto_366

    :sswitch_ad
    const-string v0, "SK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_b7
    const-string v0, "SI"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_c1
    const-string v0, "SG"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34

    goto/16 :goto_366

    :sswitch_cb
    const-string v0, "SE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_d5
    const-string v0, "SA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_364

    goto/16 :goto_366

    :sswitch_df
    const-string v0, "RU"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34

    goto/16 :goto_366

    :sswitch_e9
    const-string v0, "RS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_f3
    const-string v0, "RO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_fd
    const-string v0, "QA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_364

    goto/16 :goto_366

    :sswitch_107
    const-string v0, "PY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34c

    goto/16 :goto_366

    :sswitch_111
    const-string v0, "PT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_11b
    const-string v0, "PS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_364

    goto/16 :goto_366

    :sswitch_125
    const-string v0, "PL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_12f
    const-string v0, "PK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34

    goto/16 :goto_366

    :sswitch_139
    const-string v0, "PH"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34

    goto/16 :goto_366

    :sswitch_143
    const-string v0, "PE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34c

    goto/16 :goto_366

    :sswitch_14d
    const-string v0, "OM"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_364

    goto/16 :goto_366

    :sswitch_157
    const-string v0, "NO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_161
    const-string v0, "NL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_16b
    const-string v0, "MY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34

    goto/16 :goto_366

    :sswitch_175
    const-string v0, "MX"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2e8

    goto/16 :goto_366

    :sswitch_17f
    const-string v0, "MO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23b

    goto/16 :goto_366

    :sswitch_189
    const-string v0, "MD"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_358

    goto/16 :goto_366

    :sswitch_193
    const-string v0, "MA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_364

    goto/16 :goto_366

    :sswitch_19d
    const-string v0, "LY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_364

    goto/16 :goto_366

    :sswitch_1a7
    const-string v0, "LV"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_1b1
    const-string v0, "LT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_1bb
    const-string v0, "LB"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_364

    goto/16 :goto_366

    :sswitch_1c5
    const-string v0, "KZ"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_358

    goto/16 :goto_366

    :sswitch_1cf
    const-string v0, "KW"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_364

    goto/16 :goto_366

    :sswitch_1d9
    const-string v0, "KG"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_358

    goto/16 :goto_366

    :sswitch_1e3
    const-string v0, "JO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_364

    goto/16 :goto_366

    :sswitch_1ed
    const-string v0, "IT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_1f7
    const-string v0, "IQ"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_364

    goto/16 :goto_366

    :sswitch_201
    const-string v0, "IN"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    goto/16 :goto_366

    :sswitch_209
    const-string v0, "IE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_213
    const-string v0, "ID"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34

    goto/16 :goto_366

    :sswitch_21d
    const-string v0, "HU"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_227
    const-string v0, "HR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_231
    const-string v0, "HK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23b

    goto/16 :goto_366

    :cond_23b
    move-object v1, v2

    goto/16 :goto_366

    :sswitch_23e
    const-string v0, "GR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_248
    const-string v0, "GE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_358

    goto/16 :goto_366

    :sswitch_252
    const-string v0, "GB"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_25c
    const-string v0, "FR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_266
    const-string v0, "FI"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_270
    const-string v0, "ES"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_27a
    const-string v0, "EG"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_364

    goto/16 :goto_366

    :sswitch_284
    const-string v0, "EE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_28e
    const-string v0, "EC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34c

    goto/16 :goto_366

    :sswitch_298
    const-string v0, "DZ"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_364

    goto/16 :goto_366

    :sswitch_2a2
    const-string v0, "DK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_2ac
    const-string v0, "DE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_2b6
    const-string v0, "CZ"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_2c0
    const-string v0, "CO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34c

    goto/16 :goto_366

    :sswitch_2ca
    const-string v0, "CL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34c

    goto/16 :goto_366

    :sswitch_2d4
    const-string v0, "CH"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto/16 :goto_366

    :sswitch_2de
    const-string v0, "CA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2e8

    goto/16 :goto_366

    :cond_2e8
    const-string v1, "NA"

    goto/16 :goto_366

    :sswitch_2ec
    const-string v0, "BY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_358

    goto/16 :goto_366

    :sswitch_2f6
    const-string v0, "BR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34

    goto/16 :goto_366

    :sswitch_300
    const-string v0, "BO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34c

    goto/16 :goto_366

    :sswitch_30a
    const-string v0, "BH"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_364

    goto :goto_366

    :sswitch_313
    const-string v0, "BG"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto :goto_366

    :sswitch_31c
    const-string v0, "BE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto :goto_366

    :sswitch_325
    const-string v0, "BD"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34

    goto :goto_366

    :sswitch_32e
    const-string v0, "AZ"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_358

    goto :goto_366

    :sswitch_337
    const-string v0, "AT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_340

    goto :goto_366

    :cond_340
    const-string v1, "EU"

    goto :goto_366

    :sswitch_343
    const-string v0, "AR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34c

    goto :goto_366

    :cond_34c
    const-string v1, "SAC"

    goto :goto_366

    :sswitch_34f
    const-string v0, "AM"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_358

    goto :goto_366

    :cond_358
    const-string v1, "CIS"

    goto :goto_366

    :sswitch_35b
    const-string v0, "AE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_364

    goto :goto_366

    :cond_364
    const-string v1, "ME"

    :goto_366
    return-object v1

    nop

    :sswitch_data_368
    .sparse-switch
        0x824 -> :sswitch_35b
        0x82c -> :sswitch_34f
        0x831 -> :sswitch_343
        0x833 -> :sswitch_337
        0x839 -> :sswitch_32e
        0x842 -> :sswitch_325
        0x843 -> :sswitch_31c
        0x845 -> :sswitch_313
        0x846 -> :sswitch_30a
        0x84d -> :sswitch_300
        0x850 -> :sswitch_2f6
        0x857 -> :sswitch_2ec
        0x85e -> :sswitch_2de
        0x865 -> :sswitch_2d4
        0x869 -> :sswitch_2ca
        0x86c -> :sswitch_2c0
        0x877 -> :sswitch_2b6
        0x881 -> :sswitch_2ac
        0x887 -> :sswitch_2a2
        0x896 -> :sswitch_298
        0x89e -> :sswitch_28e
        0x8a0 -> :sswitch_284
        0x8a2 -> :sswitch_27a
        0x8ae -> :sswitch_270
        0x8c3 -> :sswitch_266
        0x8cc -> :sswitch_25c
        0x8db -> :sswitch_252
        0x8de -> :sswitch_248
        0x8eb -> :sswitch_23e
        0x903 -> :sswitch_231
        0x90a -> :sswitch_227
        0x90d -> :sswitch_21d
        0x91b -> :sswitch_213
        0x91c -> :sswitch_209
        0x925 -> :sswitch_201
        0x928 -> :sswitch_1f7
        0x92b -> :sswitch_1ed
        0x945 -> :sswitch_1e3
        0x95c -> :sswitch_1d9
        0x96c -> :sswitch_1cf
        0x96f -> :sswitch_1c5
        0x976 -> :sswitch_1bb
        0x988 -> :sswitch_1b1
        0x98a -> :sswitch_1a7
        0x98d -> :sswitch_19d
        0x994 -> :sswitch_193
        0x997 -> :sswitch_189
        0x9a2 -> :sswitch_17f
        0x9ab -> :sswitch_175
        0x9ac -> :sswitch_16b
        0x9be -> :sswitch_161
        0x9c1 -> :sswitch_157
        0x9de -> :sswitch_14d
        0x9f5 -> :sswitch_143
        0x9f8 -> :sswitch_139
        0x9fb -> :sswitch_12f
        0x9fc -> :sswitch_125
        0xa03 -> :sswitch_11b
        0xa04 -> :sswitch_111
        0xa09 -> :sswitch_107
        0xa10 -> :sswitch_fd
        0xa3d -> :sswitch_f3
        0xa41 -> :sswitch_e9
        0xa43 -> :sswitch_df
        0xa4e -> :sswitch_d5
        0xa52 -> :sswitch_cb
        0xa54 -> :sswitch_c1
        0xa56 -> :sswitch_b7
        0xa58 -> :sswitch_ad
        0xa66 -> :sswitch_a3
        0xa74 -> :sswitch_99
        0xa76 -> :sswitch_8f
        0xa79 -> :sswitch_85
        0xa7a -> :sswitch_7b
        0xa7e -> :sswitch_71
        0xa83 -> :sswitch_69
        0xa8c -> :sswitch_5f
        0xa9e -> :sswitch_55
        0xaa4 -> :sswitch_4b
        0xaa5 -> :sswitch_41
        0xaaf -> :sswitch_37
        0xab8 -> :sswitch_2a
        0xb0c -> :sswitch_20
    .end sparse-switch
.end method

.method public static f(Landroid/widget/LinearLayout;)V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    const v0, 0x3f6b851f    # 0.92f

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xdc

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const v1, 0x3f8a3d71    # 1.08f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public static g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V
    .registers 6

    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    invoke-virtual {p0, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    new-instance p1, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {p1, p2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p2

    const/16 v1, 0x21

    invoke-virtual {p0, p1, v0, p2, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    if-eqz p3, :cond_24

    new-instance p1, Landroid/text/style/StyleSpan;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p2

    invoke-virtual {p0, p1, v0, p2, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_24
    return-void
.end method

.method public static final h0(Ljava/util/ArrayList;Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Lo/d4;Lo/p4;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;ZLo/p4;Ljava/util/LinkedHashSet;)V
    .registers 24

    move-object v6, p1

    move-object v7, p2

    move-object v8, p3

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v9, 0x4

    div-int/2addr v0, v9

    add-int/lit8 v0, v0, 0x1

    const/16 v1, 0xc

    invoke-virtual {p1, p2, v1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    sget-object v1, Lo/a;->a:Lo/a;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "imp_team_n"

    invoke-static {v1, v0}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x1

    const/16 v3, 0x14

    iget v4, v6, Lstudio/guild/preview/MainActivity;->d:I

    move-object v0, p1

    move-object v1, p2

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/4 v0, 0x0

    :goto_2b
    if-ge v0, v9, :cond_94

    invoke-virtual {p1}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v10

    const/16 v1, 0xe

    invoke-virtual {p1, v10, v1}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    iget v1, v6, Lstudio/guild/preview/MainActivity;->b:I

    const/16 v2, 0x12

    invoke-virtual {p1, v1, v2}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p2, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 v1, 0xa

    invoke-virtual {p1, p2, v1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    sget-object v1, Lo/a;->a:Lo/a;

    add-int/lit8 v11, v0, 0x1

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "imp_guest_n"

    invoke-static {v1, v0}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x1

    const/16 v3, 0x10

    iget v4, v6, Lstudio/guild/preview/MainActivity;->c:I

    move-object v0, p1

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v0, "imp_uid_hint"

    const-string v1, "Guest UID (numbers only)"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v10, v0}, Lstudio/guild/preview/MainActivity;->f0(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "imp_pwd_hint"

    const-string v2, "Password"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x81

    invoke-virtual {p1, v10, v1, v2}, Lstudio/guild/preview/MainActivity;->D(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/view/View;->setImportantForAutofill(I)V

    new-instance v2, Lo/j4;

    invoke-direct {v2, v0, v1}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v3, p0

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    move v0, v11

    goto :goto_2b

    :cond_94
    move-object v3, p0

    move-object v0, p0

    move-object/from16 v1, p4

    move-object/from16 v2, p5

    move-object/from16 v3, p6

    move-object/from16 v4, p7

    move-object/from16 v5, p8

    move-object v6, p1

    move/from16 v7, p9

    move-object/from16 v8, p10

    move-object/from16 v9, p11

    invoke-static/range {v0 .. v9}, Lstudio/guild/preview/MainActivity;->j0(Ljava/util/List;Lo/p4;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;Lstudio/guild/preview/MainActivity;ZLo/p4;Ljava/util/Set;)Z

    return-void
.end method

.method public static i(Landroid/view/View;)V
    .registers 2

    sget-object v0, Lo/a;->a:Lo/a;

    sget-object v0, Lo/a;->c:Ljava/lang/String;

    invoke-static {v0}, Lo/a;->b(Ljava/lang/String;)Lo/c1;

    move-result-object v0

    iget-boolean v0, v0, Lo/c1;->e:Z

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutDirection(I)V

    return-void
.end method

.method public static final i0(Landroid/widget/EditText;Ljava/util/LinkedHashSet;)Lo/p6;
    .registers 18

    const/4 v0, 0x1

    invoke-virtual/range {p0 .. p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "<this>"

    invoke-static {v2, v1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v3, "\n"

    const-string v4, "\r"

    const-string v5, "\r\n"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v1, v3, v4, v4}, Lo/e6;->A(Ljava/lang/String;[Ljava/lang/String;ZI)Lo/t;

    move-result-object v3

    new-instance v5, Lo/s;

    invoke-direct {v5, v3}, Lo/s;-><init>(Lo/t;)V

    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    sget-object v6, Lo/v;->a:Lo/v;

    const-string v7, "singletonList(...)"

    if-nez v3, :cond_2e

    move-object v1, v6

    goto :goto_7d

    :cond_2e
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lo/z0;

    const-string v8, "it"

    invoke-static {v8, v3}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    iget v9, v3, Lo/x0;->b:I

    add-int/2addr v9, v0

    iget v3, v3, Lo/x0;->a:I

    invoke-virtual {v1, v3, v9}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_54

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-static {v7, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_7d

    :cond_54
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_5c
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lo/z0;

    invoke-static {v8, v3}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    iget v10, v3, Lo/x0;->b:I

    add-int/2addr v10, v0

    iget v3, v3, Lo/x0;->a:I

    invoke-virtual {v1, v3, v10}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5c

    :cond_7c
    move-object v1, v9

    :goto_7d
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v1}, Lo/n;->u(Ljava/lang/Iterable;)I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v5, v4

    :goto_8b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_b9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v9, v5, 0x1

    if-ltz v5, :cond_b1

    check-cast v8, Ljava/lang/String;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v8}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v10, Lo/j4;

    invoke-direct {v10, v5, v8}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v5, v9

    goto :goto_8b

    :cond_b1
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "Index overflow has happened."

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b9
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_c2
    :goto_c2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_dd

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v8, v5

    check-cast v8, Lo/j4;

    iget-object v8, v8, Lo/j4;->b:Ljava/lang/Object;

    check-cast v8, Ljava/lang/CharSequence;

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-lez v8, :cond_c2

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c2

    :cond_dd
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    const/4 v5, 0x0

    if-eqz v3, :cond_ea

    new-instance v0, Lo/p6;

    invoke-direct {v0, v6, v5, v5}, Lo/p6;-><init>(Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0

    :cond_ea
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/LinkedHashSet;

    invoke-direct {v6}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_274

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lo/j4;

    iget-object v9, v8, Lo/j4;->a:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    iget-object v8, v8, Lo/j4;->b:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    const-string v10, ":"

    filled-new-array {v10}, [Ljava/lang/String;

    move-result-object v10

    invoke-static {v2, v8}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    aget-object v11, v10, v4

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    const/4 v13, 0x2

    if-nez v12, :cond_15d

    invoke-static {v8, v10, v4, v13}, Lo/e6;->A(Ljava/lang/String;[Ljava/lang/String;ZI)Lo/t;

    move-result-object v10

    new-instance v11, Lo/d6;

    invoke-direct {v11, v10}, Lo/d6;-><init>(Lo/t;)V

    new-instance v10, Ljava/util/ArrayList;

    invoke-static {v11}, Lo/n;->u(Ljava/lang/Iterable;)I

    move-result v12

    invoke-direct {v10, v12}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v11}, Lo/d6;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_138
    move-object v12, v11

    check-cast v12, Lo/s;

    invoke-virtual {v12}, Lo/s;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_1a3

    invoke-virtual {v12}, Lo/s;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lo/z0;

    const-string v14, "range"

    invoke-static {v14, v12}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    iget v14, v12, Lo/x0;->b:I

    add-int/2addr v14, v0

    iget v12, v12, Lo/x0;->a:I

    invoke-virtual {v8, v12, v14}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_138

    :cond_15d
    invoke-static {v8, v11, v4, v4}, Lo/e6;->x(Ljava/lang/CharSequence;Ljava/lang/String;IZ)I

    move-result v10

    const/4 v12, -0x1

    if-eq v10, v12, :cond_197

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14, v13}, Ljava/util/ArrayList;-><init>(I)V

    move v15, v4

    :cond_16a
    invoke-virtual {v8, v15, v10}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v15

    add-int/2addr v15, v10

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-eq v10, v0, :cond_186

    invoke-static {v8, v11, v15, v4}, Lo/e6;->x(Ljava/lang/CharSequence;Ljava/lang/String;IZ)I

    move-result v10

    if-ne v10, v12, :cond_16a

    :cond_186
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v10

    invoke-virtual {v8, v15, v10}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v14, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v10, v14

    goto :goto_1a3

    :cond_197
    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    invoke-static {v7, v8}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    move-object v10, v8

    :cond_1a3
    :goto_1a3
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v8

    if-eq v8, v13, :cond_1bf

    new-instance v0, Lo/p6;

    sget-object v1, Lo/a;->a:Lo/a;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "imp_err_colon"

    invoke-static {v2, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v3, v1, v5}, Lo/p6;-><init>(Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0

    :cond_1bf
    invoke-interface {v10, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v10, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "[0-9]+"

    invoke-static {v11}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v11

    const-string v12, "compile(...)"

    invoke-static {v12, v11}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v12, "input"

    invoke-static {v12, v8}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v11, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    invoke-virtual {v11}, Ljava/util/regex/Matcher;->matches()Z

    move-result v11

    if-nez v11, :cond_20b

    new-instance v0, Lo/p6;

    sget-object v1, Lo/a;->a:Lo/a;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1, v8}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "imp_err_digits"

    invoke-static {v2, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v3, v1, v5}, Lo/p6;-><init>(Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0

    :cond_20b
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-nez v11, :cond_212

    goto :goto_21a

    :cond_212
    const-string v11, " "

    invoke-static {v10, v11}, Lo/e6;->w(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_230

    :goto_21a
    new-instance v0, Lo/p6;

    sget-object v1, Lo/a;->a:Lo/a;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1, v8}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "imp_err_pwd"

    invoke-static {v2, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v3, v1, v5}, Lo/p6;-><init>(Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0

    :cond_230
    invoke-interface {v6, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_24c

    new-instance v0, Lo/p6;

    sget-object v1, Lo/a;->a:Lo/a;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1, v8}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "imp_err_dup"

    invoke-static {v2, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v3, v1, v5}, Lo/p6;-><init>(Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0

    :cond_24c
    move-object/from16 v11, p1

    invoke-interface {v11, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_26a

    new-instance v0, Lo/p6;

    sget-object v1, Lo/a;->a:Lo/a;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1, v8}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "imp_err_exists"

    invoke-static {v2, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v3, v1, v5}, Lo/p6;-><init>(Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0

    :cond_26a
    new-instance v9, Lo/j4;

    invoke-direct {v9, v8, v10}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_f8

    :cond_274
    new-instance v0, Lo/p6;

    invoke-direct {v0, v3, v5, v5}, Lo/p6;-><init>(Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public static i1(Lorg/json/JSONObject;)I
    .registers 16

    const-string v0, "display_num"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_a

    return v0

    :cond_a
    const-string v0, "name"

    const-string v2, ""

    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "optString(...)"

    invoke-static {v3, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "Team"

    invoke-static {v0, v3}, Lo/e6;->C(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "<this>"

    invoke-static {v3, v0}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-nez v3, :cond_3d

    goto/16 :goto_94

    :cond_3d
    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x30

    const v9, -0x7fffffff

    if-ge v7, v8, :cond_5c

    if-ne v3, v4, :cond_4b

    goto :goto_94

    :cond_4b
    const/16 v8, 0x2b

    if-eq v7, v8, :cond_59

    const/16 v8, 0x2d

    if-eq v7, v8, :cond_54

    goto :goto_94

    :cond_54
    const/high16 v9, -0x80000000

    move v7, v4

    :goto_57
    move v8, v7

    goto :goto_5e

    :cond_59
    move v7, v4

    move v8, v5

    goto :goto_5e

    :cond_5c
    move v7, v5

    goto :goto_57

    :goto_5e
    const v10, -0x38e38e3

    move v11, v5

    move v12, v10

    :goto_63
    if-ge v7, v3, :cond_86

    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v13

    const/16 v14, 0xa

    invoke-static {v13, v14}, Ljava/lang/Character;->digit(II)I

    move-result v13

    if-gez v13, :cond_72

    goto :goto_94

    :cond_72
    if-ge v11, v12, :cond_7b

    if-ne v12, v10, :cond_94

    div-int/lit8 v12, v9, 0xa

    if-ge v11, v12, :cond_7b

    goto :goto_94

    :cond_7b
    mul-int/lit8 v11, v11, 0xa

    add-int v14, v9, v13

    if-ge v11, v14, :cond_82

    goto :goto_94

    :cond_82
    sub-int/2addr v11, v13

    add-int/lit8 v7, v7, 0x1

    goto :goto_63

    :cond_86
    if-eqz v8, :cond_8e

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :goto_8c
    move-object v6, v0

    goto :goto_94

    :cond_8e
    neg-int v0, v11

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_8c

    :cond_94
    :goto_94
    if-eqz v6, :cond_a1

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_a1

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_a1
    const-string v0, "guild_id"

    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lstudio/guild/preview/MainActivity;->d()Lorg/json/JSONArray;

    move-result-object v3

    const-string v6, "id"

    invoke-virtual {p0, v6, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v8

    move v9, v5

    :goto_b6
    if-ge v5, v8, :cond_d5

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    if-nez v10, :cond_bf

    goto :goto_d2

    :cond_bf
    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v2}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_d2

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v10, v6, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    if-ne v10, v7, :cond_d2

    return v9

    :cond_d2
    :goto_d2
    add-int/lit8 v5, v5, 0x1

    goto :goto_b6

    :cond_d5
    invoke-virtual {p0, v6, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static j(Lstudio/guild/preview/MainActivity;Landroid/view/View;I)V
    .registers 6

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lo/w3;

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const v2, 0x4019999a    # 2.4f

    mul-float/2addr v2, v1

    invoke-direct {v0, p2, v2}, Lo/w3;-><init>(FF)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p2, 0x6

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setElevation(F)V

    const/4 p0, 0x2

    new-array p0, p0, [F

    fill-array-data p0, :array_5e

    invoke-static {p0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p0

    const-wide/16 v1, 0xc80

    invoke-virtual {p0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    const/4 p2, -0x1

    invoke-virtual {p0, p2}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    new-instance p2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p0, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance p2, Lo/i1;

    const/4 v1, 0x1

    invoke-direct {p2, v1, v0}, Lo/i1;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance p2, Lo/x3;

    invoke-direct {p2, p0}, Lo/x3;-><init>(Landroid/animation/ValueAnimator;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_5c

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    :cond_5c
    return-void

    nop

    :array_5e
    .array-data 4
        0x0
        0x43b40000    # 360.0f
    .end array-data
.end method

.method public static final j0(Ljava/util/List;Lo/p4;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;Lstudio/guild/preview/MainActivity;ZLo/p4;Ljava/util/Set;)Z
    .registers 25

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p8

    const/4 v6, 0x1

    new-instance v7, Ljava/util/ArrayList;

    invoke-static {p0}, Lo/n;->u(Ljava/lang/Iterable;)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1a
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3e

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lo/j4;

    iget-object v9, v9, Lo/j4;->a:Ljava/lang/Object;

    check-cast v9, Landroid/widget/EditText;

    invoke-virtual {v9}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    :cond_3e
    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    const/4 v9, 0x0

    if-eqz v8, :cond_47

    move v10, v9

    goto :goto_a4

    :cond_47
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v10, v9

    :cond_4c
    :goto_4c
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_a4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lo/j4;

    iget-object v12, v11, Lo/j4;->a:Ljava/lang/Object;

    check-cast v12, Landroid/widget/EditText;

    invoke-virtual {v12}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v13, "[0-9]+"

    invoke-static {v13}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v13

    const-string v14, "compile(...)"

    invoke-static {v14, v13}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v14, "input"

    invoke-static {v14, v12}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v13, v12}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v12

    invoke-virtual {v12}, Ljava/util/regex/Matcher;->matches()Z

    move-result v12

    if-eqz v12, :cond_4c

    iget-object v11, v11, Lo/j4;->b:Ljava/lang/Object;

    check-cast v11, Landroid/widget/EditText;

    invoke-virtual {v11}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_4c

    add-int/2addr v10, v6

    if-ltz v10, :cond_9c

    goto :goto_4c

    :cond_9c
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "Count overflow has happened."

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a4
    :goto_a4
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_ad
    :goto_ad
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_c4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_ad

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ad

    :cond_c4
    new-instance v7, Ljava/util/LinkedHashSet;

    invoke-direct {v7, v8}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v7}, Lo/l;->x(Ljava/util/AbstractCollection;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ne v7, v11, :cond_f9

    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_de

    goto :goto_f7

    :cond_de
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_e2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_f7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    move-object/from16 v11, p9

    invoke-interface {v11, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e2

    goto :goto_f9

    :cond_f7
    :goto_f7
    move v7, v9

    goto :goto_fa

    :cond_f9
    :goto_f9
    move v7, v6

    :goto_fa
    iget-object v8, v0, Lo/p4;->a:Ljava/lang/Object;

    invoke-static {v8, v1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_105

    const/16 v11, 0x8

    goto :goto_106

    :cond_105
    move v11, v9

    :goto_106
    invoke-virtual {v2, v11}, Landroid/view/View;->setVisibility(I)V

    if-nez v8, :cond_128

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "imp_srv_mismatch_msg"

    filled-new-array {v3, v1}, [Ljava/lang/Object;

    move-result-object v11

    invoke-static {v0, v11}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "imp_srv_must_match"

    filled-new-array {v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_155

    :cond_128
    if-eqz v7, :cond_138

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "imp_dup_uid"

    const-string v1, "A UID is repeated or already belongs to a team."

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_155

    :cond_138
    sget-object v1, Lo/a;->a:Lo/a;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v0, v0, Lo/p4;->a:Ljava/lang/Object;

    filled-new-array {v1, v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "imp_filled_status"

    invoke-static {v1, v0}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_155
    invoke-virtual/range {p6 .. p6}, Lstudio/guild/preview/MainActivity;->x()I

    move-result v0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ne v10, v1, :cond_168

    if-nez v7, :cond_168

    if-eqz v8, :cond_168

    if-nez p7, :cond_168

    if-nez v0, :cond_168

    goto :goto_169

    :cond_168
    move v6, v9

    :goto_169
    iget-object v1, v5, Lo/p4;->a:Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "verifyCreateBtn"

    if-eqz v1, :cond_1b7

    check-cast v1, Landroid/widget/Button;

    invoke-virtual {v1, v6}, Landroid/view/View;->setEnabled(Z)V

    iget-object v1, v5, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v1, :cond_1b3

    check-cast v1, Landroid/widget/Button;

    if-eqz v6, :cond_180

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_183

    :cond_180
    const v2, 0x3ecccccd    # 0.4f

    :goto_183
    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    if-eqz p7, :cond_196

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "guild_invalid_locked_btn"

    const-string v1, "Invalid Guild ID \u2014 Fix Required"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1b2

    :cond_196
    if-lez v0, :cond_1b2

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->E(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Wait "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " before creating another new team"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1b2
    :goto_1b2
    return v6

    :cond_1b3
    invoke-static {v3}, Lo/a1;->m(Ljava/lang/String;)V

    throw v2

    :cond_1b7
    invoke-static {v3}, Lo/a1;->m(Ljava/lang/String;)V

    throw v2
.end method

.method public static j1(I)I
    .registers 7

    if-gtz p0, :cond_3

    return p0

    :cond_3
    invoke-static {}, Lstudio/guild/preview/MainActivity;->d()Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_c
    if-ge v2, v1, :cond_26

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_15

    goto :goto_23

    :cond_15
    const-string v4, "id"

    const/4 v5, -0x1

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, p0, :cond_23

    invoke-static {v3}, Lstudio/guild/preview/MainActivity;->i1(Lorg/json/JSONObject;)I

    move-result p0

    return p0

    :cond_23
    :goto_23
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_26
    return p0
.end method

.method public static k(Landroid/view/View;)V
    .registers 3

    new-instance v0, Lo/s0;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lo/s0;-><init>(I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public static final k0(Lo/p4;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lo/p4;Landroid/widget/Button;Lstudio/guild/preview/MainActivity;Landroid/widget/Button;)V
    .registers 12

    iget-object p0, p0, Lo/p4;->a:Ljava/lang/Object;

    invoke-static {p0, p1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    const/16 p1, 0x8

    if-nez p0, :cond_14

    invoke-virtual {p2, p1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p3, p1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p4, p1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_14
    const/4 p0, 0x0

    invoke-virtual {p2, p0}, Landroid/view/View;->setVisibility(I)V

    iget-object p2, p5, Lo/p4;->a:Ljava/lang/Object;

    const-string p5, "manual"

    invoke-static {p2, p5}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_25

    iget p5, p7, Lstudio/guild/preview/MainActivity;->c:I

    goto :goto_26

    :cond_25
    move p5, p0

    :goto_26
    const/16 v0, 0xa

    invoke-virtual {p7, p5, v0}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p5

    invoke-virtual {p6, p5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget p5, p7, Lstudio/guild/preview/MainActivity;->e:I

    iget v1, p7, Lstudio/guild/preview/MainActivity;->a:I

    if-eqz p2, :cond_37

    move v2, v1

    goto :goto_38

    :cond_37
    move v2, p5

    :goto_38
    invoke-virtual {p6, v2}, Landroid/widget/TextView;->setTextColor(I)V

    if-nez p2, :cond_40

    iget p6, p7, Lstudio/guild/preview/MainActivity;->c:I

    goto :goto_41

    :cond_40
    move p6, p0

    :goto_41
    invoke-virtual {p7, p6, v0}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p6

    invoke-virtual {p8, p6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-nez p2, :cond_4b

    move p5, v1

    :cond_4b
    invoke-virtual {p8, p5}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p2, :cond_52

    move p5, p0

    goto :goto_53

    :cond_52
    move p5, p1

    :goto_53
    invoke-virtual {p3, p5}, Landroid/view/View;->setVisibility(I)V

    if-eqz p2, :cond_59

    goto :goto_5a

    :cond_59
    move p1, p0

    :goto_5a
    invoke-virtual {p4, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public static k1()Ljava/util/List;
    .registers 9

    invoke-static {}, Lstudio/guild/preview/MainActivity;->c()Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_9

    sget-object v0, Lo/v;->a:Lo/v;

    return-object v0

    :cond_9
    const-string v1, "guild_id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lstudio/guild/preview/MainActivity;->d()Lorg/json/JSONArray;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v5, 0x0

    move v6, v5

    :goto_1e
    if-ge v6, v4, :cond_34

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v0}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_31

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_31
    add-int/lit8 v6, v6, 0x1

    goto :goto_1e

    :cond_34
    new-instance v0, Lo/g4;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    if-gt v1, v2, :cond_45

    invoke-static {v3}, Lo/l;->x(Ljava/util/AbstractCollection;)Ljava/util/List;

    move-result-object v0

    goto :goto_5f

    :cond_45
    new-array v1, v5, [Ljava/lang/Object;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    const-string v3, "<this>"

    invoke-static {v3, v1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    array-length v3, v1

    if-le v3, v2, :cond_56

    invoke-static {v1, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    :cond_56
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v1, "asList(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_5f
    return-object v0
.end method

.method public static final l0(Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/LinkedHashSet;Lo/p4;Lo/p4;Lo/p4;Lo/p4;Lo/p4;Lstudio/guild/preview/MainActivity;Z)V
    .registers 33

    move-object/from16 v0, p7

    move-object/from16 v9, p14

    move-object/from16 v1, p15

    move-object/from16 v10, p19

    iget-object v2, v9, Lo/p4;->a:Ljava/lang/Object;

    move-object/from16 v11, p10

    invoke-static {v2, v11}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    iget-object v3, v9, Lo/p4;->a:Ljava/lang/Object;

    const-string v4, "element"

    invoke-static {v4, v3}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v10, v3}, Lstudio/guild/preview/MainActivity;->K0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v5, p6

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, v9, Lo/p4;->a:Ljava/lang/Object;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, v9, Lo/p4;->a:Ljava/lang/Object;

    invoke-static {v4, v3}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v10, v3}, Lstudio/guild/preview/MainActivity;->J0(Ljava/lang/String;)I

    move-result v3

    const/16 v4, 0x8

    invoke-virtual {v10, v3, v4}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {}, Lstudio/guild/preview/MainActivity;->c()Lorg/json/JSONObject;

    move-result-object v0

    const/4 v3, 0x0

    const-string v5, "autoCreateBtn"

    const/4 v6, 0x0

    if-eqz v0, :cond_68

    const-string v7, "invalid"

    invoke-virtual {v0, v7, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v7, 0x1

    if-ne v0, v7, :cond_68

    iget-object v0, v1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_64

    check-cast v0, Landroid/widget/Button;

    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "guild_invalid_locked_btn"

    const-string v3, "Invalid Guild ID \u2014 Delete Required"

    invoke-static {v1, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_7f

    :cond_64
    invoke-static {v5}, Lo/a1;->m(Ljava/lang/String;)V

    throw v3

    :cond_68
    iget-object v0, v1, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_ba

    check-cast v0, Landroid/widget/Button;

    sget-object v1, Lo/a;->a:Lo/a;

    iget-object v1, v9, Lo/p4;->a:Ljava/lang/Object;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "home_auto_create"

    invoke-static {v3, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_7f
    move-object v0, p0

    if-eqz v2, :cond_83

    goto :goto_84

    :cond_83
    move v4, v6

    :goto_84
    invoke-virtual {p0, v4}, Landroid/view/View;->setVisibility(I)V

    move-object/from16 v0, p14

    move-object/from16 v1, p10

    move-object v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p17

    move-object v6, p1

    move-object/from16 v7, p19

    move-object v8, p2

    invoke-static/range {v0 .. v8}, Lstudio/guild/preview/MainActivity;->k0(Lo/p4;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lo/p4;Landroid/widget/Button;Lstudio/guild/preview/MainActivity;Landroid/widget/Button;)V

    move-object/from16 v0, p12

    move-object/from16 v1, p14

    move-object/from16 v2, p10

    move-object/from16 v3, p8

    move-object/from16 v4, p11

    move-object/from16 v5, p9

    move-object/from16 v6, p19

    move/from16 v7, p20

    move-object/from16 v8, p18

    move-object/from16 v9, p13

    invoke-static/range {v0 .. v9}, Lstudio/guild/preview/MainActivity;->j0(Ljava/util/List;Lo/p4;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;Lstudio/guild/preview/MainActivity;ZLo/p4;Ljava/util/Set;)Z

    move-object/from16 v0, p16

    iget-object v0, v0, Lo/p4;->a:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void

    :cond_ba
    invoke-static {v5}, Lo/a1;->m(Ljava/lang/String;)V

    throw v3
.end method

.method public static l1()Z
    .registers 1

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    if-eqz v0, :cond_e

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->C0:Z

    if-nez v0, :cond_e

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->A0:Z

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public static m(IIF)I
    .registers 9

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v2, v1

    float-to-int v1, v2

    const/4 v2, 0x0

    const/16 v3, 0xff

    invoke-static {v1, v2, v3}, Lo/a1;->i(III)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v0

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, p2

    add-float/2addr v5, v4

    float-to-int v4, v5

    invoke-static {v4, v2, v3}, Lo/a1;->i(III)I

    move-result v4

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v0

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    add-float/2addr p1, p0

    float-to-int p0, p1

    invoke-static {p0, v2, v3}, Lo/a1;->i(III)I

    move-result p0

    invoke-static {v1, v4, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method public static y(Lstudio/guild/preview/MainActivity;)V
    .registers 4

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->q0()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lo/k1;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v0, v2}, Lo/k1;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;I)V

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->q1(Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method public static z()I
    .registers 5

    sget-object v0, Lo/n0;->a:Lo/n0;

    sget-object v0, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v1, "running_team_id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, -0x1

    if-eqz v0, :cond_f

    move v0, v2

    goto :goto_15

    :cond_f
    sget-object v0, Lo/n0;->m:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    :goto_15
    sget v1, Lo/n0;->i:I

    if-lez v1, :cond_2f

    sget v3, Lo/n0;->j:I

    const/4 v4, 0x2

    if-eq v3, v4, :cond_2d

    sget v3, Lo/n0;->j:I

    const/4 v4, 0x3

    if-eq v3, v4, :cond_2d

    sget v3, Lo/n0;->j:I

    const/4 v4, 0x4

    if-eq v3, v4, :cond_2d

    sget v3, Lo/n0;->j:I

    const/4 v4, 0x7

    if-ne v3, v4, :cond_2f

    :cond_2d
    const/4 v3, 0x1

    goto :goto_30

    :cond_2f
    const/4 v3, 0x0

    :goto_30
    if-lez v0, :cond_34

    move v2, v0

    goto :goto_37

    :cond_34
    if-eqz v3, :cond_37

    move v2, v1

    :cond_37
    :goto_37
    return v2
.end method


# virtual methods
.method public final B(I)I
    .registers 3

    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method public final B0()V
    .registers 38

    move-object/from16 v7, p0

    const/16 v8, 0xd

    const-string v0, "sched_enabled"

    const-string v12, "rejoin_pending"

    const-string v15, "optString(...)"

    const-string v5, "name"

    const-string v4, "id"

    const/16 v10, 0xa

    const/4 v13, 0x1

    const/4 v14, 0x0

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v20

    if-nez v20, :cond_16b5

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v20

    if-eqz v20, :cond_20

    goto/16 :goto_16b5

    :cond_20
    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v20

    if-nez v20, :cond_2a

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->G()V

    return-void

    :cond_2a
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->e0()Z

    move-result v20

    if-nez v20, :cond_34

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->T()V

    return-void

    :cond_34
    const/4 v11, 0x0

    iput-object v11, v7, Lstudio/guild/preview/MainActivity;->i0:Landroid/widget/EditText;

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1, v0, v14}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_6f

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, v14}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :try_start_50
    const-string v0, "alarm"

    invoke-virtual {v7, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.app.AlarmManager"

    invoke-static {v1, v0}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v0, Landroid/app/AlarmManager;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lstudio/guild/preview/ScheduleReceiver;

    invoke-direct {v1, v7, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v2, 0xc000000

    const/16 v3, 0x3e9

    invoke-static {v7, v3, v1, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V
    :try_end_6f
    .catchall {:try_start_50 .. :try_end_6f} :catchall_6f

    :catchall_6f
    :cond_6f
    iput-boolean v14, v7, Lstudio/guild/preview/MainActivity;->l:Z

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->p0()V

    invoke-static/range {p0 .. p0}, Lstudio/guild/preview/SecureRuntime;->appTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "VIP Guild & Match Automation Engine"

    invoke-virtual {v7, v0, v1, v13}, Lstudio/guild/preview/MainActivity;->l(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->o()V

    sget-object v0, Lo/n0;->a:Lo/n0;

    invoke-static {}, Lo/n0;->b()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lo/n0;->d()Z

    move-result v22

    sget v0, Lo/n0;->j:I

    iget v2, v7, Lstudio/guild/preview/MainActivity;->a:I

    const/16 v1, 0x55

    const/16 v11, 0x14

    const/16 v9, 0xff

    if-ne v0, v10, :cond_116

    if-eqz v3, :cond_116

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->r()Landroid/widget/LinearLayout;

    move-result-object v0

    iget v10, v7, Lstudio/guild/preview/MainActivity;->b:I

    invoke-virtual {v7, v10, v11}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v7, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    const/16 v6, 0xb9

    invoke-static {v6, v1, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v10, v11, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v10}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    sget-object v6, Lo/a;->a:Lo/a;

    const-string v6, "engine_err_kicker"

    const-string v10, "PYTHON ENGINE ERROR"

    invoke-static {v6, v10}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v10, 0x6e

    const/16 v11, 0x6e

    invoke-static {v9, v10, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    const/4 v11, 0x1

    const/16 v24, 0xc

    move-object/from16 v25, v0

    move-object/from16 v0, p0

    const/4 v9, 0x3

    move-object/from16 v1, v25

    move v9, v2

    move-object v2, v6

    move-object v6, v3

    move/from16 v3, v24

    move-object/from16 v28, v4

    move v4, v10

    move-object v10, v5

    move v5, v11

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    iget v0, v7, Lstudio/guild/preview/MainActivity;->e:I

    invoke-static {v7, v1, v6, v8, v0}, Lstudio/guild/preview/MainActivity;->b0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;II)V

    const-string v0, "engine_retry_btn"

    const-string v2, "Retry Runtime"

    invoke-static {v0, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lo/l1;

    invoke-direct {v2, v7, v14}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    invoke-virtual {v7, v1, v0, v13, v2}, Lstudio/guild/preview/MainActivity;->a(Landroid/widget/LinearLayout;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    const-string v0, "engine_setup_modules_btn"

    const-string v2, "Install / Verify Modules"

    invoke-static {v0, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lo/l1;

    const/4 v6, 0x7

    invoke-direct {v2, v7, v6}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    invoke-static {v7, v1, v0, v2}, Lstudio/guild/preview/MainActivity;->b(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v0

    const/16 v1, 0xc

    invoke-virtual {v7, v9, v1}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v7, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    const v3, -0xa5b596

    invoke-virtual {v2, v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_153

    :cond_116
    move v9, v2

    move-object/from16 v28, v4

    move-object v10, v5

    const/4 v6, 0x7

    if-nez v22, :cond_153

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->r()Landroid/widget/LinearLayout;

    move-result-object v11

    sget v0, Lo/n0;->j:I

    invoke-static {v0}, Lo/m0;->d(I)Ljava/lang/String;

    move-result-object v2

    iget v4, v7, Lstudio/guild/preview/MainActivity;->c:I

    const/4 v5, 0x1

    const/16 v3, 0xc

    move-object/from16 v0, p0

    move-object v1, v11

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "engine_starting_title"

    const-string v1, "Starting Python runtime in memory..."

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v4, v7, Lstudio/guild/preview/MainActivity;->d:I

    const/16 v3, 0xf

    move-object/from16 v0, p0

    move-object v1, v11

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v0, "engine_starting_sub"

    const-string v1, "Your guilds and teams will appear in a moment."

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget v1, v7, Lstudio/guild/preview/MainActivity;->e:I

    invoke-static {v7, v11, v0, v8, v1}, Lstudio/guild/preview/MainActivity;->b0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;II)V

    :cond_153
    :goto_153
    invoke-static {}, Lstudio/guild/preview/MainActivity;->c()Lorg/json/JSONObject;

    move-result-object v11

    invoke-static {}, Lstudio/guild/preview/MainActivity;->k1()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v21

    iget-object v0, v7, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    iget v4, v7, Lstudio/guild/preview/MainActivity;->c:I

    iget v3, v7, Lstudio/guild/preview/MainActivity;->d:I

    const/16 v2, 0x5a

    const-string v8, ""

    move-object/from16 v29, v5

    const-string v5, "invalid"

    const-string v6, "region"

    const-string v13, "IND"

    sparse-switch v1, :sswitch_data_16b6

    :goto_178
    move-object v15, v5

    move-object v14, v6

    move v2, v9

    move-object v9, v13

    const/16 v6, 0xe3

    const/16 v13, 0x34

    const/16 v17, 0xe

    move v5, v4

    move-object v4, v8

    move v8, v3

    const/16 v3, 0x8c

    goto/16 :goto_1104

    :sswitch_189
    const-string v1, "Dashboard"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_192

    goto :goto_178

    :cond_192
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v1

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "dash_title"

    const-string v5, "Dashboard"

    invoke-static {v0, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget v11, v7, Lstudio/guild/preview/MainActivity;->d:I

    const/4 v12, 0x1

    const/16 v16, 0x18

    move-object/from16 v0, p0

    move v14, v2

    move-object v2, v5

    move v5, v3

    move/from16 v3, v16

    move/from16 v30, v4

    move v4, v11

    move/from16 v31, v5

    move-object/from16 v11, v29

    move v5, v12

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1bf

    const/4 v1, 0x0

    goto :goto_1e6

    :cond_1bf
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_1c4
    :goto_1c4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1e6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    const-string v3, "running"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1c4

    const/4 v2, 0x1

    add-int/2addr v1, v2

    if-ltz v1, :cond_1de

    goto :goto_1c4

    :cond_1de
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "Count overflow has happened."

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1e6
    :goto_1e6
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0x2d

    const/16 v4, 0xc3

    const/16 v5, 0x82

    invoke-static {v3, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    const/16 v4, 0xe

    invoke-virtual {v7, v3, v4}, Lstudio/guild/preview/MainActivity;->N0(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v3, 0x3

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    int-to-float v3, v4

    invoke-virtual {v2, v3}, Landroid/view/View;->setElevation(F)V

    const/16 v3, 0xc

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const/16 v5, 0xa

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {v2, v4, v12, v14, v3}, Landroid/view/View;->setPadding(IIII)V

    const/16 v3, 0x10

    const/4 v4, 0x0

    invoke-static {v7, v4, v3}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v12

    sget-object v3, Lo/a;->a:Lo/a;

    const-string v3, "dash_total_teams"

    const-string v14, "TOTAL TEAMS"

    invoke-static {v3, v14}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v14, 0xe1

    const/16 v4, 0x9b

    move-object/from16 v32, v8

    const/16 v8, 0x5a

    invoke-static {v8, v14, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    const/4 v8, 0x1

    invoke-virtual {v7, v3, v5, v4, v8}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    const/4 v14, -0x2

    invoke-direct {v4, v8, v14, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static/range {v21 .. v21}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    move/from16 v8, v31

    const/16 v4, 0x14

    const/4 v5, 0x1

    invoke-virtual {v7, v3, v4, v8, v5}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v12, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v14, 0x4

    mul-int/lit8 v21, v21, 0x4

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "dash_guest_slots"

    invoke-static {v4, v3}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget v4, v7, Lstudio/guild/preview/MainActivity;->e:I

    const/16 v5, 0xb

    invoke-static {v7, v3, v5, v4}, Lstudio/guild/preview/MainActivity;->Z(Lstudio/guild/preview/MainActivity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v3

    const/16 v4, 0xf8

    const/16 v5, 0x56

    const/16 v12, 0xaf

    invoke-static {v5, v12, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    const/16 v5, 0xe

    invoke-virtual {v7, v4, v5}, Lstudio/guild/preview/MainActivity;->N0(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v4, 0x3

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setElevation(F)V

    const/16 v4, 0xc

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const/16 v12, 0xa

    invoke-virtual {v7, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    move-object/from16 v31, v6

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v7, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v3, v5, v14, v6, v4}, Landroid/view/View;->setPadding(IIII)V

    const/16 v4, 0x10

    const/4 v5, 0x0

    invoke-static {v7, v5, v4}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v6

    const-string v4, "dash_running_now"

    const-string v14, "RUNNING NOW"

    invoke-static {v4, v14}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v14, 0x78

    move-object/from16 v27, v13

    const/16 v5, 0xff

    const/16 v13, 0xc8

    invoke-static {v14, v13, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v13

    const/4 v5, 0x1

    invoke-virtual {v7, v4, v12, v13, v5}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    invoke-direct {v12, v5, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v4, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x14

    const/4 v12, 0x1

    invoke-virtual {v7, v4, v5, v8, v12}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v7, Lstudio/guild/preview/MainActivity;->w:Landroid/widget/TextView;

    invoke-virtual {v6, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-lez v1, :cond_30e

    const/4 v4, 0x4

    mul-int/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v4, "dash_active_bots"

    invoke-static {v4, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_316

    :cond_30e
    const-string v1, "dash_idle"

    const-string v4, "Idle"

    invoke-static {v1, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_316
    iget v4, v7, Lstudio/guild/preview/MainActivity;->e:I

    const/16 v5, 0xb

    invoke-static {v7, v1, v5, v4}, Lstudio/guild/preview/MainActivity;->Z(Lstudio/guild/preview/MainActivity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v7, Lstudio/guild/preview/MainActivity;->x:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    const/4 v6, 0x0

    invoke-direct {v1, v6, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v12, 0x8

    invoke-virtual {v7, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-virtual {v1, v13}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v7, v0, v1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->r()Landroid/widget/LinearLayout;

    move-result-object v6

    const v0, -0x7b9758

    const/16 v1, 0x12

    invoke-virtual {v7, v0, v1}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v0, 0xe

    invoke-virtual {v7, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    const/16 v2, 0xc

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {v7, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v0

    invoke-virtual {v6, v1, v3, v4, v0}, Landroid/view/View;->setPadding(IIII)V

    const-string v0, "dash_team_control"

    const-string v1, "TEAM CONTROL"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v4, v7, Lstudio/guild/preview/MainActivity;->c:I

    const/4 v5, 0x1

    const/16 v3, 0xb

    move-object/from16 v0, p0

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3a7

    const-string v0, "dash_no_teams"

    const-string v1, "No teams in this guild yet. Create a team from the Team tab."

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget v1, v7, Lstudio/guild/preview/MainActivity;->e:I

    const/16 v2, 0xd

    invoke-static {v7, v6, v0, v2, v1}, Lstudio/guild/preview/MainActivity;->b0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;II)V

    goto/16 :goto_676

    :cond_3a7
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3ab
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lorg/json/JSONObject;

    move-object/from16 v3, v28

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    iget v4, v7, Lstudio/guild/preview/MainActivity;->D:I

    if-ne v2, v4, :cond_3c3

    goto :goto_3c9

    :cond_3c3
    move-object/from16 v28, v3

    goto :goto_3ab

    :cond_3c6
    move-object/from16 v3, v28

    const/4 v1, 0x0

    :goto_3c9
    check-cast v1, Lorg/json/JSONObject;

    if-nez v1, :cond_3fc

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3d1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3f0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lorg/json/JSONObject;

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    sget-object v4, Lo/n0;->a:Lo/n0;

    sget-object v4, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v5, "selected_team_id"

    const/4 v12, -0x1

    invoke-virtual {v4, v5, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-ne v2, v4, :cond_3d1

    goto :goto_3f1

    :cond_3f0
    const/4 v1, 0x0

    :goto_3f1
    check-cast v1, Lorg/json/JSONObject;

    if-nez v1, :cond_3fc

    invoke-static {v11}, Lo/l;->v(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lorg/json/JSONObject;

    :cond_3fc
    const/4 v0, -0x1

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->M0(I)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0xc

    invoke-virtual {v7, v9, v2}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const v4, -0x859774

    invoke-virtual {v3, v5, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v3, 0xe

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const/16 v3, 0xa

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v0, v4, v5, v11, v2}, Landroid/view/View;->setPadding(IIII)V

    new-instance v2, Lo/w1;

    const/4 v3, 0x2

    invoke-direct {v2, v7, v3}, Lo/w1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-static {v1}, Lstudio/guild/preview/MainActivity;->i1(Lorg/json/JSONObject;)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Team "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v10, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v15, v3}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const/16 v4, 0x10

    const/4 v5, 0x1

    invoke-virtual {v7, v3, v4, v8, v5}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v7, Lstudio/guild/preview/MainActivity;->y:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v3, Lo/a;->a:Lo/a;

    move-object/from16 v4, v27

    move-object/from16 v14, v31

    invoke-virtual {v1, v14, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "members"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    if-eqz v4, :cond_486

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v4

    goto :goto_487

    :cond_486
    const/4 v4, 0x4

    :goto_487
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "matches_started"

    const/4 v10, 0x0

    invoke-virtual {v1, v5, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "dash_team_sub"

    invoke-static {v4, v3}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget v4, v7, Lstudio/guild/preview/MainActivity;->e:I

    const/16 v5, 0xc

    invoke-static {v7, v3, v5, v4}, Lstudio/guild/preview/MainActivity;->Z(Lstudio/guild/preview/MainActivity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v7, Lstudio/guild/preview/MainActivity;->z:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v3, v10, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v4, 0x8

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "status"

    const-string v3, "IDLE"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v3, 0x1

    const/16 v4, 0xa

    invoke-virtual {v7, v2, v4, v8, v3}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    const-string v3, "status"

    const-string v4, "IDLE"

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v15, v3}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v3}, Lstudio/guild/preview/MainActivity;->c1(Ljava/lang/String;)I

    move-result v3

    const/16 v4, 0x8

    invoke-virtual {v7, v3, v4}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const/4 v5, 0x4

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v2, v3, v10, v11, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    iput-object v2, v7, Lstudio/guild/preview/MainActivity;->A:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v4, 0x6

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v2, 0x10

    const/4 v3, 0x0

    invoke-static {v7, v3, v2}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v5

    const v2, 0x28ffbb85

    const/16 v3, 0xa

    invoke-virtual {v7, v2, v3}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    const/4 v10, 0x1

    invoke-virtual {v7, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    move/from16 v15, v30

    invoke-virtual {v2, v11, v15}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v5, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const/16 v11, 0x8

    invoke-virtual {v7, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v5, v2, v3, v12, v4}, Landroid/view/View;->setPadding(IIII)V

    const-string v2, "btn_switch"

    const-string v3, "Switch"

    invoke-static {v2, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xb

    invoke-virtual {v7, v2, v3, v15, v10}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v2, Lo/z3;

    const/4 v3, 0x0

    invoke-direct {v2, v7, v15, v3}, Lo/z3;-><init>(Lstudio/guild/preview/MainActivity;II)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0xe

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-direct {v3, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v4, 0x4

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v3, v10}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v5, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v0, 0xa

    invoke-virtual {v7, v6, v0}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-static {v1}, Lstudio/guild/preview/MainActivity;->i1(Lorg/json/JSONObject;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v4, "dash_play_team"

    invoke-static {v4, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 v1, 0x11

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v1, 0x8

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const/4 v5, 0x4

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {v3, v4, v10, v11, v1}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v4, 0xc

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v3}, Lstudio/guild/preview/MainActivity;->k(Landroid/view/View;)V

    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v5, "btn_stop"

    const-string v10, "Stop"

    const/4 v11, 0x0

    const/high16 v12, 0x41600000    # 14.0f

    invoke-static {v5, v10, v4, v11, v12}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v5, 0xff

    const/16 v10, 0x82

    invoke-static {v5, v10, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v1, 0xc

    invoke-virtual {v7, v9, v1}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    const/4 v1, 0x1

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    const/16 v1, 0xb9

    const/16 v10, 0x55

    invoke-static {v1, v10, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v5, v9, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x8

    invoke-virtual {v4, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-static {v4}, Lstudio/guild/preview/MainActivity;->k(Landroid/view/View;)V

    iput-object v3, v7, Lstudio/guild/preview/MainActivity;->B:Landroid/widget/Button;

    iput-object v4, v7, Lstudio/guild/preview/MainActivity;->C:Landroid/widget/Button;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x30

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    const/4 v10, -0x1

    invoke-direct {v1, v10, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-direct {v1, v10, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-direct {v1, v10, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v10, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_676
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->r()Landroid/widget/LinearLayout;

    move-result-object v6

    const/16 v9, 0xbd

    const/16 v10, 0x5c

    const/16 v0, 0xff

    const/16 v1, 0x91

    invoke-static {v1, v0, v9, v10}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    const/16 v2, 0x14

    invoke-virtual {v7, v1, v2}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "dash_live_summary"

    const-string v2, "LIVE SUMMARY"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v9, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    const/4 v5, 0x1

    const/16 v3, 0xc

    move-object/from16 v0, p0

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v0, "\u2014"

    iget v1, v7, Lstudio/guild/preview/MainActivity;->e:I

    const/16 v2, 0xc

    invoke-static {v7, v0, v2, v1}, Lstudio/guild/preview/MainActivity;->Z(Lstudio/guild/preview/MainActivity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iput-object v0, v7, Lstudio/guild/preview/MainActivity;->E:Landroid/widget/TextView;

    invoke-virtual {v6, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 v0, 0xa

    invoke-virtual {v7, v6, v0}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v0, "dash_match_started"

    const-string v1, "MATCH STARTED"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v0, 0xff

    invoke-static {v0, v9, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    const-string v0, "dash_ms_sub"

    const-string v1, "Live sessions"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v4, 0x18

    move-object/from16 v0, p0

    move-object v1, v11

    invoke-static/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->D0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;IILjava/lang/String;)Lo/j4;

    move-result-object v0

    iget-object v0, v0, Lo/j4;->a:Ljava/lang/Object;

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v7, Lstudio/guild/preview/MainActivity;->F:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {v11, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams"

    invoke-static {v1, v0}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x8

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    const-string v0, "dash_match_complete"

    const-string v1, "MATCH COMPLETE"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v0, 0xff

    const/16 v1, 0x8c

    const/16 v3, 0xbe

    invoke-static {v3, v1, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    const-string v0, "dash_mc_min_sub"

    const-string v1, "\u23f3 Min 09:00 wait"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v12, 0x18

    move-object/from16 v0, p0

    move-object v1, v11

    move v3, v4

    move v4, v12

    invoke-static/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->D0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;IILjava/lang/String;)Lo/j4;

    move-result-object v0

    iget-object v1, v0, Lo/j4;->a:Ljava/lang/Object;

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v0}, Lo/j4;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v1, v7, Lstudio/guild/preview/MainActivity;->G:Landroid/widget/TextView;

    iput-object v0, v7, Lstudio/guild/preview/MainActivity;->H:Landroid/widget/TextView;

    invoke-virtual {v6, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 v0, 0x8

    invoke-virtual {v7, v6, v0}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v1, "dash_groups_created"

    const-string v2, "GROUPS CREATED"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xff

    const/16 v3, 0xd9

    const/16 v4, 0x38

    invoke-static {v4, v3, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-static {v7, v0, v1, v5}, Lstudio/guild/preview/MainActivity;->E0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Lo/j4;

    move-result-object v1

    invoke-virtual {v1}, Lo/j4;->b()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v7, Lstudio/guild/preview/MainActivity;->I:Landroid/widget/TextView;

    invoke-virtual {v6, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->r()Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x87

    invoke-static {v1, v4, v3, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    const/16 v5, 0x14

    invoke-virtual {v7, v1, v5}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v6, "dash_squad_activity"

    const-string v11, "SQUAD ACTIVITY"

    invoke-static {v6, v11}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v3, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    const/4 v2, 0x1

    const/16 v4, 0xc

    invoke-virtual {v7, v6, v4, v3, v2}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, -0x2

    invoke-direct {v6, v5, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "dash_no_active_squad"

    const-string v5, "No Active Squad"

    invoke-static {v3, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3, v4, v8, v2}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v7, Lstudio/guild/preview/MainActivity;->J:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 v1, 0x8

    invoke-virtual {v7, v0, v1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    iget v1, v7, Lstudio/guild/preview/MainActivity;->d:I

    move-object/from16 v6, v32

    const/16 v2, 0xd

    invoke-static {v7, v6, v2, v1}, Lstudio/guild/preview/MainActivity;->Z(Lstudio/guild/preview/MainActivity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    iput-object v1, v7, Lstudio/guild/preview/MainActivity;->K:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v1, 0x4

    invoke-virtual {v7, v0, v1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v1, "dash_idle"

    const-string v2, "Idle"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "dash_now_status"

    invoke-static {v2, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xff

    invoke-static {v2, v9, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    const/16 v4, 0xe

    const/4 v5, 0x1

    invoke-virtual {v7, v1, v4, v3, v5}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    iput-object v1, v7, Lstudio/guild/preview/MainActivity;->L:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->r()Landroid/widget/LinearLayout;

    move-result-object v6

    const/16 v0, 0x87

    const/16 v1, 0xbe

    const/16 v3, 0x8c

    invoke-static {v0, v1, v3, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    const/16 v4, 0x14

    invoke-virtual {v7, v0, v4}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const-string v0, "dash_bots_live"

    const-string v4, "BOTS LIVE STATUS"

    invoke-static {v0, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v3, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    const/4 v8, 0x1

    const/16 v3, 0xc

    move-object/from16 v0, p0

    move-object v1, v6

    move-object v2, v4

    move v4, v5

    move v5, v8

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v7, Lstudio/guild/preview/MainActivity;->M:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->x0()V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->o1()V

    goto/16 :goto_16a7

    :sswitch_846
    move v15, v4

    move-object v14, v6

    move-object v6, v8

    move-object v4, v13

    move-object/from16 v2, v29

    const/16 v13, 0xc8

    move v8, v3

    const/16 v3, 0x8c

    const-string v1, "Teams"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_87d

    :goto_859
    move v2, v9

    const/16 v13, 0x34

    :goto_85c
    const/16 v17, 0xe

    move-object v9, v4

    move-object v4, v6

    const/16 v6, 0xe3

    move/from16 v36, v15

    move-object v15, v5

    move/from16 v5, v36

    goto/16 :goto_1104

    :sswitch_869
    move v15, v4

    move-object v14, v6

    move-object v6, v8

    move-object v4, v13

    move-object/from16 v2, v29

    const/16 v13, 0xc8

    move v8, v3

    const/16 v3, 0x8c

    const-string v1, "Team"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_87d

    goto :goto_859

    :cond_87d
    if-eqz v11, :cond_888

    invoke-virtual {v11, v14, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_886

    goto :goto_888

    :cond_886
    move-object v10, v0

    goto :goto_889

    :cond_888
    :goto_888
    move-object v10, v4

    :goto_889
    if-eqz v11, :cond_895

    const/4 v0, 0x0

    invoke-virtual {v11, v5, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const/4 v0, 0x1

    if-ne v1, v0, :cond_895

    const/4 v14, 0x1

    goto :goto_896

    :cond_895
    const/4 v14, 0x0

    :goto_896
    if-eqz v11, :cond_8a3

    const-string v0, "guild_id"

    invoke-virtual {v11, v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_8a1

    goto :goto_8a3

    :cond_8a1
    move-object v15, v0

    goto :goto_8a4

    :cond_8a3
    :goto_8a3
    move-object v15, v6

    :goto_8a4
    if-eqz v11, :cond_8b0

    const-string v0, "invalid_reason"

    invoke-virtual {v11, v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_8af

    goto :goto_8b0

    :cond_8af
    move-object v6, v0

    :cond_8b0
    :goto_8b0
    if-eqz v11, :cond_8bc

    const/4 v0, 0x0

    invoke-virtual {v11, v12, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const/4 v0, 0x1

    if-ne v1, v0, :cond_8bc

    const/4 v12, 0x1

    goto :goto_8bd

    :cond_8bc
    const/4 v12, 0x0

    :goto_8bd
    sget-object v0, Lo/n0;->m:Lorg/json/JSONObject;

    invoke-virtual {v7, v0}, Lstudio/guild/preview/MainActivity;->g1(Lorg/json/JSONObject;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v1

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "team_roster_title"

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget v4, v7, Lstudio/guild/preview/MainActivity;->d:I

    const/4 v5, 0x1

    const/16 v16, 0x18

    move-object/from16 v0, p0

    move-object/from16 v17, v2

    move-object v2, v3

    move/from16 v3, v16

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    if-eqz v11, :cond_a53

    if-eqz v14, :cond_9db

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "guild_invalid_locked_btn"

    const-string v2, "Invalid Guild ID \u2014 Fix Required"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lo/n2;

    const/4 v3, 0x0

    invoke-direct {v2, v7, v15, v6, v3}, Lo/n2;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v7, v0, v1, v2}, Lstudio/guild/preview/MainActivity;->b(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    const v1, 0x3f0ccccd    # 0.55f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    const/16 v1, 0xff

    const/16 v2, 0x82

    const/16 v3, 0x91

    invoke-static {v1, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget v1, v7, Lstudio/guild/preview/MainActivity;->b:I

    const/16 v2, 0xc

    invoke-virtual {v7, v1, v2}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const/16 v2, 0x4b

    const/16 v4, 0x5f

    invoke-static {v13, v2, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v3, "guild_change_id_btn"

    const-string v4, "Change Guild ID"

    const/high16 v5, 0x41580000    # 13.5f

    invoke-static {v3, v4, v2, v1, v5}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v3, 0xc

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Lo/l2;

    const/4 v4, 0x1

    invoke-direct {v3, v4, v11, v7}, Lo/l2;-><init>(ILorg/json/JSONObject;Lstudio/guild/preview/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v2}, Lstudio/guild/preview/MainActivity;->k(Landroid/view/View;)V

    invoke-interface/range {v17 .. v17}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_976

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x30

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_9c4

    :cond_976
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v4, "guild_invalid_delete_short"

    const-string v5, "Delete Guild"

    const/high16 v9, 0x41580000    # 13.5f

    const/4 v10, 0x0

    invoke-static {v4, v5, v3, v10, v9}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->O()Landroid/graphics/drawable/LayerDrawable;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Lo/t2;

    invoke-direct {v1, v7, v15, v6, v10}, Lo/t2;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v3}, Lstudio/guild/preview/MainActivity;->k(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x30

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const/high16 v8, 0x3fa00000    # 1.25f

    invoke-direct {v1, v10, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v5, 0x8

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v10, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_9c4
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xa

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_a2f

    :cond_9db
    if-eqz v12, :cond_a0f

    invoke-interface/range {v17 .. v17}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a0f

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "guild_rejoin_resend_btn"

    const-string v2, "Re-join Team \u00b7 Re-send Request"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lo/k1;

    const/4 v3, 0x2

    invoke-direct {v2, v7, v15, v3}, Lo/k1;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;I)V

    invoke-static {v7, v0, v1, v2}, Lstudio/guild/preview/MainActivity;->b(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v1, 0x9a

    const/16 v2, 0x34

    const/16 v3, 0xe3

    invoke-static {v2, v3, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    const/16 v2, 0xc

    invoke-virtual {v7, v1, v2}, Lstudio/guild/preview/MainActivity;->N0(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_a0f
    iput-object v10, v7, Lstudio/guild/preview/MainActivity;->S:Ljava/lang/String;

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "home_auto_create"

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lo/l1;

    const/4 v3, 0x6

    invoke-direct {v2, v7, v3}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    const/4 v3, 0x1

    invoke-virtual {v7, v0, v1, v3, v2}, Lstudio/guild/preview/MainActivity;->a(Landroid/widget/LinearLayout;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v0

    iput-object v0, v7, Lstudio/guild/preview/MainActivity;->R:Landroid/widget/Button;

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->m1()V

    :goto_a2f
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "team_build_import"

    const-string v2, "+   Build / Import Team"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lo/z2;

    invoke-direct {v2, v14, v7, v15, v6}, Lo/z2;-><init>(ZLstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v7, v0, v1, v2}, Lstudio/guild/preview/MainActivity;->b(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v0

    if-eqz v14, :cond_a50

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    const v1, 0x3ed70a3d    # 0.42f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_a50
    :goto_a50
    move-object/from16 v0, v17

    goto :goto_a6b

    :cond_a53
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "team_create_guild_first"

    const-string v2, "+   Create Guild First"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lo/l1;

    const/16 v3, 0x9

    invoke-direct {v2, v7, v3}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    const/4 v3, 0x1

    invoke-virtual {v7, v0, v1, v3, v2}, Lstudio/guild/preview/MainActivity;->a(Landroid/widget/LinearLayout;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    goto :goto_a50

    :goto_a6b
    invoke-virtual {v7, v0}, Lstudio/guild/preview/MainActivity;->h1(Ljava/util/List;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->o1()V

    goto/16 :goto_16a7

    :sswitch_a73
    move v15, v4

    move-object v14, v6

    move-object v6, v8

    move-object v4, v13

    move-object/from16 v17, v29

    const/16 v2, 0x34

    const/16 v13, 0xc8

    move v8, v3

    const/16 v3, 0x8c

    const-string v1, "Home"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1100

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->q0()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "detected_server"

    invoke-interface {v0, v1, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_aae

    invoke-static {v0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_aae

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toUpperCase(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_aaf

    :cond_aae
    const/4 v0, 0x0

    :goto_aaf
    if-nez v0, :cond_ab2

    move-object v0, v6

    :cond_ab2
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "manual_server_selected"

    const/4 v13, 0x0

    invoke-interface {v1, v2, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_ac9

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_ac9

    const/4 v0, 0x1

    :goto_ac6
    const/16 v1, 0x10

    goto :goto_acb

    :cond_ac9
    move v0, v13

    goto :goto_ac6

    :goto_acb
    invoke-static {v7, v13, v1}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v2

    const v1, -0x87a164

    const/16 v13, 0xc

    invoke-virtual {v7, v1, v13}, Lstudio/guild/preview/MainActivity;->I0(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x2

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    int-to-float v1, v13

    invoke-virtual {v2, v1}, Landroid/view/View;->setElevation(F)V

    const/16 v1, 0xc

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    move-object/from16 v23, v4

    move-object/from16 v26, v5

    const/16 v4, 0x8

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    move/from16 v28, v9

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {v2, v13, v5, v9, v1}, Landroid/view/View;->setPadding(IIII)V

    new-instance v1, Lo/c2;

    const/4 v4, 0x3

    invoke-direct {v1, v7, v3, v4}, Lo/c2;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;I)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz v0, :cond_b17

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "srv_select_auto"

    const-string v1, "Select Your Server \u00b7 Auto IP"

    :goto_b12
    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b1e

    :cond_b17
    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "srv_select"

    const-string v1, "Select Your Server"

    goto :goto_b12

    :goto_b1e
    iget v1, v7, Lstudio/guild/preview/MainActivity;->e:I

    const/4 v4, 0x1

    const/16 v5, 0xc

    invoke-virtual {v7, v0, v5, v1, v4}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v13, -0x2

    invoke-direct {v1, v4, v13, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v9, 0x8

    invoke-virtual {v7, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-virtual {v1, v13}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v2, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->K0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->J0(Ljava/lang/String;)I

    move-result v1

    const/4 v9, 0x1

    invoke-virtual {v7, v0, v5, v1, v9}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->J0(Ljava/lang/String;)I

    move-result v0

    new-instance v1, Lo/z3;

    invoke-direct {v1, v7, v0, v4}, Lo/z3;-><init>(Lstudio/guild/preview/MainActivity;II)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0xd

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-direct {v0, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v4, 0x5

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v2, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0xa

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v1

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "home_overview"

    const-string v2, "Overview"

    invoke-static {v0, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v4, v7, Lstudio/guild/preview/MainActivity;->d:I

    const/4 v5, 0x1

    const/16 v9, 0x18

    move-object/from16 v0, p0

    const/16 v13, 0x9a

    move-object v13, v3

    move v3, v9

    move-object/from16 v9, v23

    move/from16 v30, v15

    move-object/from16 v15, v26

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    if-nez v22, :cond_bb1

    sget v0, Lo/n0;->j:I

    const/16 v1, 0xa

    if-eq v0, v1, :cond_bb1

    goto/16 :goto_16a7

    :cond_bb1
    if-nez v11, :cond_c0b

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->r()Landroid/widget/LinearLayout;

    move-result-object v6

    const-string v0, "home_no_guild_kicker"

    const-string v1, "NO GUILD CONFIGURED"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v4, v7, Lstudio/guild/preview/MainActivity;->c:I

    const/4 v5, 0x1

    const/16 v3, 0xc

    move-object/from16 v0, p0

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v0, "home_create_first"

    const-string v1, "Create your first guild"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v4, v7, Lstudio/guild/preview/MainActivity;->d:I

    const/16 v3, 0x14

    move-object/from16 v0, p0

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    invoke-virtual {v7, v13}, Lstudio/guild/preview/MainActivity;->K0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "home_create_first_desc"

    invoke-static {v1, v0}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget v1, v7, Lstudio/guild/preview/MainActivity;->e:I

    const/16 v2, 0xe

    invoke-static {v7, v6, v0, v2, v1}, Lstudio/guild/preview/MainActivity;->b0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;II)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "home_create_guild_btn"

    filled-new-array {v13}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lo/k1;

    const/4 v3, 0x3

    invoke-direct {v2, v7, v13, v3}, Lo/k1;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;I)V

    const/4 v3, 0x1

    invoke-virtual {v7, v0, v1, v3, v2}, Lstudio/guild/preview/MainActivity;->a(Landroid/widget/LinearLayout;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    goto/16 :goto_16a7

    :cond_c0b
    const-string v0, "Guild"

    invoke-virtual {v11, v10, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "guild_id"

    invoke-virtual {v11, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v14, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "server"

    invoke-virtual {v11, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v11, v15, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    const-string v5, "invalid_reason"

    invoke-virtual {v11, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v11, v12, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v9

    sget-object v10, Lo/n0;->m:Lorg/json/JSONObject;

    invoke-virtual {v7, v10}, Lstudio/guild/preview/MainActivity;->g1(Lorg/json/JSONObject;)V

    invoke-static {v2, v13}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_cc3

    const/16 v10, 0x10

    invoke-static {v7, v3, v10}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v12

    iget v3, v7, Lstudio/guild/preview/MainActivity;->b:I

    const/16 v10, 0xc

    invoke-virtual {v7, v3, v10}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    const/4 v14, 0x1

    invoke-virtual {v7, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v7, v13}, Lstudio/guild/preview/MainActivity;->J0(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v3, v15, v14}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v12, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v7, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const/16 v14, 0x8

    invoke-virtual {v7, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    move-object/from16 v32, v6

    invoke-virtual {v7, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v7, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v12, v3, v15, v6, v10}, Landroid/view/View;->setPadding(IIII)V

    new-instance v3, Lo/c2;

    const/4 v6, 0x4

    invoke-direct {v3, v7, v13, v6}, Lo/c2;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;I)V

    invoke-virtual {v12, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v3, "home_no_guild_on"

    filled-new-array {v13}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v3, v6}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x1

    const/16 v10, 0xc

    invoke-virtual {v7, v3, v10, v8, v6}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/4 v10, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v14, v10, v6, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v3, v14}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "home_create_srv_guild"

    filled-new-array {v13}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v3, v10}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v13}, Lstudio/guild/preview/MainActivity;->J0(Ljava/lang/String;)I

    move-result v10

    const/4 v13, 0x1

    const/16 v14, 0xc

    invoke-virtual {v7, v3, v14, v10, v13}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v12, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v3

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v10, v13, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0xa

    invoke-virtual {v7, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    iput v13, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v3, v12, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_cc5

    :cond_cc3
    move-object/from16 v32, v6

    :goto_cc5
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->r()Landroid/widget/LinearLayout;

    move-result-object v3

    const v6, -0x71914a

    const/16 v10, 0x14

    invoke-virtual {v7, v6, v10}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x0

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0x10

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v10

    const-string v12, "home_active_guild"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v13

    invoke-static {v12, v13}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    move/from16 v13, v30

    const/4 v14, 0x1

    const/16 v15, 0xc

    invoke-virtual {v7, v12, v15, v13, v14}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-static {v0}, Lo/a1;->d(Ljava/lang/Object;)V

    const/16 v12, 0x15

    invoke-virtual {v7, v0, v12, v8, v14}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/4 v12, 0x2

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v10, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    const/4 v15, 0x0

    invoke-direct {v0, v15, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v12, 0xa

    invoke-virtual {v7, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    invoke-virtual {v0, v14}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v6, v10, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v10, "btn_switch"

    const-string v12, "Switch"

    const/high16 v14, 0x41500000    # 13.0f

    invoke-static {v10, v12, v0, v15, v14}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    move/from16 v12, v28

    const/16 v14, 0xa

    invoke-virtual {v7, v12, v14}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v15

    const/4 v14, 0x1

    invoke-virtual {v7, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    const v14, -0x9aa88d

    invoke-virtual {v15, v13, v14}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v15}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v13, 0xe

    invoke-virtual {v7, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    invoke-virtual {v7, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    const/4 v13, 0x0

    invoke-virtual {v0, v14, v13, v15, v13}, Landroid/view/View;->setPadding(IIII)V

    new-instance v13, Lo/w1;

    const/16 v14, 0x9

    invoke-direct {v13, v7, v14}, Lo/w1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v0, v13}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0x2a

    invoke-virtual {v7, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    const/4 v15, -0x2

    invoke-direct {v13, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0, v13}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v0, 0x6

    invoke-virtual {v7, v3, v0}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v0, "home_guild_uid"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v0, v6}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget v6, v7, Lstudio/guild/preview/MainActivity;->e:I

    const/16 v13, 0xe

    invoke-static {v7, v3, v0, v13, v6}, Lstudio/guild/preview/MainActivity;->b0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;II)V

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v6, 0x4

    mul-int/lit8 v21, v21, 0x4

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v0, v6}, [Ljava/lang/Object;

    move-result-object v0

    const-string v6, "home_active_counts"

    invoke-static {v6, v0}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget v6, v7, Lstudio/guild/preview/MainActivity;->e:I

    invoke-static {v7, v3, v0, v13, v6}, Lstudio/guild/preview/MainActivity;->b0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;II)V

    if-eqz v4, :cond_ea6

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v2, "guild_invalid_locked_btn"

    const-string v3, "Invalid Guild ID \u2014 Fix Required"

    invoke-static {v2, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lo/n2;

    const/4 v6, 0x1

    invoke-direct {v3, v7, v1, v5, v6}, Lo/n2;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v7, v0, v2, v3}, Lstudio/guild/preview/MainActivity;->b(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setEnabled(Z)V

    const v2, 0x3f0ccccd    # 0.55f

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    const/16 v2, 0xff

    const/16 v3, 0x82

    const/16 v9, 0x91

    invoke-static {v2, v3, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget v2, v7, Lstudio/guild/preview/MainActivity;->b:I

    const/16 v3, 0xc

    invoke-virtual {v7, v2, v3}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v7, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const/16 v6, 0x4b

    const/16 v9, 0xc8

    const/16 v13, 0x5f

    invoke-static {v9, v6, v13}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v2, v3, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v6, "guild_change_id_btn"

    const-string v9, "Change Guild ID"

    const/high16 v13, 0x41580000    # 13.5f

    invoke-static {v6, v9, v3, v2, v13}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v2, 0xc

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Lo/l2;

    const/4 v6, 0x2

    invoke-direct {v2, v6, v11, v7}, Lo/l2;-><init>(ILorg/json/JSONObject;Lstudio/guild/preview/MainActivity;)V

    invoke-virtual {v3, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v3}, Lstudio/guild/preview/MainActivity;->k(Landroid/view/View;)V

    invoke-interface/range {v17 .. v17}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_e3f

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x30

    invoke-virtual {v7, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const/4 v8, -0x1

    invoke-direct {v2, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_e8f

    :cond_e3f
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v6, "guild_invalid_delete_short"

    const-string v9, "Delete Guild"

    const/high16 v11, 0x41580000    # 13.5f

    const/4 v12, 0x0

    invoke-static {v6, v9, v2, v12, v11}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->O()Landroid/graphics/drawable/LayerDrawable;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Lo/t2;

    const/4 v8, 0x1

    invoke-direct {v6, v7, v1, v5, v8}, Lo/t2;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v2, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v2}, Lstudio/guild/preview/MainActivity;->k(Landroid/view/View;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x30

    invoke-virtual {v7, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    const/high16 v11, 0x3fa00000    # 1.25f

    const/4 v12, 0x0

    invoke-direct {v6, v12, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v9, 0x8

    invoke-virtual {v7, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v6, v11}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v7, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v3, v12, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_e8f
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v8, -0x2

    invoke-direct {v3, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0xa

    invoke-virtual {v7, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    iput v8, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v2, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_efa

    :cond_ea6
    if-eqz v9, :cond_eda

    invoke-interface/range {v17 .. v17}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_eda

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v3, "guild_rejoin_resend_btn"

    const-string v6, "Re-join Team \u00b7 Re-send Request"

    invoke-static {v3, v6}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Lo/k1;

    const/4 v9, 0x4

    invoke-direct {v6, v7, v1, v9}, Lo/k1;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;I)V

    invoke-static {v7, v0, v3, v6}, Lstudio/guild/preview/MainActivity;->b(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v3, 0x9a

    const/16 v6, 0xe3

    const/16 v13, 0x34

    invoke-static {v13, v6, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    const/16 v6, 0xc

    invoke-virtual {v7, v3, v6}, Lstudio/guild/preview/MainActivity;->N0(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_eda
    iput-object v2, v7, Lstudio/guild/preview/MainActivity;->S:Ljava/lang/String;

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v3, "home_auto_create"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3, v2}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lo/l1;

    const/4 v6, 0x2

    invoke-direct {v3, v7, v6}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    const/4 v6, 0x1

    invoke-virtual {v7, v0, v2, v6, v3}, Lstudio/guild/preview/MainActivity;->a(Landroid/widget/LinearLayout;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v0

    iput-object v0, v7, Lstudio/guild/preview/MainActivity;->R:Landroid/widget/Button;

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->m1()V

    :goto_efa
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v6, "home_build_team"

    const-string v8, "Build Team"

    const/high16 v9, 0x41600000    # 14.0f

    invoke-static {v6, v8, v3, v2, v9}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    if-eqz v4, :cond_f16

    iget v6, v7, Lstudio/guild/preview/MainActivity;->e:I

    goto :goto_f18

    :cond_f16
    move/from16 v6, v30

    :goto_f18
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v6, 0x2

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 v2, 0x11

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v2, 0x8

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    const/4 v9, 0x6

    invoke-virtual {v7, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v7, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v3, v8, v10, v11, v2}, Landroid/view/View;->setPadding(IIII)V

    const/16 v2, 0xe

    const/4 v8, 0x1

    const/16 v9, 0xa

    invoke-virtual {v3, v9, v2, v8, v6}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    const v2, -0x7b9755

    const/16 v9, 0xc

    invoke-virtual {v7, v2, v9}, Lstudio/guild/preview/MainActivity;->I0(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v7, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v3, v2}, Landroid/view/View;->setElevation(F)V

    xor-int/lit8 v2, v4, 0x1

    invoke-virtual {v3, v2}, Landroid/view/View;->setEnabled(Z)V

    if-eqz v4, :cond_f67

    const v2, 0x3ed70a3d    # 0.42f

    goto :goto_f69

    :cond_f67
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_f69
    invoke-virtual {v3, v2}, Landroid/view/View;->setAlpha(F)V

    new-instance v2, Lo/x1;

    invoke-direct {v2, v4, v7, v1, v5}, Lo/x1;-><init>(ZLstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v3}, Lstudio/guild/preview/MainActivity;->k(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x8

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const/4 v5, 0x6

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v1, v4, v6, v8, v2}, Landroid/view/View;->setPadding(IIII)V

    const v2, -0x77dbe3cd

    const/16 v4, 0xc

    invoke-virtual {v7, v2, v4}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    const/4 v4, 0x1

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const v6, 0x4475618e

    invoke-virtual {v2, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v2, 0x3f47ae14    # 0.78f

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setFocusable(Z)V

    new-instance v2, Lo/w1;

    invoke-direct {v2, v7, v4}, Lo/w1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v1}, Lstudio/guild/preview/MainActivity;->k(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->c0()Lo/b4;

    move-result-object v2

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0xf

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v5, 0x6

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v1, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "home_auto_timer"

    const-string v4, "Auto Timer"

    invoke-static {v2, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v4, -0x647358

    const/4 v5, 0x1

    const/16 v6, 0xd

    invoke-virtual {v7, v2, v6, v4, v5}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    const/4 v4, 0x2

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    const/16 v4, 0x11

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x32

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    invoke-direct {v2, v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v4, 0x8

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-virtual {v2, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, v3, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x32

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-direct {v2, v6, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v7, v0, v1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget v2, v7, Lstudio/guild/preview/MainActivity;->b:I

    invoke-virtual {v7, v2, v1}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    move/from16 v5, v30

    invoke-virtual {v1, v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0xe

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const/16 v4, 0xc

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {v0, v3, v6, v8, v1}, Landroid/view/View;->setPadding(IIII)V

    new-instance v1, Landroid/widget/ProgressBar;

    invoke-direct {v1, v7}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setIndeterminateTintList(Landroid/content/res/ColorStateList;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x1a

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const/16 v4, 0x1a

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xc

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v2

    move-object/from16 v4, v32

    const/16 v6, 0xe

    const/4 v8, 0x1

    invoke-virtual {v7, v4, v6, v5, v8}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget v8, v7, Lstudio/guild/preview/MainActivity;->e:I

    invoke-static {v7, v4, v3, v8}, Lstudio/guild/preview/MainActivity;->Z(Lstudio/guild/preview/MainActivity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, -0x2

    invoke-direct {v4, v6, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v2

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v4, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v6, 0x6

    invoke-virtual {v7, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v6, 0xa

    invoke-virtual {v7, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v2, v0, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v0, v7, Lstudio/guild/preview/MainActivity;->N:Landroid/widget/LinearLayout;

    iput-object v1, v7, Lstudio/guild/preview/MainActivity;->O:Landroid/widget/ProgressBar;

    iput-object v5, v7, Lstudio/guild/preview/MainActivity;->P:Landroid/widget/TextView;

    iput-object v3, v7, Lstudio/guild/preview/MainActivity;->Q:Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->u()V

    goto/16 :goto_16a7

    :cond_1100
    move v13, v2

    move v2, v9

    goto/16 :goto_85c

    :goto_1104
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v1

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v3, "settings_title"

    const-string v6, "Settings"

    invoke-static {v3, v6}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget v6, v7, Lstudio/guild/preview/MainActivity;->d:I

    const/16 v18, 0x1

    const/16 v19, 0x18

    move-object/from16 v33, v0

    move-object/from16 v0, p0

    move/from16 v34, v2

    move-object v2, v3

    const/16 v20, 0x8c

    move/from16 v3, v19

    move-object/from16 v19, v4

    move v4, v6

    move v6, v5

    move/from16 v5, v18

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->r()Landroid/widget/LinearLayout;

    move-result-object v5

    const v0, -0x7b9756

    const/16 v1, 0x14

    invoke-virtual {v7, v0, v1}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v0, 0x10

    invoke-virtual {v7, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    const/16 v2, 0xc

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {v7, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v0

    invoke-virtual {v5, v1, v3, v4, v0}, Landroid/view/View;->setPadding(IIII)V

    const-string v0, "settings_authorized"

    const-string v1, "Authorized \u00b7 Active"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    const/16 v2, 0xd

    invoke-virtual {v7, v0, v2, v6, v1}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    const-string v0, "settings_license"

    const-string v1, "License Access"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "settings_active"

    const-string v1, "Active"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v0, 0x9a

    const/16 v1, 0xe3

    invoke-static {v13, v1, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v18

    move-object/from16 v0, p0

    move/from16 v21, v1

    move-object v1, v5

    move-object v13, v5

    move/from16 v5, v18

    invoke-static/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->H0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;I)V

    invoke-static {v13, v7}, Lstudio/guild/preview/MainActivity;->C0(Landroid/widget/LinearLayout;Lstudio/guild/preview/MainActivity;)V

    move-object/from16 v0, v33

    invoke-virtual {v0, v7}, Lo/a;->a(Landroid/content/Context;)Ljava/lang/String;

    sget-object v0, Lo/a;->c:Ljava/lang/String;

    invoke-static {v0}, Lo/a;->b(Ljava/lang/String;)Lo/c1;

    move-result-object v0

    const-string v1, "preview"

    const/4 v2, 0x0

    invoke-virtual {v7, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "manual_lang_selected"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_11b1

    iget-object v1, v0, Lo/c1;->b:Ljava/lang/String;

    iget-object v2, v0, Lo/c1;->c:Ljava/lang/String;

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "settings_lang_sub_auto"

    invoke-static {v2, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_11bf

    :cond_11b1
    iget-object v1, v0, Lo/c1;->b:Ljava/lang/String;

    iget-object v2, v0, Lo/c1;->c:Ljava/lang/String;

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "settings_lang_sub_manual"

    invoke-static {v2, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_11bf
    iget v2, v7, Lstudio/guild/preview/MainActivity;->e:I

    const/16 v3, 0xc

    invoke-static {v7, v1, v3, v2}, Lstudio/guild/preview/MainActivity;->Z(Lstudio/guild/preview/MainActivity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    const/4 v1, 0x0

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const-string v1, "settings_language"

    const-string v2, "Language"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lo/c1;->a()Ljava/lang/String;

    move-result-object v5

    new-instance v3, Lo/l1;

    const/16 v0, 0xa

    invoke-direct {v3, v7, v0}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    iget v1, v7, Lstudio/guild/preview/MainActivity;->c:I

    move-object/from16 v0, p0

    move/from16 v18, v1

    move-object v1, v13

    move-object/from16 v22, v3

    move-object v3, v4

    move-object v4, v5

    move/from16 v5, v18

    move/from16 v30, v6

    move-object/from16 v35, v14

    move-object/from16 v17, v19

    move/from16 v14, v21

    move-object/from16 v6, v22

    invoke-static/range {v0 .. v6}, Lstudio/guild/preview/MainActivity;->G0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;ILkotlin/jvm/functions/Function0;)V

    invoke-static {v13, v7}, Lstudio/guild/preview/MainActivity;->C0(Landroid/widget/LinearLayout;Lstudio/guild/preview/MainActivity;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->W()Z

    move-result v0

    if-eqz v0, :cond_1209

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->R()Z

    move-result v0

    if-eqz v0, :cond_1209

    const/4 v0, 0x1

    goto :goto_120a

    :cond_1209
    const/4 v0, 0x0

    :goto_120a
    if-eqz v0, :cond_1215

    const-string v1, "settings_bg_ok"

    const-string v2, "Notifications & unrestricted battery enabled"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_121d

    :cond_1215
    const-string v1, "settings_bg_need"

    const-string v2, "Tap to allow background execution"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_121d
    iget v2, v7, Lstudio/guild/preview/MainActivity;->e:I

    const/16 v3, 0xc

    invoke-static {v7, v1, v3, v2}, Lstudio/guild/preview/MainActivity;->Z(Lstudio/guild/preview/MainActivity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    const/4 v1, 0x0

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const-string v1, "settings_bg_running"

    const-string v2, "Background Running"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v0, :cond_123d

    const-string v1, "settings_allowed"

    const-string v3, "Allowed"

    :goto_1237
    invoke-static {v1, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v5, v1

    goto :goto_1242

    :cond_123d
    const-string v1, "settings_required"

    const-string v3, "Required"

    goto :goto_1237

    :goto_1242
    if-eqz v0, :cond_124e

    const/16 v0, 0x34

    const/16 v1, 0x9a

    invoke-static {v0, v14, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    move v6, v3

    goto :goto_1259

    :cond_124e
    const/16 v0, 0xb4

    const/16 v1, 0xff

    const/16 v3, 0x5a

    invoke-static {v1, v0, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    move v6, v0

    :goto_1259
    new-instance v3, Lo/l1;

    const/16 v0, 0xb

    invoke-direct {v3, v7, v0}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    move-object/from16 v0, p0

    move-object v1, v13

    move-object/from16 v18, v3

    move-object v3, v4

    move-object v4, v5

    move v5, v6

    move-object/from16 v6, v18

    invoke-static/range {v0 .. v6}, Lstudio/guild/preview/MainActivity;->G0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;ILkotlin/jvm/functions/Function0;)V

    invoke-static {v13, v7}, Lstudio/guild/preview/MainActivity;->C0(Landroid/widget/LinearLayout;Lstudio/guild/preview/MainActivity;)V

    invoke-static {}, Lstudio/guild/preview/MainActivity;->P()Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v11, :cond_1294

    invoke-virtual {v11, v15, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1294

    const/16 v2, 0x6b

    const/16 v3, 0x86

    const/16 v4, 0xff

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    move v5, v2

    const/16 v2, 0xd9

    const/16 v3, 0x38

    :goto_1291
    const/16 v6, 0x10

    goto :goto_129f

    :cond_1294
    const/16 v4, 0xff

    const/16 v2, 0xd9

    const/16 v3, 0x38

    invoke-static {v3, v2, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    goto :goto_1291

    :goto_129f
    invoke-static {v7, v1, v6}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v14

    const/16 v1, 0xc

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const/16 v1, 0xb

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    const/16 v3, 0xa

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {v14, v6, v2, v4, v3}, Landroid/view/View;->setPadding(IIII)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/16 v3, 0x2c

    move-object/from16 v18, v13

    const/16 v4, 0xff

    const/16 v6, 0xd9

    const/16 v13, 0x38

    invoke-static {v3, v13, v6, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    const/16 v4, 0x20

    const/16 v6, 0x84

    const/16 v13, 0x68

    move-object/from16 v27, v9

    const/16 v9, 0xaa

    invoke-static {v4, v6, v13, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    filled-new-array {v3, v4}, [I

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 v2, 0xe

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    int-to-float v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v2, 0x1

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-static {v5}, Landroid/graphics/Color;->red(I)I

    move-result v4

    invoke-static {v5}, Landroid/graphics/Color;->green(I)I

    move-result v6

    invoke-static {v5}, Landroid/graphics/Color;->blue(I)I

    move-result v9

    const/16 v13, 0x78

    invoke-static {v13, v4, v6, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v14, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v14, v2}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v14, v2}, Landroid/view/View;->setFocusable(Z)V

    new-instance v1, Lo/w1;

    const/4 v3, 0x7

    invoke-direct {v1, v7, v3}, Lo/w1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v14, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v14}, Lstudio/guild/preview/MainActivity;->k(Landroid/view/View;)V

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    move/from16 v1, v34

    const/16 v4, 0xd

    invoke-virtual {v7, v0, v4, v1, v2}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/16 v4, 0xa

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    int-to-float v4, v6

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v2, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v2, 0x9

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const/4 v6, 0x5

    invoke-virtual {v7, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v7, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v0, v4, v9, v2, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0xa

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v14, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v2, "settings_manage_guilds"

    const-string v4, "Manage Guilds"

    invoke-static {v2, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x10

    const/4 v6, 0x1

    invoke-virtual {v7, v2, v4, v8, v6}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-eqz v11, :cond_13c4

    const/4 v2, 0x0

    invoke-virtual {v11, v15, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_138c

    const-string v8, " \u00b7 INVALID"

    goto :goto_1397

    :cond_138c
    invoke-virtual {v11, v12, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_1395

    const-string v8, " \u00b7 RE-JOIN NEEDED"

    goto :goto_1397

    :cond_1395
    move-object/from16 v8, v17

    :goto_1397
    const-string v2, "Guild"

    invoke-virtual {v11, v10, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v6, v27

    move-object/from16 v4, v35

    invoke-virtual {v11, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_13d0

    goto :goto_13c8

    :cond_13c4
    move-object/from16 v6, v27

    move-object/from16 v4, v35

    :goto_13c8
    const-string v2, "settings_no_guild"

    const-string v8, "No guild selected"

    invoke-static {v2, v8}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_13d0
    if-eqz v11, :cond_13e7

    const/4 v8, 0x0

    invoke-virtual {v11, v15, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v9

    const/4 v8, 0x1

    if-ne v9, v8, :cond_13e8

    const/16 v9, 0x9b

    const/16 v10, 0xff

    const/16 v12, 0x8c

    invoke-static {v10, v12, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    :goto_13e4
    const/16 v10, 0xc

    goto :goto_13eb

    :cond_13e7
    const/4 v8, 0x1

    :cond_13e8
    move/from16 v9, v30

    goto :goto_13e4

    :goto_13eb
    invoke-static {v7, v2, v10, v9}, Lstudio/guild/preview/MainActivity;->Z(Lstudio/guild/preview/MainActivity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, -0x2

    const/4 v10, 0x0

    invoke-direct {v2, v10, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v8, 0x8

    invoke-virtual {v7, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v2, v9}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v14, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v11, :cond_1450

    invoke-virtual {v11, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lo/a1;->d(Ljava/lang/Object;)V

    const/16 v2, 0xb

    const/4 v4, 0x1

    invoke-virtual {v7, v0, v2, v1, v4}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v7, v0}, Lstudio/guild/preview/MainActivity;->J0(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v7, v0, v3}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v0

    const/4 v2, 0x3

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v1, v0, v4, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v0, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x8

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v14, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1450
    const/16 v0, 0x20

    const v1, 0x2638d9ff

    const v2, -0x77c72601

    invoke-virtual {v7, v5, v1, v2, v0}, Lstudio/guild/preview/MainActivity;->z0(IIII)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x8

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    move-object/from16 v1, v18

    invoke-virtual {v1, v14, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v1, v7}, Lstudio/guild/preview/MainActivity;->C0(Landroid/widget/LinearLayout;Lstudio/guild/preview/MainActivity;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->e0()Z

    move-result v0

    if-eqz v0, :cond_148b

    const-string v0, "settings_mod_ok"

    const-string v2, "All pip packages installed \u00b7 Engine 100% in RAM"

    invoke-static {v0, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1493

    :cond_148b
    const-string v0, "settings_mod_need"

    const-string v2, "Tap to install Python modules on device"

    invoke-static {v0, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1493
    iget v2, v7, Lstudio/guild/preview/MainActivity;->e:I

    const/16 v3, 0xc

    invoke-static {v7, v0, v3, v2}, Lstudio/guild/preview/MainActivity;->Z(Lstudio/guild/preview/MainActivity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    const/4 v0, 0x0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    const-string v0, "settings_modules"

    const-string v2, "Modules & RAM Engine"

    invoke-static {v0, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->e0()Z

    move-result v0

    if-eqz v0, :cond_14b1

    const-string v0, "100% RAM"

    :goto_14af
    move-object v5, v0

    goto :goto_14ba

    :cond_14b1
    const-string v0, "settings_setup"

    const-string v3, "Setup"

    invoke-static {v0, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_14af

    :goto_14ba
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->e0()Z

    move-result v0

    if-eqz v0, :cond_14cc

    const/16 v0, 0x34

    const/16 v3, 0x9a

    const/16 v6, 0xe3

    invoke-static {v0, v6, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    :goto_14ca
    move v6, v0

    goto :goto_14d7

    :cond_14cc
    const/16 v0, 0xb4

    const/16 v3, 0xff

    const/16 v6, 0x5a

    invoke-static {v3, v0, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    goto :goto_14ca

    :goto_14d7
    new-instance v8, Lo/l1;

    const/16 v0, 0xc

    invoke-direct {v8, v7, v0}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    move-object/from16 v0, p0

    move-object v3, v4

    move-object v4, v5

    move v5, v6

    move-object v6, v8

    invoke-static/range {v0 .. v6}, Lstudio/guild/preview/MainActivity;->G0(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;ILkotlin/jvm/functions/Function0;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {v7, v0, v1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v0, "gate_how_to_get_key_btn"

    const-string v1, "How to get key?"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u25b6 "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v6, Lo/l1;

    const/16 v0, 0xd

    invoke-direct {v6, v7, v0}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    const/16 v4, 0x2a

    const/16 v5, 0x9

    const/high16 v2, 0x41480000    # 12.5f

    const/16 v3, 0xc

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lstudio/guild/preview/MainActivity;->r0(Ljava/lang/String;FIIILkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v9

    const-string v0, "gate_how_to_use_app_btn"

    const-string v1, "How to use app?"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u25b6 "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v6, Lo/l1;

    const/16 v0, 0xe

    invoke-direct {v6, v7, v0}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lstudio/guild/preview/MainActivity;->r0(Ljava/lang/String;FIIILkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, -0x2

    const/4 v4, 0x0

    invoke-direct {v1, v4, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v5, 0x8

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v8, v9, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xa

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v8, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v1, 0xff

    const/16 v2, 0xd9

    const/16 v3, 0x38

    invoke-static {v3, v2, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    const/16 v1, 0xc

    invoke-virtual {v7, v4, v1}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v2, 0xe

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/view/View;->setPadding(IIII)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusable(Z)V

    new-instance v1, Lo/w1;

    const/16 v2, 0x8

    invoke-direct {v1, v7, v2}, Lo/w1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->k(Landroid/view/View;)V

    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v2, 0x7f020006

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x14

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xa

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "gate_tg_join"

    const-string v2, "Join Telegram Channel"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xff

    const/16 v3, 0xd9

    const/16 v4, 0x38

    invoke-static {v4, v3, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    const/4 v2, 0x1

    const/16 v4, 0xf

    invoke-virtual {v7, v1, v4, v3, v2}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xa

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v1, "gate_admin"

    const-string v2, "Admin"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Lstudio/guild/preview/SecureRuntime;->tgContact2Label(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lo/l1;

    const/16 v4, 0xf

    invoke-direct {v3, v7, v4}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    invoke-static {v7, v1, v2, v3}, Lstudio/guild/preview/MainActivity;->F0(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v2, "gate_developer"

    const-string v3, "Developer"

    invoke-static {v2, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static/range {p0 .. p0}, Lstudio/guild/preview/SecureRuntime;->tgContact1Label(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lo/l1;

    const/16 v5, 0x10

    invoke-direct {v4, v7, v5}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    invoke-static {v7, v2, v3, v4}, Lstudio/guild/preview/MainActivity;->F0(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    const/4 v6, 0x0

    invoke-direct {v3, v6, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v8, 0xa

    invoke-virtual {v7, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-virtual {v3, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xc

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "settings_logout"

    const-string v2, "Logout"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lo/l1;

    const/16 v3, 0x11

    invoke-direct {v2, v7, v3}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    invoke-static {v7, v0, v1, v2}, Lstudio/guild/preview/MainActivity;->b(Lstudio/guild/preview/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v0

    const/16 v1, 0xff

    const/16 v2, 0x82

    invoke-static {v1, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v1, 0xd7

    const/16 v2, 0x46

    const/16 v3, 0x5f

    invoke-static {v1, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    const/16 v2, 0xc

    invoke-virtual {v7, v1, v2}, Lstudio/guild/preview/MainActivity;->N0(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_16a7
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->u()V

    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Lstudio/guild/preview/MainActivity;->t(Z)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v7, v0}, Lstudio/guild/preview/MainActivity;->e(Landroid/widget/LinearLayout;)V

    :cond_16b5
    :goto_16b5
    return-void

    :sswitch_data_16b6
    .sparse-switch
        0x2268ff -> :sswitch_a73
        0x27b67d -> :sswitch_869
        0x4cf1996 -> :sswitch_846
        0x38fd0a74 -> :sswitch_189
    .end sparse-switch
.end method

.method public final C()V
    .registers 3

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->R()Z

    move-result v0

    if-nez v0, :cond_17

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_17

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x7d2

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    :cond_17
    return-void
.end method

.method public final D(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;
    .registers 7

    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setInputType(I)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41800000    # 16.0f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    iget p2, p0, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    iget p2, p0, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setHintTextColor(I)V

    iget p2, p0, Lstudio/guild/preview/MainActivity;->a:I

    const/16 p3, 0xc

    invoke-virtual {p0, p2, p3}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    const v2, -0x9aa88d

    invoke-virtual {p2, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 p2, 0xe

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p2

    const/4 v1, 0x0

    invoke-virtual {p0, p3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p3

    invoke-virtual {v0, p2, v1, p3, v1}, Landroid/view/View;->setPadding(IIII)V

    const/16 p2, 0x32

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p2

    const/4 p3, -0x1

    invoke-virtual {p1, v0, p3, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    const/16 p2, 0x8

    invoke-virtual {p0, p1, p2}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    return-object v0
.end method

.method public final F(Landroid/widget/LinearLayout;I)V
    .registers 5

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p2

    invoke-virtual {p1, v0, v1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    return-void
.end method

.method public final G()V
    .registers 21

    move-object/from16 v8, p0

    const/4 v9, 0x1

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3d2

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_11

    goto/16 :goto_3d2

    :cond_11
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "getApplicationContext(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v0}, Lstudio/guild/preview/SecureRuntime;->checkIntegrity(Landroid/content/Context;)Z

    const/4 v10, 0x0

    iput-boolean v10, v8, Lstudio/guild/preview/MainActivity;->l:Z

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->p0()V

    invoke-static/range {p0 .. p0}, Lstudio/guild/preview/SecureRuntime;->appTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "workspace_access"

    const-string v2, "Workspace Access"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v0, v1, v9}, Lstudio/guild/preview/MainActivity;->l(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "SavePref"

    invoke-virtual {v8, v0, v10}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v11

    const-string v0, "Remember"

    invoke-interface {v11, v0, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    const/4 v12, 0x0

    const-string v0, ""

    const-string v1, "Key"

    if-eqz v7, :cond_59

    invoke-interface {v11, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_56

    invoke-static {v2}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_57

    :cond_56
    move-object v2, v12

    :goto_57
    if-nez v2, :cond_5b

    :cond_59
    move-object v13, v0

    goto :goto_5c

    :cond_5b
    move-object v13, v2

    :goto_5c
    if-nez v7, :cond_6f

    invoke-interface {v11, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6f

    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_6f
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->r()Landroid/widget/LinearLayout;

    move-result-object v14

    const-string v0, "gate_kicker"

    const-string v1, "LICENSE AUTHORIZATION"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v4, v8, Lstudio/guild/preview/MainActivity;->c:I

    const/4 v5, 0x1

    const/16 v3, 0xc

    move-object/from16 v0, p0

    move-object v1, v14

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v0, "gate_title"

    const-string v1, "Enter your access key"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v4, v8, Lstudio/guild/preview/MainActivity;->d:I

    const/16 v3, 0x18

    move-object/from16 v0, p0

    move-object v1, v14

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v0, "gate_sub"

    const-string v1, "Authorize your device to unlock the bot engine."

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v4, v8, Lstudio/guild/preview/MainActivity;->e:I

    const/4 v5, 0x0

    const/16 v3, 0xd

    move-object/from16 v0, p0

    move-object v1, v14

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/16 v15, 0xa

    invoke-virtual {v8, v14, v15}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v0, Lo/m4;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/16 v1, 0x10

    invoke-static {v8, v10, v1}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v5

    iget v1, v8, Lstudio/guild/preview/MainActivity;->a:I

    const/16 v2, 0xe

    invoke-virtual {v8, v1, v2}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v8, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const v4, -0x9aa88d

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v5, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v8, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    const/4 v2, 0x4

    invoke-virtual {v8, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-virtual {v8, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v8, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v5, v1, v3, v6, v10}, Landroid/view/View;->setPaddingRelative(IIII)V

    new-instance v10, Landroid/widget/EditText;

    invoke-direct {v10, v8}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    const-string v1, "gate_key_hint"

    const-string v3, "ENTER KEY"

    invoke-static {v1, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, 0x3

    invoke-virtual {v10, v1}, Landroid/view/View;->setTextDirection(I)V

    const/4 v1, 0x5

    invoke-virtual {v10, v1}, Landroid/view/View;->setTextAlignment(I)V

    iget v1, v8, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget v1, v8, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setHintTextColor(I)V

    invoke-virtual {v10, v12}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {}, Landroid/text/method/PasswordTransformationMethod;->getInstance()Landroid/text/method/PasswordTransformationMethod;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    invoke-virtual {v8, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {v8, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {v8, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const/4 v12, 0x0

    invoke-virtual {v10, v12, v1, v3, v6}, Landroid/view/View;->setPaddingRelative(IIII)V

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_133

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_133
    iput-object v10, v8, Lstudio/guild/preview/MainActivity;->i0:Landroid/widget/EditText;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v1, v12, v13, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v10, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "gate_show"

    const-string v12, "Show"

    invoke-static {v3, v12}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v12, 0x11

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setGravity(I)V

    iget v6, v8, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    iget v6, v8, Lstudio/guild/preview/MainActivity;->b:I

    invoke-virtual {v8, v6, v15}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v8, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v8, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v8, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v8, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v1, v6, v2, v12, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v2, Lo/a2;

    invoke-direct {v2, v0, v10, v1, v8}, Lo/a2;-><init>(Lo/m4;Landroid/widget/EditText;Landroid/widget/TextView;Lstudio/guild/preview/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x6

    invoke-virtual {v8, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v0, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v5, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "gate_paste"

    const-string v2, "Paste"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget v2, v8, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v8, v15}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v2, 0xc

    invoke-virtual {v8, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {v8, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v8, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v8, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v0, v3, v6, v9, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v3, Lo/f1;

    const/4 v6, 0x6

    invoke-direct {v3, v8, v10, v5, v6}, Lo/f1;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/Object;Landroid/view/ViewGroup;I)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Lo/s0;

    const/4 v6, 0x1

    invoke-direct {v3, v6}, Lo/s0;-><init>(I)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v0, v9, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v5, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v8, v14, v4}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v12, Landroid/widget/CheckBox;

    invoke-direct {v12, v8}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const-string v0, "gate_remember"

    const-string v3, "Remember key on this device"

    invoke-static {v0, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v12, v7}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iget v0, v8, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget v0, v8, Lstudio/guild/preview/MainActivity;->c:I

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/CompoundButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    new-instance v0, Lo/t3;

    invoke-direct {v0, v11}, Lo/t3;-><init>(Landroid/content/SharedPreferences;)V

    invoke-virtual {v12, v0}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v12, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v8, v14, v4}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v0, "gate_awaiting"

    const-string v1, "Awaiting authorization..."

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget v1, v8, Lstudio/guild/preview/MainActivity;->e:I

    const/4 v3, 0x0

    invoke-virtual {v8, v0, v2, v1, v3}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v7

    const/16 v0, 0x11

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v0, 0x4

    invoke-virtual {v7, v0}, Landroid/view/View;->setTextAlignment(I)V

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    new-instance v6, Lo/p4;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    const-string v0, "gate_unlock_btn"

    const-string v1, "UNLOCK ACCESS"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v2, Lo/s3;

    move-object v0, v2

    move-object v1, v10

    move-object v15, v2

    move-object v2, v5

    move-object v9, v3

    move-object/from16 v3, p0

    move-object v4, v7

    move-object/from16 v17, v5

    move-object v5, v12

    move-object/from16 v16, v6

    move-object v6, v11

    move-object/from16 v18, v7

    move-object/from16 v7, v16

    invoke-direct/range {v0 .. v7}, Lo/s3;-><init>(Landroid/widget/EditText;Landroid/widget/LinearLayout;Lstudio/guild/preview/MainActivity;Landroid/widget/TextView;Landroid/widget/CheckBox;Landroid/content/SharedPreferences;Lo/p4;)V

    const/4 v0, 0x1

    invoke-virtual {v8, v14, v9, v0, v15}, Lstudio/guild/preview/MainActivity;->a(Landroid/widget/LinearLayout;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v0

    move-object/from16 v9, v16

    iput-object v0, v9, Lo/p4;->a:Ljava/lang/Object;

    new-instance v15, Lo/u3;

    move-object v0, v15

    move-object/from16 v2, v17

    move-object/from16 v4, v18

    move-object v7, v9

    invoke-direct/range {v0 .. v7}, Lo/u3;-><init>(Landroid/widget/EditText;Landroid/widget/LinearLayout;Lstudio/guild/preview/MainActivity;Landroid/widget/TextView;Landroid/widget/CheckBox;Landroid/content/SharedPreferences;Lo/p4;)V

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    const-string v0, "gate_get_key_btn"

    const-string v1, "GET ACCESS KEY"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v6, Lo/l1;

    const/16 v0, 0x14

    invoke-direct {v6, v8, v0}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    const/16 v4, 0x2c

    const/16 v5, 0xa

    const/high16 v2, 0x41600000    # 14.0f

    const/16 v3, 0xe

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lstudio/guild/preview/MainActivity;->r0(Ljava/lang/String;FIIILkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v7

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v7, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v11, 0x8

    invoke-virtual {v8, v14, v11}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v0, "gate_how_to_get_key_btn"

    const-string v1, "How to get key?"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v15, "\u25b6 "

    invoke-virtual {v15, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v6, Lo/l1;

    const/16 v0, 0x15

    invoke-direct {v6, v8, v0}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    const/16 v4, 0x28

    const/16 v5, 0x8

    const/high16 v2, 0x41400000    # 12.0f

    const/16 v3, 0xc

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lstudio/guild/preview/MainActivity;->r0(Ljava/lang/String;FIIILkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v6

    const-string v0, "gate_how_to_use_app_btn"

    const-string v1, "How to use app?"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v15, Lo/l1;

    const/16 v0, 0x16

    invoke-direct {v15, v8, v0}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    move-object/from16 v0, p0

    move-object/from16 v19, v6

    move-object v6, v15

    invoke-virtual/range {v0 .. v6}, Lstudio/guild/preview/MainActivity;->r0(Ljava/lang/String;FIIILkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    move-object/from16 v4, v19

    invoke-virtual {v12, v4, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v12, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v8, v14, v11}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v1, "gate_admin"

    const-string v2, "Admin"

    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Lstudio/guild/preview/SecureRuntime;->tgContact2Label(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lo/l1;

    const/16 v5, 0x17

    invoke-direct {v4, v8, v5}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    invoke-static {v8, v1, v2, v4}, Lstudio/guild/preview/MainActivity;->I(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v2, "gate_developer"

    const-string v4, "Developer"

    invoke-static {v2, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static/range {p0 .. p0}, Lstudio/guild/preview/SecureRuntime;->tgContact1Label(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lo/l1;

    const/16 v6, 0x18

    invoke-direct {v5, v8, v6}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    invoke-static {v8, v2, v4, v5}, Lstudio/guild/preview/MainActivity;->I(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;

    move-result-object v2

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    invoke-direct {v4, v5, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v0, 0xa

    invoke-virtual {v8, v14, v0}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v3, v18

    invoke-virtual {v14, v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v8, v0}, Lstudio/guild/preview/MainActivity;->e(Landroid/widget/LinearLayout;)V

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->C0:Z

    const-string v3, "authBtn"

    if-eqz v0, :cond_3ad

    const/4 v0, 0x0

    invoke-virtual {v10, v0}, Landroid/view/View;->setEnabled(Z)V

    iget-object v1, v9, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v1, :cond_3a8

    check-cast v1, Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v7, v0}, Landroid/view/View;->setEnabled(Z)V

    sget-object v0, Lstudio/guild/preview/MainActivity;->D0:Ljava/lang/String;

    invoke-virtual {v8, v0}, Lstudio/guild/preview/MainActivity;->Q0(Ljava/lang/String;)V

    goto :goto_3d2

    :cond_3a8
    invoke-static {v3}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_3ad
    const/4 v0, 0x0

    sget-boolean v4, Lstudio/guild/preview/MainActivity;->A0:Z

    if-eqz v4, :cond_3d2

    invoke-virtual {v10, v0}, Landroid/view/View;->setEnabled(Z)V

    iget-object v4, v9, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v4, :cond_3cd

    check-cast v4, Landroid/widget/Button;

    invoke-virtual {v4, v0}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v7, v0}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v2, v0}, Landroid/view/View;->setEnabled(Z)V

    sget-object v0, Lstudio/guild/preview/MainActivity;->B0:Ljava/lang/String;

    invoke-virtual {v8, v0}, Lstudio/guild/preview/MainActivity;->Z0(Ljava/lang/String;)V

    goto :goto_3d2

    :cond_3cd
    invoke-static {v3}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_3d2
    :goto_3d2
    return-void
.end method

.method public final I0(II)Landroid/graphics/drawable/LayerDrawable;
    .registers 11

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0xcad7b4

    const v3, -0xdde6cc

    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v0, v2, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/16 p1, 0x1e

    const/4 v2, 0x5

    invoke-virtual {p0, p2, p1, v2}, Lstudio/guild/preview/MainActivity;->a1(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    new-instance p2, Landroid/graphics/drawable/LayerDrawable;

    filled-new-array {v0, p1}, [Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p1

    if-ge p1, v1, :cond_47

    move v7, v1

    goto :goto_48

    :cond_47
    move v7, p1

    :goto_48
    const/4 v3, 0x1

    move-object v2, p2

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    return-object p2
.end method

.method public final J()Landroid/widget/LinearLayout;
    .registers 2

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->j:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "body"

    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method

.method public final J0(Ljava/lang/String;)I
    .registers 4

    invoke-static {p1}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "toUpperCase(...)"

    invoke-static {v0, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0xff

    sparse-switch v0, :sswitch_data_c2

    goto/16 :goto_b0

    :sswitch_1e
    const-string v0, "SAC"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9f

    goto/16 :goto_b0

    :sswitch_28
    const-string v0, "IND"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_32

    goto/16 :goto_b0

    :cond_32
    iget p1, p0, Lstudio/guild/preview/MainActivity;->c:I

    goto/16 :goto_c1

    :sswitch_36
    const-string v0, "VN"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_77

    goto/16 :goto_b0

    :sswitch_40
    const-string v0, "US"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9f

    goto/16 :goto_b0

    :sswitch_4a
    const-string v0, "TH"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_77

    goto :goto_b0

    :sswitch_53
    const-string v0, "SG"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_77

    goto :goto_b0

    :sswitch_5c
    const-string v0, "PH"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_77

    goto :goto_b0

    :sswitch_65
    const-string v0, "NA"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9f

    goto :goto_b0

    :sswitch_6e
    const-string v0, "MY"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_77

    goto :goto_b0

    :cond_77
    const/16 p1, 0xe6

    const/16 v0, 0xc8

    const/16 v1, 0x78

    invoke-static {v1, p1, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    goto :goto_c1

    :sswitch_82
    const-string v0, "ID"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8b

    goto :goto_b0

    :cond_8b
    const/16 p1, 0xe3

    const/16 v0, 0x9a

    const/16 v1, 0x34

    invoke-static {v1, p1, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    goto :goto_c1

    :sswitch_96
    const-string v0, "BR"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9f

    goto :goto_b0

    :cond_9f
    const/16 p1, 0xc3

    const/16 v0, 0x6e

    invoke-static {v1, p1, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    goto :goto_c1

    :sswitch_a8
    const-string v0, "BD"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b9

    :goto_b0
    const/16 p1, 0xbe

    const/16 v0, 0xa5

    invoke-static {p1, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    goto :goto_c1

    :cond_b9
    const/16 p1, 0x85

    const/16 v0, 0xd2

    invoke-static {p1, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    :goto_c1
    return p1

    :sswitch_data_c2
    .sparse-switch
        0x842 -> :sswitch_a8
        0x850 -> :sswitch_96
        0x91b -> :sswitch_82
        0x9ac -> :sswitch_6e
        0x9b3 -> :sswitch_65
        0x9f8 -> :sswitch_5c
        0xa54 -> :sswitch_53
        0xa74 -> :sswitch_4a
        0xa9e -> :sswitch_40
        0xab8 -> :sswitch_36
        0x11bbf -> :sswitch_28
        0x13fb5 -> :sswitch_1e
    .end sparse-switch
.end method

.method public final K()Landroid/content/SharedPreferences;
    .registers 2

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->f:Lo/o6;

    invoke-virtual {v0}, Lo/o6;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/SharedPreferences;

    return-object v0
.end method

.method public final K0(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-static {p1}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "toUpperCase(...)"

    invoke-static {v0, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lstudio/guild/preview/MainActivity;->L0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final L()Landroid/widget/LinearLayout;
    .registers 2

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->i:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "root"

    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method

.method public final L0(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    invoke-static {p1}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "toUpperCase(...)"

    invoke-static {v0, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->j0:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lo/j4;

    iget-object v2, v2, Lo/j4;->a:Ljava/lang/Object;

    invoke-static {v2, p1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    goto :goto_30

    :cond_2f
    const/4 v1, 0x0

    :goto_30
    check-cast v1, Lo/j4;

    if-eqz v1, :cond_3c

    iget-object v0, v1, Lo/j4;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_3b

    goto :goto_3c

    :cond_3b
    move-object p1, v0

    :cond_3c
    :goto_3c
    return-object p1
.end method

.method public final M(II)Landroid/graphics/drawable/LayerDrawable;
    .registers 11

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0xe6edd7

    const v3, -0xc1d1a4

    const v4, -0xd7e1c3

    filled-new-array {v3, v4, v2}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v0, v2, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/16 p1, 0x24

    const/4 v2, 0x6

    invoke-virtual {p0, p2, p1, v2}, Lstudio/guild/preview/MainActivity;->a1(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    new-instance p2, Landroid/graphics/drawable/LayerDrawable;

    filled-new-array {v0, p1}, [Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p1

    if-ge p1, v1, :cond_4a

    move v7, v1

    goto :goto_4b

    :cond_4a
    move v7, p1

    :goto_4b
    const/4 v3, 0x1

    move-object v2, p2

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    return-object p2
.end method

.method public final M0(I)V
    .registers 3

    iput p1, p0, Lstudio/guild/preview/MainActivity;->D:I

    sget-object v0, Lo/n0;->a:Lo/n0;

    sput p1, Lo/n0;->l:I

    return-void
.end method

.method public final N(I)Landroid/graphics/drawable/LayerDrawable;
    .registers 11

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0x1d77b1

    const/16 v3, -0x1633

    iget v4, p0, Lstudio/guild/preview/MainActivity;->c:I

    filled-new-array {v3, v4, v2}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {p0, p1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    const v3, -0x47000c1e

    invoke-virtual {v0, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/16 v2, 0x52

    const/16 v3, 0x12

    invoke-virtual {p0, p1, v2, v3}, Lstudio/guild/preview/MainActivity;->a1(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    new-instance v8, Landroid/graphics/drawable/LayerDrawable;

    filled-new-array {v0, p1}, [Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-direct {v8, p1}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const/16 p1, 0xc

    invoke-virtual {p0, p1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p1

    if-ge p1, v1, :cond_4c

    move v7, v1

    goto :goto_4d

    :cond_4c
    move v7, p1

    :goto_4d
    const/4 v3, 0x1

    move-object v2, v8

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    return-object v8
.end method

.method public final N0(II)Landroid/graphics/drawable/LayerDrawable;
    .registers 12

    const v0, -0xd3ddbe

    const v1, 0x3e4ccccd    # 0.2f

    invoke-static {v0, p1, v1}, Lstudio/guild/preview/MainActivity;->m(IIF)I

    move-result v0

    const v1, -0xe1e9cf

    const v2, 0x3da3d70a    # 0.08f

    invoke-static {v1, p1, v2}, Lstudio/guild/preview/MainActivity;->m(IIF)I

    move-result v1

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    const/16 v4, 0xaf

    invoke-static {v4, v2, v3, p1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v4, -0xebf0df

    filled-new-array {v0, v1, v4}, [I

    move-result-object v0

    invoke-direct {v2, v3, v0}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {v2, v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/16 p1, 0x28

    const/4 v1, 0x7

    invoke-virtual {p0, p2, p1, v1}, Lstudio/guild/preview/MainActivity;->a1(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    new-instance p2, Landroid/graphics/drawable/LayerDrawable;

    filled-new-array {v2, p1}, [Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {p0, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {p0, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p1

    if-ge p1, v0, :cond_6a

    move v8, v0

    goto :goto_6b

    :cond_6a
    move v8, p1

    :goto_6b
    const/4 v4, 0x1

    move-object v3, p2

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    return-object p2
.end method

.method public final O()Landroid/graphics/drawable/LayerDrawable;
    .registers 12

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/16 v2, 0x52

    const/16 v3, 0xd4

    const/16 v4, 0x36

    invoke-static {v3, v4, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    const/16 v3, 0x76

    const/16 v4, 0xf5

    const/16 v5, 0x5c

    invoke-static {v4, v5, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const v4, -0x77003d32

    invoke-virtual {v0, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/16 v3, 0x3a

    const/16 v4, 0x8

    invoke-virtual {p0, v1, v3, v4}, Lstudio/guild/preview/MainActivity;->a1(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    new-instance v10, Landroid/graphics/drawable/LayerDrawable;

    filled-new-array {v0, v3}, [Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-direct {v10, v0}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v0

    if-ge v0, v2, :cond_59

    move v9, v2

    goto :goto_5a

    :cond_59
    move v9, v0

    :goto_5a
    const/4 v5, 0x1

    move-object v4, v10

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    return-object v10
.end method

.method public final O0(Z)V
    .registers 12

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_197

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_197

    :cond_e
    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->g0:Landroid/app/AlertDialog;

    const/4 v1, 0x1

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-ne v0, v1, :cond_1a

    goto :goto_24

    :cond_1a
    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->h0:Landroid/app/AlertDialog;

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-ne v0, v1, :cond_25

    :goto_24
    return-void

    :cond_25
    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->W()Z

    move-result v0

    if-eqz v0, :cond_2c

    return-void

    :cond_2c
    iput-boolean v1, p0, Lstudio/guild/preview/MainActivity;->Z:Z

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v0

    const v2, -0x7b9756

    const/16 v3, 0x16

    invoke-virtual {p0, v2, v3}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v2, 0x14

    invoke-virtual {p0, v0, v2}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    const/16 v2, 0xa

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setElevation(F)V

    if-eqz p1, :cond_59

    sget-object p1, Lo/a;->a:Lo/a;

    const-string p1, "perm_step2_kicker"

    :goto_53
    invoke-static {p1, p1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    move-object v4, p1

    goto :goto_5e

    :cond_59
    sget-object p1, Lo/a;->a:Lo/a;

    const-string p1, "perm_bg_kicker"

    goto :goto_53

    :goto_5e
    const/4 v7, 0x1

    const/16 v5, 0xc

    iget v6, p0, Lstudio/guild/preview/MainActivity;->c:I

    move-object v2, p0

    move-object v3, v0

    invoke-virtual/range {v2 .. v7}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    sget-object p1, Lo/a;->a:Lo/a;

    const-string p1, "perm_bg_title"

    invoke-static {p1, p1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x1

    const/16 v5, 0x14

    iget v6, p0, Lstudio/guild/preview/MainActivity;->d:I

    move-object v2, p0

    move-object v3, v0

    invoke-virtual/range {v2 .. v7}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/16 p1, 0x8

    invoke-virtual {p0, v0, p1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v2, "perm_bg_desc"

    invoke-static {v2, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x0

    const/16 v5, 0xe

    iget v6, p0, Lstudio/guild/preview/MainActivity;->e:I

    move-object v2, p0

    move-object v3, v0

    invoke-virtual/range {v2 .. v7}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/4 v2, 0x6

    invoke-virtual {p0, v0, v2}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v2, "perm_bg_note"

    invoke-static {v2, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x0

    const/16 v5, 0xc

    iget v6, p0, Lstudio/guild/preview/MainActivity;->d:I

    move-object v2, p0

    move-object v3, v0

    invoke-virtual/range {v2 .. v7}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/16 v2, 0xe

    invoke-virtual {p0, v0, v2}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v2, Lo/p4;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v4, "perm_bg_btn"

    const/4 v5, 0x0

    const/high16 v6, 0x41700000    # 15.0f

    invoke-static {v4, v4, v3, v5, v6}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    iget v4, p0, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v6, 0xc

    invoke-virtual {p0, v6}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Lo/g1;

    const/4 v8, 0x7

    invoke-direct {v7, v2, p0, v8}, Lo/g1;-><init>(Lo/p4;Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v3, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x2e

    invoke-virtual {p0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    const/4 v9, -0x1

    invoke-direct {v7, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, v0, p1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance p1, Landroid/widget/Button;

    invoke-direct {p1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v3, "btn_not_now"

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v3, v3, p1, v5, v7}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    iget v3, p0, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p0, v4, v6}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    const v4, -0xaebda2

    invoke-virtual {v3, v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {p1, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Lo/m1;

    const/16 v3, 0x9

    invoke-direct {v1, v2, v3}, Lo/m1;-><init>(Lo/p4;I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x2a

    invoke-virtual {p0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-direct {v1, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, v2, Lo/p4;->a:Ljava/lang/Object;

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->i(Landroid/view/View;)V

    iget-object p1, v2, Lo/p4;->a:Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v3, "dialog"

    if-eqz p1, :cond_193

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1, v5}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    iget-object p1, v2, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_18f

    check-cast p1, Landroid/app/AlertDialog;

    new-instance v4, Lo/j1;

    const/4 v5, 0x2

    invoke-direct {v4, p0, v2, v5}, Lo/j1;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;I)V

    invoke-virtual {p1, v4}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object p1, v2, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_18b

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_161

    const v4, 0x106000d

    invoke-virtual {p1, v4}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    :cond_161
    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->f(Landroid/widget/LinearLayout;)V

    iget-object p1, v2, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_187

    check-cast p1, Landroid/app/AlertDialog;

    iput-object p1, p0, Lstudio/guild/preview/MainActivity;->h0:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_186

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_186

    :try_start_178
    iget-object p1, v2, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_182

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    goto :goto_186

    :cond_182
    invoke-static {v3}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1
    :try_end_186
    .catchall {:try_start_178 .. :try_end_186} :catchall_186

    :catchall_186
    :cond_186
    :goto_186
    return-void

    :cond_187
    invoke-static {v3}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_18b
    invoke-static {v3}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_18f
    invoke-static {v3}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_193
    invoke-static {v3}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_197
    :goto_197
    return-void
.end method

.method public final Q(Lorg/json/JSONObject;)Z
    .registers 8

    const-string v0, "version_expired"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const-string v2, "getApplicationContext(...)"

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_48

    sput-boolean v3, Lstudio/guild/preview/MainActivity;->A0:Z

    const-string v0, "update_redirect_url"

    const-string v5, ""

    invoke-virtual {p1, v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "optString(...)"

    invoke-static {v0, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p1}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2c

    sput-object p1, Lstudio/guild/preview/MainActivity;->B0:Ljava/lang/String;

    :cond_2c
    sput-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    sget-object p1, Lo/n0;->a:Lo/n0;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {v2, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p1, v4}, Lo/n0;->i(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    sget-boolean p1, Lstudio/guild/preview/BotForegroundService;->j:Z

    invoke-static {p0}, Lo/q6;->b(Landroid/content/Context;)V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->G()V

    sget-object p1, Lstudio/guild/preview/MainActivity;->B0:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lstudio/guild/preview/MainActivity;->Z0(Ljava/lang/String;)V

    return v3

    :cond_48
    const-string v0, "key_revoked"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_7f

    sput-boolean v1, Lstudio/guild/preview/MainActivity;->z0:Z

    sget-object v0, Lo/n0;->a:Lo/n0;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v2, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v0, v4}, Lo/n0;->i(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    sget-boolean v0, Lstudio/guild/preview/BotForegroundService;->j:Z

    invoke-static {p0}, Lo/q6;->b(Landroid/content/Context;)V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->v()V

    const-string v0, "auth_error"

    const-string v1, "Access key expired or invalid"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->G()V

    invoke-static {p1}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lstudio/guild/preview/MainActivity;->T0(Ljava/lang/String;)V

    return v3

    :cond_7f
    const-string v0, "network_error"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_97

    const-string v0, "error"

    const-string v1, "Verification failed: Key Server unreachable"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return v3

    :cond_97
    return v1
.end method

.method public final Q0(Ljava/lang/String;)V
    .registers 10

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_e8

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_e8

    :cond_e
    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->t0:Landroid/app/AlertDialog;

    const/4 v1, 0x1

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-ne v0, v1, :cond_1a

    return-void

    :cond_1a
    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x48

    const/16 v3, 0xd2

    const/16 v4, 0x30

    invoke-static {v3, v4, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    const/16 v3, 0x16

    invoke-virtual {p0, v2, v3}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v0, v3}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    const/16 v2, 0x91

    const/16 v3, 0xff

    const/16 v4, 0x82

    invoke-static {v3, v4, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    const-string v4, "ACCESS BLOCKED"

    const/16 v5, 0xc

    const/4 v7, 0x1

    move-object v2, p0

    move-object v3, v0

    invoke-virtual/range {v2 .. v7}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/4 v2, 0x4

    invoke-virtual {p0, v0, v2}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v4, "Device Permanently Banned"

    const/16 v5, 0x15

    iget v6, p0, Lstudio/guild/preview/MainActivity;->d:I

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/16 v2, 0x8

    invoke-virtual {p0, v0, v2}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    invoke-static {p1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_66

    const-string p1, "Security policy violation"

    :cond_66
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "This device failed hardware/signature integrity checks or violated policy.\n\nReason: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v2, 0xd

    iget v3, p0, Lstudio/guild/preview/MainActivity;->e:I

    const/4 v4, 0x0

    invoke-virtual {p0, p1, v2, v3, v4}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 v2, 0x11

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 p1, 0xe

    invoke-virtual {p0, v0, p1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance p1, Lo/l1;

    const/4 v2, 0x4

    invoke-direct {p1, p0, v2}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    const-string v2, "Contact Admin on Telegram"

    invoke-virtual {p0, v0, v2, v1, p1}, Lstudio/guild/preview/MainActivity;->a(Landroid/widget/LinearLayout;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object p1

    const/4 v2, 0x6

    invoke-virtual {p0, v0, v2}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v2, Lo/l1;

    const/4 v3, 0x5

    invoke-direct {v2, p0, v3}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    const-string v3, "Close App"

    invoke-virtual {p0, v0, v3, v4, v2}, Lstudio/guild/preview/MainActivity;->a(Landroid/widget/LinearLayout;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/view/View;->setEnabled(Z)V

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/app/Dialog;->setCancelable(Z)V

    invoke-virtual {p1, v4}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_d4

    const v2, 0x106000d

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    const v2, 0x3f59999a    # 0.85f

    invoke-virtual {v1, v2}, Landroid/view/Window;->setDimAmount(F)V

    :cond_d4
    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->i(Landroid/view/View;)V

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->f(Landroid/widget/LinearLayout;)V

    new-instance v0, Lo/e2;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, v1}, Lo/e2;-><init>(Lstudio/guild/preview/MainActivity;Landroid/app/AlertDialog;I)V

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iput-object p1, p0, Lstudio/guild/preview/MainActivity;->t0:Landroid/app/AlertDialog;

    :try_start_e5
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V
    :try_end_e8
    .catchall {:try_start_e5 .. :try_end_e8} :catchall_e8

    :catchall_e8
    :cond_e8
    :goto_e8
    return-void
.end method

.method public final R()Z
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const/4 v2, 0x1

    if-lt v0, v1, :cond_11

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_10

    goto :goto_11

    :cond_10
    const/4 v2, 0x0

    :cond_11
    :goto_11
    return v2
.end method

.method public final R0(Z)V
    .registers 19

    move-object/from16 v0, p0

    const/4 v1, 0x6

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-nez v3, :cond_385

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v3

    if-eqz v3, :cond_11

    goto/16 :goto_385

    :cond_11
    iget-boolean v3, v0, Lstudio/guild/preview/MainActivity;->c0:Z

    if-nez v3, :cond_16

    return-void

    :cond_16
    if-nez p1, :cond_1d

    sget-boolean v3, Lstudio/guild/preview/MainActivity;->E0:Z

    if-eqz v3, :cond_1d

    return-void

    :cond_1d
    iget-object v3, v0, Lstudio/guild/preview/MainActivity;->d0:Landroid/app/AlertDialog;

    const/4 v4, 0x1

    if-eqz v3, :cond_29

    invoke-virtual {v3}, Landroid/app/Dialog;->isShowing()Z

    move-result v3

    if-ne v3, v4, :cond_29

    return-void

    :cond_29
    iget-object v3, v0, Lstudio/guild/preview/MainActivity;->s0:Landroid/app/AlertDialog;

    if-eqz v3, :cond_34

    invoke-virtual {v3}, Landroid/app/Dialog;->isShowing()Z

    move-result v3

    if-ne v3, v4, :cond_34

    return-void

    :cond_34
    iget-object v3, v0, Lstudio/guild/preview/MainActivity;->g0:Landroid/app/AlertDialog;

    if-eqz v3, :cond_3f

    invoke-virtual {v3}, Landroid/app/Dialog;->isShowing()Z

    move-result v3

    if-ne v3, v4, :cond_3f

    goto :goto_49

    :cond_3f
    iget-object v3, v0, Lstudio/guild/preview/MainActivity;->h0:Landroid/app/AlertDialog;

    if-eqz v3, :cond_4a

    invoke-virtual {v3}, Landroid/app/Dialog;->isShowing()Z

    move-result v3

    if-ne v3, v4, :cond_4a

    :goto_49
    return-void

    :cond_4a
    sput-boolean v4, Lstudio/guild/preview/MainActivity;->E0:Z

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v3

    const v5, -0x7b9756

    const/16 v6, 0x16

    invoke-virtual {v0, v5, v6}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v5, 0x14

    invoke-virtual {v0, v3, v5}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    const/16 v5, 0xa

    invoke-virtual {v0, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v3, v6}, Landroid/view/View;->setElevation(F)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x10

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    sget-object v9, Lo/a;->a:Lo/a;

    const-string v9, "dns_kicker"

    invoke-static {v9, v9}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget v10, v0, Lstudio/guild/preview/MainActivity;->c:I

    const/16 v11, 0xc

    invoke-virtual {v0, v9, v11, v10, v4}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v9

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v10, v7, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v9, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v9, "dns_optional"

    invoke-static {v9, v9}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget v10, v0, Lstudio/guild/preview/MainActivity;->c:I

    const/16 v14, 0x9

    invoke-virtual {v0, v9, v14, v10, v4}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v9

    const/16 v10, 0x11

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setGravity(I)V

    const v10, 0x22ffbb85

    const/16 v15, 0x63

    invoke-virtual {v0, v10, v15}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-virtual {v0, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v9, v10, v13, v12, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v6, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v3, v5}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v2, "dns_title"

    invoke-static {v2, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v6, 0x13

    iget v9, v0, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {v0, v2, v6, v9, v4}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v3, v1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v2, "dns_sub"

    invoke-static {v2, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v6, v0, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v0, v2, v11, v6, v7}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v3, v11}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v2

    const-string v6, "dns_free_hdr"

    invoke-static {v6, v6}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget v9, v0, Lstudio/guild/preview/MainActivity;->c:I

    const/16 v10, 0xb

    invoke-virtual {v0, v6, v10, v9, v4}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 v6, 0x8

    invoke-virtual {v0, v2, v6}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    iget-object v9, v0, Lstudio/guild/preview/MainActivity;->r0:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_116
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_24c

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lo/p6;

    iget-object v13, v12, Lo/p6;->a:Ljava/io/Serializable;

    check-cast v13, Ljava/lang/String;

    iget-object v10, v12, Lo/p6;->b:Ljava/lang/String;

    iget-object v12, v12, Lo/p6;->c:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Boolean;

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    invoke-static {v0, v7, v8}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v1

    iget v15, v0, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v0, v15, v11}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v15

    invoke-virtual {v0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    if-eqz v12, :cond_146

    const v16, 0x55ffbb85

    move/from16 v4, v16

    goto :goto_149

    :cond_146
    const v4, -0xaebda2

    :goto_149
    invoke-virtual {v15, v14, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v1, v15}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    invoke-virtual {v0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v1, v4, v14, v15, v5}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-static {v0, v7, v8}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v5

    iget v14, v0, Lstudio/guild/preview/MainActivity;->d:I

    const/4 v15, 0x1

    invoke-virtual {v0, v13, v11, v14, v15}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v13

    invoke-virtual {v5, v13}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-eqz v12, :cond_1b6

    sget-object v12, Lo/a;->a:Lo/a;

    const-string v12, "dns_best"

    invoke-static {v12, v12}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iget v13, v0, Lstudio/guild/preview/MainActivity;->a:I

    const/16 v14, 0x9

    invoke-virtual {v0, v12, v14, v13, v15}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v12

    iget v13, v0, Lstudio/guild/preview/MainActivity;->c:I

    const/16 v15, 0x63

    invoke-virtual {v0, v13, v15}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v13, 0x6

    invoke-virtual {v0, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    const/4 v14, 0x2

    invoke-virtual {v0, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v0, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v0, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    invoke-virtual {v12, v8, v15, v6, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v6, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v5, v12, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1b6
    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget v5, v0, Lstudio/guild/preview/MainActivity;->c:I

    invoke-virtual {v0, v10, v11, v5, v7}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    sget-object v6, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v7, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    sget-object v5, Lo/a;->a:Lo/a;

    const-string v5, "btn_copy"

    const/high16 v6, 0x41300000    # 11.0f

    invoke-static {v5, v5, v4, v7, v6}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    iget v5, v0, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget v5, v0, Lstudio/guild/preview/MainActivity;->c:I

    const/16 v6, 0xa

    invoke-virtual {v0, v5, v6}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setMinWidth(I)V

    invoke-virtual {v4, v7}, Landroid/view/View;->setMinimumWidth(I)V

    const/16 v5, 0x8

    invoke-virtual {v0, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v0, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v4, v6, v7, v12, v7}, Landroid/view/View;->setPadding(IIII)V

    new-instance v6, Lo/c2;

    const/4 v12, 0x6

    invoke-direct {v6, v0, v10, v12}, Lo/c2;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;I)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x42

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    const/16 v13, 0x26

    invoke-virtual {v0, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-direct {v6, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v6, v10}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v1, v4, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/4 v10, -0x1

    invoke-direct {v4, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v6, 0x7

    invoke-virtual {v0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v2, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v6, v5

    move v1, v12

    const/4 v4, 0x1

    const/16 v5, 0xa

    const/16 v8, 0x10

    const/16 v10, 0xb

    const/16 v14, 0x9

    const/16 v15, 0x63

    goto/16 :goto_116

    :cond_24c
    move v1, v5

    invoke-virtual {v0, v2, v1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "dns_howto_hdr"

    invoke-static {v1, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v4, v0, Lstudio/guild/preview/MainActivity;->c:I

    const/4 v5, 0x1

    const/16 v6, 0xb

    invoke-virtual {v0, v1, v6, v4, v5}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v1, 0x5

    invoke-virtual {v0, v2, v1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v1, "dns_step1"

    invoke-static {v1, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "dns_step2"

    invoke-static {v4, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "dns_step3"

    invoke-static {v5, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "dns_step4"

    invoke-static {v6, v6}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v1, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lo/m;->t([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_28c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2a6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    iget v5, v0, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v0, v4, v11, v5, v7}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v4, 0x3

    invoke-virtual {v0, v2, v4}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    goto :goto_28c

    :cond_2a6
    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "dns_brand_note"

    invoke-static {v1, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v4, v0, Lstudio/guild/preview/MainActivity;->e:I

    const/16 v5, 0xb

    invoke-virtual {v0, v1, v5, v4, v7}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v7}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    const/4 v4, -0x2

    const/4 v5, -0x1

    invoke-virtual {v1, v2, v5, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v3, v11}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v4, "dns_open_btn"

    invoke-static {v4, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lo/l1;

    const/16 v6, 0x1a

    invoke-direct {v5, v0, v6}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    const/4 v6, 0x1

    invoke-virtual {v0, v3, v4, v6, v5}, Lstudio/guild/preview/MainActivity;->a(Landroid/widget/LinearLayout;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    const-string v4, "dns_skip_btn"

    invoke-static {v4, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lo/l1;

    const/16 v6, 0x1b

    invoke-direct {v5, v0, v6}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    invoke-virtual {v0, v3, v4, v7, v5}, Lstudio/guild/preview/MainActivity;->a(Landroid/widget/LinearLayout;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v4

    iget v5, v0, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    iget v5, v0, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v0, v5, v11}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    const v8, -0xaebda2

    invoke-virtual {v5, v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    invoke-static {v3}, Lstudio/guild/preview/MainActivity;->i(Landroid/view/View;)V

    invoke-virtual {v4, v6}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    new-instance v5, Lo/e2;

    const/4 v6, 0x3

    invoke-direct {v5, v0, v4, v6}, Lo/e2;-><init>(Lstudio/guild/preview/MainActivity;Landroid/app/AlertDialog;I)V

    invoke-virtual {v4, v5}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-virtual {v4}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v5

    if-eqz v5, :cond_33e

    const v6, 0x106000d

    invoke-virtual {v5, v6}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Landroid/view/Window;->addFlags(I)V

    const v6, 0x3f3851ec    # 0.72f

    invoke-virtual {v5, v6}, Landroid/view/Window;->setDimAmount(F)V

    :cond_33e
    invoke-static {v3}, Lstudio/guild/preview/MainActivity;->f(Landroid/widget/LinearLayout;)V

    iput-object v4, v0, Lstudio/guild/preview/MainActivity;->d0:Landroid/app/AlertDialog;

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-nez v3, :cond_36c

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v3

    if-nez v3, :cond_36c

    :try_start_34f
    invoke-virtual {v4}, Landroid/app/Dialog;->show()V

    invoke-virtual {v4}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_36c

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    const v5, 0x3f6e147b    # 0.93f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    const/4 v5, -0x2

    invoke-virtual {v3, v4, v5}, Landroid/view/Window;->setLayout(II)V
    :try_end_36c
    .catchall {:try_start_34f .. :try_end_36c} :catchall_36c

    :catchall_36c
    :cond_36c
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v3, v3

    const v4, 0x3f051eb8    # 0.52f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    new-instance v4, Lo/l0;

    const/4 v5, 0x3

    invoke-direct {v4, v2, v3, v1, v5}, Lo/l0;-><init>(Ljava/lang/Object;ILjava/lang/Object;I)V

    invoke-virtual {v1, v4}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_385
    :goto_385
    return-void
.end method

.method public final S(IIIIILkotlin/jvm/functions/Function0;)Landroid/widget/FrameLayout;
    .registers 9

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0xa

    invoke-virtual {p0, p3, v1}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {p3, v1, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, p3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p3, Landroid/widget/ImageView;

    invoke-direct {p3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setColorFilter(I)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 p2, 0x12

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p4

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p2

    const/16 v1, 0x11

    invoke-direct {p1, p4, p2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, p3, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Lo/h1;

    const/4 p2, 0x2

    invoke-direct {p1, p6, p2}, Lo/h1;-><init>(Lkotlin/jvm/functions/Function0;I)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, p5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p2

    invoke-virtual {p0, p5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p3

    invoke-direct {p1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public final S0(Ljava/lang/String;Ljava/lang/String;)V
    .registers 19

    move-object/from16 v6, p0

    move-object/from16 v0, p1

    const/4 v7, 0x1

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_2ff

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_13

    goto/16 :goto_2ff

    :cond_13
    iget-object v1, v6, Lstudio/guild/preview/MainActivity;->p0:Landroid/app/AlertDialog;

    if-eqz v1, :cond_1e

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-ne v1, v7, :cond_1e

    return-void

    :cond_1e
    invoke-static {}, Lstudio/guild/preview/MainActivity;->c()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "guild_id"

    const/4 v9, 0x0

    if-eqz v1, :cond_3e

    invoke-static/range {p1 .. p1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_39

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_38

    goto :goto_39

    :cond_38
    const/4 v1, 0x0

    :cond_39
    :goto_39
    if-nez v1, :cond_3c

    goto :goto_3e

    :cond_3c
    :goto_3c
    move-object v10, v1

    goto :goto_8c

    :cond_3e
    :goto_3e
    invoke-static {}, Lstudio/guild/preview/MainActivity;->P()Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    invoke-static {v9, v3}, Lo/a1;->p(II)Lo/z0;

    move-result-object v3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Lo/x0;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_53
    :goto_53
    move-object v5, v3

    check-cast v5, Lo/y0;

    iget-boolean v5, v5, Lo/y0;->c:Z

    if-eqz v5, :cond_6b

    move-object v5, v3

    check-cast v5, Lo/y0;

    invoke-virtual {v5}, Lo/y0;->a()I

    move-result v5

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_53

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_53

    :cond_6b
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_87

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lorg/json/JSONObject;

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6f

    goto :goto_88

    :cond_87
    const/4 v3, 0x0

    :goto_88
    move-object v1, v3

    check-cast v1, Lorg/json/JSONObject;

    goto :goto_3c

    :goto_8c
    invoke-static/range {p1 .. p1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v11, ""

    if-eqz v1, :cond_9f

    if-eqz v10, :cond_9b

    invoke-virtual {v10, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_9c

    :cond_9b
    const/4 v0, 0x0

    :goto_9c
    if-nez v0, :cond_9f

    move-object v0, v11

    :cond_9f
    move-object v12, v0

    invoke-static {v12}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_aa

    const-string v0, "-"

    move-object v13, v0

    goto :goto_ab

    :cond_aa
    move-object v13, v12

    :goto_ab
    invoke-static {v12}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_bb

    move v14, v9

    goto :goto_dd

    :cond_bb
    invoke-static {}, Lstudio/guild/preview/MainActivity;->d()Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    move v4, v9

    move v5, v4

    :goto_c5
    if-ge v4, v3, :cond_dc

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    if-eqz v14, :cond_d2

    invoke-virtual {v14, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    goto :goto_d3

    :cond_d2
    const/4 v14, 0x0

    :goto_d3
    invoke-static {v14, v0}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_da

    add-int/2addr v5, v7

    :cond_da
    add-int/2addr v4, v7

    goto :goto_c5

    :cond_dc
    move v14, v5

    :goto_dd
    invoke-static {v12}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e8

    if-nez v14, :cond_e6

    goto :goto_e8

    :cond_e6
    move v15, v9

    goto :goto_e9

    :cond_e8
    :goto_e8
    move v15, v7

    :goto_e9
    const/16 v0, 0xff

    const/16 v1, 0x6e

    const/16 v2, 0x82

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v5

    const/16 v4, 0x16

    invoke-virtual {v6, v3, v4}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v4, 0x14

    invoke-virtual {v6, v5, v4}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    const/16 v4, 0xa

    invoke-virtual {v6, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v5, v8}, Landroid/view/View;->setElevation(F)V

    invoke-static {v5}, Lstudio/guild/preview/MainActivity;->i(Landroid/view/View;)V

    sget-object v8, Lo/a;->a:Lo/a;

    const-string v8, "guild_invalid_kicker"

    const-string v9, "INVALID GUILD ID"

    invoke-static {v8, v9}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0xb

    invoke-virtual {v6, v8, v9, v3, v7}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    const/16 v8, 0x2a

    invoke-static {v8, v0, v1, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v9

    const/16 v8, 0x63

    invoke-virtual {v6, v9, v8}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v6, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    const/16 v7, 0x8c

    invoke-static {v7, v0, v1, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {v8, v9, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v0

    const/4 v1, 0x4

    invoke-virtual {v6, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v6, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v6, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {v3, v0, v2, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v7, 0xc

    invoke-virtual {v6, v5, v7}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v0, "guild_invalid_title"

    const-string v1, "Your Guild ID is Invalid!"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v8, 0x1

    const/16 v3, 0x14

    iget v4, v6, Lstudio/guild/preview/MainActivity;->d:I

    move-object/from16 v0, p0

    move-object v1, v5

    move-object v9, v5

    move v5, v8

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    invoke-static/range {p2 .. p2}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_190

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    :cond_190
    const-string v0, " does not exist or could not be found in Free Fire"

    const-string v1, "Guild ID "

    if-nez v15, :cond_1b6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".\n\nThis guild has "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " team(s), so Delete Guild is locked. Use Change Guild ID below to update the UID and Re-send Request."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1cd

    :cond_1b6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ". Auto-Create & Build Team are locked.\n\nYou can Change Guild ID or Delete Guild."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1cd
    if-nez v15, :cond_1d1

    :goto_1cf
    move-object v2, v0

    goto :goto_1de

    :cond_1d1
    const-string v1, "guild_invalid_msg_v2"

    invoke-static {v1, v0}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "{0}"

    invoke-static {v0, v1, v13}, Lo/m6;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1cf

    :goto_1de
    const/4 v5, 0x0

    const/16 v3, 0xe

    iget v4, v6, Lstudio/guild/preview/MainActivity;->e:I

    move-object/from16 v0, p0

    move-object v1, v9

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/16 v0, 0x10

    invoke-virtual {v6, v9, v0}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v0, Lo/p4;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/16 v1, 0x8

    const/16 v2, 0x2e

    const/16 v3, 0xe

    iget v4, v6, Lstudio/guild/preview/MainActivity;->a:I

    const/high16 v5, 0x41700000    # 15.0f

    const/4 v8, -0x1

    if-eqz v10, :cond_23c

    new-instance v11, Landroid/widget/Button;

    invoke-direct {v11, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v13, "guild_change_id_btn"

    const-string v14, "Change Guild ID"

    const/4 v7, 0x0

    invoke-static {v13, v14, v11, v7, v5}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v6, v3}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v7

    invoke-virtual {v11, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Lo/l3;

    const/4 v13, 0x1

    invoke-direct {v7, v6, v0, v10, v13}, Lo/l3;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;Lorg/json/JSONObject;I)V

    invoke-virtual {v11, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v7, Lo/s0;

    invoke-direct {v7, v13}, Lo/s0;-><init>(I)V

    invoke-virtual {v11, v7}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v6, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-direct {v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v11, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v6, v9, v1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    :cond_23c
    if-eqz v15, :cond_29f

    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v10, "guild_invalid_delete_btn"

    const-string v11, "Delete Guild & Create New"

    const/4 v13, 0x0

    invoke-static {v10, v11, v7, v13, v5}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget v5, v6, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    sget-object v10, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/16 v11, 0x55

    const/16 v13, 0xd2

    const/16 v14, 0x3e

    invoke-static {v13, v14, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v11

    const/16 v13, 0x73

    const/16 v14, 0xf5

    const/16 v15, 0x5f

    invoke-static {v14, v15, v13}, Landroid/graphics/Color;->rgb(III)I

    move-result v13

    filled-new-array {v11, v13}, [I

    move-result-object v11

    invoke-direct {v5, v10, v11}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v5, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v7, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Lo/a2;

    invoke-direct {v3, v12, v6, v0, v7}, Lo/a2;-><init>(Ljava/lang/String;Lstudio/guild/preview/MainActivity;Lo/p4;Landroid/widget/Button;)V

    invoke-virtual {v7, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Lo/s0;

    const/4 v5, 0x1

    invoke-direct {v3, v5}, Lo/s0;-><init>(I)V

    invoke-virtual {v7, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v6, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-direct {v3, v8, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v7, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v6, v9, v1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    :cond_29f
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v2, "btn_close"

    const-string v3, "Close"

    const/high16 v5, 0x41600000    # 14.0f

    const/4 v7, 0x0

    invoke-static {v2, v3, v1, v7, v5}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    iget v2, v6, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v2, 0xc

    invoke-virtual {v6, v4, v2}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v6, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const v3, -0xaebda2

    invoke-virtual {v2, v4, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Lo/g1;

    const/16 v3, 0x9

    invoke-direct {v2, v6, v0, v3}, Lo/g1;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x2a

    invoke-virtual {v6, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-direct {v2, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x1

    invoke-virtual {v6, v9, v1}, Lstudio/guild/preview/MainActivity;->Y0(Landroid/widget/LinearLayout;Z)Landroid/app/AlertDialog;

    move-result-object v1

    iput-object v1, v0, Lo/p4;->a:Ljava/lang/Object;

    new-instance v2, Lo/j1;

    const/4 v3, 0x3

    invoke-direct {v2, v6, v0, v3}, Lo/j1;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;I)V

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v0, v0, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_2f8

    check-cast v0, Landroid/app/AlertDialog;

    iput-object v0, v6, Lstudio/guild/preview/MainActivity;->p0:Landroid/app/AlertDialog;

    return-void

    :cond_2f8
    const-string v0, "dlg"

    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_2ff
    :goto_2ff
    return-void
.end method

.method public final T()V
    .registers 17

    move-object/from16 v8, p0

    const/4 v9, 0x1

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->G()V

    return-void

    :cond_d
    const/4 v10, 0x0

    iput-boolean v10, v8, Lstudio/guild/preview/MainActivity;->l:Z

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->p0()V

    invoke-static/range {p0 .. p0}, Lstudio/guild/preview/SecureRuntime;->appTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Modules \u00b7 100% RAM"

    invoke-virtual {v8, v0, v1, v10}, Lstudio/guild/preview/MainActivity;->l(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->r()Landroid/widget/LinearLayout;

    move-result-object v11

    iget v0, v8, Lstudio/guild/preview/MainActivity;->b:I

    const/16 v1, 0x12

    invoke-virtual {v8, v0, v1}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v8, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    const v2, -0xa5b596

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v11, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v0, 0xe

    invoke-virtual {v8, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    const/16 v12, 0xc

    invoke-virtual {v8, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v8, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v0

    invoke-virtual {v8, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {v11, v1, v2, v0, v3}, Landroid/view/View;->setPadding(IIII)V

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "mod_kicker"

    const-string v1, "PYTHON MODULES & RAM RUNTIME"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x1

    const/16 v3, 0xb

    iget v4, v8, Lstudio/guild/preview/MainActivity;->c:I

    move-object/from16 v0, p0

    move-object v1, v11

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v0, "mod_title"

    const-string v1, "Install Required Modules"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x13

    iget v4, v8, Lstudio/guild/preview/MainActivity;->d:I

    move-object/from16 v0, p0

    move-object v1, v11

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/16 v13, 0x8

    invoke-virtual {v8, v11, v13}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v0, Lo/j4;

    const-string v1, "pycryptodome"

    invoke-direct {v0, v1, v1}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lo/j4;

    const-string v2, "requests"

    invoke-direct {v1, v2, v2}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v2, Lo/j4;

    const-string v3, "httpx"

    invoke-direct {v2, v3, v3}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v3, Lo/j4;

    const-string v4, "urllib3"

    invoke-direct {v3, v4, v4}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v4, Lo/j4;

    const-string v5, "protobuf"

    invoke-direct {v4, v5, v5}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v5, Lo/j4;

    const-string v6, "protobuf-decoder"

    invoke-direct {v5, v6, v6}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v6, Lo/j4;

    const-string v7, "google-play-scraper"

    invoke-direct {v6, v7, v7}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v7, Lo/j4;

    const-string v14, "ram_engine"

    const-string v15, "Guild Glory Pro (100% RAM)"

    invoke-direct {v7, v14, v15}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    filled-new-array/range {v0 .. v7}, [Lo/j4;

    move-result-object v0

    invoke-static {v0}, Lo/m;->t([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->e0()Z

    move-result v1

    if-eqz v1, :cond_cf

    sget-object v1, Lo/n0;->a:Lo/n0;

    invoke-static {}, Lo/n0;->d()Z

    move-result v1

    if-eqz v1, :cond_cf

    move v14, v9

    goto :goto_d0

    :cond_cf
    move v14, v10

    :goto_d0
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move v6, v10

    :goto_ed
    const/4 v7, 0x3

    const/high16 v15, 0x3f800000    # 1.0f

    const/4 v12, 0x6

    const/4 v13, -0x2

    if-ge v6, v7, :cond_120

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lo/j4;

    iget-object v9, v7, Lo/j4;->a:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v7, v7, Lo/j4;->b:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    invoke-static {v8, v14, v2, v9, v7}, Lstudio/guild/preview/MainActivity;->V(Lstudio/guild/preview/MainActivity;ZLjava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v7

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v10, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v13, 0x2

    if-ge v6, v13, :cond_115

    invoke-virtual {v8, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v9, v12}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    :cond_115
    invoke-virtual {v3, v7, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v7, 0x1

    add-int/2addr v6, v7

    move v9, v7

    const/16 v12, 0xc

    const/16 v13, 0x8

    goto :goto_ed

    :cond_120
    :goto_120
    if-ge v7, v12, :cond_14a

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lo/j4;

    iget-object v9, v6, Lo/j4;->a:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v6, v6, Lo/j4;->b:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-static {v8, v14, v2, v9, v6}, Lstudio/guild/preview/MainActivity;->V(Lstudio/guild/preview/MainActivity;ZLjava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v6

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v10, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v10, 0x5

    if-ge v7, v10, :cond_143

    invoke-virtual {v8, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    :cond_143
    invoke-virtual {v4, v6, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v6, 0x1

    add-int/2addr v7, v6

    const/4 v10, 0x0

    goto :goto_120

    :cond_14a
    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lo/j4;

    iget-object v6, v6, Lo/j4;->a:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lo/j4;

    iget-object v7, v7, Lo/j4;->b:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    invoke-static {v8, v14, v2, v6, v7}, Lstudio/guild/preview/MainActivity;->V(Lstudio/guild/preview/MainActivity;ZLjava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v6

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, 0x0

    invoke-direct {v7, v9, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v7, v9}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v5, v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v6, 0x7

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lo/j4;

    iget-object v7, v7, Lo/j4;->a:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo/j4;

    iget-object v0, v0, Lo/j4;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v8, v14, v2, v7, v0}, Lstudio/guild/preview/MainActivity;->V(Lstudio/guild/preview/MainActivity;ZLjava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x40000000    # 2.0f

    const/4 v9, 0x0

    invoke-direct {v6, v9, v13, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v0, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v0, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v8, v1, v12}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v8, v1, v12}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v0, 0x8

    invoke-virtual {v8, v11, v0}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    if-eqz v14, :cond_1cf

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "mod_ready_lbl"

    const-string v1, "All modules installed and engine running 100% in RAM."

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1d9

    :cond_1cf
    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "mod_tap_lbl"

    const-string v1, "Tap Install Modules below to verify & start RAM runtime."

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1d9
    if-eqz v14, :cond_1e8

    const/16 v1, 0x9a

    const/16 v3, 0x34

    const/16 v4, 0xe3

    invoke-static {v3, v4, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    :goto_1e5
    const/16 v3, 0xc

    goto :goto_1eb

    :cond_1e8
    iget v1, v8, Lstudio/guild/preview/MainActivity;->e:I

    goto :goto_1e5

    :goto_1eb
    invoke-virtual {v8, v0, v3, v1, v14}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 v9, 0x8

    invoke-virtual {v8, v11, v9}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v3, Lo/m4;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    new-instance v4, Lo/m4;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    iput-boolean v14, v4, Lo/m4;->a:Z

    new-instance v10, Lo/p4;

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    new-instance v12, Lo/p4;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lo/a;->a:Lo/a;

    if-eqz v14, :cond_21b

    const-string v0, "mod_reverify_btn"

    const-string v5, "Re-verify & Install Modules"

    :goto_215
    invoke-static {v0, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v13, v0

    goto :goto_220

    :cond_21b
    const-string v0, "mod_install_btn"

    const-string v5, "Install Modules"

    goto :goto_215

    :goto_220
    new-instance v15, Lo/s3;

    move-object v0, v15

    move-object v5, v10

    move-object v6, v12

    move-object/from16 v7, p0

    invoke-direct/range {v0 .. v7}, Lo/s3;-><init>(Landroid/widget/TextView;Ljava/util/LinkedHashMap;Lo/m4;Lo/m4;Lo/p4;Lo/p4;Lstudio/guild/preview/MainActivity;)V

    const/4 v0, 0x1

    invoke-virtual {v8, v11, v13, v0, v15}, Lstudio/guild/preview/MainActivity;->a(Landroid/widget/LinearLayout;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v1

    iput-object v1, v10, Lo/p4;->a:Ljava/lang/Object;

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "mod_continue_btn"

    const-string v1, "Continue to Workspace"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lo/l1;

    const/16 v2, 0x13

    invoke-direct {v1, v8, v2}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    const/4 v2, 0x0

    invoke-virtual {v8, v11, v0, v2, v1}, Lstudio/guild/preview/MainActivity;->a(Landroid/widget/LinearLayout;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v0

    if-eqz v14, :cond_24b

    move v10, v2

    goto :goto_24c

    :cond_24b
    move v10, v9

    :goto_24c
    invoke-virtual {v0, v10}, Landroid/view/View;->setVisibility(I)V

    iget v1, v8, Lstudio/guild/preview/MainActivity;->a:I

    const/16 v2, 0xc

    invoke-virtual {v8, v1, v2}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v8, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    iget v3, v8, Lstudio/guild/preview/MainActivity;->c:I

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iput-object v0, v12, Lo/p4;->a:Ljava/lang/Object;

    return-void
.end method

.method public final T0(Ljava/lang/String;)V
    .registers 18

    move-object/from16 v7, p0

    const/4 v0, 0x5

    const/4 v1, 0x4

    const/4 v8, 0x0

    const/4 v9, 0x1

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_315

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_14

    goto/16 :goto_315

    :cond_14
    const/16 v2, 0xff

    const/16 v3, 0x6b

    const/16 v4, 0x86

    invoke-static {v2, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v10

    const/16 v6, 0xd7

    const/16 v11, 0x55

    const/16 v12, 0x73

    invoke-static {v6, v11, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    const/16 v11, 0x16

    invoke-virtual {v7, v6, v11}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v6

    invoke-virtual {v10, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v6, 0x12

    invoke-virtual {v7, v10, v6}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    const/16 v6, 0xa

    invoke-virtual {v7, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v10, v11}, Landroid/view/View;->setElevation(F)V

    invoke-static {v10}, Lstudio/guild/preview/MainActivity;->i(Landroid/view/View;)V

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x10

    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v11, v8}, Landroid/view/View;->setLayoutDirection(I)V

    sget-object v14, Lo/a;->a:Lo/a;

    const-string v14, "gate_invalid_kicker"

    const-string v15, "INVALID KEY"

    invoke-static {v14, v15}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const/16 v15, 0xb

    invoke-virtual {v7, v14, v15, v5, v9}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    const/16 v14, 0x2e

    invoke-static {v14, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v14

    const/16 v13, 0x63

    invoke-virtual {v7, v14, v13}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    invoke-virtual {v7, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    const/16 v12, 0x78

    invoke-static {v12, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {v14, v15, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v5, v14}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v7, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v7, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    invoke-virtual {v5, v3, v4, v12, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v11, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v4, v8, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v14, Lo/p4;

    invoke-direct {v14}, Ljava/lang/Object;-><init>()V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "\u2715"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget v4, v7, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v5, 0x11

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    const v15, 0x38ffffff

    invoke-virtual {v7, v15, v13}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v7, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    const v12, 0x66ffffff

    invoke-virtual {v13, v15, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v13}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v3, v9}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v3, v9}, Landroid/view/View;->setFocusable(Z)V

    new-instance v12, Lo/m1;

    invoke-direct {v12, v14, v9}, Lo/m1;-><init>(Lo/p4;I)V

    invoke-virtual {v3, v12}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v12, Lo/s0;

    invoke-direct {v12, v9}, Lo/s0;-><init>(I)V

    invoke-virtual {v3, v12}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x20

    invoke-virtual {v7, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v7, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-direct {v12, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v3, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    const/4 v13, -0x2

    invoke-direct {v3, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v11, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v7, v10, v6}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v3, "gate_invalid_title"

    const-string v6, "Your Key Is Invalid"

    invoke-static {v3, v6}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v6, 0x14

    invoke-virtual {v7, v3, v6, v4, v9}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v3, v0}, Landroid/view/View;->setTextAlignment(I)V

    invoke-virtual {v10, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v3, 0x6

    invoke-virtual {v7, v10, v3}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v6, 0x28ff6b86

    const/16 v11, 0xe

    invoke-virtual {v7, v6, v11}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v7, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    const/16 v5, 0x82

    const/16 v12, 0x96

    const/16 v13, 0x73

    invoke-static {v13, v2, v5, v12}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    invoke-virtual {v6, v15, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v7, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const/16 v6, 0xc

    invoke-virtual {v7, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v7, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-virtual {v7, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v3, v5, v12, v13, v15}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v3, v9}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v3, v9}, Landroid/view/View;->setFocusable(Z)V

    new-instance v5, Lo/g1;

    invoke-direct {v5, v14, v7, v1}, Lo/g1;-><init>(Lo/p4;Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v5, "gate_invalid_msg"

    const-string v12, "Your key is invalid. Click here to get the key."

    invoke-static {v5, v12}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5, v11, v4, v9}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v4, v0}, Landroid/view/View;->setTextAlignment(I)V

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-static/range {p1 .. p1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1a9

    invoke-virtual {v7, v3, v1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    iget v4, v7, Lstudio/guild/preview/MainActivity;->c:I

    move-object/from16 v5, p1

    const/16 v12, 0xb

    invoke-virtual {v7, v5, v12, v4, v9}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v5, 0x3

    invoke-virtual {v4, v5}, Landroid/view/View;->setTextDirection(I)V

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_1a9
    new-instance v4, Lo/s0;

    invoke-direct {v4, v9}, Lo/s0;-><init>(I)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v12, -0x2

    invoke-direct {v4, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v7, v10, v11}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v4, 0x10

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v7, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v7, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v3, v5, v12, v4, v6}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v3, v9}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v3, v9}, Landroid/view/View;->setFocusable(Z)V

    new-instance v4, Lo/g1;

    invoke-direct {v4, v14, v7, v0}, Lo/g1;-><init>(Lo/p4;Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v7, v3, v11}, Lstudio/guild/preview/MainActivity;->j(Lstudio/guild/preview/MainActivity;Landroid/view/View;I)V

    new-instance v0, Lo/e4;

    invoke-direct {v0, v7, v8}, Lo/e4;-><init>(Lstudio/guild/preview/MainActivity;I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x11

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-direct {v4, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v11, 0x8

    invoke-virtual {v7, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v3, v0, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "gate_get_key_btn"

    const-string v4, "Get Key"

    invoke-static {v0, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0xf

    const/4 v5, -0x1

    invoke-virtual {v7, v0, v4, v5, v9}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/4 v12, 0x2

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setMaxLines(I)V

    const/16 v4, 0x11

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    int-to-float v1, v1

    const/16 v4, 0xaf

    const/16 v5, 0xf5

    invoke-static {v4, v8, v5, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4, v4, v2}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v0, Lo/s0;

    invoke-direct {v0, v9}, Lo/s0;-><init>(I)V

    invoke-virtual {v3, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v7, v10, v11}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v13, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v0, "gate_how_to_get_key_btn"

    const-string v1, "How to get key?"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v15, "\u25b6 "

    invoke-virtual {v15, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v6, Lo/z1;

    invoke-direct {v6, v14, v7, v8}, Lo/z1;-><init>(Lo/p4;Lstudio/guild/preview/MainActivity;I)V

    const/16 v4, 0x26

    const/16 v5, 0x8

    const/high16 v2, 0x41400000    # 12.0f

    const/16 v3, 0xc

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lstudio/guild/preview/MainActivity;->r0(Ljava/lang/String;FIIILkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v6

    const-string v0, "gate_how_to_use_app_btn"

    const-string v1, "How to use app?"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v15, Lo/z1;

    invoke-direct {v15, v14, v7, v9}, Lo/z1;-><init>(Lo/p4;Lstudio/guild/preview/MainActivity;I)V

    move-object/from16 v0, p0

    move-object v9, v6

    move-object v6, v15

    invoke-virtual/range {v0 .. v6}, Lstudio/guild/preview/MainActivity;->r0(Ljava/lang/String;FIIILkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, -0x2

    invoke-direct {v1, v8, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v13, v9, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v13, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, v7}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v10}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, v14, Lo/p4;->a:Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "dialog"

    if-eqz v0, :cond_311

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_2f3

    const v3, 0x106000d

    invoke-virtual {v0, v3}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    invoke-virtual {v0, v12}, Landroid/view/Window;->addFlags(I)V

    const/high16 v3, 0x3f400000    # 0.75f

    invoke-virtual {v0, v3}, Landroid/view/Window;->setDimAmount(F)V

    const/16 v3, 0x31

    invoke-virtual {v0, v3}, Landroid/view/Window;->setGravity(I)V

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    const/16 v4, 0x26

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {v0, v3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_2f3
    invoke-static {v10}, Lstudio/guild/preview/MainActivity;->f(Landroid/widget/LinearLayout;)V

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_310

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_310

    :try_start_302
    iget-object v0, v14, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_30c

    check-cast v0, Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    goto :goto_310

    :cond_30c
    invoke-static {v2}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1
    :try_end_310
    .catchall {:try_start_302 .. :try_end_310} :catchall_310

    :catchall_310
    :cond_310
    :goto_310
    return-void

    :cond_311
    invoke-static {v2}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_315
    :goto_315
    return-void
.end method

.method public final U0()V
    .registers 26

    move-object/from16 v6, p0

    const/16 v7, 0x8

    const/16 v8, 0xa

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_385

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_14

    goto/16 :goto_385

    :cond_14
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "detected_country"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_38

    invoke-static {v0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_38

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toUpperCase(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_39

    :cond_38
    const/4 v0, 0x0

    :goto_39
    if-nez v0, :cond_3d

    move-object v9, v2

    goto :goto_3e

    :cond_3d
    move-object v9, v0

    :goto_3e
    sget-object v0, Lo/a;->a:Lo/a;

    invoke-static {v9}, Lo/a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lo/a;->b(Ljava/lang/String;)Lo/c1;

    move-result-object v10

    const-string v1, "preview"

    const/4 v11, 0x0

    invoke-virtual {v6, v1, v11}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "manual_lang_selected"

    invoke-interface {v1, v2, v11}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v12

    invoke-virtual {v0, v6}, Lo/a;->a(Landroid/content/Context;)Ljava/lang/String;

    sget-object v0, Lo/a;->c:Ljava/lang/String;

    invoke-static {v0}, Lo/a;->b(Ljava/lang/String;)Lo/c1;

    move-result-object v13

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v14

    const v0, -0x7b9756

    const/16 v1, 0x16

    invoke-virtual {v6, v0, v1}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v0, 0x12

    invoke-virtual {v6, v14, v0}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    invoke-virtual {v6, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v14, v0}, Landroid/view/View;->setElevation(F)V

    const-string v0, "lang_kicker"

    const-string v1, "APP LANGUAGE"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v4, v6, Lstudio/guild/preview/MainActivity;->c:I

    const/4 v5, 0x1

    const/16 v3, 0xb

    move-object/from16 v0, p0

    move-object v1, v14

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v0, "lang_title"

    const-string v1, "Select Language"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v4, v6, Lstudio/guild/preview/MainActivity;->d:I

    const/16 v3, 0x14

    move-object/from16 v0, p0

    move-object v1, v14

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    const/16 v15, 0x9a

    const/16 v5, 0xe3

    const/16 v4, 0x34

    if-ne v0, v1, :cond_cd

    iget-object v0, v10, Lo/c1;->c:Ljava/lang/String;

    filled-new-array {v9, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "lang_sub_auto"

    invoke-static {v1, v0}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v5, v15}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    const/16 v16, 0x0

    const/16 v3, 0xc

    move-object/from16 v0, p0

    move-object v1, v14

    move v8, v4

    move v4, v9

    move v9, v5

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    goto :goto_cf

    :cond_cd
    move v8, v4

    move v9, v5

    :goto_cf
    invoke-virtual {v6, v14, v7}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v2

    new-instance v3, Lo/p4;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    const/16 v4, 0x10

    invoke-static {v6, v11, v4}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v5

    iget v4, v6, Lstudio/guild/preview/MainActivity;->a:I

    const v17, -0xc4d0b8

    if-nez v12, :cond_f4

    move/from16 v11, v17

    goto :goto_f5

    :cond_f4
    move v11, v4

    :goto_f5
    const/16 v7, 0xc

    invoke-virtual {v6, v11, v7}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v6, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    if-nez v12, :cond_108

    invoke-static {v8, v9, v15}, Landroid/graphics/Color;->rgb(III)I

    move-result v18

    move/from16 v1, v18

    goto :goto_10b

    :cond_108
    const v1, -0xaebda2

    :goto_10b
    invoke-virtual {v11, v7, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v5, v11}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0xc

    invoke-virtual {v6, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    const/16 v11, 0xa

    invoke-virtual {v6, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-virtual {v6, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v6, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {v5, v7, v8, v9, v1}, Landroid/view/View;->setPadding(IIII)V

    new-instance v1, Lo/g1;

    const/16 v7, 0x8

    invoke-direct {v1, v6, v3, v7}, Lo/g1;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;I)V

    invoke-virtual {v5, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v7, "lang_auto_title"

    const-string v8, "Auto (IP Detected)"

    invoke-static {v7, v8}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iget v8, v6, Lstudio/guild/preview/MainActivity;->d:I

    const/16 v9, 0xe

    const/4 v11, 0x1

    invoke-virtual {v6, v7, v9, v8, v11}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v7, v10, Lo/c1;->b:Ljava/lang/String;

    iget-object v10, v10, Lo/c1;->c:Ljava/lang/String;

    filled-new-array {v7, v10}, [Ljava/lang/Object;

    move-result-object v7

    const-string v10, "lang_auto_sub"

    invoke-static {v10, v7}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    iget v10, v6, Lstudio/guild/preview/MainActivity;->e:I

    const/16 v11, 0xb

    const/4 v9, 0x0

    invoke-virtual {v6, v7, v11, v10, v9}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v1, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v7, v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v9, 0x8

    invoke-virtual {v6, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v7, v11}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v5, v1, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "Selected"

    const-string v7, "selected_pill"

    if-nez v12, :cond_1b9

    invoke-static {v7, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/16 v9, 0xa

    const/4 v11, 0x1

    invoke-virtual {v6, v10, v9, v4, v11}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v10

    const/16 v9, 0xe3

    const/16 v11, 0x34

    invoke-static {v11, v9, v15}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    const/16 v11, 0x8

    invoke-virtual {v6, v9, v11}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v10, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    move-object/from16 v20, v14

    const/4 v15, 0x4

    invoke-virtual {v6, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    move-object/from16 v21, v0

    invoke-virtual {v6, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v0

    invoke-virtual {v6, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v10, v9, v14, v0, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v5, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_1d7

    :cond_1b9
    move-object/from16 v21, v0

    move-object/from16 v20, v14

    const-string v0, "lang_auto_badge"

    const-string v9, "AUTO"

    invoke-static {v0, v9}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v9, 0xe3

    const/16 v10, 0x34

    invoke-static {v10, v9, v15}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    const/4 v10, 0x1

    const/16 v11, 0xa

    invoke-virtual {v6, v0, v11, v9, v10}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :goto_1d7
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v10, -0x2

    invoke-direct {v0, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v10, 0x8

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    iput v11, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v2, v5, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v0, Lo/a;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1ef
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_31c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lo/c1;

    if-eqz v12, :cond_20c

    iget-object v10, v5, Lo/c1;->a:Ljava/lang/String;

    iget-object v11, v13, Lo/c1;->a:Ljava/lang/String;

    invoke-static {v10, v11}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_20c

    const/4 v10, 0x1

    :goto_208
    const/4 v11, 0x0

    const/16 v14, 0x10

    goto :goto_20e

    :cond_20c
    const/4 v10, 0x0

    goto :goto_208

    :goto_20e
    invoke-static {v6, v11, v14}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v15

    if-eqz v10, :cond_219

    move/from16 v14, v17

    :goto_216
    const/16 v11, 0xc

    goto :goto_21b

    :cond_219
    move v14, v4

    goto :goto_216

    :goto_21b
    invoke-virtual {v6, v14, v11}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    const/4 v9, 0x1

    invoke-virtual {v6, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    iget v9, v6, Lstudio/guild/preview/MainActivity;->c:I

    if-eqz v10, :cond_22c

    move-object/from16 v22, v0

    move v0, v9

    goto :goto_233

    :cond_22c
    const v19, -0xb6c4aa

    move-object/from16 v22, v0

    move/from16 v0, v19

    :goto_233
    invoke-virtual {v14, v11, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v15, v14}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v0, 0xc

    invoke-virtual {v6, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    move/from16 v19, v12

    const/16 v14, 0xa

    invoke-virtual {v6, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    move-object/from16 v23, v13

    invoke-virtual {v6, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-virtual {v6, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v0

    invoke-virtual {v15, v11, v12, v13, v0}, Landroid/view/View;->setPadding(IIII)V

    new-instance v0, Lo/f1;

    const/4 v11, 0x5

    invoke-direct {v0, v6, v5, v3, v11}, Lo/f1;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/Object;Lo/p4;I)V

    invoke-virtual {v15, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v5, Lo/c1;->d:Ljava/lang/String;

    const/4 v11, 0x1

    invoke-virtual {v6, v0, v14, v4, v11}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v10, :cond_268

    move v11, v9

    goto :goto_26b

    :cond_268
    const v11, -0x758566

    :goto_26b
    const/4 v12, 0x7

    invoke-virtual {v6, v11, v12}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v0, v11}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v11, 0x11

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v6, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    const/4 v13, 0x3

    invoke-virtual {v6, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    move-object/from16 v24, v3

    invoke-virtual {v6, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {v6, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-virtual {v0, v11, v14, v3, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v3, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v11, 0xa

    invoke-virtual {v6, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-virtual {v3, v13}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v15, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v3, v5, Lo/c1;->b:Ljava/lang/String;

    const/4 v11, 0x1

    const/16 v13, 0xe

    invoke-virtual {v6, v3, v13, v8, v11}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v3, v5, Lo/c1;->c:Ljava/lang/String;

    iget v5, v6, Lstudio/guild/preview/MainActivity;->e:I

    const/4 v11, 0x0

    const/16 v14, 0xb

    invoke-virtual {v6, v3, v14, v5, v11}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v3, v11, v5, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v5, 0x8

    invoke-virtual {v6, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v3, v11}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v15, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v10, :cond_300

    sget-object v0, Lo/a;->a:Lo/a;

    invoke-static {v7, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x1

    const/16 v10, 0xa

    invoke-virtual {v6, v0, v10, v4, v3}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v6, v9, v5}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const/4 v9, 0x4

    invoke-virtual {v6, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v6, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v6, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v0, v3, v10, v11, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v15, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_301

    :cond_300
    const/4 v9, 0x4

    :goto_301
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v5, -0x1

    invoke-direct {v0, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    iput v10, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v2, v15, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v9, v5

    move/from16 v12, v19

    move-object/from16 v0, v22

    move-object/from16 v13, v23

    move-object/from16 v3, v24

    goto/16 :goto_1ef

    :cond_31c
    move-object/from16 v24, v3

    move v5, v9

    move-object/from16 v0, v21

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x140

    invoke-virtual {v6, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-direct {v1, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v2, v20

    invoke-virtual {v2, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v0, 0x8

    invoke-virtual {v6, v2, v0}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "btn_close"

    const-string v3, "Close"

    const/high16 v5, 0x41600000    # 14.0f

    const/4 v7, 0x0

    invoke-static {v1, v3, v0, v7, v5}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    iget v1, v6, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v1, 0xc

    invoke-virtual {v6, v4, v1}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v6, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const v3, -0xaebda2

    invoke-virtual {v1, v4, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Lo/m1;

    move-object/from16 v3, v24

    const/16 v4, 0xa

    invoke-direct {v1, v3, v4}, Lo/m1;-><init>(Lo/p4;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x2a

    invoke-virtual {v6, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    invoke-virtual {v6, v2, v0}, Lstudio/guild/preview/MainActivity;->Y0(Landroid/widget/LinearLayout;Z)Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, v3, Lo/p4;->a:Ljava/lang/Object;

    :cond_385
    :goto_385
    return-void
.end method

.method public final V0(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
    .registers 21

    move-object/from16 v8, p0

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_175

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_10

    goto/16 :goto_175

    :cond_10
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "detected_server"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toUpperCase(...)"

    const/4 v3, 0x0

    if-eqz v0, :cond_35

    invoke-static {v0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_35

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_36

    :cond_35
    move-object v0, v3

    :goto_36
    if-nez v0, :cond_3a

    move-object v9, v2

    goto :goto_3b

    :cond_3a
    move-object v9, v0

    :goto_3b
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v4, "detected_country"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5a

    invoke-static {v0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5a

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_5a
    if-nez v3, :cond_5e

    move-object v10, v2

    goto :goto_5f

    :cond_5e
    move-object v10, v3

    :goto_5f
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v11

    const v0, -0x7b9756

    const/16 v1, 0x16

    invoke-virtual {v8, v0, v1}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v0, 0x12

    invoke-virtual {v8, v11, v0}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    const/16 v0, 0xa

    invoke-virtual {v8, v0}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v11, v0}, Landroid/view/View;->setElevation(F)V

    sget-object v0, Lo/a;->a:Lo/a;

    iget-object v0, v8, Lstudio/guild/preview/MainActivity;->j0:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "srv_kicker"

    invoke-static {v1, v0}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x1

    const/16 v3, 0xb

    iget v4, v8, Lstudio/guild/preview/MainActivity;->c:I

    move-object/from16 v0, p0

    move-object v1, v11

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/16 v3, 0x14

    iget v4, v8, Lstudio/guild/preview/MainActivity;->d:I

    move-object/from16 v2, p2

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_cf

    invoke-virtual {v8, v9}, Lstudio/guild/preview/MainActivity;->L0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0, v9, v10}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "srv_ip_detected"

    invoke-static {v1, v0}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/16 v0, 0x9a

    const/16 v1, 0x34

    const/16 v3, 0xe3

    invoke-static {v1, v3, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    const/4 v5, 0x0

    const/16 v3, 0xc

    move-object/from16 v0, p0

    move-object v1, v11

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    :cond_cf
    const/4 v0, 0x6

    invoke-virtual {v8, v11, v0}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v0, "srv_search_hint"

    const-string v1, "Search country or code (e.g. ID, IND, SG)..."

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v12, 0x1

    invoke-virtual {v8, v11, v0, v12}, Lstudio/guild/preview/MainActivity;->D(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v13

    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v8}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v14

    invoke-virtual {v0, v14}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x12c

    invoke-virtual {v8, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    const/4 v15, -0x1

    invoke-direct {v1, v15, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v7, Lo/p4;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    const-string v16, ""

    move-object v0, v14

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v9

    move-object v4, v10

    move-object v5, v7

    move-object/from16 v6, p3

    move-object/from16 p2, v7

    move-object/from16 v7, v16

    invoke-static/range {v0 .. v7}, Lstudio/guild/preview/MainActivity;->W0(Landroid/widget/LinearLayout;Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lo/p4;Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V

    new-instance v7, Lo/f4;

    move-object v0, v7

    move-object v1, v14

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object v4, v9

    move-object v5, v10

    move-object/from16 v6, p2

    move-object v9, v7

    move-object/from16 v7, p3

    invoke-direct/range {v0 .. v7}, Lo/f4;-><init>(Landroid/widget/LinearLayout;Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lo/p4;Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v13, v9}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    const/16 v0, 0x8

    invoke-virtual {v8, v11, v0}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, v8}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v1, "btn_close"

    const-string v2, "Close"

    const/4 v3, 0x0

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v1, v2, v0, v3, v4}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    iget v1, v8, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget v1, v8, Lstudio/guild/preview/MainActivity;->a:I

    const/16 v2, 0xc

    invoke-virtual {v8, v1, v2}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v8, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    const v3, -0xaebda2

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Lo/m1;

    const/4 v2, 0x5

    move-object/from16 v3, p2

    invoke-direct {v1, v3, v2}, Lo/m1;-><init>(Lo/p4;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x2a

    invoke-virtual {v8, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-direct {v1, v15, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v8, v11, v12}, Lstudio/guild/preview/MainActivity;->Y0(Landroid/widget/LinearLayout;Z)Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, v3, Lo/p4;->a:Ljava/lang/Object;

    :cond_175
    :goto_175
    return-void
.end method

.method public final W()Z
    .registers 3

    const-string v0, "power"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.os.PowerManager"

    invoke-static {v1, v0}, Lo/a1;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v0, Landroid/os/PowerManager;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public final Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .registers 6

    const-string v0, "s"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x5

    invoke-virtual {v0, p1}, Landroid/view/View;->setTextAlignment(I)V

    if-eqz p4, :cond_1f

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_1f
    return-object v0
.end method

.method public final Y0(Landroid/widget/LinearLayout;Z)Landroid/app/AlertDialog;
    .registers 5

    invoke-static {p1}, Lstudio/guild/preview/MainActivity;->i(Landroid/view/View;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_2a

    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    const v1, 0x3f428f5c    # 0.76f

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V

    :cond_2a
    invoke-static {p1}, Lstudio/guild/preview/MainActivity;->f(Landroid/widget/LinearLayout;)V

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_3c

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_3c

    :try_start_39
    invoke-virtual {p2}, Landroid/app/Dialog;->show()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_3c

    :catchall_3c
    :cond_3c
    return-object p2
.end method

.method public final Z0(Ljava/lang/String;)V
    .registers 18

    move-object/from16 v0, p0

    const/4 v1, 0x2

    const/4 v2, 0x0

    iget-object v3, v0, Lstudio/guild/preview/MainActivity;->s0:Landroid/app/AlertDialog;

    const/4 v4, 0x1

    if-eqz v3, :cond_11

    invoke-virtual {v3}, Landroid/app/Dialog;->isShowing()Z

    move-result v3

    if-ne v3, v4, :cond_11

    goto/16 :goto_2d6

    :cond_11
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-nez v3, :cond_2d6

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v3

    if-eqz v3, :cond_1f

    goto/16 :goto_2d6

    :cond_1f
    invoke-static/range {p1 .. p1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-static/range {p0 .. p0}, Lstudio/guild/preview/SecureRuntime;->tgChannel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2c

    :cond_2a
    move-object/from16 v3, p1

    :goto_2c
    invoke-static {v0, v4, v4}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v5

    const/16 v6, 0x16

    invoke-virtual {v0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    const/16 v8, 0x1a

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const/16 v10, 0x14

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v5, v7, v9, v6, v10}, Landroid/view/View;->setPadding(IIII)V

    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    sget-object v7, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v9, -0xeaeee0

    const v10, -0xd3dbc6

    const v11, -0xe3e9d8

    filled-new-array {v10, v11, v9}, [I

    move-result-object v9

    invoke-direct {v6, v7, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 v7, 0x18

    invoke-virtual {v0, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v6, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    const v10, -0x98b684

    invoke-virtual {v6, v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v9, v4}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v10, -0xc7d4b3

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    iget v11, v0, Lstudio/guild/preview/MainActivity;->c:I

    invoke-virtual {v9, v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v6, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v9, Lo/e4;

    const/4 v10, 0x3

    invoke-direct {v9, v0, v10}, Lo/e4;-><init>(Lstudio/guild/preview/MainActivity;I)V

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v12, 0x2a

    invoke-virtual {v0, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-virtual {v0, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    const/16 v14, 0x11

    invoke-direct {v10, v13, v12, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v6, v9, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x44

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-direct {v9, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v10, 0x10

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    iput v12, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v5, v6, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v6, Lo/a;->a:Lo/a;

    const-string v6, "upd_pill"

    invoke-static {v6, v6}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v9, 0xb

    invoke-virtual {v0, v6, v9, v11, v4}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    const/4 v12, 0x6

    invoke-virtual {v0, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v0, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v6, v9, v13, v15, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v12, 0x26ffbb85

    invoke-virtual {v9, v12}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v12, 0x63

    invoke-virtual {v0, v12}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v9, v12}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v9, v12, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v6, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v9, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v13, 0xe

    invoke-virtual {v0, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    iput v15, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v5, v6, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v6, "upd_title"

    invoke-static {v6, v6}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v9, 0x17

    iget v15, v0, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {v0, v6, v9, v15, v4}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v9, v1, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v8, 0x8

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    iput v7, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v5, v6, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v6, "upd_desc"

    invoke-static {v6, v6}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xd

    iget v9, v0, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v0, v6, v7, v9, v2}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v1, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v14, 0x12

    invoke-virtual {v0, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    iput v7, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v5, v6, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v6

    iget v7, v0, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v0, v7, v13}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    const v8, -0xa5b596

    invoke-virtual {v9, v14, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v6, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    const/16 v9, 0xc

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    invoke-virtual {v0, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {v6, v8, v14, v13, v1}, Landroid/view/View;->setPadding(IIII)V

    invoke-static {v0, v2, v10}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v8, "upd_link_hdr"

    invoke-static {v8, v8}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/16 v13, 0x9a

    const/16 v14, 0x34

    const/16 v10, 0xe3

    invoke-static {v14, v10, v13}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    invoke-virtual {v0, v8, v9, v10, v4}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v8, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v9, 0x8

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v6, v1, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x10

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v8, 0xd

    invoke-virtual {v0, v3, v8, v15, v2}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v8

    sget-object v9, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v9, Lo/e4;

    invoke-direct {v9, v0, v4}, Lo/e4;-><init>(Lstudio/guild/preview/MainActivity;I)V

    new-instance v10, Lo/c2;

    invoke-direct {v10, v0, v3, v2}, Lo/c2;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;I)V

    invoke-virtual {v9, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v10, v2, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v13, 0x8

    invoke-virtual {v0, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    invoke-virtual {v10, v14}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v1, v8, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x18

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-direct {v8, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v9, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v6, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v1, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v8, 0x12

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    iput v9, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v5, v6, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x11

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v6, 0x1a

    invoke-virtual {v0, v11, v6}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setFocusable(Z)V

    new-instance v6, Lo/c2;

    invoke-direct {v6, v0, v3, v4}, Lo/c2;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;I)V

    invoke-virtual {v1, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Lo/e4;

    const/4 v6, 0x2

    invoke-direct {v3, v0, v6}, Lo/e4;-><init>(Lstudio/guild/preview/MainActivity;I)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x12

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-direct {v6, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v8, 0x8

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v1, v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "upd_open_btn"

    const-string v6, "Open Update Link"

    invoke-static {v3, v6}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v6, 0xf

    invoke-virtual {v0, v3, v6, v7, v4}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x32

    invoke-virtual {v0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const/4 v6, -0x1

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v5}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    new-instance v3, Lo/d2;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v1, v3}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_2b7

    const v4, 0x106000d

    invoke-virtual {v3, v4}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Landroid/view/Window;->addFlags(I)V

    const v4, 0x3f59999a    # 0.85f

    invoke-virtual {v3, v4}, Landroid/view/Window;->setDimAmount(F)V

    :cond_2b7
    invoke-static {v5}, Lstudio/guild/preview/MainActivity;->i(Landroid/view/View;)V

    invoke-static {v5}, Lstudio/guild/preview/MainActivity;->f(Landroid/widget/LinearLayout;)V

    new-instance v3, Lo/e2;

    invoke-direct {v3, v0, v1, v2}, Lo/e2;-><init>(Lstudio/guild/preview/MainActivity;Landroid/app/AlertDialog;I)V

    invoke-virtual {v1, v3}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iput-object v1, v0, Lstudio/guild/preview/MainActivity;->s0:Landroid/app/AlertDialog;

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_2d6

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-nez v2, :cond_2d6

    :try_start_2d3
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V
    :try_end_2d6
    .catchall {:try_start_2d3 .. :try_end_2d6} :catchall_2d6

    :catchall_2d6
    :cond_2d6
    :goto_2d6
    return-void
.end method

.method public final a(Landroid/widget/LinearLayout;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)Landroid/widget/Button;
    .registers 11

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 p2, 0x11

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    const/16 p2, 0xe

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    const/16 v3, 0xb

    invoke-virtual {p0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {p0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/view/View;->setPadding(IIII)V

    const/16 v2, 0x30

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setMinimumHeight(I)V

    if-eqz p3, :cond_42

    iget v2, p0, Lstudio/guild/preview/MainActivity;->a:I

    goto :goto_44

    :cond_42
    iget v2, p0, Lstudio/guild/preview/MainActivity;->c:I

    :goto_44
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p3, :cond_4c

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_4e

    :cond_4c
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_4e
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p3, :cond_58

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object p2

    goto :goto_5f

    :cond_58
    const v2, -0x829d5d

    invoke-virtual {p0, v2, p2}, Lstudio/guild/preview/MainActivity;->I0(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object p2

    :goto_5f
    invoke-virtual {v0, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz p3, :cond_6b

    const/4 p2, 0x5

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p2

    :goto_69
    int-to-float p2, p2

    goto :goto_70

    :cond_6b
    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p2

    goto :goto_69

    :goto_70
    invoke-virtual {v0, p2}, Landroid/view/View;->setElevation(F)V

    new-instance p2, Lo/h1;

    const/4 p3, 0x6

    invoke-direct {p2, p4, p3}, Lo/h1;-><init>(Lkotlin/jvm/functions/Function0;I)V

    invoke-virtual {v0, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p2, Lo/s0;

    const/4 p3, 0x1

    invoke-direct {p2, p3}, Lo/s0;-><init>(I)V

    invoke-virtual {v0, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p2, 0xa

    invoke-virtual {p0, p1, p2}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    return-object v0
.end method

.method public final a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V
    .registers 7

    const-string v0, "s"

    invoke-static {v0, p2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, p2, p3, p4, p5}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 p2, 0x6

    invoke-virtual {p0, p1, p2}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    return-void
.end method

.method public final a1(III)Landroid/graphics/drawable/GradientDrawable;
    .registers 7

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/16 v2, 0xff

    invoke-static {p2, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result p2

    invoke-static {p3, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result p3

    const/4 v2, 0x0

    filled-new-array {p2, p3, v2}, [I

    move-result-object p2

    invoke-direct {v0, v1, p2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {p0, p1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method public final b1(I)V
    .registers 11

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->G()V

    return-void

    :cond_a
    invoke-static {}, Lstudio/guild/preview/MainActivity;->d()Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_14
    const-string v4, "guild_id"

    const-string v5, ""

    if-ge v3, v1, :cond_32

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_21

    goto :goto_2f

    :cond_21
    const-string v7, "id"

    const/4 v8, -0x1

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    if-ne v7, p1, :cond_2f

    invoke-virtual {v6, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_33

    :cond_2f
    :goto_2f
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    :cond_32
    move-object v0, v5

    :goto_33
    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->X(Ljava/lang/String;)Lo/j4;

    move-result-object v1

    iget-object v3, v1, Lo/j4;->a:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    iget-object v1, v1, Lo/j4;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    if-eqz v3, :cond_8e

    invoke-static {}, Lstudio/guild/preview/MainActivity;->c()Lorg/json/JSONObject;

    move-result-object p1

    const/4 v3, 0x0

    if-eqz p1, :cond_57

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_57

    goto :goto_58

    :cond_57
    move-object p1, v3

    :goto_58
    const/4 v3, 0x1

    if-eqz p1, :cond_72

    const-string v4, "invalid"

    invoke-virtual {p1, v4, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-ne v2, v3, :cond_72

    const-string v1, "invalid_reason"

    invoke-virtual {p1, v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "optString(...)"

    invoke-static {v1, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, v0, p1}, Lstudio/guild/preview/MainActivity;->S0(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8a

    :cond_72
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u2014 Fix guild first"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_8a
    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->o1()V

    return-void

    :cond_8e
    new-instance v0, Lo/r2;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lo/r2;-><init>(Lstudio/guild/preview/MainActivity;II)V

    invoke-virtual {p0, v0}, Lstudio/guild/preview/MainActivity;->q1(Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method public final c0()Lo/b4;
    .registers 3

    new-instance v0, Lo/b4;

    const v1, -0x647358

    invoke-direct {v0, p0, v1}, Lo/b4;-><init>(Lstudio/guild/preview/MainActivity;I)V

    return-object v0
.end method

.method public final d1(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 6

    sget-object v0, Lo/n0;->a:Lo/n0;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "getApplicationContext(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lo/n0;->i(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    sget-boolean v0, Lstudio/guild/preview/BotForegroundService;->j:Z

    invoke-static {p0}, Lo/q6;->b(Landroid/content/Context;)V

    const/4 v0, 0x0

    sput-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    if-eqz p3, :cond_2d

    const/4 p2, 0x1

    sput-boolean p2, Lstudio/guild/preview/MainActivity;->A0:Z

    invoke-static {p1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_24

    sput-object p1, Lstudio/guild/preview/MainActivity;->B0:Ljava/lang/String;

    :cond_24
    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->G()V

    sget-object p1, Lstudio/guild/preview/MainActivity;->B0:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lstudio/guild/preview/MainActivity;->Z0(Ljava/lang/String;)V

    goto :goto_3f

    :cond_2d
    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->v()V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->G()V

    if-eqz p2, :cond_3f

    invoke-static {p2}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3c

    goto :goto_3f

    :cond_3c
    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->T0(Ljava/lang/String;)V

    :cond_3f
    :goto_3f
    return-void
.end method

.method public final e(Landroid/widget/LinearLayout;)V
    .registers 10

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_b
    if-ge v2, v1, :cond_68

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_65

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v5

    const/4 v6, 0x1

    invoke-virtual {p0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    if-eq v5, v7, :cond_65

    instance-of v5, v4, Landroid/widget/Space;

    if-nez v5, :cond_65

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    iget v5, v5, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v5, v6, :cond_65

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/view/View;->setAlpha(F)V

    const/16 v6, 0xc

    invoke-virtual {p0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v4, v6}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v4, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    const/4 v5, 0x6

    if-le v3, v5, :cond_4e

    goto :goto_4f

    :cond_4e
    move v5, v3

    :goto_4f
    mul-int/lit8 v5, v5, 0x26

    int-to-long v5, v5

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    const-wide/16 v5, 0xe6

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->start()V

    add-int/lit8 v3, v3, 0x1

    :cond_65
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_68
    return-void
.end method

.method public final e0()Z
    .registers 5

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "modules_installed"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "modules_installed_ver"

    const-string v3, ""

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lstudio/guild/preview/MainActivity;->u0:Ljava/lang/String;

    invoke-static {v0, v1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    const/4 v2, 0x1

    :cond_22
    return v2
.end method

.method public final e1()V
    .registers 4

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "mc_timer_tid"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "mc_timer_start_ms"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {p0}, Lstudio/guild/preview/MainActivity;->A0(Lstudio/guild/preview/MainActivity;)V

    sget-object v0, Lo/n0;->a:Lo/n0;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "getApplicationContext(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Lo/t1;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lo/t1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-static {v0, v1}, Lo/n0;->i(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->o1()V

    return-void
.end method

.method public final f0(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/EditText;
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-virtual {p0, p1, p2, v1}, Lstudio/guild/preview/MainActivity;->D(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object p1

    const-string p2, "0123456789"

    invoke-static {p2}, Landroid/text/method/DigitsKeyListener;->getInstance(Ljava/lang/String;)Landroid/text/method/DigitsKeyListener;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setKeyListener(Landroid/text/method/KeyListener;)V

    new-instance p2, Lo/v2;

    invoke-direct {p2, v0}, Lo/v2;-><init>(I)V

    const/4 v1, 0x1

    new-array v1, v1, [Landroid/text/InputFilter;

    aput-object p2, v1, v0

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    return-object p1
.end method

.method public final f1(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;
    .registers 12

    const/4 v0, 0x0

    const/16 v1, 0x10

    invoke-static {p0, v0, v1}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const/4 v4, 0x6

    invoke-virtual {p0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const/16 v6, 0xe

    invoke-virtual {p0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    invoke-virtual {p0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v7, v4}, Landroid/view/View;->setPadding(IIII)V

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v5, -0xc5d5ac

    const v7, -0xdde8ca

    filled-new-array {v5, v7}, [I

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 v4, 0xc

    invoke-virtual {p0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const v7, -0x77476a0b

    invoke-virtual {v3, v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v3, 0x4

    invoke-virtual {p0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setElevation(F)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setFocusable(Z)V

    new-instance v3, Lo/h1;

    const/4 v5, 0x3

    invoke-direct {v3, p2, v5}, Lo/h1;-><init>(Lkotlin/jvm/functions/Function0;I)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p2, Landroid/widget/FrameLayout;

    invoke-direct {p2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v5, 0x28ffbb85

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const v7, 0x77ffbb85

    invoke-virtual {v3, v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {p2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Lo/z3;

    invoke-direct {v3, p0}, Lo/z3;-><init>(Lstudio/guild/preview/MainActivity;)V

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    const/16 v8, 0x11

    invoke-direct {v5, v7, v1, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p2, v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x1a

    invoke-virtual {p0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {p0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-direct {v1, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, p2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget p2, p0, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {p0, p1, v6, p2, v4}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance p1, Lo/s0;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lo/s0;-><init>(I)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object v0
.end method

.method public final g0(Ljava/lang/String;)V
    .registers 6

    const-string v0, "package:"

    const/4 v1, 0x1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :try_start_a
    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_28
    .catchall {:try_start_a .. :try_end_28} :catchall_29

    return-void

    :catchall_29
    :try_start_29
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_33
    .catchall {:try_start_29 .. :try_end_33} :catchall_33

    :catchall_33
    return-void
.end method

.method public final g1(Lorg/json/JSONObject;)V
    .registers 8

    const-string v0, "team_create_cooldown_sec"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    return-void

    :cond_9
    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    if-gez p1, :cond_11

    goto :goto_12

    :cond_11
    move v1, p1

    :goto_12
    if-lez v1, :cond_1e

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    int-to-long v0, v1

    const-wide/16 v4, 0x3e8

    mul-long/2addr v0, v4

    add-long/2addr v0, v2

    goto :goto_20

    :cond_1e
    const-wide/16 v0, 0x0

    :goto_20
    iput-wide v0, p0, Lstudio/guild/preview/MainActivity;->U:J

    return-void
.end method

.method public final h(Ljava/lang/String;)V
    .registers 12

    invoke-static {p1}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "toUpperCase(...)"

    invoke-static {v0, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "preferred_server"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "manual_server_selected"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {}, Lstudio/guild/preview/MainActivity;->P()Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v4, 0x0

    :goto_34
    const-string v5, "guild_id"

    const-string v6, ""

    if-ge v4, v2, :cond_5f

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "region"

    invoke-virtual {v7, v8, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "optString(...)"

    invoke-static {v9, v8}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v8, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5d

    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_60

    :cond_5d
    add-int/2addr v4, v3

    goto :goto_34

    :cond_5f
    const/4 p1, 0x0

    :goto_60
    if-eqz p1, :cond_8c

    sget-object v0, Lo/n0;->a:Lo/n0;

    sget-object v0, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v1, "active_guild_id"

    invoke-virtual {v0, v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8c

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0, v5, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "put(...)"

    invoke-static {v0, p1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Lo/t1;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lo/t1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    const-string v1, "select_guild"

    invoke-virtual {p0, v1, p1, v0}, Lstudio/guild/preview/MainActivity;->q(Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    goto :goto_8f

    :cond_8c
    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->B0()V

    :goto_8f
    return-void
.end method

.method public final h1(Ljava/util/List;)V
    .registers 20

    move-object/from16 v7, p0

    const/4 v10, 0x1

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->r()Landroid/widget/LinearLayout;

    move-result-object v6

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "team_none_title"

    const-string v1, "No teams in this guild yet"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x1

    const/16 v3, 0x13

    iget v4, v7, Lstudio/guild/preview/MainActivity;->d:I

    move-object/from16 v0, p0

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v0, "team_none_desc"

    const-string v1, "Use Auto-Create 4 Accounts or Build Team to create real accounts."

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    const/16 v3, 0xe

    iget v4, v7, Lstudio/guild/preview/MainActivity;->e:I

    move-object/from16 v0, p0

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    return-void

    :cond_36
    invoke-static {}, Lstudio/guild/preview/MainActivity;->P()Lorg/json/JSONArray;

    move-result-object v11

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_3e
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_416

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lorg/json/JSONObject;

    const-string v0, "id"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v14

    invoke-static {v13}, Lstudio/guild/preview/MainActivity;->i1(Lorg/json/JSONObject;)I

    move-result v2

    const-string v0, "region"

    const-string v1, "IND"

    invoke-virtual {v13, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v0, "guild_id"

    const-string v1, ""

    invoke-virtual {v13, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "guild_name"

    invoke-virtual {v13, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v6

    const/4 v15, 0x0

    if-eqz v6, :cond_d7

    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v5

    invoke-static {v15, v5}, Lo/a1;->p(II)Lo/z0;

    move-result-object v5

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5}, Lo/x0;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_83
    :goto_83
    move-object v8, v5

    check-cast v8, Lo/y0;

    iget-boolean v8, v8, Lo/y0;->c:Z

    if-eqz v8, :cond_9b

    move-object v8, v5

    check-cast v8, Lo/y0;

    invoke-virtual {v8}, Lo/y0;->a()I

    move-result v8

    invoke-virtual {v11, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_83

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_83

    :cond_9b
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_9f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_b7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v8, v6

    check-cast v8, Lorg/json/JSONObject;

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v4}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9f

    goto :goto_b8

    :cond_b7
    const/4 v6, 0x0

    :goto_b8
    check-cast v6, Lorg/json/JSONObject;

    const-string v0, "name"

    if-eqz v6, :cond_c6

    invoke-virtual {v6, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_c6

    move-object v1, v4

    goto :goto_d6

    :cond_c6
    invoke-static {}, Lstudio/guild/preview/MainActivity;->c()Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_d1

    invoke-virtual {v4, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_d2

    :cond_d1
    const/4 v8, 0x0

    :goto_d2
    if-nez v8, :cond_d5

    goto :goto_d6

    :cond_d5
    move-object v1, v8

    :goto_d6
    move-object v5, v1

    :cond_d7
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->r()Landroid/widget/LinearLayout;

    move-result-object v8

    const v0, -0x7d995a

    const/16 v1, 0x14

    invoke-virtual {v7, v0, v1}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x10

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    sget-object v0, Lo/a;->a:Lo/a;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "team_title_prefix"

    invoke-static {v1, v0}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x12

    iget v4, v7, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {v7, v0, v1, v4, v10}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    invoke-direct {v1, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v15, 0x8

    invoke-virtual {v7, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v1, v9}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v6, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v5}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v0

    const/16 v9, 0xff

    if-nez v0, :cond_1a9

    const/16 v0, 0x78

    const/16 v1, 0xe8

    invoke-static {v0, v1, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    const/16 v0, 0xb

    invoke-virtual {v7, v5, v0, v1, v10}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x2e

    const/16 v5, 0x38

    const/16 v10, 0xd9

    invoke-static {v1, v5, v10, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v7, v1, v15}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    move-object/from16 v16, v11

    const/4 v15, 0x1

    invoke-virtual {v7, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    const/16 v15, 0x78

    invoke-static {v15, v5, v10, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    invoke-virtual {v1, v11, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x8

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const/4 v10, 0x3

    invoke-virtual {v7, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v7, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {v0, v5, v11, v15, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x0

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v11, 0x800015

    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    invoke-direct {v11, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v0, v10, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v15, 0x8

    invoke-virtual {v7, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v6, v5, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v5, 0x1

    goto :goto_1bc

    :cond_1a9
    move-object/from16 v16, v11

    const/4 v10, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x1

    invoke-direct {v1, v10, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_1bc
    const-string v0, "status"

    const-string v1, "IDLE"

    invoke-virtual {v13, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "optString(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const/16 v10, 0xa

    invoke-virtual {v7, v0, v10, v4, v5}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const v1, -0xaebda2

    const/16 v5, 0x8

    invoke-virtual {v7, v1, v5}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    const/4 v11, 0x4

    invoke-virtual {v7, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v7, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v0, v1, v15, v10, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v9, v7, Lstudio/guild/preview/MainActivity;->p:Ljava/util/LinkedHashMap;

    invoke-interface {v9, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v1, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v1, v9}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v6, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v0, 0x73

    const/16 v1, 0x8a

    const/16 v5, 0xff

    invoke-static {v5, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    const/16 v0, 0x58

    const/16 v1, 0x91

    const/16 v5, 0x46

    invoke-static {v1, v5, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    new-instance v15, Lo/d3;

    const/4 v5, 0x1

    move-object v0, v15

    const/16 v11, 0x11

    move-object/from16 v1, p0

    move/from16 v17, v4

    move v4, v14

    invoke-direct/range {v0 .. v5}, Lo/d3;-><init>(Lstudio/guild/preview/MainActivity;ILjava/lang/String;II)V

    iget v3, v7, Lstudio/guild/preview/MainActivity;->a:I

    const/16 v5, 0x20

    const v1, 0x7f020002

    move-object/from16 v0, p0

    move v2, v9

    move v4, v10

    move-object v9, v6

    move-object v6, v15

    invoke-virtual/range {v0 .. v6}, Lstudio/guild/preview/MainActivity;->S(IIIIILkotlin/jvm/functions/Function0;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v0, 0x6

    invoke-virtual {v7, v8, v0}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v0, "matches_started"

    const/4 v1, 0x0

    invoke-virtual {v13, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "matches_completed"

    invoke-virtual {v13, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "groups_created"

    invoke-virtual {v13, v3, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v2, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "team_stats_line"

    invoke-static {v1, v0}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xc

    iget v2, v7, Lstudio/guild/preview/MainActivity;->c:I

    const/4 v3, 0x1

    invoke-virtual {v7, v0, v1, v2, v3}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, v7, Lstudio/guild/preview/MainActivity;->q:Ljava/util/LinkedHashMap;

    invoke-interface {v3, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v8, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 v0, 0xa

    invoke-virtual {v7, v8, v0}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v5, "btn_play"

    const-string v6, "Play"

    const/high16 v9, 0x41600000    # 14.0f

    invoke-static {v5, v6, v4, v2, v9}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    iget v5, v7, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v10, 0x2

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v2, 0x8

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    const/4 v15, 0x4

    invoke-virtual {v7, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v7, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v7, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v4, v13, v11, v9, v2}, Landroid/view/View;->setPadding(IIII)V

    const/16 v2, 0xe

    const/16 v9, 0xa

    const/4 v11, 0x1

    invoke-virtual {v4, v9, v2, v11, v10}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    invoke-virtual {v7, v1}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v9

    invoke-virtual {v4, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v9, Lo/v1;

    invoke-direct {v9, v7, v14, v10}, Lo/v1;-><init>(Lstudio/guild/preview/MainActivity;II)V

    invoke-virtual {v4, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v9, Lo/s0;

    invoke-direct {v9, v11}, Lo/s0;-><init>(I)V

    invoke-virtual {v4, v9}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v9, Landroid/widget/Button;

    invoke-direct {v9, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v10, "btn_stop"

    const-string v11, "Stop"

    const/4 v13, 0x0

    const/high16 v15, 0x41600000    # 14.0f

    invoke-static {v10, v11, v9, v13, v15}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    const/16 v10, 0x82

    const/16 v11, 0xff

    invoke-static {v11, v10, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v10, 0x2

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 v10, 0x11

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v10, 0x8

    invoke-virtual {v7, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    const/4 v13, 0x4

    invoke-virtual {v7, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v7, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v7, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v9, v11, v15, v2, v10}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v7, v5, v1}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    const/4 v5, 0x1

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    const/16 v5, 0xb9

    const/16 v11, 0x55

    invoke-static {v5, v11, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v2, v10, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v9, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Lo/w1;

    const/16 v5, 0xf

    invoke-direct {v2, v7, v14, v5}, Lo/w1;-><init>(Lstudio/guild/preview/MainActivity;II)V

    invoke-virtual {v9, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Lo/s0;

    const/4 v5, 0x1

    invoke-direct {v2, v5}, Lo/s0;-><init>(I)V

    invoke-virtual {v9, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v5, v7, Lstudio/guild/preview/MainActivity;->s:Ljava/util/LinkedHashMap;

    invoke-interface {v5, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v5, v7, Lstudio/guild/preview/MainActivity;->t:Ljava/util/LinkedHashMap;

    invoke-interface {v5, v2, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x32

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    const/4 v11, -0x1

    invoke-direct {v2, v11, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-direct {v2, v11, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v9, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v2, v9, v4, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v4, 0x8

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v2, v10}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, v3, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v3, "team_see_details"

    const-string v4, "See Details"

    const/high16 v10, 0x41600000    # 14.0f

    invoke-static {v3, v4, v2, v9, v10}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    move/from16 v3, v17

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 v4, 0x11

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v4, 0x8

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const/4 v9, 0x4

    invoke-virtual {v7, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v7, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v7, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v2, v6, v10, v4, v9}, Landroid/view/View;->setPadding(IIII)V

    const/16 v4, 0xa

    const/16 v6, 0xe

    const/4 v9, 0x1

    invoke-virtual {v2, v4, v6, v9, v3}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    const v4, -0x809a5e

    invoke-virtual {v7, v4, v1}, Lstudio/guild/preview/MainActivity;->I0(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v7, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Landroid/view/View;->setElevation(F)V

    new-instance v1, Lo/v1;

    const/4 v4, 0x3

    invoke-direct {v1, v7, v14, v4}, Lo/v1;-><init>(Lstudio/guild/preview/MainActivity;II)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Lo/s0;

    const/4 v6, 0x1

    invoke-direct {v1, v6}, Lo/s0;-><init>(I)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v7, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v1, v9, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v8, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move v10, v6

    move-object/from16 v11, v16

    goto/16 :goto_3e

    :cond_416
    return-void
.end method

.method public final l(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "title"

    invoke-static {v2, v1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v3

    const/16 v4, 0x10

    invoke-virtual {v0, v3, v4}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    sget-object v6, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v7, -0xd7e7c8

    const v8, -0x7ca75e

    const v9, -0xb4cd98

    filled-new-array {v8, v9, v7}, [I

    move-result-object v7

    invoke-direct {v5, v6, v7}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 v7, 0x14

    invoke-virtual {v0, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v5, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v8, 0x1

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    const v10, -0x7f002950

    invoke-virtual {v5, v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/16 v9, 0x26

    const/4 v10, 0x6

    invoke-virtual {v0, v7, v9, v10}, Lstudio/guild/preview/MainActivity;->a1(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    new-instance v15, Landroid/graphics/drawable/LayerDrawable;

    filled-new-array {v5, v9}, [Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-direct {v15, v5}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const/16 v9, 0xc

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    if-ge v11, v8, :cond_67

    move/from16 v16, v8

    goto :goto_69

    :cond_67
    move/from16 v16, v11

    :goto_69
    const/4 v12, 0x1

    move-object v11, v15

    move-object v7, v15

    move v15, v5

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    invoke-virtual {v3, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Landroid/view/View;->setElevation(F)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v11, Landroid/widget/ImageView;

    invoke-direct {v11, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v13

    const-string v14, "crest"

    const-string v15, "drawable"

    invoke-virtual {v12, v14, v15, v13}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x24

    invoke-virtual {v0, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    invoke-virtual {v0, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-direct {v12, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-virtual {v12, v13}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v5, v11, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget v11, v0, Lstudio/guild/preview/MainActivity;->d:I

    const/16 v12, 0x14

    invoke-virtual {v0, v1, v12, v11, v8}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v12, 0x2

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setMaxLines(I)V

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v13, v7, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v1, v13}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0xb

    const/4 v13, 0x4

    const/16 v10, 0xa

    const/16 v9, 0x8

    if-eqz p3, :cond_143

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->q0()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v0, v15}, Lstudio/guild/preview/MainActivity;->J0(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v0, v15}, Lstudio/guild/preview/MainActivity;->L0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ("

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v7, v0, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v0, v4, v1, v7, v8}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    const/16 v7, 0x63

    invoke-virtual {v0, v12, v7}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    invoke-virtual {v0, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {v0, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v4, v7, v12, v1, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    new-instance v1, Lo/c2;

    const/4 v7, 0x5

    invoke-direct {v1, v0, v15, v7}, Lo/c2;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;I)V

    invoke-virtual {v4, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Lo/s0;

    const/4 v7, 0x1

    invoke-direct {v1, v7}, Lo/s0;-><init>(I)V

    invoke-virtual {v4, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    invoke-virtual {v1, v7}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v5, v4, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_143
    invoke-virtual {v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v4, 0x44ffffff    # 2047.9999f

    invoke-virtual {v1, v4}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    const/4 v10, -0x1

    invoke-direct {v5, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0xa

    invoke-virtual {v0, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    iput v12, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v3, v1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget v7, v0, Lstudio/guild/preview/MainActivity;->c:I

    const/16 v12, 0xd

    move-object/from16 v15, p2

    invoke-virtual {v0, v15, v12, v7, v8}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v12

    const/4 v15, 0x2

    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setMaxLines(I)V

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v15, v5, v14, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v15, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v1, v12, v15}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v4, Lo/a;->a:Lo/a;

    invoke-virtual {v4, v0}, Lo/a;->a(Landroid/content/Context;)Ljava/lang/String;

    sget-object v4, Lo/a;->c:Ljava/lang/String;

    invoke-static {v4}, Lo/a;->b(Ljava/lang/String;)Lo/c1;

    move-result-object v4

    const/16 v12, 0x10

    invoke-static {v0, v5, v12}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v15

    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    const v12, 0x44ffbb85

    const v9, 0x26ffffff

    filled-new-array {v12, v9}, [I

    move-result-object v9

    invoke-direct {v5, v6, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 v6, 0xc

    invoke-virtual {v0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    int-to-float v6, v9

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const v9, -0x6600447b

    invoke-virtual {v5, v6, v9}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v15, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v5, 0x9

    invoke-virtual {v0, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    const/4 v9, 0x5

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v0, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v15, v6, v12, v5, v10}, Landroid/view/View;->setPadding(IIII)V

    const/4 v5, 0x2

    invoke-virtual {v0, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    int-to-float v5, v6

    invoke-virtual {v15, v5}, Landroid/view/View;->setElevation(F)V

    invoke-virtual {v15, v8}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v15, v8}, Landroid/view/View;->setFocusable(Z)V

    new-instance v5, Lo/w1;

    const/16 v6, 0xc

    invoke-direct {v5, v0, v6}, Lo/w1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v15, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Lo/s0;

    const/4 v6, 0x1

    invoke-direct {v5, v6}, Lo/s0;-><init>(I)V

    invoke-virtual {v15, v5}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v5, Lo/z3;

    const/4 v6, 0x1

    invoke-direct {v5, v0, v7, v6}, Lo/z3;-><init>(Lstudio/guild/preview/MainActivity;II)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0xe

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    invoke-direct {v6, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v6, v12}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v15, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v4, v4, Lo/c1;->b:Ljava/lang/String;

    const/16 v5, 0xb

    invoke-virtual {v0, v4, v5, v11, v8}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v15, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v4, Lo/z3;

    const/4 v6, 0x0

    invoke-direct {v4, v0, v7, v6}, Lo/z3;-><init>(Lstudio/guild/preview/MainActivity;II)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    invoke-virtual {v0, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-direct {v6, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v6, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v15, v4, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v15, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lo/y3;

    invoke-direct {v1, v0}, Lo/y3;-><init>(Lstudio/guild/preview/MainActivity;)V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v6, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p3, :cond_427

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v2, -0x819c5c

    invoke-virtual {v0, v2, v10}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setElevation(F)V

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const/4 v4, 0x6

    invoke-virtual {v0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {v0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v1, v3, v5, v2, v6}, Landroid/view/View;->setPadding(IIII)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x11

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v2, v8}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v2, v8}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    invoke-virtual {v0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v2, v6, v7, v10, v12}, Landroid/view/View;->setPadding(IIII)V

    const/16 v4, 0xa

    invoke-virtual {v0, v3, v4}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Lo/w1;

    const/16 v4, 0xd

    invoke-direct {v3, v0, v4}, Lo/w1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v4, 0x7f020006

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x10

    invoke-virtual {v0, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v0, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-direct {v6, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v2, v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "gate_tg_contact"

    const-string v6, "Contact Telegram"

    invoke-static {v3, v6}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v6, 0xc

    invoke-virtual {v0, v3, v6, v11, v8}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v6, 0x2

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v3, Lo/s0;

    const/4 v6, 0x1

    invoke-direct {v3, v6}, Lo/s0;-><init>(I)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v6, 0x44ffffff    # 2047.9999f

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v6, v8}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v6, v8}, Landroid/view/View;->setFocusable(Z)V

    const/4 v10, 0x6

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v6, v11, v12, v14, v10}, Landroid/view/View;->setPadding(IIII)V

    const/16 v10, 0xa

    invoke-virtual {v0, v7, v10}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Lo/w1;

    const/16 v10, 0xe

    invoke-direct {v7, v0, v10}, Lo/w1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v7, Landroid/widget/ImageView;

    invoke-direct {v7, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x10

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-direct {v4, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v4, v9}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v6, v7, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "gate_tg_join"

    invoke-static/range {p0 .. p0}, Lstudio/guild/preview/SecureRuntime;->tgChannelLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v7, 0xff

    const/16 v9, 0x38

    const/16 v10, 0xd9

    invoke-static {v9, v10, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    const/16 v9, 0xc

    invoke-virtual {v0, v4, v9, v7, v8}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v6, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v4, Lo/s0;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Lo/s0;-><init>(I)V

    invoke-virtual {v6, v4}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v7, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const/16 v5, 0x14

    invoke-virtual {v0, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v0, v13}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v1, v3, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v6, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0xc

    invoke-virtual {v0, v1, v2}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    goto :goto_430

    :cond_427
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x10

    invoke-virtual {v0, v1, v2}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    :goto_430
    return-void
.end method

.method public final m0(Ljava/lang/String;)V
    .registers 4

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_13} :catch_14

    goto :goto_2f

    :catch_14
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot open link: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_2f
    return-void
.end method

.method public final m1()V
    .registers 14

    invoke-static {}, Lstudio/guild/preview/MainActivity;->c()Lorg/json/JSONObject;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_12

    const-string v3, "invalid"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-ne v0, v2, :cond_12

    move v0, v2

    goto :goto_13

    :cond_12
    move v0, v1

    :goto_13
    sget-object v3, Lo/n0;->a:Lo/n0;

    sget-object v3, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v4, "active_guild_incomplete_team"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->x()I

    move-result v4

    iget-object v5, p0, Lstudio/guild/preview/MainActivity;->R:Landroid/widget/Button;

    if-eqz v5, :cond_11f

    const/16 v6, 0xc8

    const/16 v7, 0x82

    const/16 v8, 0xff

    const v9, 0x3f0ccccd    # 0.55f

    const/16 v10, 0xc

    if-eqz v0, :cond_68

    invoke-virtual {v5, v1}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v5, v9}, Landroid/view/View;->setAlpha(F)V

    sget-object v9, Lo/a;->a:Lo/a;

    const-string v9, "guild_invalid_locked_btn"

    const-string v11, "Invalid Guild ID \u2014 Fix Required"

    invoke-static {v9, v11}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v9, 0x91

    invoke-static {v8, v7, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    iget v7, p0, Lstudio/guild/preview/MainActivity;->b:I

    invoke-virtual {p0, v7, v10}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    const/16 v8, 0x4b

    const/16 v9, 0x5f

    invoke-static {v6, v8, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v7, v2, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v5, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_11f

    :cond_68
    const/high16 v11, 0x3f800000    # 1.0f

    if-eqz v3, :cond_b8

    const-string v6, "count"

    invoke-virtual {v3, v6, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    const-string v7, "target"

    const/4 v8, 0x4

    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    invoke-virtual {v5, v2}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v5, v11}, Landroid/view/View;->setAlpha(F)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v8, "Resume Team ("

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "/"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " \u2192 "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v2, p0, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p0, v10}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_11f

    :cond_b8
    if-lez v4, :cond_fc

    invoke-virtual {v5, v1}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v5, v9}, Landroid/view/View;->setAlpha(F)V

    invoke-static {v4}, Lstudio/guild/preview/MainActivity;->E(I)Ljava/lang/String;

    move-result-object v9

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "Wait "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " to Create Team"

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v9, 0x7d

    invoke-static {v8, v6, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    iget v6, p0, Lstudio/guild/preview/MainActivity;->b:I

    invoke-virtual {p0, v6, v10}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    const/16 v8, 0xb4

    const/16 v9, 0x46

    invoke-static {v8, v7, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v6, v2, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_11f

    :cond_fc
    invoke-virtual {v5, v2}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v5, v11}, Landroid/view/View;->setAlpha(F)V

    sget-object v2, Lo/a;->a:Lo/a;

    iget-object v2, p0, Lstudio/guild/preview/MainActivity;->S:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v6, "home_auto_create"

    invoke-static {v6, v2}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v2, p0, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p0, v10}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_11f
    :goto_11f
    iget-object v2, p0, Lstudio/guild/preview/MainActivity;->T:Landroid/widget/TextView;

    if-eqz v2, :cond_14c

    if-lez v4, :cond_147

    if-nez v3, :cond_147

    if-nez v0, :cond_147

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-static {v4}, Lstudio/guild/preview/MainActivity;->E(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u23f3 Team Create Cooldown: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " remaining before creating another new team."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_14c

    :cond_147
    const/16 v0, 0x8

    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_14c
    :goto_14c
    return-void
.end method

.method public final n()V
    .registers 5

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    sget-object v0, Lo/n0;->a:Lo/n0;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "getApplicationContext(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Lo/t1;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lo/t1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    const-wide/32 v2, 0x249f0

    invoke-static {v0, v2, v3, v1}, Lo/n0;->e(Landroid/content/Context;JLkotlin/jvm/functions/Function2;)Ljava/util/concurrent/CompletableFuture;

    return-void
.end method

.method public final n0(Ljava/lang/String;)V
    .registers 5

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v1, "com.android.chrome"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_18} :catch_19

    goto :goto_1c

    :catch_19
    invoke-virtual {p0, p1}, Lstudio/guild/preview/MainActivity;->m0(Ljava/lang/String;)V

    :goto_1c
    return-void
.end method

.method public final n1(Landroid/widget/ImageView;)V
    .registers 12

    sget-boolean v0, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    sget-boolean v0, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lstudio/guild/preview/MainActivity;->y0:Ljava/lang/Boolean;

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/16 v3, 0x9a

    const/16 v4, 0xe3

    const/16 v5, 0x34

    if-eqz v0, :cond_20

    invoke-static {v5, v4, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    goto :goto_2c

    :cond_20
    const/16 v6, 0xeb

    const/16 v7, 0x24

    const/16 v8, 0x1b

    const/16 v9, 0x36

    invoke-static {v6, v7, v8, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    :goto_2c
    invoke-virtual {v1, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    if-eqz v0, :cond_3a

    invoke-static {v5, v4, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    goto :goto_3c

    :cond_3a
    iget v3, p0, Lstudio/guild/preview/MainActivity;->c:I

    :goto_3c
    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v0, :cond_47

    iget v0, p0, Lstudio/guild/preview/MainActivity;->a:I

    goto :goto_49

    :cond_47
    iget v0, p0, Lstudio/guild/preview/MainActivity;->c:I

    :goto_49
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setColorFilter(I)V

    return-void
.end method

.method public final o()V
    .registers 22

    move-object/from16 v0, p0

    const/4 v1, 0x1

    const v2, 0x1020002

    invoke-virtual {v0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    const/16 v3, 0xe

    const/16 v4, 0xc

    const/4 v5, 0x0

    const/16 v6, 0xb

    if-nez v2, :cond_17

    goto/16 :goto_be

    :cond_17
    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v7

    if-nez v7, :cond_28

    iget-object v7, v0, Lstudio/guild/preview/MainActivity;->w0:Landroid/widget/ImageView;

    if-eqz v7, :cond_24

    invoke-virtual {v2, v7}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_24
    iput-object v5, v0, Lstudio/guild/preview/MainActivity;->w0:Landroid/widget/ImageView;

    goto/16 :goto_be

    :cond_28
    iget-object v7, v0, Lstudio/guild/preview/MainActivity;->w0:Landroid/widget/ImageView;

    if-eqz v7, :cond_2d

    goto :goto_2e

    :cond_2d
    move-object v7, v5

    :goto_2e
    if-eqz v7, :cond_3e

    invoke-virtual {v7}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v8

    if-ne v8, v2, :cond_3e

    invoke-virtual {v0, v7}, Lstudio/guild/preview/MainActivity;->n1(Landroid/widget/ImageView;)V

    invoke-virtual {v7}, Landroid/view/View;->bringToFront()V

    goto/16 :goto_be

    :cond_3e
    iget-object v7, v0, Lstudio/guild/preview/MainActivity;->w0:Landroid/widget/ImageView;

    if-eqz v7, :cond_53

    invoke-virtual {v7}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v8

    instance-of v9, v8, Landroid/view/ViewGroup;

    if-eqz v9, :cond_4d

    check-cast v8, Landroid/view/ViewGroup;

    goto :goto_4e

    :cond_4d
    move-object v8, v5

    :goto_4e
    if-eqz v8, :cond_53

    invoke-virtual {v8, v7}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_53
    new-instance v7, Landroid/widget/ImageView;

    invoke-direct {v7, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v8, 0x7f020004

    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {v0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-virtual {v0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v7, v8, v9, v10, v11}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v7, v8}, Landroid/view/View;->setElevation(F)V

    iget v8, v0, Lstudio/guild/preview/MainActivity;->x0:F

    invoke-virtual {v7, v8}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v0, v7}, Lstudio/guild/preview/MainActivity;->n1(Landroid/widget/ImageView;)V

    new-instance v8, Lo/n4;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    new-instance v9, Lo/n4;

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    new-instance v10, Lo/m4;

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    new-instance v11, Lo/u1;

    invoke-direct {v11, v8, v9, v10, v0}, Lo/u1;-><init>(Lo/n4;Lo/n4;Lo/m4;Lstudio/guild/preview/MainActivity;)V

    invoke-virtual {v7, v11}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v9, 0x2e

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    const v11, 0x800055

    invoke-direct {v8, v10, v9, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 v9, 0x4e

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    iput v9, v8, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v2, v7, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v7, v0, Lstudio/guild/preview/MainActivity;->w0:Landroid/widget/ImageView;

    :goto_be
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v7, 0x11

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v8, 0x6

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    const/4 v10, 0x5

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v2, v9, v11, v12, v10}, Landroid/view/View;->setPadding(IIII)V

    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    sget-object v10, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v11, -0xdcedbb7

    const v12, -0xde7eed8

    filled-new-array {v11, v12}, [I

    move-result-object v11

    invoke-direct {v9, v10, v11}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 v10, 0x18

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v9, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    const v12, 0x7aa788cf

    invoke-virtual {v9, v11, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/16 v11, 0x20

    const/4 v12, 0x4

    invoke-virtual {v0, v10, v11, v12}, Lstudio/guild/preview/MainActivity;->a1(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    new-instance v11, Landroid/graphics/drawable/LayerDrawable;

    filled-new-array {v9, v10}, [Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-direct {v11, v9}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    const/4 v9, 0x2

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v16

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v17

    invoke-virtual {v0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    if-ge v3, v1, :cond_128

    move/from16 v18, v1

    goto :goto_12a

    :cond_128
    move/from16 v18, v3

    :goto_12a
    const/4 v14, 0x1

    move-object v13, v11

    invoke-virtual/range {v13 .. v18}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    invoke-virtual {v2, v11}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setElevation(F)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v10, -0x2

    invoke-direct {v3, v4, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v11, 0xa

    invoke-virtual {v0, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    invoke-virtual {v0, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v15

    invoke-virtual {v0, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v3, v13, v14, v15, v11}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v11

    invoke-virtual {v11, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Lo/p6;

    const-string v11, "Home"

    const-string v13, "nav_home"

    invoke-direct {v3, v11, v13, v13}, Lo/p6;-><init>(Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v11, Lo/p6;

    const-string v13, "Dashboard"

    const-string v14, "nav_dashboard"

    invoke-direct {v11, v13, v14, v14}, Lo/p6;-><init>(Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v13, Lo/p6;

    const-string v14, "Team"

    const-string v15, "nav_teams"

    const-string v5, "nav_team"

    invoke-direct {v13, v14, v15, v5}, Lo/p6;-><init>(Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v5, Lo/p6;

    const-string v15, "Settings"

    const-string v4, "nav_settings"

    invoke-direct {v5, v15, v4, v4}, Lo/p6;-><init>(Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/Object;)V

    filled-new-array {v3, v11, v13, v5}, [Lo/p6;

    move-result-object v3

    invoke-static {v3}, Lo/m;->t([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    const/high16 v11, 0x41380000    # 11.5f

    invoke-static {v9, v11, v5}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1aa
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_381

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lo/p6;

    iget-object v11, v5, Lo/p6;->a:Ljava/io/Serializable;

    check-cast v11, Ljava/lang/String;

    iget-object v13, v5, Lo/p6;->c:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    iget-object v15, v0, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    invoke-virtual {v11, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_1d9

    invoke-virtual {v11, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_1d7

    iget-object v15, v0, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    const-string v9, "Teams"

    invoke-static {v15, v9}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1d7

    goto :goto_1d9

    :cond_1d7
    const/4 v9, 0x0

    goto :goto_1da

    :cond_1d9
    :goto_1d9
    move v9, v1

    :goto_1da
    sget-object v15, Lo/a;->a:Lo/a;

    invoke-static {v13, v11}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v4, v13}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v15

    const/16 v6, 0x1c

    invoke-virtual {v0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v15, v6

    const/16 v6, 0x3c

    invoke-virtual {v0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    int-to-float v6, v6

    cmpg-float v19, v15, v6

    if-gez v19, :cond_1f8

    move v15, v6

    :cond_1f8
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v6

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v7, 0x36

    invoke-virtual {v0, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setMinimumHeight(I)V

    const/16 v7, 0x8

    invoke-virtual {v0, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v0, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {v6, v12, v10, v7, v1}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v6, v11}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v6, v9}, Landroid/view/View;->setSelected(Z)V

    const/4 v1, 0x1

    invoke-virtual {v6, v1}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v6, v1}, Landroid/view/View;->setClickable(Z)V

    const/16 v1, 0x12

    const/4 v7, 0x0

    invoke-virtual {v0, v7, v1}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    iget v7, v0, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {v10, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz v9, :cond_261

    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v1, 0x38ffffff

    move-object/from16 v20, v3

    const v3, 0x26ffbb85

    filled-new-array {v1, v3}, [I

    move-result-object v1

    invoke-direct {v12, v8, v1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 v1, 0x12

    invoke-virtual {v0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v12, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const v1, 0x52ffdab8

    invoke-virtual {v12, v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    goto :goto_264

    :cond_261
    move-object/from16 v20, v3

    const/4 v12, 0x0

    :goto_264
    new-instance v1, Landroid/graphics/drawable/RippleDrawable;

    const v3, 0x30ffffff

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-direct {v1, v3, v12, v10}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Lo/q3;

    invoke-direct {v1, v9, v0, v11}, Lo/q3;-><init>(ZLstudio/guild/preview/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Lo/s0;

    const/4 v3, 0x1

    invoke-direct {v1, v3}, Lo/s0;-><init>(I)V

    invoke-virtual {v6, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v1, v5, Lo/p6;->b:Ljava/lang/String;

    if-eqz v9, :cond_299

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_filled"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_299
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v5, "drawable"

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v1, v5, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const v1, -0x5b694a

    if-eqz v9, :cond_2bf

    const/16 v5, 0x98

    const/16 v8, 0xff

    const/16 v10, 0xcc

    invoke-static {v8, v10, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    goto :goto_2c0

    :cond_2bf
    move v5, v1

    :goto_2c0
    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setColorFilter(I)V

    if-eqz v9, :cond_2ce

    const v5, 0x3f8a3d71    # 1.08f

    invoke-virtual {v3, v5}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setScaleY(F)V

    :cond_2ce
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x15

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v8

    invoke-direct {v5, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v3, 0x4

    invoke-virtual {v0, v6, v3}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    if-eqz v9, :cond_2e9

    :goto_2e6
    const/16 v1, 0xb

    goto :goto_2eb

    :cond_2e9
    move v7, v1

    goto :goto_2e6

    :goto_2eb
    invoke-virtual {v0, v13, v1, v7, v9}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    const/4 v7, 0x1

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/16 v8, 0x11

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v5, v3}, Landroid/view/View;->setTextAlignment(I)V

    const/4 v10, 0x2

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v12

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    const/4 v3, 0x0

    invoke-virtual {v5, v12, v3, v13, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v3, 0x9

    invoke-virtual {v5, v3, v1, v7, v10}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    const/4 v12, -0x2

    invoke-direct {v3, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v5, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v9, :cond_35e

    iget-object v3, v0, Lstudio/guild/preview/MainActivity;->m0:Ljava/lang/String;

    invoke-static {v3, v11}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_35e

    iput-object v11, v0, Lstudio/guild/preview/MainActivity;->m0:Ljava/lang/String;

    const v3, 0x3f3851ec    # 0.72f

    invoke-virtual {v6, v3}, Landroid/view/View;->setAlpha(F)V

    const v3, 0x3f70a3d7    # 0.94f

    invoke-virtual {v6, v3}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v6, v3}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {v6}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v3, v5}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const-wide/16 v11, 0xc8

    invoke-virtual {v3, v11, v12}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    new-instance v5, Landroid/view/animation/OvershootInterpolator;

    const v9, 0x3fa66666    # 1.3f

    invoke-direct {v5, v9}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    invoke-virtual {v3, v5}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_35e
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v9, 0x0

    invoke-direct {v3, v9, v5, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v9, 0x2

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v3, v11}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v0, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v3, v11}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v2, v6, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v6, v1

    move v10, v5

    move v1, v7

    move v7, v8

    move-object/from16 v3, v20

    const/4 v8, 0x6

    const/4 v12, 0x4

    goto/16 :goto_1aa

    :cond_381
    return-void
.end method

.method public final o0(Landroid/widget/LinearLayout;I)V
    .registers 6

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v0

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p2

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method public final o1()V
    .registers 24

    move-object/from16 v0, p0

    invoke-static {}, Lstudio/guild/preview/MainActivity;->d()Lorg/json/JSONArray;

    move-result-object v2

    sget-object v3, Lo/n0;->a:Lo/n0;

    sget-object v3, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v4, "running_team_id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v3

    const/4 v5, -0x1

    if-eqz v3, :cond_14

    goto :goto_1a

    :cond_14
    sget-object v3, Lo/n0;->m:Lorg/json/JSONObject;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    :goto_1a
    sget v3, Lo/n0;->i:I

    const/4 v4, 0x4

    const/4 v6, 0x0

    if-lez v3, :cond_35

    sget v7, Lo/n0;->j:I

    const/4 v8, 0x2

    if-eq v7, v8, :cond_33

    sget v7, Lo/n0;->j:I

    const/4 v8, 0x3

    if-eq v7, v8, :cond_33

    sget v7, Lo/n0;->j:I

    if-eq v7, v4, :cond_33

    sget v7, Lo/n0;->j:I

    const/4 v8, 0x7

    if-ne v7, v8, :cond_35

    :cond_33
    const/4 v7, 0x1

    goto :goto_36

    :cond_35
    move v7, v6

    :goto_36
    sget-object v8, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v9, "engine"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_45

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    :cond_45
    const-string v9, "matches_started"

    invoke-virtual {v8, v9, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    const-string v10, "matches_completed"

    invoke-virtual {v8, v10, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v8

    move v11, v6

    :goto_54
    if-ge v11, v8, :cond_356

    invoke-virtual {v2, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    const-string v13, "id"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v13

    const-string v14, "running"

    invoke-virtual {v12, v14, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v14

    if-eqz v7, :cond_6e

    if-ne v3, v13, :cond_6e

    if-nez v14, :cond_6e

    const/4 v15, 0x1

    goto :goto_6f

    :cond_6e
    move v15, v6

    :goto_6f
    if-nez v14, :cond_77

    if-eqz v15, :cond_74

    goto :goto_77

    :cond_74
    move/from16 v16, v6

    goto :goto_79

    :cond_77
    :goto_77
    const/16 v16, 0x1

    :goto_79
    const-string v4, "IDLE"

    const-string v1, "status"

    const-string v6, "STARTING"

    if-eqz v15, :cond_88

    move-object/from16 v18, v2

    move-object v2, v6

    :goto_84
    move/from16 v17, v8

    const/4 v8, 0x0

    goto :goto_91

    :cond_88
    invoke-virtual {v12, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v18, v2

    move-object/from16 v2, v17

    goto :goto_84

    :goto_91
    invoke-virtual {v12, v9, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v19

    invoke-virtual {v12, v10, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v20

    move-object/from16 v21, v9

    const-string v9, "groups_created"

    invoke-virtual {v12, v9, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    const-string v8, "Team "

    move-object/from16 v22, v10

    const-string v10, "name"

    if-eqz v14, :cond_d8

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v12, v10, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v10, "region"

    invoke-virtual {v12, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " ("

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ") \u00b7 "

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_f7

    :cond_d8
    if-eqz v15, :cond_f7

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v12, v10, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " \u00b7 Preparing..."

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_f7
    :goto_f7
    iget-object v8, v0, Lstudio/guild/preview/MainActivity;->p:Ljava/util/LinkedHashMap;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    const/16 v10, 0x91

    const/16 v14, 0x8

    if-eqz v8, :cond_18c

    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v8}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v15

    invoke-static {v15, v2}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_18c

    invoke-virtual {v8, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    if-eqz v2, :cond_17d

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v15

    sparse-switch v15, :sswitch_data_360

    goto :goto_17d

    :sswitch_123
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_145

    goto :goto_17d

    :sswitch_12a
    const-string v6, "IN_MATCH"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_172

    goto :goto_17d

    :sswitch_133
    const-string v6, "SEARCHING"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17d

    goto :goto_172

    :sswitch_13c
    const-string v6, "CONNECTING"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_145

    goto :goto_17d

    :cond_145
    const/16 v2, 0xd2

    const/16 v6, 0x32

    invoke-static {v2, v10, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    goto :goto_180

    :sswitch_14e
    const-string v6, "STOPPED"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_157

    goto :goto_17d

    :cond_157
    const/16 v2, 0xb9

    const/16 v6, 0x55

    invoke-static {v2, v6, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    goto :goto_180

    :sswitch_160
    const-string v6, "IN_TEAM"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_172

    goto :goto_17d

    :sswitch_169
    const-string v6, "ONLINE"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_172

    goto :goto_17d

    :cond_172
    :goto_172
    const/16 v2, 0x6e

    const/16 v6, 0x2d

    const/16 v15, 0xa5

    invoke-static {v6, v15, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    goto :goto_180

    :cond_17d
    :goto_17d
    const v2, -0xaebda2

    :goto_180
    invoke-virtual {v0, v2, v14}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget v2, v0, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_18c
    iget-object v2, v0, Lstudio/guild/preview/MainActivity;->q:Ljava/util/LinkedHashMap;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    if-eqz v2, :cond_1b5

    sget-object v6, Lo/a;->a:Lo/a;

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v6, v8, v9}, [Ljava/lang/Object;

    move-result-object v6

    const-string v8, "team_stats_line"

    invoke-static {v8, v6}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1b5
    const-string v2, "members"

    invoke-virtual {v12, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-nez v2, :cond_1c2

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    :cond_1c2
    iget-object v6, v0, Lstudio/guild/preview/MainActivity;->r:Ljava/util/LinkedHashMap;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    if-eqz v6, :cond_21d

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v8, 0x0

    :goto_1d5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_21d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    const/4 v15, 0x1

    add-int/lit8 v19, v8, 0x1

    if-ltz v8, :cond_215

    check-cast v9, Landroid/widget/TextView;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-ge v8, v15, :cond_20e

    invoke-virtual {v2, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    sget-object v15, Lo/a;->a:Lo/a;

    invoke-virtual {v8, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v10, "matches"

    const/4 v14, 0x0

    invoke-virtual {v8, v10, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v15, v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v10, "team_acc_status"

    invoke-static {v10, v8}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_20e
    move/from16 v8, v19

    const/16 v10, 0x91

    const/16 v14, 0x8

    goto :goto_1d5

    :cond_215
    new-instance v1, Ljava/lang/ArithmeticException;

    const-string v2, "Index overflow has happened."

    invoke-direct {v1, v2}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_21d
    const-string v1, "incomplete"

    const/4 v4, 0x0

    invoke-virtual {v12, v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_230

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v4, 0x4

    if-ge v1, v4, :cond_22e

    goto :goto_231

    :cond_22e
    const/4 v1, 0x0

    goto :goto_232

    :cond_230
    const/4 v4, 0x4

    :goto_231
    const/4 v1, 0x1

    :goto_232
    const-string v6, "guild_id"

    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lstudio/guild/preview/MainActivity;->X(Ljava/lang/String;)Lo/j4;

    move-result-object v6

    iget-object v8, v6, Lo/j4;->a:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    iget-object v6, v6, Lo/j4;->b:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v9, v0, Lstudio/guild/preview/MainActivity;->s:Ljava/util/LinkedHashMap;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/widget/Button;

    if-eqz v9, :cond_331

    if-eqz v16, :cond_260

    const/16 v10, 0x8

    invoke-virtual {v9, v10}, Landroid/view/View;->setVisibility(I)V

    :goto_25d
    const/4 v8, 0x0

    goto/16 :goto_334

    :cond_260
    const/16 v10, 0x8

    const/16 v12, 0xc8

    const/16 v14, 0x82

    const/16 v15, 0xff

    const/16 v4, 0xc

    if-eqz v8, :cond_29f

    const/4 v8, 0x0

    invoke-virtual {v9, v8}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v9, v8}, Landroid/view/View;->setEnabled(Z)V

    const v1, 0x3ed70a3d    # 0.42f

    invoke-virtual {v9, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0x91

    invoke-static {v15, v14, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget v1, v0, Lstudio/guild/preview/MainActivity;->b:I

    invoke-virtual {v0, v1, v4}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const/16 v2, 0x4b

    const/16 v6, 0x5f

    invoke-static {v12, v2, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v9, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_25d

    :cond_29f
    if-eqz v1, :cond_2ec

    const/4 v1, 0x0

    invoke-virtual {v9, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v9, v1}, Landroid/view/View;->setEnabled(Z)V

    const v1, 0x3ee66666    # 0.45f

    invoke-virtual {v9, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "Incomplete ("

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/4)"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0x7d

    invoke-static {v15, v12, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget v1, v0, Lstudio/guild/preview/MainActivity;->b:I

    invoke-virtual {v0, v1, v4}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const/16 v2, 0xb4

    const/16 v6, 0x46

    invoke-static {v2, v14, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v9, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_25d

    :cond_2ec
    const/4 v8, 0x0

    invoke-virtual {v9, v8}, Landroid/view/View;->setVisibility(I)V

    if-lez v5, :cond_2f4

    if-ne v5, v13, :cond_2f8

    :cond_2f4
    if-eqz v7, :cond_2fb

    if-eq v3, v13, :cond_2fb

    :cond_2f8
    const/4 v1, 0x1

    :goto_2f9
    const/4 v2, 0x1

    goto :goto_2fd

    :cond_2fb
    move v1, v8

    goto :goto_2f9

    :goto_2fd
    xor-int/lit8 v6, v1, 0x1

    invoke-virtual {v9, v6}, Landroid/view/View;->setEnabled(Z)V

    if-eqz v1, :cond_308

    const v2, 0x3eb33333    # 0.35f

    goto :goto_30a

    :cond_308
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_30a
    invoke-virtual {v9, v2}, Landroid/view/View;->setAlpha(F)V

    iget v2, v0, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, v4}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v1, :cond_326

    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "team_locked_btn"

    const-string v2, "Locked (1 Team Active)"

    :goto_321
    invoke-static {v1, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_32d

    :cond_326
    sget-object v1, Lo/a;->a:Lo/a;

    const-string v1, "btn_play"

    const-string v2, "Play"

    goto :goto_321

    :goto_32d
    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_334

    :cond_331
    const/4 v8, 0x0

    const/16 v10, 0x8

    :goto_334
    iget-object v1, v0, Lstudio/guild/preview/MainActivity;->t:Ljava/util/LinkedHashMap;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    if-eqz v1, :cond_348

    if-eqz v16, :cond_345

    move v10, v8

    :cond_345
    invoke-virtual {v1, v10}, Landroid/view/View;->setVisibility(I)V

    :cond_348
    const/4 v1, 0x1

    add-int/2addr v11, v1

    move v6, v8

    move/from16 v8, v17

    move-object/from16 v2, v18

    move-object/from16 v9, v21

    move-object/from16 v10, v22

    const/4 v4, 0x4

    goto/16 :goto_54

    :cond_356
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->v0()V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->m1()V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w0()V

    return-void

    :sswitch_data_360
    .sparse-switch
        -0x74c255ad -> :sswitch_169
        -0x5fdd26c9 -> :sswitch_160
        -0x4584e253 -> :sswitch_14e
        -0x11519548 -> :sswitch_13c
        0x1015811a -> :sswitch_133
        0x63d41e0b -> :sswitch_12a
        0x7d22d040 -> :sswitch_123
    .end sparse-switch
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .registers 6

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 p2, 0x7d3

    if-ne p1, p2, :cond_1b

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iget-wide v0, p0, Lstudio/guild/preview/MainActivity;->b0:J

    sub-long/2addr p1, v0

    iget-object p3, p0, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v0, Lo/z;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, p2, v1}, Lo/z;-><init>(Ljava/lang/Object;JI)V

    const-wide/16 p1, 0xfa

    invoke-virtual {p3, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1b
    return-void
.end method

.method public final onBackPressed()V
    .registers 2

    iget-boolean v0, p0, Lstudio/guild/preview/MainActivity;->l:Z

    if-eqz v0, :cond_12

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "Team"

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->B0()V

    goto :goto_15

    :cond_12
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :goto_15
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 20

    move-object/from16 v6, p0

    const/16 v7, 0xa

    const/4 v0, 0x1

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getApplicationContext(...)"

    invoke-static {v2, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v1}, Lstudio/guild/preview/SecureRuntime;->checkIntegrity(Landroid/content/Context;)Z

    sget-object v1, Lo/a;->a:Lo/a;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v2, v3}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Lo/a;->a(Landroid/content/Context;)Ljava/lang/String;

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    iget v3, v6, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v1, v3}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    iget v3, v6, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v1, v3}, Landroid/view/Window;->setNavigationBarColor(I)V

    iget-boolean v1, v6, Lstudio/guild/preview/MainActivity;->k0:Z

    const/4 v3, 0x0

    if-eqz v1, :cond_38

    goto :goto_6c

    :cond_38
    iput-boolean v0, v6, Lstudio/guild/preview/MainActivity;->k0:Z

    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    const-string v4, "https://ipwho.is/"

    const-string v5, "https://ipapi.co/country/"

    const-string v8, "https://api.country.is/"

    filled-new-array {v4, v5, v8}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lo/m;->t([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_51
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    new-instance v8, Ljava/lang/Thread;

    new-instance v9, Lo/q1;

    const/4 v10, 0x3

    invoke-direct {v9, v5, v1, v6, v10}, Lo/q1;-><init>(Ljava/lang/Object;Ljava/io/Serializable;Lstudio/guild/preview/MainActivity;I)V

    invoke-direct {v8, v9}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v8}, Ljava/lang/Thread;->start()V

    goto :goto_51

    :cond_6c
    :goto_6c
    sget-object v1, Lo/n0;->a:Lo/n0;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v2, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v4, Lo/y;

    const/4 v5, 0x0

    invoke-direct {v4, v1, v3, v5}, Lo/y;-><init>(Landroid/content/Context;ZLkotlin/jvm/functions/Function1;)V

    sget-object v1, Lo/n0;->c:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v1, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    if-eqz p1, :cond_bc

    invoke-static {}, Lo/n0;->d()Z

    move-result v1

    if-eqz v1, :cond_bc

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->e0()Z

    move-result v1

    if-eqz v1, :cond_bc

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v1

    if-eqz v1, :cond_bc

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->B0()V

    iget-object v1, v6, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    iget-object v2, v6, Lstudio/guild/preview/MainActivity;->v0:Lo/j;

    const-wide/16 v3, 0x3e8

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-boolean v1, v6, Lstudio/guild/preview/MainActivity;->c0:Z

    if-eqz v1, :cond_aa

    goto/16 :goto_2da

    :cond_aa
    iput-boolean v0, v6, Lstudio/guild/preview/MainActivity;->c0:Z

    iget-object v0, v6, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v1, Lo/r1;

    const/16 v2, 0xd

    invoke-direct {v1, v6, v2}, Lo/r1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_2da

    :cond_bc
    if-nez p1, :cond_d4

    sget-boolean v1, Lstudio/guild/preview/BotForegroundService;->j:Z

    sget-boolean v1, Lstudio/guild/preview/BotForegroundService;->j:Z

    if-nez v1, :cond_d4

    sget v1, Lo/n0;->i:I

    if-gtz v1, :cond_d4

    sput-boolean v3, Lstudio/guild/preview/MainActivity;->z0:Z

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v2, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v1}, Lstudio/guild/preview/SecureSessionStore;->clearSessionKey(Landroid/content/Context;)V

    :cond_d4
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->y0()V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v4, 0x1c

    invoke-virtual {v6, v1, v4}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v9, 0x33ffbb85

    const v10, 0x1a67497c

    const v11, 0x151120

    filled-new-array {v9, v10, v11}, [I

    move-result-object v9

    invoke-direct {v5, v8, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v5, v0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v1, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Landroid/view/View;->setAlpha(F)V

    const v8, 0x3f19999a    # 0.6f

    invoke-virtual {v1, v8}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v1, v8}, Landroid/view/View;->setScaleY(F)V

    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "crest"

    const-string v12, "drawable"

    invoke-virtual {v9, v11, v12, v10}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {v8, v5}, Landroid/view/View;->setAlpha(F)V

    const/high16 v9, 0x3f000000    # 0.5f

    invoke-virtual {v8, v9}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setScaleY(F)V

    const/high16 v9, -0x3ec00000    # -12.0f

    invoke-virtual {v8, v9}, Landroid/view/View;->setRotation(F)V

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v10, 0x5c

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-direct {v9, v11, v10, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v8, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v9

    const/16 v10, 0x88

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v6, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    invoke-virtual {v9, v1, v11, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v9

    const/16 v10, 0x14

    invoke-virtual {v6, v9, v10}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    iget v9, v6, Lstudio/guild/preview/MainActivity;->d:I

    const-string v10, ""

    const/16 v11, 0x1e

    invoke-virtual {v6, v10, v11, v9, v0}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setGravity(I)V

    const v10, 0x3d23d70a    # 0.04f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setLetterSpacing(F)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v10

    invoke-virtual {v10, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v10

    const/4 v11, 0x6

    invoke-virtual {v6, v10, v11}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    sget-object v10, Lo/a;->a:Lo/a;

    const-string v10, "splash_tagline"

    const-string v12, "SECURE RUNTIME  \u00b7  ROSTER  \u00b7  ENGINE"

    invoke-static {v10, v12}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iget v12, v6, Lstudio/guild/preview/MainActivity;->c:I

    const/16 v13, 0xb

    invoke-virtual {v6, v10, v13, v12, v0}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setGravity(I)V

    const v13, 0x3e0f5c29    # 0.14f

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setLetterSpacing(F)V

    invoke-virtual {v10, v5}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v6, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v10, v13}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v13

    invoke-virtual {v13, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v13

    invoke-virtual {v6, v13, v4}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iget v13, v6, Lstudio/guild/preview/MainActivity;->b:I

    const/16 v14, 0x63

    invoke-virtual {v6, v13, v14}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v4, v13}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setAlpha(F)V

    new-instance v13, Landroid/view/View;

    invoke-direct {v13, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v15, Landroid/graphics/drawable/GradientDrawable;

    sget-object v0, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v5, -0x71a15e

    filled-new-array {v5, v12}, [I

    move-result-object v5

    invoke-direct {v15, v0, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v14}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v15, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v13, v15}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v0, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v13, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v5, 0xc8

    invoke-virtual {v6, v5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v6, v11}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v11

    invoke-virtual {v0, v4, v5, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v6, v0, v7}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v0, "splash_loading"

    const-string v5, "Loading secure Python runtime..."

    invoke-static {v0, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget v5, v6, Lstudio/guild/preview/MainActivity;->e:I

    const/16 v11, 0xc

    invoke-virtual {v6, v0, v11, v5, v3}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v0, 0x0

    invoke-virtual {v11, v0}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x226

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    invoke-virtual {v8}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->rotation(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x28a

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/OvershootInterpolator;

    const v2, 0x3f99999a    # 1.2f

    invoke-direct {v1, v2}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    invoke-static/range {p0 .. p0}, Lstudio/guild/preview/SecureRuntime;->appTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    iget-object v8, v6, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    const/4 v2, 0x1

    if-gt v2, v1, :cond_297

    move v3, v2

    :goto_282
    new-instance v5, Lo/l0;

    invoke-direct {v5, v9, v0, v3}, Lo/l0;-><init>(Landroid/widget/TextView;Ljava/lang/String;I)V

    int-to-long v14, v3

    const-wide/16 v16, 0x37

    mul-long v14, v14, v16

    const-wide/16 v16, 0xb4

    add-long v14, v14, v16

    invoke-virtual {v8, v5, v14, v15}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    if-eq v3, v1, :cond_297

    add-int/2addr v3, v2

    goto :goto_282

    :cond_297
    new-instance v9, Lo/n3;

    move-object v0, v9

    move-object v1, v10

    move-object v2, v4

    move-object v3, v11

    move-object/from16 v4, p0

    move-object v5, v13

    invoke-direct/range {v0 .. v5}, Lo/n3;-><init>(Landroid/widget/TextView;Landroid/widget/FrameLayout;Landroid/widget/TextView;Lstudio/guild/preview/MainActivity;Landroid/view/View;)V

    const-wide/16 v0, 0x26c

    invoke-virtual {v8, v9, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    new-instance v0, Lo/j0;

    invoke-direct {v0, v11, v6, v7}, Lo/j0;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    const-wide/16 v1, 0x546

    invoke-virtual {v8, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    new-instance v0, Lo/m4;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lo/m4;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, Lo/f3;

    invoke-direct {v2, v0, v1, v6}, Lo/f3;-><init>(Lo/m4;Lo/m4;Lstudio/guild/preview/MainActivity;)V

    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lo/j0;

    const/4 v5, 0x4

    invoke-direct {v4, v6, v2, v5}, Lo/j0;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-direct {v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    new-instance v2, Lo/q1;

    const/4 v3, 0x2

    invoke-direct {v2, v1, v0, v6, v3}, Lo/q1;-><init>(Ljava/lang/Object;Ljava/io/Serializable;Lstudio/guild/preview/MainActivity;I)V

    const-wide/16 v0, 0x690

    invoke-virtual {v8, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_2da
    return-void
.end method

.method public final onDestroy()V
    .registers 3

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->d0:Landroid/app/AlertDialog;

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->g0:Landroid/app/AlertDialog;

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->h0:Landroid/app/AlertDialog;

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->f0:Landroid/app/AlertDialog;

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->s0:Landroid/app/AlertDialog;

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->n0:Landroid/app/AlertDialog;

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->p0:Landroid/app/AlertDialog;

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    iput-object v1, p0, Lstudio/guild/preview/MainActivity;->d0:Landroid/app/AlertDialog;

    iput-object v1, p0, Lstudio/guild/preview/MainActivity;->g0:Landroid/app/AlertDialog;

    iput-object v1, p0, Lstudio/guild/preview/MainActivity;->h0:Landroid/app/AlertDialog;

    iput-object v1, p0, Lstudio/guild/preview/MainActivity;->f0:Landroid/app/AlertDialog;

    iput-object v1, p0, Lstudio/guild/preview/MainActivity;->s0:Landroid/app/AlertDialog;

    iput-object v1, p0, Lstudio/guild/preview/MainActivity;->n0:Landroid/app/AlertDialog;

    iput-object v1, p0, Lstudio/guild/preview/MainActivity;->p0:Landroid/app/AlertDialog;

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public final onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 6

    const-string v0, "permissions"

    invoke-static {v0, p2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "grantResults"

    invoke-static {v0, p3}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x7d1

    if-ne p1, p2, :cond_51

    iget-boolean p1, p0, Lstudio/guild/preview/MainActivity;->a0:Z

    const/4 p2, 0x0

    iput-boolean p2, p0, Lstudio/guild/preview/MainActivity;->a0:Z

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->R()Z

    move-result p2

    iget-object p3, p0, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    if-eqz p1, :cond_33

    if-eqz p2, :cond_33

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->W()Z

    move-result p1

    if-nez p1, :cond_33

    new-instance p1, Lo/r1;

    const/16 p2, 0xa

    invoke-direct {p1, p0, p2}, Lo/r1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    const-wide/16 v0, 0x15e

    invoke-virtual {p3, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_51

    :cond_33
    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result p1

    if-eqz p1, :cond_51

    iget-object p1, p0, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    const-string p2, "Settings"

    invoke-static {p1, p2}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_51

    iget-boolean p1, p0, Lstudio/guild/preview/MainActivity;->l:Z

    if-nez p1, :cond_51

    new-instance p1, Lo/r1;

    const/16 p2, 0xb

    invoke-direct {p1, p0, p2}, Lo/r1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {p3, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_51
    :goto_51
    return-void
.end method

.method public final onResume()V
    .registers 5

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-boolean v0, p0, Lstudio/guild/preview/MainActivity;->c0:Z

    if-eqz v0, :cond_19

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->E0:Z

    if-nez v0, :cond_19

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v1, Lo/r1;

    const/16 v2, 0xe

    invoke-direct {v1, p0, v2}, Lo/r1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    const-wide/16 v2, 0x1c2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_19
    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v0

    if-eqz v0, :cond_47

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->k:Ljava/lang/String;

    const-string v1, "Settings"

    invoke-static {v0, v1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_47

    iget-boolean v0, p0, Lstudio/guild/preview/MainActivity;->l:Z

    if-nez v0, :cond_47

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->g0:Landroid/app/AlertDialog;

    const/4 v1, 0x1

    if-eqz v0, :cond_39

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-ne v0, v1, :cond_39

    goto :goto_47

    :cond_39
    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->h0:Landroid/app/AlertDialog;

    if-eqz v0, :cond_44

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-ne v0, v1, :cond_44

    goto :goto_47

    :cond_44
    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->B0()V

    :cond_47
    :goto_47
    return-void
.end method

.method public final p(II)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method public final p0()V
    .registers 8

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->p:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->q:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->r:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->s:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->t:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->u:Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->w:Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->x:Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->y:Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->z:Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->A:Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->B:Landroid/widget/Button;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->C:Landroid/widget/Button;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->E:Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->F:Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->G:Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->H:Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->I:Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->J:Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->K:Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->L:Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->M:Landroid/widget/LinearLayout;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->N:Landroid/widget/LinearLayout;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->O:Landroid/widget/ProgressBar;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->R:Landroid/widget/Button;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->T:Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->P:Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->Q:Landroid/widget/TextView;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lstudio/guild/preview/MainActivity;->v:Z

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->y0()V

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x1

    const/4 v6, 0x0

    invoke-direct {v3, v5, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lstudio/guild/preview/MainActivity;->j:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0x12

    invoke-virtual {p0, v2, v3}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    return-void
.end method

.method public final p1()V
    .registers 8

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->G:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v1, p0, Lstudio/guild/preview/MainActivity;->H:Landroid/widget/TextView;

    sget-object v2, Lo/n0;->a:Lo/n0;

    sget-object v2, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v3, "engine"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_18

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :cond_18
    sget-object v3, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v4, "live_summary"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_27

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    :cond_27
    const-string v4, "uptime"

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    const-string v4, "uptime_sec"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    const-string v4, "match_complete"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {}, Lstudio/guild/preview/MainActivity;->z()I

    move-result v4

    if-gtz v4, :cond_6c

    sget v5, Lo/n0;->j:I

    const/4 v6, 0x7

    if-eq v5, v6, :cond_6c

    sget v5, Lo/n0;->j:I

    const/16 v6, 0x9

    if-eq v5, v6, :cond_6c

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v5

    const-string v6, "mc_timer_tid"

    invoke-interface {v5, v6}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6c

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v6}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v6, "mc_timer_start_ms"

    invoke-interface {v5, v6}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_6c
    if-lez v3, :cond_a2

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v2, 0x9a

    const/16 v3, 0x34

    const/16 v4, 0xe3

    invoke-static {v3, v4, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz v1, :cond_91

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "dash_mc_done_sub"

    const-string v2, "\u2713 Match completed"

    invoke-static {v0, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_91
    if-eqz v1, :cond_127

    const/16 v0, 0xb9

    const/16 v2, 0x78

    const/16 v3, 0xf0

    invoke-static {v2, v3, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_127

    :cond_a2
    const/16 v3, 0x8c

    const/16 v5, 0xff

    if-lez v4, :cond_103

    invoke-virtual {p0, v4, v2}, Lstudio/guild/preview/MainActivity;->u0(II)I

    move-result v2

    invoke-static {v2}, Lstudio/guild/preview/MainActivity;->E(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-lez v2, :cond_dd

    const/16 v2, 0xd4

    const/16 v3, 0xa8

    invoke-static {v2, v3, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz v1, :cond_cf

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "dash_mc_wait_sub"

    const-string v2, "\u23f3 0 done \u00b7 Min 09:00"

    invoke-static {v0, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_cf
    if-eqz v1, :cond_127

    const/16 v0, 0xc8

    const/16 v2, 0x7d

    invoke-static {v5, v0, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_127

    :cond_dd
    const/16 v2, 0xc6

    const/16 v4, 0x5f

    invoke-static {v5, v2, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz v1, :cond_f7

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "dash_mc_ready_soon_sub"

    const-string v2, "\u23f3 0 done \u00b7 Finishing..."

    invoke-static {v0, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_f7
    if-eqz v1, :cond_127

    const/16 v0, 0xd7

    invoke-static {v5, v0, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_127

    :cond_103
    const-string v2, "0"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v2, 0xbe

    invoke-static {v2, v3, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz v1, :cond_120

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "dash_mc_min_sub"

    const-string v2, "\u23f3 Min 09:00 wait"

    invoke-static {v0, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_120
    if-eqz v1, :cond_127

    iget v0, p0, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_127
    :goto_127
    return-void
.end method

.method public final q(Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V
    .registers 8

    sget-object v0, Lo/n0;->a:Lo/n0;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getApplicationContext(...)"

    invoke-static {v2, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v2, Lo/n1;

    const/4 v3, 0x1

    invoke-direct {v2, p0, p3, v3}, Lo/n1;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/Object;I)V

    invoke-virtual {v0, v1, p1, p2, v2}, Lo/n0;->a(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final q0()Ljava/lang/String;
    .registers 8

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "preferred_server"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v3, "toUpperCase(...)"

    if-eqz v0, :cond_25

    invoke-static {v0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_25

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_26

    :cond_25
    move-object v0, v1

    :goto_26
    if-nez v0, :cond_29

    move-object v0, v2

    :cond_29
    iget-object v4, p0, Lstudio/guild/preview/MainActivity;->j0:Ljava/util/List;

    if-eqz v4, :cond_34

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_34

    goto :goto_4d

    :cond_34
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_38
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lo/j4;

    iget-object v6, v6, Lo/j4;->a:Ljava/lang/Object;

    invoke-static {v6, v0}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_38

    return-object v0

    :cond_4d
    :goto_4d
    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v5, "detected_server"

    invoke-interface {v0, v5, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6d

    invoke-static {v0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6d

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_6e

    :cond_6d
    move-object v0, v1

    :goto_6e
    if-nez v0, :cond_71

    move-object v0, v2

    :cond_71
    if-eqz v4, :cond_7a

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_7a

    goto :goto_93

    :cond_7a
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_7e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_93

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lo/j4;

    iget-object v6, v6, Lo/j4;->a:Ljava/lang/Object;

    invoke-static {v6, v0}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7e

    return-object v0

    :cond_93
    :goto_93
    invoke-static {}, Lstudio/guild/preview/MainActivity;->c()Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_b4

    const-string v5, "region"

    invoke-virtual {v0, v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b4

    invoke-static {v0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b4

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_b4
    if-nez v1, :cond_b7

    goto :goto_b8

    :cond_b7
    move-object v2, v1

    :goto_b8
    if-eqz v4, :cond_c1

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c1

    goto :goto_da

    :cond_c1
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_da

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo/j4;

    iget-object v1, v1, Lo/j4;->a:Ljava/lang/Object;

    invoke-static {v1, v2}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c5

    return-object v2

    :cond_da
    :goto_da
    const-string v0, "IND"

    return-object v0
.end method

.method public final q1(Lkotlin/jvm/functions/Function0;)V
    .registers 5

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->G()V

    return-void

    :cond_a
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lo/w2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Lo/w2;-><init>(Lstudio/guild/preview/MainActivity;Lkotlin/jvm/functions/Function0;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final r()Landroid/widget/LinearLayout;
    .registers 4

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v0

    const v1, -0x7d9858

    const/16 v2, 0x14

    invoke-virtual {p0, v1, v2}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setElevation(F)V

    const/16 v1, 0x10

    invoke-virtual {p0, v0, v1}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->J()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0xc

    invoke-virtual {p0, v1, v2}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    return-object v0
.end method

.method public final r0(Ljava/lang/String;FIIILkotlin/jvm/functions/Function0;)Landroid/widget/Button;
    .registers 10

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setAllCaps(Z)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p2, 0x2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 p2, 0x11

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    const/16 p2, 0xa

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {p0, p5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p2

    invoke-virtual {p0, p5}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p5

    invoke-virtual {v0, v1, v2, p2, p5}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {p0, p4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/view/View;->setMinimumHeight(I)V

    const/4 p2, -0x1

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p2, 0x4

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p2

    int-to-float p2, p2

    const/16 p4, 0xff

    const/16 p5, 0xaf

    const/16 v1, 0xf5

    invoke-static {p5, p1, v1, p4}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    const/4 p4, 0x0

    invoke-virtual {v0, p2, p4, p4, p1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    new-instance p1, Lo/h1;

    const/4 p2, 0x5

    invoke-direct {p1, p6, p2}, Lo/h1;-><init>(Lkotlin/jvm/functions/Function0;I)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {p0, v0, p3}, Lstudio/guild/preview/MainActivity;->j(Lstudio/guild/preview/MainActivity;Landroid/view/View;I)V

    new-instance p1, Lo/s0;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lo/s0;-><init>(I)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object v0
.end method

.method public final s(Lorg/json/JSONObject;)V
    .registers 24

    move-object/from16 v10, p0

    move-object/from16 v0, p1

    const/4 v11, 0x0

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_1f4

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_13

    goto/16 :goto_1f4

    :cond_13
    const-string v1, "invalid"

    invoke-virtual {v0, v1, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_25

    const-string v0, "Guild ID can only be changed when marked invalid"

    invoke-static {v10, v0, v11}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_25
    const-string v1, "guild_id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v1, "name"

    const-string v2, "Guild"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v1, "region"

    const-string v2, "IND"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v13

    const/16 v0, 0xff

    const/16 v1, 0x38

    const/16 v2, 0xd9

    invoke-static {v1, v2, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    const/16 v1, 0x16

    invoke-virtual {v10, v0, v1}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v0, 0x14

    invoke-virtual {v10, v13, v0}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    const/16 v9, 0xa

    invoke-virtual {v10, v9}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v13, v0}, Landroid/view/View;->setElevation(F)V

    invoke-static {v13}, Lstudio/guild/preview/MainActivity;->i(Landroid/view/View;)V

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "guild_change_kicker"

    const-string v1, "CHANGE INVALID GUILD ID"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x1

    const/16 v3, 0xc

    iget v4, v10, Lstudio/guild/preview/MainActivity;->c:I

    move-object/from16 v0, p0

    move-object v1, v13

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    invoke-static {v7}, Lo/a1;->d(Ljava/lang/Object;)V

    const/16 v3, 0x14

    iget v4, v10, Lstudio/guild/preview/MainActivity;->d:I

    move-object v2, v7

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const-string v0, "guild_change_old"

    filled-new-array {v6, v8}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    const/16 v3, 0xd

    iget v4, v10, Lstudio/guild/preview/MainActivity;->e:I

    move-object/from16 v0, p0

    move-object v1, v13

    invoke-virtual/range {v0 .. v5}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    invoke-virtual {v10, v13, v9}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v0, "guild_new_uid_hint"

    const-string v1, "New Valid Guild UID (numbers only)"

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v13, v0}, Lstudio/guild/preview/MainActivity;->f0(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    const-string v0, "guild_change_note"

    const-string v1, "Your existing team accounts stay safe. Save the new Guild ID, then tap Re-join Team to re-send requests."

    invoke-static {v0, v1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v14, 0xc

    iget v15, v10, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v10, v0, v14, v15, v11}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v13, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v13, v14}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v8, Lo/p4;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, v8, Lo/p4;->a:Ljava/lang/Object;

    new-instance v7, Lo/p4;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    new-instance v5, Lo/p4;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    new-instance v4, Lo/p4;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v10}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v0, "guild_save_new_id"

    const-string v1, "Save New Guild ID"

    const/high16 v12, 0x41700000    # 15.0f

    invoke-static {v0, v1, v2, v11, v12}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    iget v1, v10, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v10, v14}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v11

    invoke-virtual {v2, v11}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v11, Lo/e1;

    move-object v14, v0

    move-object v0, v11

    move/from16 v16, v1

    move-object/from16 v1, p0

    move-object/from16 v17, v2

    move-object v2, v7

    move-object/from16 v18, v4

    move-object v4, v6

    move-object v6, v5

    move-object/from16 v5, v17

    move-object/from16 v19, v6

    move-object v6, v8

    move-object/from16 v20, v7

    move-object/from16 v7, v19

    move-object/from16 v21, v8

    move-object/from16 v8, v18

    invoke-direct/range {v0 .. v9}, Lo/e1;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;Landroid/widget/EditText;Ljava/lang/String;Landroid/widget/Button;Lo/p4;Lo/p4;Lo/p4;Landroid/widget/TextView;)V

    move-object/from16 v0, v17

    invoke-virtual {v0, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object/from16 v1, v19

    iput-object v0, v1, Lo/p4;->a:Ljava/lang/Object;

    new-instance v2, Lo/s0;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Lo/s0;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v0, v1, Lo/p4;->a:Ljava/lang/Object;

    const/4 v1, 0x0

    if-eqz v0, :cond_1ee

    check-cast v0, Landroid/widget/Button;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x2e

    invoke-virtual {v10, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, v10}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v2, "guild_rejoin_resend_btn"

    const-string v3, "Re-join Team \u00b7 Re-send Request"

    const/4 v5, 0x0

    invoke-static {v2, v3, v0, v5, v12}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    iget v2, v10, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v2, 0x9a

    const/16 v3, 0x34

    const/16 v5, 0xe3

    invoke-static {v3, v5, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    const/16 v3, 0xc

    invoke-virtual {v10, v2, v3}, Lstudio/guild/preview/MainActivity;->N0(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    new-instance v3, Lo/f1;

    move-object/from16 v6, v20

    move-object/from16 v5, v21

    invoke-direct {v3, v5, v10, v6}, Lo/f1;-><init>(Lo/p4;Lstudio/guild/preview/MainActivity;Lo/p4;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object/from16 v3, v18

    iput-object v0, v3, Lo/p4;->a:Ljava/lang/Object;

    new-instance v5, Lo/s0;

    const/4 v7, 0x1

    invoke-direct {v5, v7}, Lo/s0;-><init>(I)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v0, v3, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_1e8

    check-cast v0, Landroid/widget/Button;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x30

    invoke-virtual {v10, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-direct {v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v13, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v10, v13, v2}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, v10}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v1, "btn_close"

    const-string v2, "Close"

    const/high16 v3, 0x41600000    # 14.0f

    const/4 v5, 0x0

    invoke-static {v1, v2, v0, v5, v3}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setTextColor(I)V

    move/from16 v2, v16

    const/16 v1, 0xc

    invoke-virtual {v10, v2, v1}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v10, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const v2, -0xaebda2

    invoke-virtual {v1, v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Lo/g1;

    invoke-direct {v1, v10, v6, v5}, Lo/g1;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x2a

    invoke-virtual {v10, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    invoke-virtual {v10, v13, v0}, Lstudio/guild/preview/MainActivity;->Y0(Landroid/widget/LinearLayout;Z)Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, v6, Lo/p4;->a:Ljava/lang/Object;

    return-void

    :cond_1e8
    const-string v0, "rejoinBtn"

    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_1ee
    const-string v0, "saveIdBtn"

    invoke-static {v0}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_1f4
    :goto_1f4
    return-void
.end method

.method public final s0()V
    .registers 3

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const-string v1, "getDecorView(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->i(Landroid/view/View;)V

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lstudio/guild/preview/MainActivity;->l:Z

    if-nez v0, :cond_1e

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->B0()V

    goto :goto_51

    :cond_1e
    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v0

    if-nez v0, :cond_51

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->i0:Landroid/widget/EditText;

    if-eqz v0, :cond_51

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_51

    iget-object v0, p0, Lstudio/guild/preview/MainActivity;->i0:Landroid/widget/EditText;

    if-eqz v0, :cond_3f

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-eqz v0, :cond_3f

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_41

    :cond_3f
    const-string v0, ""

    :cond_41
    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->G()V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_51

    iget-object v1, p0, Lstudio/guild/preview/MainActivity;->i0:Landroid/widget/EditText;

    if-eqz v1, :cond_51

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_51
    :goto_51
    return-void
.end method

.method public final t(Z)V
    .registers 12

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_1f8

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_10

    goto/16 :goto_1f8

    :cond_10
    iget-object v2, p0, Lstudio/guild/preview/MainActivity;->s0:Landroid/app/AlertDialog;

    if-eqz v2, :cond_1b

    invoke-virtual {v2}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-ne v2, v1, :cond_1b

    goto :goto_25

    :cond_1b
    iget-object v2, p0, Lstudio/guild/preview/MainActivity;->d0:Landroid/app/AlertDialog;

    if-eqz v2, :cond_26

    invoke-virtual {v2}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-ne v2, v1, :cond_26

    :goto_25
    return-void

    :cond_26
    iget-object v2, p0, Lstudio/guild/preview/MainActivity;->g0:Landroid/app/AlertDialog;

    if-eqz v2, :cond_31

    invoke-virtual {v2}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-ne v2, v1, :cond_31

    goto :goto_3b

    :cond_31
    iget-object v2, p0, Lstudio/guild/preview/MainActivity;->h0:Landroid/app/AlertDialog;

    if-eqz v2, :cond_3c

    invoke-virtual {v2}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-ne v2, v1, :cond_3c

    :goto_3b
    return-void

    :cond_3c
    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->W()Z

    move-result v2

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->R()Z

    move-result v3

    if-eqz v2, :cond_5a

    if-eqz v3, :cond_5a

    if-eqz p1, :cond_59

    sget-object p1, Lo/a;->a:Lo/a;

    const-string p1, "perm_both_already"

    invoke-static {p1, p1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_59
    return-void

    :cond_5a
    if-nez v3, :cond_1ed

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x21

    if-lt v3, v4, :cond_1ed

    if-nez p1, :cond_68

    iget-boolean v2, p0, Lstudio/guild/preview/MainActivity;->Y:Z

    if-nez v2, :cond_1ec

    :cond_68
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_1ec

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_76

    goto/16 :goto_1ec

    :cond_76
    iget-object v2, p0, Lstudio/guild/preview/MainActivity;->g0:Landroid/app/AlertDialog;

    if-eqz v2, :cond_82

    invoke-virtual {v2}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-ne v2, v1, :cond_82

    goto/16 :goto_1ec

    :cond_82
    iget-object v2, p0, Lstudio/guild/preview/MainActivity;->h0:Landroid/app/AlertDialog;

    if-eqz v2, :cond_8e

    invoke-virtual {v2}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-ne v2, v1, :cond_8e

    goto/16 :goto_1ec

    :cond_8e
    if-nez p1, :cond_96

    iget-boolean p1, p0, Lstudio/guild/preview/MainActivity;->Y:Z

    if-eqz p1, :cond_96

    goto/16 :goto_1ec

    :cond_96
    iput-boolean v1, p0, Lstudio/guild/preview/MainActivity;->Y:Z

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->W()Z

    move-result p1

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v8

    const v2, -0x7b9756

    const/16 v3, 0x16

    invoke-virtual {p0, v2, v3}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v2, 0x14

    invoke-virtual {p0, v8, v2}, Lstudio/guild/preview/MainActivity;->o0(Landroid/widget/LinearLayout;I)V

    const/16 v2, 0xa

    invoke-virtual {p0, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v8, v2}, Landroid/view/View;->setElevation(F)V

    if-nez p1, :cond_c7

    sget-object p1, Lo/a;->a:Lo/a;

    const-string p1, "perm_step1_kicker"

    :goto_c1
    invoke-static {p1, p1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    move-object v4, p1

    goto :goto_cc

    :cond_c7
    sget-object p1, Lo/a;->a:Lo/a;

    const-string p1, "perm_notif_kicker"

    goto :goto_c1

    :goto_cc
    const/16 v5, 0xc

    iget v6, p0, Lstudio/guild/preview/MainActivity;->c:I

    const/4 v7, 0x1

    move-object v2, p0

    move-object v3, v8

    invoke-virtual/range {v2 .. v7}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    sget-object p1, Lo/a;->a:Lo/a;

    const-string p1, "perm_notif_title"

    invoke-static {p1, p1}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x14

    iget v6, p0, Lstudio/guild/preview/MainActivity;->d:I

    const/4 v7, 0x1

    move-object v2, p0

    move-object v3, v8

    invoke-virtual/range {v2 .. v7}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/16 p1, 0x8

    invoke-virtual {p0, v8, p1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    const-string v2, "perm_notif_desc"

    invoke-static {v2, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x0

    const/16 v5, 0xe

    iget v6, p0, Lstudio/guild/preview/MainActivity;->e:I

    move-object v2, p0

    move-object v3, v8

    invoke-virtual/range {v2 .. v7}, Lstudio/guild/preview/MainActivity;->a0(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)V

    const/16 v2, 0xe

    invoke-virtual {p0, v8, v2}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v2, Lo/p4;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v4, "perm_notif_btn"

    const/high16 v5, 0x41700000    # 15.0f

    invoke-static {v4, v4, v3, v0, v5}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    iget v4, p0, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v5, 0xc

    invoke-virtual {p0, v5}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Lo/g1;

    invoke-direct {v6, p0, v2, v1}, Lo/g1;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;I)V

    invoke-virtual {v3, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x2e

    invoke-virtual {p0, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    const/4 v9, -0x1

    invoke-direct {v6, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, v8, p1}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance p1, Landroid/widget/Button;

    invoke-direct {p1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v3, "btn_not_now"

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v3, v3, p1, v0, v6}, Lo/m0;->c(Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;ZF)V

    iget v3, p0, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p0, v4, v5}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {p0, v1}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    const v4, -0xaebda2

    invoke-virtual {v3, v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {p1, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Lo/g1;

    const/4 v3, 0x2

    invoke-direct {v1, p0, v2, v3}, Lo/g1;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x2a

    invoke-virtual {p0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-direct {v1, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v8}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, v2, Lo/p4;->a:Ljava/lang/Object;

    invoke-static {v8}, Lstudio/guild/preview/MainActivity;->i(Landroid/view/View;)V

    iget-object p1, v2, Lo/p4;->a:Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v3, "dialog"

    if-eqz p1, :cond_1e8

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    iget-object p1, v2, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_1e4

    check-cast p1, Landroid/app/AlertDialog;

    new-instance v4, Lo/j1;

    invoke-direct {v4, p0, v2, v0}, Lo/j1;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;I)V

    invoke-virtual {p1, v4}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object p1, v2, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_1e0

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_1b7

    const v0, 0x106000d

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    :cond_1b7
    invoke-static {v8}, Lstudio/guild/preview/MainActivity;->f(Landroid/widget/LinearLayout;)V

    iget-object p1, v2, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_1dc

    check-cast p1, Landroid/app/AlertDialog;

    iput-object p1, p0, Lstudio/guild/preview/MainActivity;->g0:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1ec

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_1ec

    :try_start_1ce
    iget-object p1, v2, Lo/p4;->a:Ljava/lang/Object;

    if-eqz p1, :cond_1d8

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    goto :goto_1ec

    :cond_1d8
    invoke-static {v3}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1
    :try_end_1dc
    .catchall {:try_start_1ce .. :try_end_1dc} :catchall_1ec

    :cond_1dc
    invoke-static {v3}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_1e0
    invoke-static {v3}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_1e4
    invoke-static {v3}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :cond_1e8
    invoke-static {v3}, Lo/a1;->m(Ljava/lang/String;)V

    throw v1

    :catchall_1ec
    :cond_1ec
    :goto_1ec
    return-void

    :cond_1ed
    if-nez v2, :cond_1f8

    if-nez p1, :cond_1f5

    iget-boolean p1, p0, Lstudio/guild/preview/MainActivity;->Z:Z

    if-nez p1, :cond_1f8

    :cond_1f5
    invoke-virtual {p0, v0}, Lstudio/guild/preview/MainActivity;->O0(Z)V

    :cond_1f8
    :goto_1f8
    return-void
.end method

.method public final t0(Ljava/lang/String;)V
    .registers 10

    const/4 v0, 0x0

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v1

    if-nez v1, :cond_b

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->G()V

    return-void

    :cond_b
    invoke-static {p1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_12

    return-void

    :cond_12
    const-string v1, ""

    iput-object v1, p0, Lstudio/guild/preview/MainActivity;->W:Ljava/lang/String;

    iput-boolean v0, p0, Lstudio/guild/preview/MainActivity;->X:Z

    iget-object v1, p0, Lstudio/guild/preview/MainActivity;->N:Landroid/widget/LinearLayout;

    const/16 v2, 0xff

    const/16 v3, 0xd9

    const/16 v4, 0x38

    if-eqz v1, :cond_3c

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    iget v5, p0, Lstudio/guild/preview/MainActivity;->b:I

    const/16 v6, 0x10

    invoke-virtual {p0, v5, v6}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    const/4 v6, 0x1

    invoke-virtual {p0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-static {v4, v3, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v5, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v1, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_3c
    iget-object v1, p0, Lstudio/guild/preview/MainActivity;->O:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_43

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_43
    iget-object v1, p0, Lstudio/guild/preview/MainActivity;->P:Landroid/widget/TextView;

    if-eqz v1, :cond_4e

    invoke-static {v4, v3, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_4e
    iget-object v1, p0, Lstudio/guild/preview/MainActivity;->P:Landroid/widget/TextView;

    const-string v2, "Re-sending Guild Join Requests..."

    const-string v3, "guild_rejoin_progress"

    if-eqz v1, :cond_5f

    sget-object v4, Lo/a;->a:Lo/a;

    invoke-static {v3, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5f
    iget-object v1, p0, Lstudio/guild/preview/MainActivity;->Q:Landroid/widget/TextView;

    if-eqz v1, :cond_66

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_66
    iget-object v1, p0, Lstudio/guild/preview/MainActivity;->Q:Landroid/widget/TextView;

    if-eqz v1, :cond_79

    sget-object v4, Lo/a;->a:Lo/a;

    const-string v4, "guild_rejoin_sub"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_79
    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->C()V

    sget-boolean v1, Lstudio/guild/preview/BotForegroundService;->j:Z

    sget-object v1, Lo/a;->a:Lo/a;

    invoke-static {v3, v2}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xc

    const/4 v3, 0x0

    invoke-static {p0, v1, v3, v2}, Lo/q6;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "guild_id"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "put(...)"

    invoke-static {v2, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v2, Lo/o1;

    invoke-direct {v2, p0, p1, v0}, Lo/o1;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;I)V

    const-string p1, "rejoin_guild_teams"

    invoke-virtual {p0, p1, v1, v2}, Lstudio/guild/preview/MainActivity;->q(Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final u()V
    .registers 18

    move-object/from16 v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x1

    sget-object v3, Lo/n0;->a:Lo/n0;

    sget-object v3, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v4, "jobs"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    const-string v4, ""

    if-eqz v3, :cond_24c

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    move v6, v1

    :goto_17
    if-ge v6, v5, :cond_24c

    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "id"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "status"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "kind"

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "done"

    invoke-virtual {v7, v11, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    const-string v12, "total"

    const/4 v13, 0x4

    invoke-virtual {v7, v12, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    if-ge v12, v2, :cond_3f

    move v12, v2

    :cond_3f
    const-string v13, "running"

    invoke-static {v9, v13}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    const-string v14, "rejoin_guild"

    const-string v15, "auto_create"

    if-eqz v13, :cond_117

    iput-object v4, v0, Lstudio/guild/preview/MainActivity;->W:Ljava/lang/String;

    iput-boolean v1, v0, Lstudio/guild/preview/MainActivity;->X:Z

    invoke-static {v10, v15}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "notif_verifying_acc"

    const-string v5, " / "

    if-eqz v3, :cond_d4

    const-string v3, "home_creating_progress"

    if-gtz v11, :cond_6c

    sget-object v5, Lo/a;->a:Lo/a;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3, v5}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_96

    :cond_6c
    if-ge v11, v12, :cond_7f

    sget-object v5, Lo/a;->a:Lo/a;

    add-int/lit8 v5, v11, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3, v5}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_96

    :cond_7f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " Created!"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_96
    const-string v5, "home_generating_guest"

    if-gtz v11, :cond_a9

    sget-object v4, Lo/a;->a:Lo/a;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v4}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    goto :goto_cd

    :cond_a9
    if-ge v11, v12, :cond_bb

    sget-object v4, Lo/a;->a:Lo/a;

    add-int/2addr v11, v2

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v4}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    goto :goto_cd

    :cond_bb
    sget-object v5, Lo/a;->a:Lo/a;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    :goto_cd
    move-object/from16 v16, v4

    move-object v4, v3

    move-object/from16 v3, v16

    goto/16 :goto_24d

    :cond_d4
    invoke-static {v10, v14}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_fc

    sget-object v3, Lo/a;->a:Lo/a;

    const-string v3, "guild_rejoin_progress"

    const-string v4, "Re-sending Guild Join Requests..."

    invoke-static {v3, v4}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " accounts processed"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_cd

    :cond_fc
    sget-object v3, Lo/a;->a:Lo/a;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v3, v5}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "imp_guild_sending_sub"

    const-string v5, "Verifying & sending guild requests..."

    invoke-static {v4, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_cd

    :cond_117
    const-string v11, "check_create"

    const-string v12, "running_team_id"

    const-string v13, "optString(...)"

    if-nez v6, :cond_1cb

    iget-object v2, v0, Lstudio/guild/preview/MainActivity;->V:Ljava/lang/String;

    invoke-static {v8, v2}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1cb

    const-string v2, "message"

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v13, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v1}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1cb

    iput-object v8, v0, Lstudio/guild/preview/MainActivity;->V:Ljava/lang/String;

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lstudio/guild/preview/MainActivity;->W:Ljava/lang/String;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lstudio/guild/preview/MainActivity;->X:Z

    sget-object v1, Lo/n0;->a:Lo/n0;

    sget-object v1, Lo/n0;->m:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Lstudio/guild/preview/MainActivity;->g1(Lorg/json/JSONObject;)V

    iget-object v1, v0, Lstudio/guild/preview/MainActivity;->W:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    sget-object v1, Lo/n0;->m:Lorg/json/JSONObject;

    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_163

    sget v1, Lo/n0;->i:I

    if-gtz v1, :cond_163

    sget-boolean v1, Lstudio/guild/preview/BotForegroundService;->j:Z

    invoke-static/range {p0 .. p0}, Lo/q6;->b(Landroid/content/Context;)V

    :cond_163
    iget-boolean v1, v0, Lstudio/guild/preview/MainActivity;->l:Z

    if-nez v1, :cond_16a

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->B0()V

    :cond_16a
    const-string v1, "guild_id"

    invoke-virtual {v7, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v15}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_185

    invoke-static {v10, v11}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_185

    invoke-static {v10, v14}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_183

    goto :goto_185

    :cond_183
    const/4 v2, 0x0

    goto :goto_186

    :cond_185
    :goto_185
    const/4 v2, 0x1

    :goto_186
    if-eqz v2, :cond_1ac

    const-string v9, "invalid_guild"

    const/4 v10, 0x0

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_1ac

    iget-object v9, v0, Lstudio/guild/preview/MainActivity;->q0:Ljava/util/HashSet;

    invoke-virtual {v9, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1ac

    const-string v2, "invalid_guild_reason"

    invoke-virtual {v7, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v7, v0, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v8, Lo/q1;

    invoke-direct {v8, v0, v1, v2}, Lo/q1;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1a9
    :goto_1a9
    const/4 v1, 0x1

    goto/16 :goto_247

    :cond_1ac
    if-eqz v2, :cond_1a9

    const-string v2, "guild_req_sent"

    const/4 v9, 0x0

    invoke-virtual {v7, v2, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1a9

    iget-object v2, v0, Lstudio/guild/preview/MainActivity;->o0:Ljava/util/HashSet;

    invoke-virtual {v2, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a9

    iget-object v2, v0, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v7, Lo/j0;

    const/4 v8, 0x5

    invoke-direct {v7, v0, v1, v8}, Lo/j0;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v2, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1a9

    :cond_1cb
    if-nez v6, :cond_1a9

    const-string v1, "error"

    invoke-static {v9, v1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a9

    iget-object v2, v0, Lstudio/guild/preview/MainActivity;->V:Ljava/lang/String;

    invoke-static {v8, v2}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1a9

    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v13, v2}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v2}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1a9

    iput-object v8, v0, Lstudio/guild/preview/MainActivity;->V:Ljava/lang/String;

    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lstudio/guild/preview/MainActivity;->W:Ljava/lang/String;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lstudio/guild/preview/MainActivity;->X:Z

    sget-object v1, Lo/n0;->a:Lo/n0;

    sget-object v1, Lo/n0;->m:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Lstudio/guild/preview/MainActivity;->g1(Lorg/json/JSONObject;)V

    iget-object v1, v0, Lstudio/guild/preview/MainActivity;->W:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v7, "Error: "

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    sget-object v1, Lo/n0;->m:Lorg/json/JSONObject;

    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_225

    sget v1, Lo/n0;->i:I

    if-gtz v1, :cond_225

    sget-boolean v1, Lstudio/guild/preview/BotForegroundService;->j:Z

    invoke-static/range {p0 .. p0}, Lo/q6;->b(Landroid/content/Context;)V

    :cond_225
    invoke-static {v10, v15}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_231

    invoke-static {v10, v11}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23e

    :cond_231
    iget-object v1, v0, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance v2, Lo/r1;

    const/4 v7, 0x0

    invoke-direct {v2, v0, v7}, Lo/r1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    const-wide/16 v7, 0x384

    invoke-virtual {v1, v2, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_23e
    iget-boolean v1, v0, Lstudio/guild/preview/MainActivity;->l:Z

    if-nez v1, :cond_1a9

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->B0()V

    goto/16 :goto_1a9

    :goto_247
    add-int/2addr v6, v1

    move v2, v1

    const/4 v1, 0x0

    goto/16 :goto_17

    :cond_24c
    move-object v3, v4

    :goto_24d
    iget-object v1, v0, Lstudio/guild/preview/MainActivity;->N:Landroid/widget/LinearLayout;

    if-nez v1, :cond_252

    return-void

    :cond_252
    iget-object v2, v0, Lstudio/guild/preview/MainActivity;->O:Landroid/widget/ProgressBar;

    iget-object v5, v0, Lstudio/guild/preview/MainActivity;->P:Landroid/widget/TextView;

    iget-object v6, v0, Lstudio/guild/preview/MainActivity;->Q:Landroid/widget/TextView;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0x10

    const/16 v9, 0x8

    if-lez v7, :cond_29f

    const/4 v7, 0x0

    invoke-virtual {v1, v7}, Landroid/view/View;->setVisibility(I)V

    iget v10, v0, Lstudio/guild/preview/MainActivity;->b:I

    invoke-virtual {v0, v10, v8}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    const/4 v10, 0x1

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    iget v11, v0, Lstudio/guild/preview/MainActivity;->c:I

    invoke-virtual {v8, v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v1, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v2, :cond_27e

    invoke-virtual {v2, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_27e
    if-eqz v5, :cond_285

    iget v1, v0, Lstudio/guild/preview/MainActivity;->c:I

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_285
    if-eqz v5, :cond_28a

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_28a
    if-eqz v6, :cond_298

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_294

    const/4 v1, 0x0

    goto :goto_295

    :cond_294
    move v1, v9

    :goto_295
    invoke-virtual {v6, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_298
    if-eqz v6, :cond_318

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_318

    :cond_29f
    iget-object v3, v0, Lstudio/guild/preview/MainActivity;->W:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_315

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    iget-boolean v3, v0, Lstudio/guild/preview/MainActivity;->X:Z

    if-eqz v3, :cond_2ba

    const/16 v3, 0x86

    const/16 v4, 0xff

    const/16 v7, 0x6b

    :goto_2b5
    invoke-static {v4, v7, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    goto :goto_2c1

    :cond_2ba
    const/16 v3, 0x9a

    const/16 v4, 0x34

    const/16 v7, 0xe3

    goto :goto_2b5

    :goto_2c1
    iget v4, v0, Lstudio/guild/preview/MainActivity;->b:I

    invoke-virtual {v0, v4, v8}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    const/4 v7, 0x1

    invoke-virtual {v0, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    invoke-virtual {v4, v7, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v2, :cond_2d7

    invoke-virtual {v2, v9}, Landroid/view/View;->setVisibility(I)V

    :cond_2d7
    if-eqz v5, :cond_2dc

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_2dc
    if-eqz v5, :cond_300

    iget-boolean v1, v0, Lstudio/guild/preview/MainActivity;->X:Z

    if-eqz v1, :cond_2f3

    iget-object v1, v0, Lstudio/guild/preview/MainActivity;->W:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u2717 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_2eb
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2fd

    :cond_2f3
    iget-object v1, v0, Lstudio/guild/preview/MainActivity;->W:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u2713 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_2eb

    :goto_2fd
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_300
    if-eqz v6, :cond_306

    const/4 v1, 0x0

    invoke-virtual {v6, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_306
    if-eqz v6, :cond_318

    iget-boolean v1, v0, Lstudio/guild/preview/MainActivity;->X:Z

    if-eqz v1, :cond_30f

    const-string v1, "Tap Auto-Create to try again"

    goto :goto_311

    :cond_30f
    const-string v1, "Ready to Play from Dashboard or Team tab"

    :goto_311
    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_318

    :cond_315
    invoke-virtual {v1, v9}, Landroid/view/View;->setVisibility(I)V

    :cond_318
    :goto_318
    return-void
.end method

.method public final u0(II)I
    .registers 14

    const/16 v0, 0x21c

    if-gtz p1, :cond_5

    return v0

    :cond_5
    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v1

    const/4 v2, -0x1

    const-string v3, "mc_timer_tid"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, "mc_timer_start_ms"

    const-wide/16 v5, 0x0

    invoke-interface {v2, v4, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    const-wide/16 v9, 0x3e8

    const/4 v2, 0x0

    if-ne v1, p1, :cond_25

    cmp-long v1, v7, v5

    if-gtz v1, :cond_44

    :cond_25
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {p2, v2, v0}, Lo/a1;->i(III)I

    move-result p2

    int-to-long v7, p2

    mul-long/2addr v7, v9

    sub-long v7, v5, v7

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->K()Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2, v3, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v4, v7, v8}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_44
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    sub-long/2addr p1, v7

    div-long/2addr p1, v9

    long-to-int p1, p1

    if-gez p1, :cond_4e

    move p1, v2

    :cond_4e
    sub-int/2addr v0, p1

    if-gez v0, :cond_52

    goto :goto_53

    :cond_52
    move v2, v0

    :goto_53
    return v2
.end method

.method public final v()V
    .registers 3

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "getApplicationContext(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v0}, Lstudio/guild/preview/SecureRuntime;->clearAllSessionData(Landroid/content/Context;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_c

    :catch_c
    return-void
.end method

.method public final v0()V
    .registers 44

    move-object/from16 v0, p0

    const-string v2, "ONLINE"

    const-string v3, "IN_TEAM"

    const-string v6, "CONNECTING"

    const-string v9, "SEARCHING"

    const-string v10, "IN_MATCH"

    const-string v11, "  \u00b7  Lv"

    sget-object v14, Lo/n0;->a:Lo/n0;

    sget-object v14, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v15, "engine"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    if-nez v14, :cond_1f

    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    :cond_1f
    sget-object v15, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v1, "live_summary"

    invoke-virtual {v15, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_2e

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :cond_2e
    sget-object v15, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v4, "running_region"

    const-string v5, "IND"

    invoke-virtual {v15, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "team_name"

    const-string v15, ""

    invoke-virtual {v1, v5, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v15

    const-string v7, "No Team"

    if-eqz v15, :cond_49

    move-object v5, v7

    :cond_49
    sget-object v15, Lo/n0;->m:Lorg/json/JSONObject;

    sget-object v8, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v13, "active_guild_id"

    const-string v12, "\u2014"

    invoke-virtual {v8, v13, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v13, "running_guild_id"

    invoke-virtual {v15, v13, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v13, "guild_id"

    invoke-virtual {v1, v13, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v15

    if-eqz v15, :cond_68

    move-object v8, v12

    :cond_68
    const-string v15, "uptime"

    move-object/from16 v19, v2

    const/4 v2, 0x0

    invoke-virtual {v14, v15, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v14

    const-string v2, "uptime_sec"

    invoke-virtual {v1, v2, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    div-int/lit16 v14, v2, 0xe10

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    div-int/lit8 v15, v2, 0x3c

    rem-int/lit8 v15, v15, 0x3c

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    rem-int/lit8 v2, v2, 0x3c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v14, v15, v2}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v14, 0x3

    invoke-static {v2, v14}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    const-string v15, "%02d:%02d:%02d"

    invoke-static {v15, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v15, "total_bots"

    const/4 v14, 0x4

    invoke-virtual {v1, v15, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v15

    const/4 v14, 0x1

    if-ge v15, v14, :cond_a5

    const/4 v15, 0x1

    :cond_a5
    const-string v14, "online_bots"

    move-object/from16 v21, v3

    const/4 v3, 0x0

    invoke-virtual {v1, v14, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v14

    move/from16 v22, v14

    const-string v14, "groups_created"

    invoke-virtual {v1, v14, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v14

    move-object/from16 v23, v6

    const-string v6, "match_started"

    invoke-virtual {v1, v6, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    move-object/from16 v24, v9

    const-string v9, "match_complete"

    invoke-virtual {v1, v9, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    iget-object v3, v0, Lstudio/guild/preview/MainActivity;->E:Landroid/widget/TextView;

    if-eqz v3, :cond_d8

    sget-object v9, Lo/a;->a:Lo/a;

    const-string v9, "dash_guild_line"

    filled-new-array {v4, v8, v5, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v9, v2}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_d8
    iget-object v2, v0, Lstudio/guild/preview/MainActivity;->F:Landroid/widget/TextView;

    if-eqz v2, :cond_e3

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_e3
    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->p1()V

    iget-object v2, v0, Lstudio/guild/preview/MainActivity;->I:Landroid/widget/TextView;

    if-eqz v2, :cond_f1

    invoke-static {v14}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_f1
    sget-object v2, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v3, "running_team_id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    const/4 v6, -0x1

    if-eqz v2, :cond_fe

    move v2, v6

    goto :goto_104

    :cond_fe
    sget-object v2, Lo/n0;->m:Lorg/json/JSONObject;

    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    :goto_104
    sget v3, Lo/n0;->i:I

    const/4 v8, 0x2

    if-lez v3, :cond_11e

    sget v9, Lo/n0;->j:I

    if-eq v9, v8, :cond_11c

    sget v9, Lo/n0;->j:I

    const/4 v14, 0x3

    if-eq v9, v14, :cond_11c

    sget v9, Lo/n0;->j:I

    const/4 v14, 0x4

    if-eq v9, v14, :cond_11c

    sget v9, Lo/n0;->j:I

    const/4 v14, 0x7

    if-ne v9, v14, :cond_11e

    :cond_11c
    const/4 v9, 0x1

    goto :goto_11f

    :cond_11e
    const/4 v9, 0x0

    :goto_11f
    if-lez v2, :cond_123

    move v14, v2

    goto :goto_128

    :cond_123
    if-eqz v9, :cond_127

    move v14, v3

    goto :goto_128

    :cond_127
    move v14, v6

    :goto_128
    if-lez v14, :cond_12c

    move v8, v15

    goto :goto_12e

    :cond_12c
    move/from16 v8, v22

    :goto_12e
    invoke-static {}, Lstudio/guild/preview/MainActivity;->k1()Ljava/util/List;

    move-result-object v22

    if-lez v14, :cond_13d

    invoke-static {v14}, Lstudio/guild/preview/MainActivity;->j1(I)I

    move-result v26

    move-object/from16 v27, v10

    move/from16 v6, v26

    goto :goto_13f

    :cond_13d
    move-object/from16 v27, v10

    :goto_13f
    iget-object v10, v0, Lstudio/guild/preview/MainActivity;->w:Landroid/widget/TextView;

    if-eqz v10, :cond_153

    if-lez v14, :cond_14c

    const-string v28, "1"

    :goto_147
    move-object/from16 v29, v11

    move-object/from16 v11, v28

    goto :goto_14f

    :cond_14c
    const-string v28, "0"

    goto :goto_147

    :goto_14f
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_155

    :cond_153
    move-object/from16 v29, v11

    :goto_155
    iget-object v10, v0, Lstudio/guild/preview/MainActivity;->x:Landroid/widget/TextView;

    const-string v11, "dash_idle"

    move-object/from16 v28, v12

    const-string v12, "Idle"

    move-object/from16 v30, v5

    const-string v5, "/"

    move-object/from16 v31, v7

    const-string v7, "Team "

    if-eqz v10, :cond_19b

    if-lez v14, :cond_18d

    move/from16 v32, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v33, v1

    const-string v1, " \u00b7 "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " bots"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_197

    :cond_18d
    move-object/from16 v33, v1

    move/from16 v32, v2

    sget-object v1, Lo/a;->a:Lo/a;

    invoke-static {v11, v12}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_197
    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_19f

    :cond_19b
    move-object/from16 v33, v1

    move/from16 v32, v2

    :goto_19f
    invoke-interface/range {v22 .. v22}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    const-string v10, "status"

    const-string v2, "STARTING"

    move-object/from16 v34, v2

    if-nez v1, :cond_407

    invoke-interface/range {v22 .. v22}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1af
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v36

    const-string v2, "id"

    if-eqz v36, :cond_1d1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v36

    move-object/from16 v38, v1

    move-object/from16 v1, v36

    check-cast v1, Lorg/json/JSONObject;

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    move/from16 v39, v15

    iget v15, v0, Lstudio/guild/preview/MainActivity;->D:I

    if-ne v1, v15, :cond_1cc

    goto :goto_1d5

    :cond_1cc
    move-object/from16 v1, v38

    move/from16 v15, v39

    goto :goto_1af

    :cond_1d1
    move/from16 v39, v15

    const/16 v36, 0x0

    :goto_1d5
    check-cast v36, Lorg/json/JSONObject;

    if-nez v36, :cond_223

    invoke-interface/range {v22 .. v22}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1dd
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_20b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    move-object/from16 v36, v1

    move-object v1, v15

    check-cast v1, Lorg/json/JSONObject;

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    sget-object v38, Lo/n0;->a:Lo/n0;

    move-object/from16 v38, v15

    sget-object v15, Lo/n0;->m:Lorg/json/JSONObject;

    move-object/from16 v40, v5

    const-string v5, "selected_team_id"

    move/from16 v41, v8

    const/4 v8, -0x1

    invoke-virtual {v15, v5, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    if-ne v1, v5, :cond_204

    goto :goto_211

    :cond_204
    move-object/from16 v1, v36

    move-object/from16 v5, v40

    move/from16 v8, v41

    goto :goto_1dd

    :cond_20b
    move-object/from16 v40, v5

    move/from16 v41, v8

    const/16 v38, 0x0

    :goto_211
    move-object/from16 v36, v38

    check-cast v36, Lorg/json/JSONObject;

    if-nez v36, :cond_21f

    invoke-static/range {v22 .. v22}, Lo/l;->v(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v36, v1

    check-cast v36, Lorg/json/JSONObject;

    :cond_21f
    :goto_21f
    move-object/from16 v1, v36

    const/4 v5, -0x1

    goto :goto_228

    :cond_223
    move-object/from16 v40, v5

    move/from16 v41, v8

    goto :goto_21f

    :goto_228
    invoke-virtual {v1, v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1}, Lstudio/guild/preview/MainActivity;->i1(Lorg/json/JSONObject;)I

    move-result v5

    invoke-virtual {v0, v2}, Lstudio/guild/preview/MainActivity;->M0(I)V

    const-string v8, "region"

    invoke-virtual {v1, v8, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v8, "members"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    if-eqz v8, :cond_246

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v8

    goto :goto_247

    :cond_246
    const/4 v8, 0x4

    :goto_247
    const-string v15, "matches_started"

    move-object/from16 v22, v11

    const/4 v11, 0x0

    invoke-virtual {v1, v15, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v15

    if-eqz v9, :cond_25f

    if-ne v3, v2, :cond_25f

    const-string v3, "running"

    invoke-virtual {v1, v3, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_25f

    move-object/from16 v3, v34

    goto :goto_265

    :cond_25f
    const-string v3, "IDLE"

    invoke-virtual {v1, v10, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_265
    iget-object v9, v0, Lstudio/guild/preview/MainActivity;->y:Landroid/widget/TextView;

    if-eqz v9, :cond_281

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    move-object/from16 v36, v10

    const-string v10, "name"

    invoke-virtual {v1, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_283

    :cond_281
    move-object/from16 v36, v10

    :goto_283
    iget-object v9, v0, Lstudio/guild/preview/MainActivity;->z:Landroid/widget/TextView;

    if-eqz v9, :cond_29e

    sget-object v10, Lo/a;->a:Lo/a;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v4, v10, v11}, [Ljava/lang/Object;

    move-result-object v4

    const-string v10, "dash_team_sub"

    invoke-static {v10, v4}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_29e
    iget-object v4, v0, Lstudio/guild/preview/MainActivity;->A:Landroid/widget/TextView;

    if-eqz v4, :cond_2ba

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v3}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-static {v3}, Lstudio/guild/preview/MainActivity;->c1(Ljava/lang/String;)I

    move-result v3

    const/16 v9, 0x8

    invoke-virtual {v0, v3, v9}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget v3, v0, Lstudio/guild/preview/MainActivity;->d:I

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_2ba
    iget-object v3, v0, Lstudio/guild/preview/MainActivity;->B:Landroid/widget/Button;

    if-eqz v3, :cond_3c3

    const-string v4, "incomplete"

    const/4 v9, 0x0

    invoke-virtual {v1, v4, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_2cd

    const/4 v4, 0x4

    if-ge v8, v4, :cond_2cb

    goto :goto_2cd

    :cond_2cb
    const/4 v4, 0x0

    goto :goto_2ce

    :cond_2cd
    :goto_2cd
    const/4 v4, 0x1

    :goto_2ce
    invoke-virtual {v1, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lstudio/guild/preview/MainActivity;->X(Ljava/lang/String;)Lo/j4;

    move-result-object v1

    iget-object v9, v1, Lo/j4;->a:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    iget-object v1, v1, Lo/j4;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    if-lez v14, :cond_2eb

    const/16 v10, 0x8

    invoke-virtual {v3, v10}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_3c3

    :cond_2eb
    const/16 v10, 0xc8

    const/16 v11, 0x82

    const/16 v13, 0xc

    if-eqz v9, :cond_33e

    const/4 v9, 0x0

    invoke-virtual {v3, v9}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v3, v9}, Landroid/view/View;->setEnabled(Z)V

    const v4, 0x3ed70a3d    # 0.42f

    invoke-virtual {v3, v4}, Landroid/view/View;->setAlpha(F)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u2014 Fix Required"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0x91

    const/16 v4, 0xff

    invoke-static {v4, v11, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget v1, v0, Lstudio/guild/preview/MainActivity;->b:I

    invoke-virtual {v0, v1, v13}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const/16 v4, 0x4b

    const/16 v8, 0x5f

    invoke-static {v10, v4, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v1, v5, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    invoke-virtual {v3, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto/16 :goto_3c4

    :cond_33e
    if-eqz v4, :cond_38c

    const/4 v1, 0x0

    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setEnabled(Z)V

    const v1, 0x3ee66666    # 0.45f

    invoke-virtual {v3, v1}, Landroid/view/View;->setAlpha(F)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Incomplete Team ("

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "/4)"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0x7d

    const/16 v4, 0xff

    invoke-static {v4, v10, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget v1, v0, Lstudio/guild/preview/MainActivity;->b:I

    invoke-virtual {v0, v1, v13}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const/16 v8, 0x46

    const/16 v9, 0xb4

    invoke-static {v9, v11, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    invoke-virtual {v1, v5, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    invoke-virtual {v3, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_3c4

    :cond_38c
    const/4 v1, 0x0

    const/4 v4, 0x1

    const/4 v8, 0x0

    invoke-virtual {v3, v8}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setEnabled(Z)V

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Landroid/view/View;->setAlpha(F)V

    iget v4, v0, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, v13}, Lstudio/guild/preview/MainActivity;->N(I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    sget-object v4, Lo/a;->a:Lo/a;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "dash_play_team"

    invoke-static {v5, v4}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v4, Lo/v1;

    const/4 v5, 0x0

    invoke-direct {v4, v0, v2, v5}, Lo/v1;-><init>(Lstudio/guild/preview/MainActivity;II)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_3c5

    :cond_3c3
    :goto_3c3
    const/4 v1, 0x0

    :goto_3c4
    const/4 v5, 0x0

    :goto_3c5
    iget-object v3, v0, Lstudio/guild/preview/MainActivity;->C:Landroid/widget/Button;

    if-eqz v3, :cond_405

    if-lez v14, :cond_3fe

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    if-ne v14, v2, :cond_3e1

    sget-object v2, Lo/a;->a:Lo/a;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v4, "dash_stop_team"

    invoke-static {v4, v2}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_3f1

    :cond_3e1
    sget-object v2, Lo/a;->a:Lo/a;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v4, "dash_stop_active"

    invoke-static {v4, v2}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    :goto_3f1
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v2, Lo/w1;

    const/4 v4, 0x0

    invoke-direct {v2, v0, v14, v4}, Lo/w1;-><init>(Lstudio/guild/preview/MainActivity;II)V

    invoke-virtual {v3, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_413

    :cond_3fe
    move v4, v5

    const/16 v2, 0x8

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_413

    :cond_405
    move v4, v5

    goto :goto_413

    :cond_407
    move-object/from16 v40, v5

    move/from16 v41, v8

    move-object/from16 v36, v10

    move-object/from16 v22, v11

    move/from16 v39, v15

    const/4 v1, 0x0

    const/4 v4, 0x0

    :goto_413
    const-string v2, "grp_count"

    move-object/from16 v3, v33

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    const-string v5, "fail_count"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    const-string v4, "squad_now"

    invoke-virtual {v3, v4, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v6, v0, Lstudio/guild/preview/MainActivity;->J:Landroid/widget/TextView;

    if-eqz v6, :cond_477

    if-lez v32, :cond_43e

    invoke-static/range {v32 .. v32}, Lstudio/guild/preview/MainActivity;->j1(I)I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_474

    :cond_43e
    move-object/from16 v8, v30

    move-object/from16 v7, v31

    invoke-virtual {v8, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_46a

    sget-object v7, Lo/a;->a:Lo/a;

    move-object/from16 v7, v22

    invoke-static {v7, v12}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " ("

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ")"

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_474

    :cond_46a
    sget-object v7, Lo/a;->a:Lo/a;

    const-string v7, "dash_no_active_squad"

    const-string v8, "No Active Squad"

    invoke-static {v7, v8}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :goto_474
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_477
    iget-object v6, v0, Lstudio/guild/preview/MainActivity;->K:Landroid/widget/TextView;

    const/16 v10, 0x38

    const/16 v11, 0x9a

    const/16 v12, 0xe3

    const/16 v13, 0x34

    if-eqz v6, :cond_50e

    new-instance v14, Landroid/text/SpannableStringBuilder;

    invoke-direct {v14}, Landroid/text/SpannableStringBuilder;-><init>()V

    iget v15, v0, Lstudio/guild/preview/MainActivity;->e:I

    const-string v1, "On: "

    const/4 v7, 0x0

    invoke-static {v14, v1, v15, v7}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v15, v41

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v7, v40

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v15, v39

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "   "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v13, v12, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    const/4 v11, 0x1

    invoke-static {v14, v1, v9, v11}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    iget v1, v0, Lstudio/guild/preview/MainActivity;->e:I

    const-string v9, "Grp: "

    const/4 v11, 0x0

    invoke-static {v14, v9, v1, v11}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xff

    const/16 v7, 0xd9

    invoke-static {v10, v7, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    const/4 v2, 0x1

    invoke-static {v14, v1, v8, v2}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    iget v1, v0, Lstudio/guild/preview/MainActivity;->e:I

    const-string v2, "Fail: "

    const/4 v7, 0x0

    invoke-static {v14, v2, v1, v7}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "/6"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-lez v5, :cond_505

    const/16 v2, 0xff

    const/16 v5, 0x86

    const/16 v7, 0x6b

    invoke-static {v2, v7, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    :goto_503
    const/4 v2, 0x1

    goto :goto_508

    :cond_505
    iget v8, v0, Lstudio/guild/preview/MainActivity;->e:I

    goto :goto_503

    :goto_508
    invoke-static {v14, v1, v8, v2}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_50e
    iget-object v1, v0, Lstudio/guild/preview/MainActivity;->L:Landroid/widget/TextView;

    if-eqz v1, :cond_521

    sget-object v2, Lo/a;->a:Lo/a;

    const-string v2, "dash_now_status"

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v4}, Lo/a;->g(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_521
    iget-object v1, v0, Lstudio/guild/preview/MainActivity;->M:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_90d

    const-string v2, "bots"

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-nez v2, :cond_532

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    :cond_532
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/16 v4, 0xd

    if-nez v3, :cond_565

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    const-string v3, "EMPTY"

    invoke-static {v2, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_90d

    invoke-virtual {v1, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    sget-object v2, Lo/a;->a:Lo/a;

    const-string v2, "dash_no_running_team"

    const-string v3, "No team currently running. Press Play on a team to view live bot status."

    invoke-static {v2, v3}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v3, v0, Lstudio/guild/preview/MainActivity;->e:I

    const/4 v5, 0x0

    invoke-virtual {v0, v2, v4, v3, v5}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto/16 :goto_90d

    :cond_565
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/4 v6, 0x0

    :goto_56f
    const-string v7, "uid"

    if-ge v6, v5, :cond_588

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    move-object/from16 v9, v28

    invoke-virtual {v8, v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v7, 0x2c

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v7, 0x1

    add-int/2addr v6, v7

    goto :goto_56f

    :cond_588
    move-object/from16 v9, v28

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "toString(...)"

    invoke-static {v5, v3}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    instance-of v6, v5, Lo/j4;

    if-eqz v6, :cond_59e

    check-cast v5, Lo/j4;

    goto :goto_59f

    :cond_59e
    const/4 v5, 0x0

    :goto_59f
    const-string v6, ".  "

    const-string v8, "OFFLINE"

    const-string v11, "level"

    if-eqz v5, :cond_5af

    iget-object v14, v5, Lo/j4;->a:Ljava/lang/Object;

    invoke-static {v14, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_5c5

    :cond_5af
    move-object/from16 v4, v19

    move-object/from16 v5, v23

    move-object/from16 v12, v24

    move-object/from16 v13, v27

    move-object/from16 v14, v29

    move-object/from16 v10, v34

    move-object/from16 v15, v36

    move-object/from16 v42, v21

    move-object/from16 v21, v3

    move-object/from16 v3, v42

    goto/16 :goto_748

    :cond_5c5
    iget-object v1, v5, Lo/j4;->b:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x0

    :goto_5ce
    if-ge v4, v3, :cond_90d

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_90d

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v5, v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x2

    invoke-virtual {v5, v11, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    move-object/from16 v15, v36

    invoke-virtual {v5, v15, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v12, v16

    check-cast v12, Lo/j4;

    iget-object v13, v12, Lo/j4;->a:Ljava/lang/Object;

    check-cast v13, Landroid/widget/TextView;

    iget-object v12, v12, Lo/j4;->b:Ljava/lang/Object;

    check-cast v12, Landroid/widget/TextView;

    const/16 v16, 0x1

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v16, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v14, v29

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_62a

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_62a
    invoke-virtual {v12}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v5}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_726

    invoke-virtual {v12, v5}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v12, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v5, :cond_70c

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_90e

    move/from16 v20, v3

    move/from16 v18, v4

    move-object/from16 v4, v19

    move-object/from16 v13, v27

    move-object/from16 v10, v34

    :goto_64d
    const/16 v1, 0x86

    const/16 v3, 0xff

    :goto_651
    const/16 v5, 0x6b

    goto/16 :goto_719

    :sswitch_655
    move-object/from16 v10, v34

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    move/from16 v20, v3

    if-nez v1, :cond_666

    move/from16 v18, v4

    move-object/from16 v4, v19

    move-object/from16 v13, v27

    goto :goto_64d

    :cond_666
    move-object/from16 v13, v27

    const/16 v1, 0x5a

    const/16 v3, 0xff

    :goto_66c
    const/16 v5, 0xa0

    goto/16 :goto_6cf

    :sswitch_670
    move-object/from16 v13, v27

    move-object/from16 v10, v34

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_681

    move/from16 v20, v3

    :goto_67c
    move/from16 v18, v4

    move-object/from16 v4, v19

    goto :goto_64d

    :cond_681
    move/from16 v20, v3

    const/16 v1, 0x9a

    const/16 v3, 0x34

    const/16 v5, 0xe3

    invoke-static {v3, v5, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v18

    :goto_68d
    move/from16 v1, v18

    const/16 v3, 0x8

    move/from16 v18, v4

    move-object/from16 v4, v19

    goto/16 :goto_71e

    :sswitch_697
    move/from16 v20, v3

    move-object/from16 v1, v24

    move-object/from16 v13, v27

    move-object/from16 v10, v34

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6a8

    move-object/from16 v24, v1

    goto :goto_67c

    :cond_6a8
    move-object/from16 v24, v1

    const/16 v1, 0x5c

    const/16 v3, 0xff

    const/16 v5, 0xbd

    invoke-static {v3, v5, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v18

    goto :goto_68d

    :sswitch_6b5
    move/from16 v20, v3

    move-object/from16 v1, v23

    move-object/from16 v13, v27

    move-object/from16 v10, v34

    const/16 v3, 0xff

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6cc

    move/from16 v18, v4

    move-object/from16 v4, v19

    :goto_6c9
    const/16 v1, 0x86

    goto :goto_651

    :cond_6cc
    const/16 v1, 0x5a

    goto :goto_66c

    :goto_6cf
    invoke-static {v3, v5, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v18

    goto :goto_68d

    :sswitch_6d4
    move/from16 v20, v3

    move-object/from16 v1, v21

    move-object/from16 v13, v27

    move-object/from16 v10, v34

    const/16 v3, 0xff

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    move/from16 v18, v4

    move-object/from16 v4, v19

    if-nez v5, :cond_6e9

    goto :goto_6c9

    :cond_6e9
    const/16 v1, 0x38

    const/16 v5, 0xd9

    goto :goto_703

    :sswitch_6ee
    move/from16 v20, v3

    move/from16 v18, v4

    move-object/from16 v4, v19

    move-object/from16 v1, v21

    move-object/from16 v13, v27

    move-object/from16 v10, v34

    const/16 v3, 0xff

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6e9

    goto :goto_6c9

    :goto_703
    invoke-static {v1, v5, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v19

    :goto_707
    move/from16 v1, v19

    const/16 v3, 0x8

    goto :goto_71e

    :cond_70c
    move/from16 v20, v3

    move/from16 v18, v4

    move-object/from16 v4, v19

    move-object/from16 v13, v27

    move-object/from16 v10, v34

    const/16 v3, 0xff

    goto :goto_6c9

    :goto_719
    invoke-static {v3, v5, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v19

    goto :goto_707

    :goto_71e
    invoke-virtual {v0, v1, v3}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v12, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_730

    :cond_726
    move/from16 v20, v3

    move/from16 v18, v4

    move-object/from16 v4, v19

    move-object/from16 v13, v27

    move-object/from16 v10, v34

    :goto_730
    move-object/from16 v19, v4

    move-object/from16 v34, v10

    move-object/from16 v27, v13

    move-object/from16 v29, v14

    move-object/from16 v36, v15

    move-object/from16 v1, v16

    move/from16 v4, v18

    move/from16 v3, v20

    const/16 v10, 0x38

    const/16 v12, 0xe3

    const/16 v13, 0x34

    goto/16 :goto_5ce

    :goto_748
    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    move-object/from16 v23, v1

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v24, v1

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v1

    move-object/from16 v29, v14

    const/4 v14, 0x0

    :goto_75b
    if-ge v14, v1, :cond_8ff

    move/from16 v27, v1

    invoke-virtual {v2, v14}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    move-object/from16 v34, v2

    invoke-virtual {v1, v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v35, v7

    move-object/from16 v25, v9

    const/4 v7, 0x2

    invoke-virtual {v1, v11, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    invoke-virtual {v1, v15, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_81c

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v36

    sparse-switch v36, :sswitch_data_928

    :goto_77f
    move-object/from16 v31, v8

    move-object/from16 v32, v10

    :goto_783
    const/16 v7, 0xff

    :goto_785
    const/16 v8, 0x86

    const/16 v10, 0x6b

    goto/16 :goto_826

    :sswitch_78b
    invoke-virtual {v1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v36

    if-nez v36, :cond_792

    goto :goto_77f

    :cond_792
    move-object/from16 v31, v8

    move-object/from16 v32, v10

    const/16 v7, 0xff

    :cond_798
    const/16 v8, 0xa0

    const/16 v10, 0x5a

    goto :goto_7e7

    :sswitch_79d
    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v36

    if-nez v36, :cond_7a4

    goto :goto_77f

    :cond_7a4
    move-object/from16 v31, v8

    move-object/from16 v32, v10

    const/16 v7, 0x9a

    const/16 v8, 0xe3

    const/16 v10, 0x34

    invoke-static {v10, v8, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v33

    move/from16 v7, v33

    :goto_7b4
    const/16 v10, 0x6b

    goto/16 :goto_82c

    :sswitch_7b8
    move-object/from16 v31, v8

    move-object/from16 v32, v10

    const/16 v7, 0x9a

    const/16 v8, 0xe3

    const/16 v10, 0x34

    invoke-virtual {v1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v33

    if-nez v33, :cond_7c9

    goto :goto_783

    :cond_7c9
    const/16 v7, 0xff

    const/16 v8, 0xbd

    const/16 v10, 0x5c

    invoke-static {v7, v8, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v37

    move/from16 v7, v37

    goto :goto_7b4

    :sswitch_7d6
    move-object/from16 v31, v8

    move-object/from16 v32, v10

    const/16 v7, 0xff

    const/16 v8, 0xbd

    const/16 v10, 0x5c

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v37

    if-nez v37, :cond_798

    :goto_7e6
    goto :goto_785

    :goto_7e7
    invoke-static {v7, v8, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v17

    move/from16 v7, v17

    goto :goto_7b4

    :sswitch_7ee
    move-object/from16 v31, v8

    move-object/from16 v32, v10

    const/16 v7, 0xff

    const/16 v8, 0xa0

    const/16 v10, 0x5a

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-nez v17, :cond_7ff

    goto :goto_7e6

    :cond_7ff
    const/16 v8, 0xd9

    const/16 v10, 0x38

    goto :goto_815

    :sswitch_804
    move-object/from16 v31, v8

    move-object/from16 v32, v10

    const/16 v7, 0xff

    const/16 v8, 0xa0

    const/16 v10, 0x5a

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-nez v17, :cond_7ff

    goto :goto_7e6

    :goto_815
    invoke-static {v10, v8, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v30

    move/from16 v7, v30

    goto :goto_7b4

    :cond_81c
    move-object/from16 v31, v8

    move-object/from16 v32, v10

    const/16 v7, 0xff

    const/16 v10, 0x38

    goto/16 :goto_785

    :goto_826
    invoke-static {v7, v10, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v22

    move/from16 v7, v22

    :goto_82c
    const/16 v8, 0x10

    const/4 v10, 0x0

    invoke-static {v0, v10, v8}, Lo/m0;->b(Lstudio/guild/preview/MainActivity;II)Landroid/widget/LinearLayout;

    move-result-object v8

    move-object/from16 v16, v3

    const/4 v10, 0x6

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    move-object/from16 v40, v4

    invoke-virtual {v0, v10}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    const/4 v10, 0x0

    invoke-virtual {v8, v10, v3, v10, v4}, Landroid/view/View;->setPadding(IIII)V

    const/4 v3, 0x1

    add-int/lit8 v4, v14, 0x1

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v2, v29

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget v10, v0, Lstudio/guild/preview/MainActivity;->d:I

    const/16 v2, 0xd

    invoke-virtual {v0, v9, v2, v10, v3}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-static {v1}, Lo/a1;->d(Ljava/lang/Object;)V

    const/16 v10, 0xb

    iget v2, v0, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v0, v1, v10, v2, v3}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v0, v7, v3}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    const/4 v7, 0x3

    invoke-virtual {v0, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v10

    move/from16 v20, v4

    invoke-virtual {v0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v0, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {v2, v1, v10, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    invoke-direct {v1, v10, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v8, v9, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v8, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move-object/from16 v1, v23

    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual/range {v34 .. v34}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v8, 0x1

    sub-int/2addr v4, v8

    if-ge v14, v4, :cond_8dc

    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v14, 0x22ffffff

    invoke-virtual {v4, v14}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    const/4 v7, -0x1

    invoke-direct {v14, v7, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v14}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_8dd

    :cond_8dc
    const/4 v7, -0x1

    :goto_8dd
    new-instance v3, Lo/j4;

    invoke-direct {v3, v9, v2}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 v2, v24

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v23, v1

    move-object/from16 v24, v2

    move-object/from16 v3, v16

    move/from16 v14, v20

    move-object/from16 v9, v25

    move/from16 v1, v27

    move-object/from16 v8, v31

    move-object/from16 v10, v32

    move-object/from16 v2, v34

    move-object/from16 v7, v35

    move-object/from16 v4, v40

    goto/16 :goto_75b

    :cond_8ff
    move-object/from16 v1, v23

    move-object/from16 v2, v24

    new-instance v3, Lo/j4;

    move-object/from16 v4, v21

    invoke-direct {v3, v4, v2}, Lo/j4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :cond_90d
    :goto_90d
    return-void

    :sswitch_data_90e
    .sparse-switch
        -0x74c255ad -> :sswitch_6ee
        -0x5fdd26c9 -> :sswitch_6d4
        -0x11519548 -> :sswitch_6b5
        0x1015811a -> :sswitch_697
        0x63d41e0b -> :sswitch_670
        0x7d22d040 -> :sswitch_655
    .end sparse-switch

    :sswitch_data_928
    .sparse-switch
        -0x74c255ad -> :sswitch_804
        -0x5fdd26c9 -> :sswitch_7ee
        -0x11519548 -> :sswitch_7d6
        0x1015811a -> :sswitch_7b8
        0x63d41e0b -> :sswitch_79d
        0x7d22d040 -> :sswitch_78b
    .end sparse-switch
.end method

.method public final w()Landroid/widget/LinearLayout;
    .registers 3

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method public final w0()V
    .registers 31

    move-object/from16 v0, p0

    const/4 v1, 0x1

    iget-object v2, v0, Lstudio/guild/preview/MainActivity;->u:Landroid/widget/TextView;

    if-nez v2, :cond_8

    return-void

    :cond_8
    sget-object v3, Lo/n0;->a:Lo/n0;

    sget-object v3, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v4, "engine"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_19

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    :cond_19
    sget-object v4, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v5, "live_summary"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_28

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    :cond_28
    sget-object v5, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v6, "running_region"

    const-string v7, "IND"

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "team_name"

    const-string v7, ""

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v7

    const-string v8, "No Team"

    if-eqz v7, :cond_43

    move-object v6, v8

    :cond_43
    sget-object v7, Lo/n0;->m:Lorg/json/JSONObject;

    sget-object v9, Lo/n0;->m:Lorg/json/JSONObject;

    const-string v10, "active_guild_id"

    const-string v11, "SKIPPED"

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "running_guild_id"

    invoke-virtual {v7, v10, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v9, "guild_id"

    invoke-virtual {v4, v9, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lo/e6;->z(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_62

    goto :goto_63

    :cond_62
    move-object v11, v7

    :goto_63
    const-string v7, "uptime"

    const/4 v9, 0x0

    invoke-virtual {v3, v7, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    const-string v7, "uptime_sec"

    invoke-virtual {v4, v7, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    div-int/lit16 v7, v3, 0xe10

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    div-int/lit8 v10, v3, 0x3c

    rem-int/lit8 v10, v10, 0x3c

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    rem-int/lit8 v12, v3, 0x3c

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    filled-new-array {v7, v10, v12}, [Ljava/lang/Object;

    move-result-object v7

    const/4 v10, 0x3

    invoke-static {v7, v10}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v7

    const-string v10, "%02d:%02d:%02d"

    invoke-static {v10, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lstudio/guild/preview/MainActivity;->z()I

    move-result v10

    const-string v12, "total_bots"

    const/4 v13, 0x4

    invoke-virtual {v4, v12, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    if-ge v12, v1, :cond_a1

    move v12, v1

    :cond_a1
    if-lez v10, :cond_a5

    move v13, v12

    goto :goto_ab

    :cond_a5
    const-string v13, "online_bots"

    invoke-virtual {v4, v13, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    :goto_ab
    const-string v14, "groups_created"

    invoke-virtual {v4, v14, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v14

    const-string v15, "match_started"

    invoke-virtual {v4, v15, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v15

    const-string v1, "match_complete"

    invoke-virtual {v4, v1, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    move/from16 v16, v12

    const-string v12, "grp_count"

    invoke-virtual {v4, v12, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    move-object/from16 v17, v8

    const-string v8, "fail_count"

    invoke-virtual {v4, v8, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    const-string v9, "squad_now"

    move-object/from16 v18, v2

    const-string v2, "Idle"

    invoke-virtual {v4, v9, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v9, Lo/n0;->m:Lorg/json/JSONObject;

    move-object/from16 v19, v2

    const-string v2, "running_team_id"

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v9

    move/from16 v20, v8

    const/4 v8, -0x1

    if-eqz v9, :cond_e8

    move v2, v8

    goto :goto_ee

    :cond_e8
    sget-object v9, Lo/n0;->m:Lorg/json/JSONObject;

    invoke-virtual {v9, v2, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    :goto_ee
    const-string v9, "bots"

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    if-nez v4, :cond_fb

    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    :cond_fb
    if-lez v1, :cond_102

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    goto :goto_115

    :cond_102
    if-lez v10, :cond_113

    invoke-virtual {v0, v10, v3}, Lstudio/guild/preview/MainActivity;->u0(II)I

    move-result v9

    invoke-static {v9}, Lstudio/guild/preview/MainActivity;->E(I)Ljava/lang/String;

    move-result-object v9

    const-string v8, "0:"

    invoke-virtual {v8, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_115

    :cond_113
    const-string v9, "0:IDLE"

    :goto_115
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v21, v3

    const-string v3, "|"

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v9, v20

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v9, v19

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_182

    return-void

    :cond_182
    move-object/from16 v8, v18

    invoke-virtual {v8, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/16 v3, 0x41

    const/16 v8, 0xdc

    move-object/from16 v19, v4

    const/16 v4, 0xeb

    invoke-static {v3, v8, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    const/16 v8, 0xff

    const/16 v4, 0xc3

    move-object/from16 v23, v9

    const/16 v9, 0x46

    invoke-static {v8, v4, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    const/16 v9, 0x38

    move/from16 v24, v12

    const/16 v12, 0xd9

    invoke-static {v9, v12, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    const/16 v12, 0x50

    const/16 v8, 0x91

    move/from16 v25, v13

    const/16 v13, 0xeb

    invoke-static {v12, v13, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    const/16 v12, 0xbe

    const/16 v13, 0x8c

    move/from16 v22, v8

    const/16 v8, 0xff

    invoke-static {v12, v13, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v12

    const/16 v13, 0x6e

    move/from16 v26, v12

    const/16 v12, 0xa5

    invoke-static {v13, v12, v8}, Landroid/graphics/Color;->rgb(III)I

    const/16 v13, 0x6b

    const/16 v12, 0x86

    invoke-static {v8, v13, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v12

    const/16 v8, 0x9b

    const/16 v13, 0xb4

    move/from16 v28, v12

    const/16 v12, 0xa5

    invoke-static {v12, v8, v13}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    new-instance v12, Landroid/text/SpannableStringBuilder;

    invoke-direct {v12}, Landroid/text/SpannableStringBuilder;-><init>()V

    const-string v13, "GUILD GLORY PRO "

    move/from16 v27, v2

    iget v2, v0, Lstudio/guild/preview/MainActivity;->d:I

    move/from16 v29, v14

    const/4 v14, 0x1

    invoke-static {v12, v13, v2, v14}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    const-string v2, "\u00b7 BOT ENGINE\n"

    invoke-static {v12, v2, v4, v14}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    const-string v2, "Region: "

    const/4 v13, 0x0

    invoke-static {v12, v2, v8, v13}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    invoke-static {v5}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-static {v12, v5, v9, v14}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    const-string v2, "   |   Up: "

    invoke-static {v12, v2, v8, v13}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    const-string v2, "\n"

    invoke-virtual {v7, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget v7, v0, Lstudio/guild/preview/MainActivity;->d:I

    invoke-static {v12, v5, v7, v13}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    const-string v5, "Guild : "

    invoke-static {v12, v5, v8, v13}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "  \u00b7  "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v12, v5, v4, v13}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    const-string v5, "\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\n"

    invoke-static {v12, v5, v3, v13}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    const-string v7, "LIVE SUMMARY\n"

    const/4 v11, 0x1

    invoke-static {v12, v7, v4, v11}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    iget v7, v0, Lstudio/guild/preview/MainActivity;->d:I

    const-string v14, "  Match Started  : "

    invoke-static {v12, v14, v7, v13}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v12, v7, v4, v11}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    if-lez v1, :cond_265

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_287

    :cond_265
    if-lez v10, :cond_285

    move/from16 v7, v21

    invoke-virtual {v0, v10, v7}, Lstudio/guild/preview/MainActivity;->u0(II)I

    move-result v7

    invoke-static {v7}, Lstudio/guild/preview/MainActivity;->E(I)Ljava/lang/String;

    move-result-object v7

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "0  (Min "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " left)\n"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_287

    :cond_285
    const-string v7, "0  (Min 09:00 wait)\n"

    :goto_287
    iget v10, v0, Lstudio/guild/preview/MainActivity;->d:I

    const-string v11, "  Match Complete : "

    const/4 v13, 0x0

    invoke-static {v12, v11, v10, v13}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    if-lez v1, :cond_295

    move/from16 v1, v22

    :goto_293
    const/4 v10, 0x1

    goto :goto_298

    :cond_295
    move/from16 v1, v26

    goto :goto_293

    :goto_298
    invoke-static {v12, v7, v1, v10}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    iget v1, v0, Lstudio/guild/preview/MainActivity;->d:I

    const-string v7, "  Groups Created : "

    invoke-static {v12, v7, v1, v13}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v7, v29

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1, v9, v10}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    invoke-static {v12, v5, v3, v13}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    const-string v1, "SQUAD ACTIVITY\n"

    invoke-static {v12, v1, v9, v10}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    if-lez v27, :cond_2c5

    invoke-static/range {v27 .. v27}, Lstudio/guild/preview/MainActivity;->j1(I)I

    move-result v1

    goto :goto_2c6

    :cond_2c5
    const/4 v1, -0x1

    :goto_2c6
    if-lez v27, :cond_2dc

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "[TEAM_"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2fa

    :cond_2dc
    move-object/from16 v1, v17

    invoke-virtual {v6, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2f8

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v7, "["

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 IDLE]"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2fa

    :cond_2f8
    const-string v1, "[IDLE]"

    :goto_2fa
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "  "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v6, v0, Lstudio/guild/preview/MainActivity;->d:I

    const/4 v10, 0x1

    invoke-static {v12, v1, v6, v10}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    const-string v1, "  On:"

    const/4 v6, 0x0

    invoke-static {v12, v1, v8, v6}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v13, v25

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "/"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v10, v16

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v11, v0, Lstudio/guild/preview/MainActivity;->d:I

    const/4 v13, 0x0

    invoke-static {v12, v1, v11, v13}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    const-string v1, "Grp:"

    invoke-static {v12, v1, v8, v13}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v11, v24

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1, v9, v13}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    const-string v1, "Fail:"

    invoke-static {v12, v1, v8, v13}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v6, v20

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "/6\n"

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-lez v6, :cond_374

    move/from16 v6, v28

    goto :goto_375

    :cond_374
    move v6, v4

    :goto_375
    invoke-static {v12, v1, v6, v13}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    const-string v1, "  Now: "

    invoke-static {v12, v1, v8, v13}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v6, v23

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1, v9, v13}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    invoke-static {v12, v5, v3, v13}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    const-string v1, "BOTS LIVE STATUS\n"

    move/from16 v3, v26

    const/4 v5, 0x1

    invoke-static {v12, v1, v3, v5}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    invoke-virtual/range {v19 .. v19}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_3ab

    const-string v1, "  Waiting for active team..."

    invoke-static {v12, v1, v8, v13}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    :cond_3a7
    move-object/from16 v1, v18

    goto/16 :goto_48a

    :cond_3ab
    invoke-virtual/range {v19 .. v19}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v13, 0x0

    :goto_3b0
    if-ge v13, v1, :cond_3a7

    move-object/from16 v3, v19

    invoke-virtual {v3, v13}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "uid"

    const-string v10, "\u2014"

    invoke-virtual {v5, v6, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v10, "level"

    const/4 v11, 0x2

    invoke-virtual {v5, v10, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    const-string v11, "status"

    const-string v14, "OFFLINE"

    invoke-virtual {v5, v11, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3d8

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v11

    sparse-switch v11, :sswitch_data_48e

    :cond_3d8
    :goto_3d8
    const/16 v15, 0xff

    goto :goto_428

    :sswitch_3db
    const-string v11, "STARTING"

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_405

    goto :goto_3d8

    :sswitch_3e4
    const-string v11, "IN_MATCH"

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3ed

    goto :goto_3d8

    :cond_3ed
    move/from16 v11, v22

    :goto_3ef
    const/4 v14, 0x1

    goto :goto_42b

    :sswitch_3f1
    const-string v11, "SEARCHING"

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3fa

    goto :goto_3d8

    :cond_3fa
    move v11, v4

    goto :goto_3ef

    :sswitch_3fc
    const-string v11, "CONNECTING"

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_405

    goto :goto_3d8

    :cond_405
    const/16 v11, 0xa0

    const/16 v14, 0x5a

    const/16 v15, 0xff

    invoke-static {v15, v11, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v11

    goto :goto_3ef

    :sswitch_410
    const/16 v15, 0xff

    const-string v11, "IN_TEAM"

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_426

    goto :goto_428

    :sswitch_41b
    const/16 v15, 0xff

    const-string v11, "ONLINE"

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_426

    goto :goto_428

    :cond_426
    move v11, v9

    goto :goto_3ef

    :goto_428
    move/from16 v11, v28

    goto :goto_3ef

    :goto_42b
    add-int/lit8 v15, v13, 0x1

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move/from16 v16, v1

    const-string v1, ". "

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v14, 0x0

    invoke-static {v12, v1, v8, v14}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v17, v7

    iget v7, v0, Lstudio/guild/preview/MainActivity;->d:I

    invoke-static {v12, v1, v7, v14}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v7, "Lv"

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1, v4, v14}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    invoke-static {v5}, Lo/a1;->d(Ljava/lang/Object;)V

    const/4 v1, 0x1

    invoke-static {v12, v5, v11, v1}, Lstudio/guild/preview/MainActivity;->g(Landroid/text/SpannableStringBuilder;Ljava/lang/String;IZ)V

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    sub-int/2addr v5, v1

    if-ge v13, v5, :cond_481

    invoke-virtual {v12, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :cond_481
    move-object/from16 v19, v3

    move v13, v15

    move/from16 v1, v16

    move-object/from16 v7, v17

    goto/16 :goto_3b0

    :goto_48a
    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :sswitch_data_48e
    .sparse-switch
        -0x74c255ad -> :sswitch_41b
        -0x5fdd26c9 -> :sswitch_410
        -0x11519548 -> :sswitch_3fc
        0x1015811a -> :sswitch_3f1
        0x63d41e0b -> :sswitch_3e4
        0x7d22d040 -> :sswitch_3db
    .end sparse-switch
.end method

.method public final x()I
    .registers 9

    iget-wide v0, p0, Lstudio/guild/preview/MainActivity;->U:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    const/4 v5, 0x0

    if-gtz v4, :cond_a

    return v5

    :cond_a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v0, v6

    const-wide/16 v6, 0x3e8

    div-long/2addr v0, v6

    long-to-int v0, v0

    if-gez v0, :cond_16

    goto :goto_17

    :cond_16
    move v5, v0

    :goto_17
    if-gtz v5, :cond_1b

    iput-wide v2, p0, Lstudio/guild/preview/MainActivity;->U:J

    :cond_1b
    return v5
.end method

.method public final x0()V
    .registers 17

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lstudio/guild/preview/MainActivity;->r()Landroid/widget/LinearLayout;

    move-result-object v1

    const v2, -0x829d5e

    const/16 v3, 0x14

    invoke-virtual {v0, v2, v3}, Lstudio/guild/preview/MainActivity;->M(II)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    sget-object v5, Lo/a;->a:Lo/a;

    const-string v5, "logs_live_hdr"

    const-string v6, "LIVE MATCH LOGS"

    invoke-static {v5, v6}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0xc

    iget v7, v0, Lstudio/guild/preview/MainActivity;->c:I

    const/4 v8, 0x1

    invoke-virtual {v0, v5, v6, v7, v8}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v9, v3, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v9, "logs_full_screen"

    const-string v11, "Full Screen"

    invoke-static {v9, v11}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v9, 0x41400000    # 12.0f

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setTextSize(F)V

    iget v11, v0, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v12, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v13, 0x8

    invoke-virtual {v0, v7, v13}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v7, 0xa

    invoke-virtual {v0, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v14

    const/4 v15, 0x4

    invoke-virtual {v0, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v3

    invoke-virtual {v0, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v0, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v5, v14, v3, v6, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v3, Lo/w1;

    invoke-direct {v3, v0, v7}, Lo/w1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v5, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v4, 0x6

    invoke-virtual {v0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v2, v5, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "btn_clear"

    const-string v5, "Clear"

    invoke-static {v4, v5}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextSize(F)V

    iget v4, v0, Lstudio/guild/preview/MainActivity;->e:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v11, v13}, Lstudio/guild/preview/MainActivity;->p(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v0, v8}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    const v6, -0xaebda2

    invoke-virtual {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v0, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v0, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v0, v15}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v9

    invoke-virtual {v3, v4, v5, v6, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v4, Lo/w1;

    const/16 v5, 0xb

    invoke-direct {v4, v0, v5}, Lo/w1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1, v13}, Lstudio/guild/preview/MainActivity;->F(Landroid/widget/LinearLayout;I)V

    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/16 v3, 0xd

    const/16 v4, 0x18

    const/16 v5, 0x10

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {v2, v8}, Landroid/view/View;->setNestedScrollingEnabled(Z)V

    const-string v3, ""

    iget v4, v0, Lstudio/guild/preview/MainActivity;->d:I

    const/4 v5, 0x0

    const/16 v6, 0xc

    invoke-virtual {v0, v3, v6, v4, v5}, Lstudio/guild/preview/MainActivity;->Y(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v4, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v4, 0x3

    invoke-virtual {v3, v4}, Landroid/view/View;->setTextDirection(I)V

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Landroid/view/View;->setTextAlignment(I)V

    invoke-virtual {v0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-virtual {v0, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v5

    invoke-virtual {v0, v6}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v6

    invoke-virtual {v0, v7}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v7

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v3, v0, Lstudio/guild/preview/MainActivity;->u:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x118

    invoke-virtual {v0, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final y0()V
    .registers 3

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const-string v1, "getDecorView(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->i(Landroid/view/View;)V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->w()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->i:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v0

    iget v1, p0, Lstudio/guild/preview/MainActivity;->a:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->i(Landroid/view/View;)V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v1, Lo/v3;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestApplyInsets()V

    invoke-virtual {p0}, Lstudio/guild/preview/MainActivity;->L()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lstudio/guild/preview/MainActivity;->j:Landroid/widget/LinearLayout;

    return-void
.end method

.method public final z0(IIII)Landroid/widget/FrameLayout;
    .registers 11

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/16 v3, 0x10

    const/16 v4, 0x24

    const/16 v5, 0x16

    invoke-static {v4, v5, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    filled-new-array {p2, v3}, [I

    move-result-object p2

    invoke-direct {v1, v2, p2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 p2, 0xa

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v1, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p2

    invoke-virtual {v1, p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p2, Lo/z3;

    const/4 p3, 0x2

    invoke-direct {p2, p0, p1, p3}, Lo/z3;-><init>(Lstudio/guild/preview/MainActivity;II)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 p3, 0x12

    invoke-virtual {p0, p3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v1

    invoke-virtual {p0, p3}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p3

    const/16 v2, 0x11

    invoke-direct {p1, v1, p3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, p4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p2

    invoke-virtual {p0, p4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result p3

    invoke-direct {p1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

###### Class o.e1 (o.e1)
.class public final synthetic Lo/e1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lstudio/guild/preview/MainActivity;

.field public final synthetic b:Lo/p4;

.field public final synthetic c:Landroid/widget/EditText;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Landroid/widget/Button;

.field public final synthetic f:Lo/p4;

.field public final synthetic g:Lo/p4;

.field public final synthetic h:Lo/p4;

.field public final synthetic i:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Lo/p4;Landroid/widget/EditText;Ljava/lang/String;Landroid/widget/Button;Lo/p4;Lo/p4;Lo/p4;Landroid/widget/TextView;)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/e1;->a:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/e1;->b:Lo/p4;

    iput-object p3, p0, Lo/e1;->c:Landroid/widget/EditText;

    iput-object p4, p0, Lo/e1;->d:Ljava/lang/String;

    iput-object p5, p0, Lo/e1;->e:Landroid/widget/Button;

    iput-object p6, p0, Lo/e1;->f:Lo/p4;

    iput-object p7, p0, Lo/e1;->g:Lo/p4;

    iput-object p8, p0, Lo/e1;->h:Lo/p4;

    iput-object p9, p0, Lo/e1;->i:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 13

    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/e1;->a:Lstudio/guild/preview/MainActivity;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/guild/preview/MainActivity;->l1()Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lo/e1;->b:Lo/p4;

    iget-object v0, v0, Lo/p4;->a:Ljava/lang/Object;

    if-eqz v0, :cond_1d

    check-cast v0, Landroid/app/AlertDialog;

    invoke-static {v0}, Lstudio/guild/preview/MainActivity;->A(Landroid/app/Dialog;)V

    invoke-virtual {p1}, Lstudio/guild/preview/MainActivity;->G()V

    goto/16 :goto_a2

    :cond_1d
    const-string p1, "dialog"

    invoke-static {p1}, Lo/a1;->m(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1

    :cond_24
    iget-object v4, p0, Lo/e1;->c:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lo/e6;->F(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v0, "[0-9]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    const-string v1, "compile(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "input"

    invoke-static {v1, v3}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-nez v0, :cond_5e

    sget-object p1, Lo/a;->a:Lo/a;

    const-string p1, "guild_err_uid"

    const-string v0, "Enter a numeric Guild UID"

    invoke-static {p1, v0}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setError(Ljava/lang/CharSequence;)V

    goto :goto_a2

    :cond_5e
    iget-object v0, p0, Lo/e1;->d:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6c

    const-string p1, "Enter a different Guild UID"

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setError(Ljava/lang/CharSequence;)V

    goto :goto_a2

    :cond_6c
    iget-object v8, p0, Lo/e1;->e:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v8, v1}, Landroid/view/View;->setEnabled(Z)V

    const v1, 0x3f19999a    # 0.6f

    invoke-virtual {v8, v1}, Landroid/view/View;->setAlpha(F)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "old_guild_id"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "new_guild_id"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v9

    const-string v0, "put(...)"

    invoke-static {v0, v9}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v10, Lo/s2;

    iget-object v2, p0, Lo/e1;->f:Lo/p4;

    iget-object v5, p0, Lo/e1;->g:Lo/p4;

    iget-object v6, p0, Lo/e1;->h:Lo/p4;

    iget-object v7, p0, Lo/e1;->i:Landroid/widget/TextView;

    move-object v0, v10

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lo/s2;-><init>(Lstudio/guild/preview/MainActivity;Lo/p4;Ljava/lang/String;Landroid/widget/EditText;Lo/p4;Lo/p4;Landroid/widget/TextView;Landroid/widget/Button;)V

    const-string v0, "change_invalid_guild_id"

    invoke-virtual {p1, v0, v9, v10}, Lstudio/guild/preview/MainActivity;->q(Ljava/lang/String;Lorg/json/JSONObject;Lkotlin/jvm/functions/Function1;)V

    :goto_a2
    return-void
.end method

###### Class o.n2 (o.n2)
.class public final synthetic Lo/n2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    iput p4, p0, Lo/n2;->a:I

    iput-object p1, p0, Lo/n2;->b:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/n2;->c:Ljava/lang/String;

    iput-object p3, p0, Lo/n2;->d:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lo/n2;->a:I

    packed-switch v0, :pswitch_data_28

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/n2;->c:Ljava/lang/String;

    invoke-static {v0}, Lo/a1;->d(Ljava/lang/Object;)V

    iget-object v1, p0, Lo/n2;->d:Ljava/lang/String;

    invoke-static {v1}, Lo/a1;->d(Ljava/lang/Object;)V

    iget-object v2, p0, Lo/n2;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v2, v0, v1}, Lstudio/guild/preview/MainActivity;->S0(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lo/q6;->c:Lo/q6;

    return-object v0

    :pswitch_19
    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object v0, p0, Lo/n2;->c:Ljava/lang/String;

    iget-object v1, p0, Lo/n2;->d:Ljava/lang/String;

    iget-object v2, p0, Lo/n2;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v2, v0, v1}, Lstudio/guild/preview/MainActivity;->S0(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lo/q6;->c:Lo/q6;

    return-object v0

    nop

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_19
    .end packed-switch
.end method

###### Class o.q3 (o.q3)
.class public final synthetic Lo/q3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(ZLstudio/guild/preview/MainActivity;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lo/q3;->a:Z

    iput-object p2, p0, Lo/q3;->b:Lstudio/guild/preview/MainActivity;

    iput-object p3, p0, Lo/q3;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-boolean p1, p0, Lo/q3;->a:Z

    if-nez p1, :cond_13

    new-instance p1, Lo/k1;

    iget-object v0, p0, Lo/q3;->c:Ljava/lang/String;

    iget-object v1, p0, Lo/q3;->b:Lstudio/guild/preview/MainActivity;

    const/4 v2, 0x1

    invoke-direct {p1, v1, v0, v2}, Lo/k1;-><init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;I)V

    invoke-virtual {v1, p1}, Lstudio/guild/preview/MainActivity;->q1(Lkotlin/jvm/functions/Function0;)V

    :cond_13
    return-void
.end method

###### Class o.t2 (o.t2)
.class public final synthetic Lo/t2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    iput p4, p0, Lo/t2;->a:I

    iput-object p1, p0, Lo/t2;->b:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/t2;->c:Ljava/lang/String;

    iput-object p3, p0, Lo/t2;->d:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget p1, p0, Lo/t2;->a:I

    packed-switch p1, :pswitch_data_24

    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/t2;->c:Ljava/lang/String;

    invoke-static {p1}, Lo/a1;->d(Ljava/lang/Object;)V

    iget-object v0, p0, Lo/t2;->d:Ljava/lang/String;

    invoke-static {v0}, Lo/a1;->d(Ljava/lang/Object;)V

    iget-object v1, p0, Lo/t2;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1, p1, v0}, Lstudio/guild/preview/MainActivity;->S0(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_17
    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/t2;->c:Ljava/lang/String;

    iget-object v0, p0, Lo/t2;->d:Ljava/lang/String;

    iget-object v1, p0, Lo/t2;->b:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v1, p1, v0}, Lstudio/guild/preview/MainActivity;->S0(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_17
    .end packed-switch
.end method

###### Class o.t3 (o.t3)
.class public final synthetic Lo/t3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic a:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/t3;->a:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 4

    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-object p1, p0, Lo/t3;->a:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "Remember"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    if-nez p2, :cond_14

    const-string p2, "Key"

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_14
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

###### Class o.u1 (o.u1)
.class public final synthetic Lo/u1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic a:Lo/n4;

.field public final synthetic b:Lo/n4;

.field public final synthetic c:Lo/m4;

.field public final synthetic d:Lstudio/guild/preview/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lo/n4;Lo/n4;Lo/m4;Lstudio/guild/preview/MainActivity;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/u1;->a:Lo/n4;

    iput-object p2, p0, Lo/u1;->b:Lo/n4;

    iput-object p3, p0, Lo/u1;->c:Lo/m4;

    iput-object p4, p0, Lo/u1;->d:Lstudio/guild/preview/MainActivity;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 11

    iget-object v0, p0, Lo/u1;->a:Lo/n4;

    iget-object v1, p0, Lo/u1;->b:Lo/n4;

    iget-object v2, p0, Lo/u1;->c:Lo/m4;

    iget-object v3, p0, Lo/u1;->d:Lstudio/guild/preview/MainActivity;

    sget-boolean v4, Lstudio/guild/preview/MainActivity;->z0:Z

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_ee

    if-eq v4, v6, :cond_78

    const/4 v7, 0x2

    if-eq v4, v7, :cond_19

    goto/16 :goto_fe

    :cond_19
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p2

    iget v0, v0, Lo/n4;->a:F

    sub-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v4

    int-to-float v4, v4

    cmpl-float v0, v0, v4

    if-lez v0, :cond_30

    iput-boolean v6, v2, Lo/m4;->a:Z

    :cond_30
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v2, 0x4c

    invoke-virtual {v3, v2}, Lstudio/guild/preview/MainActivity;->B(I)I

    move-result v2

    sub-int/2addr v0, v2

    int-to-float v0, v0

    neg-float v0, v0

    iget v1, v1, Lo/n4;->a:F

    add-float/2addr v1, p2

    const/4 p2, 0x0

    cmpl-float v2, v0, p2

    if-gtz v2, :cond_5f

    cmpg-float v2, v1, v0

    if-gez v2, :cond_50

    goto :goto_57

    :cond_50
    cmpl-float v0, v1, p2

    if-lez v0, :cond_56

    move v0, p2

    goto :goto_57

    :cond_56
    move v0, v1

    :goto_57
    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationX(F)V

    iput v0, v3, Lstudio/guild/preview/MainActivity;->x0:F

    :cond_5c
    :goto_5c
    move v5, v6

    goto/16 :goto_fe

    :cond_5f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Cannot coerce value to an empty range: maximum 0.0 is less than minimum "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/16 v0, 0x2e

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_78
    iget-boolean p1, v2, Lo/m4;->a:Z

    if-nez p1, :cond_5c

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_b9

    new-instance p1, Landroid/content/Intent;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "package:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    const-string v0, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-direct {p1, v0, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    :try_start_a2
    invoke-virtual {v3, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const-string p1, "Allow \'Display over other apps\' then tap Floating again"

    invoke-static {v3, p1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_ae
    .catchall {:try_start_a2 .. :try_end_ae} :catchall_af

    goto :goto_df

    :catchall_af
    const-string p1, "Open App Info > Display over other apps"

    invoke-static {v3, p1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_df

    :cond_b9
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lstudio/guild/preview/FloatingOverlayService;

    invoke-direct {p1, v3, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    :try_start_c0
    sget-boolean p2, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    sget-boolean p2, Lstudio/guild/preview/FloatingOverlayService;->x:Z

    if-eqz p2, :cond_cc

    invoke-virtual {v3, p1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    goto :goto_df

    :catchall_ca
    move-exception p1

    goto :goto_d0

    :cond_cc
    invoke-virtual {v3, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_cf
    .catchall {:try_start_c0 .. :try_end_cf} :catchall_ca

    goto :goto_df

    :goto_d0
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_d8

    const-string p1, "Overlay unavailable"

    :cond_d8
    invoke-static {v3, p1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_df
    iget-object p1, v3, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    new-instance p2, Lo/r1;

    const/4 v0, 0x7

    invoke-direct {p2, v3, v0}, Lo/r1;-><init>(Lstudio/guild/preview/MainActivity;I)V

    const-wide/16 v0, 0xc8

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_5c

    :cond_ee
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p2

    iput p2, v0, Lo/n4;->a:F

    invoke-virtual {p1}, Landroid/view/View;->getTranslationX()F

    move-result p1

    iput p1, v1, Lo/n4;->a:F

    iput-boolean v5, v2, Lo/m4;->a:Z

    goto/16 :goto_5c

    :goto_fe
    return v5
.end method

###### Class o.u3 (o.u3)
.class public final synthetic Lo/u3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic a:Landroid/widget/EditText;

.field public final synthetic b:Landroid/widget/LinearLayout;

.field public final synthetic c:Lstudio/guild/preview/MainActivity;

.field public final synthetic d:Landroid/widget/TextView;

.field public final synthetic e:Landroid/widget/CheckBox;

.field public final synthetic f:Landroid/content/SharedPreferences;

.field public final synthetic g:Lo/p4;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Landroid/widget/LinearLayout;Lstudio/guild/preview/MainActivity;Landroid/widget/TextView;Landroid/widget/CheckBox;Landroid/content/SharedPreferences;Lo/p4;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/u3;->a:Landroid/widget/EditText;

    iput-object p2, p0, Lo/u3;->b:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lo/u3;->c:Lstudio/guild/preview/MainActivity;

    iput-object p4, p0, Lo/u3;->d:Landroid/widget/TextView;

    iput-object p5, p0, Lo/u3;->e:Landroid/widget/CheckBox;

    iput-object p6, p0, Lo/u3;->f:Landroid/content/SharedPreferences;

    iput-object p7, p0, Lo/u3;->g:Lo/p4;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 11

    iget-object v0, p0, Lo/u3;->a:Landroid/widget/EditText;

    iget-object v1, p0, Lo/u3;->b:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lo/u3;->d:Landroid/widget/TextView;

    iget-object v4, p0, Lo/u3;->e:Landroid/widget/CheckBox;

    iget-object v5, p0, Lo/u3;->f:Landroid/content/SharedPreferences;

    iget-object v6, p0, Lo/u3;->g:Lo/p4;

    iget-object v2, p0, Lo/u3;->c:Lstudio/guild/preview/MainActivity;

    invoke-static/range {v0 .. v6}, Lstudio/guild/preview/MainActivity;->H(Landroid/widget/EditText;Landroid/widget/LinearLayout;Lstudio/guild/preview/MainActivity;Landroid/widget/TextView;Landroid/widget/CheckBox;Landroid/content/SharedPreferences;Lo/p4;)V

    const/4 p1, 0x1

    return p1
.end method

###### Class o.x1 (o.x1)
.class public final synthetic Lo/x1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(ZLstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lo/x1;->a:Z

    iput-object p2, p0, Lo/x1;->b:Lstudio/guild/preview/MainActivity;

    iput-object p3, p0, Lo/x1;->c:Ljava/lang/String;

    iput-object p4, p0, Lo/x1;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    sget-boolean p1, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-boolean p1, p0, Lo/x1;->a:Z

    iget-object v0, p0, Lo/x1;->b:Lstudio/guild/preview/MainActivity;

    if-eqz p1, :cond_16

    iget-object p1, p0, Lo/x1;->c:Ljava/lang/String;

    invoke-static {p1}, Lo/a1;->d(Ljava/lang/Object;)V

    iget-object v1, p0, Lo/x1;->d:Ljava/lang/String;

    invoke-static {v1}, Lo/a1;->d(Ljava/lang/Object;)V

    invoke-virtual {v0, p1, v1}, Lstudio/guild/preview/MainActivity;->S0(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_23

    :cond_16
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Lo/l1;

    const/16 v1, 0x19

    invoke-direct {p1, v0, v1}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    invoke-virtual {v0, p1}, Lstudio/guild/preview/MainActivity;->q1(Lkotlin/jvm/functions/Function0;)V

    :goto_23
    return-void
.end method

###### Class o.y (o.y)
.class public final synthetic Lo/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroid/content/Context;

.field public final synthetic b:Z

.field public final synthetic c:Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;ZLkotlin/jvm/functions/Function1;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/y;->a:Landroid/content/Context;

    iput-boolean p2, p0, Lo/y;->b:Z

    iput-object p3, p0, Lo/y;->c:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lo/y;->a:Landroid/content/Context;

    invoke-static {v0}, Lo/a1;->d(Ljava/lang/Object;)V

    iget-boolean v1, p0, Lo/y;->b:Z

    invoke-static {v0, v1}, Lstudio/guild/preview/SecureRuntime;->syncDevicePolicyIfDue(Landroid/content/Context;Z)Z

    move-result v1

    sget-object v2, Lo/n0;->a:Lo/n0;

    invoke-static {}, Lo/n0;->d()Z

    move-result v2

    if-eqz v2, :cond_1e

    new-instance v2, Lo/k0;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lo/k0;-><init>(Landroid/content/Context;ZI)V

    sget-object v0, Lo/n0;->b:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_1e
    iget-object v0, p0, Lo/y;->c:Lkotlin/jvm/functions/Function1;

    if-eqz v0, :cond_29

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_29
    return-void
.end method

###### Class o.y1 (o.y1)
.class public final synthetic Lo/y1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lstudio/guild/preview/MainActivity;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Landroid/content/SharedPreferences;

.field public final synthetic d:Landroid/widget/TextView;

.field public final synthetic e:Z

.field public final synthetic f:Lo/p4;


# direct methods
.method public synthetic constructor <init>(Lstudio/guild/preview/MainActivity;Ljava/lang/String;Landroid/content/SharedPreferences;Landroid/widget/TextView;ZLo/p4;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/y1;->a:Lstudio/guild/preview/MainActivity;

    iput-object p2, p0, Lo/y1;->b:Ljava/lang/String;

    iput-object p3, p0, Lo/y1;->c:Landroid/content/SharedPreferences;

    iput-object p4, p0, Lo/y1;->d:Landroid/widget/TextView;

    iput-boolean p5, p0, Lo/y1;->e:Z

    iput-object p6, p0, Lo/y1;->f:Lo/p4;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 10

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    sget-object v0, Lstudio/guild/preview/SecureRuntime;->INSTANCE:Lstudio/guild/preview/SecureRuntime;

    iget-object v5, p0, Lo/y1;->a:Lstudio/guild/preview/MainActivity;

    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getApplicationContext(...)"

    invoke-static {v2, v1}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v6, p0, Lo/y1;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v6}, Lstudio/guild/preview/SecureRuntime;->activateLicense(Landroid/content/Context;Ljava/lang/String;)Lo/w5;

    move-result-object v0

    instance-of v1, v0, Lo/s5;

    iget-object v7, v5, Lstudio/guild/preview/MainActivity;->g:Landroid/os/Handler;

    iget-object v4, p0, Lo/y1;->d:Landroid/widget/TextView;

    if-eqz v1, :cond_2e

    new-instance v0, Lo/y2;

    iget-object v2, p0, Lo/y1;->c:Landroid/content/SharedPreferences;

    iget-boolean v8, p0, Lo/y1;->e:Z

    move-object v1, v0

    move-object v3, v4

    move-object v4, v5

    move v5, v8

    invoke-direct/range {v1 .. v6}, Lo/y2;-><init>(Landroid/content/SharedPreferences;Landroid/widget/TextView;Lstudio/guild/preview/MainActivity;ZLjava/lang/String;)V

    invoke-virtual {v7, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_73

    :cond_2e
    instance-of v1, v0, Lo/t5;

    iget-object v3, p0, Lo/y1;->f:Lo/p4;

    if-eqz v1, :cond_42

    new-instance v8, Lo/h0;

    move-object v2, v0

    check-cast v2, Lo/t5;

    const/4 v6, 0x1

    move-object v1, v8

    invoke-direct/range {v1 .. v6}, Lo/h0;-><init>(Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v7, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_73

    :cond_42
    instance-of v1, v0, Lo/v5;

    if-eqz v1, :cond_52

    new-instance v1, Lo/q1;

    check-cast v0, Lo/v5;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v3, v5, v2}, Lo/q1;-><init>(Ljava/lang/Object;Ljava/io/Serializable;Lstudio/guild/preview/MainActivity;I)V

    invoke-virtual {v7, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_73

    :cond_52
    instance-of v1, v0, Lo/u5;

    if-eqz v1, :cond_74

    check-cast v0, Lo/u5;

    iget-object v0, v0, Lo/u5;->a:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toUpperCase(...)"

    invoke-static {v1, v0}, Lo/a1;->f(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "ERROR: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lo/h0;

    invoke-direct {v1, v3, v4, v0, v5}, Lo/h0;-><init>(Lo/p4;Landroid/widget/TextView;Ljava/lang/String;Lstudio/guild/preview/MainActivity;)V

    invoke-virtual {v7, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_73
    return-void

    :cond_74
    new-instance v0, Lo/i4;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0
.end method

###### Class o.y2 (o.y2)
.class public final synthetic Lo/y2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroid/content/SharedPreferences;

.field public final synthetic b:Landroid/widget/TextView;

.field public final synthetic c:Lstudio/guild/preview/MainActivity;

.field public final synthetic d:Z

.field public final synthetic e:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;Landroid/widget/TextView;Lstudio/guild/preview/MainActivity;ZLjava/lang/String;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/y2;->a:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lo/y2;->b:Landroid/widget/TextView;

    iput-object p3, p0, Lo/y2;->c:Lstudio/guild/preview/MainActivity;

    iput-boolean p4, p0, Lo/y2;->d:Z

    iput-object p5, p0, Lo/y2;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 10

    iget-object v0, p0, Lo/y2;->a:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lo/y2;->b:Landroid/widget/TextView;

    iget-object v2, p0, Lo/y2;->c:Lstudio/guild/preview/MainActivity;

    iget-boolean v3, p0, Lo/y2;->d:Z

    iget-object v4, p0, Lo/y2;->e:Ljava/lang/String;

    sget-boolean v5, Lstudio/guild/preview/MainActivity;->z0:Z

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const-string v7, "Remember"

    const-string v8, "Key"

    if-eqz v3, :cond_1f

    invoke-interface {v0, v8, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0, v7, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_25

    :cond_1f
    invoke-interface {v0, v8}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0, v7, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :goto_25
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    sput-boolean v5, Lstudio/guild/preview/MainActivity;->C0:Z

    const-string v0, ""

    sput-object v0, Lstudio/guild/preview/MainActivity;->D0:Ljava/lang/String;

    const/16 v0, 0xe3

    const/16 v3, 0x9a

    const/16 v4, 0x34

    invoke-static {v4, v0, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    sput-boolean v6, Lstudio/guild/preview/MainActivity;->z0:Z

    invoke-virtual {v2}, Lstudio/guild/preview/MainActivity;->e0()Z

    move-result v0

    const-string v3, "gate_authorized"

    if-nez v0, :cond_54

    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "AUTHORIZED \u00b7 INSTALL MODULES..."

    invoke-static {v3, v0}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2}, Lstudio/guild/preview/MainActivity;->T()V

    goto :goto_65

    :cond_54
    sget-object v0, Lo/a;->a:Lo/a;

    const-string v0, "AUTHORIZED \u00b7 STARTING ENGINE..."

    invoke-static {v3, v0}, Lo/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2}, Lstudio/guild/preview/MainActivity;->n()V

    invoke-virtual {v2}, Lstudio/guild/preview/MainActivity;->B0()V

    :goto_65
    return-void
.end method

###### Class o.z2 (o.z2)
.class public final synthetic Lo/z2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lstudio/guild/preview/MainActivity;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(ZLstudio/guild/preview/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lo/z2;->a:Z

    iput-object p2, p0, Lo/z2;->b:Lstudio/guild/preview/MainActivity;

    iput-object p3, p0, Lo/z2;->c:Ljava/lang/String;

    iput-object p4, p0, Lo/z2;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    sget-boolean v0, Lstudio/guild/preview/MainActivity;->z0:Z

    iget-boolean v0, p0, Lo/z2;->a:Z

    iget-object v1, p0, Lo/z2;->b:Lstudio/guild/preview/MainActivity;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lo/z2;->c:Ljava/lang/String;

    iget-object v2, p0, Lo/z2;->d:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lstudio/guild/preview/MainActivity;->S0(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1d

    :cond_10
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lo/l1;

    const/16 v2, 0x19

    invoke-direct {v0, v1, v2}, Lo/l1;-><init>(Landroid/content/ContextWrapper;I)V

    invoke-virtual {v1, v0}, Lstudio/guild/preview/MainActivity;->q1(Lkotlin/jvm/functions/Function0;)V

    :goto_1d
    sget-object v0, Lo/q6;->c:Lo/q6;

    return-object v0
.end method
