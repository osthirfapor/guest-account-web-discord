###### Class o.l4 (o.l4)
.class public final Lo/l4;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:I

.field public final d:I

.field public final e:Z

.field public final f:Ljava/lang/String;

.field public final g:Ljava/lang/String;

.field public final h:Ljava/lang/String;

.field public final i:Ljava/lang/String;

.field public final j:Ljava/lang/String;

.field public final k:Ljava/lang/String;

.field public final l:Ljava/lang/String;

.field public final m:Ljava/lang/String;

.field public final n:Ljava/lang/String;

.field public final o:Ljava/lang/String;

.field public final p:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .registers 30

    move-object v0, p0

    move-object/from16 v1, p6

    move-object/from16 v2, p7

    move-object/from16 v3, p8

    move-object/from16 v4, p9

    move-object/from16 v5, p10

    move-object/from16 v6, p11

    move-object/from16 v7, p12

    move-object/from16 v8, p13

    move-object/from16 v9, p14

    move-object/from16 v10, p15

    move-object/from16 v11, p16

    const-string v12, "updateRedirectUrl"

    invoke-static {v12, v1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v12, "getKeyUrl"

    invoke-static {v12, v2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v12, "howToGetKeyUrl"

    invoke-static {v12, v3}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v12, "howToUseAppUrl"

    invoke-static {v12, v4}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v12, "tgChannelUrl"

    invoke-static {v12, v5}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v12, "tgChannelLabel"

    invoke-static {v12, v6}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v12, "tgContact1"

    invoke-static {v12, v7}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v12, "tgContact1Label"

    invoke-static {v12, v8}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v12, "tgContact2"

    invoke-static {v12, v9}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v12, "tgContact2Label"

    invoke-static {v12, v10}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v12, "blockedHosts"

    invoke-static {v12, v11}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v12, p1

    iput-object v12, v0, Lo/l4;->a:Ljava/lang/String;

    move-object v12, p2

    iput-object v12, v0, Lo/l4;->b:Ljava/lang/String;

    move/from16 v12, p3

    iput v12, v0, Lo/l4;->c:I

    move/from16 v12, p4

    iput v12, v0, Lo/l4;->d:I

    move/from16 v12, p5

    iput-boolean v12, v0, Lo/l4;->e:Z

    iput-object v1, v0, Lo/l4;->f:Ljava/lang/String;

    iput-object v2, v0, Lo/l4;->g:Ljava/lang/String;

    iput-object v3, v0, Lo/l4;->h:Ljava/lang/String;

    iput-object v4, v0, Lo/l4;->i:Ljava/lang/String;

    iput-object v5, v0, Lo/l4;->j:Ljava/lang/String;

    iput-object v6, v0, Lo/l4;->k:Ljava/lang/String;

    iput-object v7, v0, Lo/l4;->l:Ljava/lang/String;

    iput-object v8, v0, Lo/l4;->m:Ljava/lang/String;

    iput-object v9, v0, Lo/l4;->n:Ljava/lang/String;

    iput-object v10, v0, Lo/l4;->o:Ljava/lang/String;

    iput-object v11, v0, Lo/l4;->p:Ljava/util/List;

    return-void
.end method

.method public static a(Lo/l4;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lo/l4;
    .registers 29

    move-object/from16 v0, p0

    move/from16 v1, p9

    iget-object v2, v0, Lo/l4;->a:Ljava/lang/String;

    iget-object v3, v0, Lo/l4;->b:Ljava/lang/String;

    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_f

    iget v4, v0, Lo/l4;->c:I

    goto :goto_11

    :cond_f
    move/from16 v4, p1

    :goto_11
    and-int/lit8 v5, v1, 0x10

    if-eqz v5, :cond_19

    iget-boolean v5, v0, Lo/l4;->e:Z

    move v6, v5

    goto :goto_1b

    :cond_19
    move/from16 v6, p2

    :goto_1b
    and-int/lit8 v5, v1, 0x20

    if-eqz v5, :cond_23

    iget-object v5, v0, Lo/l4;->f:Ljava/lang/String;

    move-object v7, v5

    goto :goto_25

    :cond_23
    move-object/from16 v7, p3

    :goto_25
    and-int/lit8 v5, v1, 0x40

    if-eqz v5, :cond_2d

    iget-object v5, v0, Lo/l4;->g:Ljava/lang/String;

    move-object v8, v5

    goto :goto_2f

    :cond_2d
    move-object/from16 v8, p4

    :goto_2f
    and-int/lit16 v5, v1, 0x80

    if-eqz v5, :cond_37

    iget-object v5, v0, Lo/l4;->h:Ljava/lang/String;

    move-object v9, v5

    goto :goto_39

    :cond_37
    move-object/from16 v9, p5

    :goto_39
    and-int/lit16 v5, v1, 0x100

    if-eqz v5, :cond_41

    iget-object v5, v0, Lo/l4;->i:Ljava/lang/String;

    move-object v10, v5

    goto :goto_43

    :cond_41
    move-object/from16 v10, p6

    :goto_43
    and-int/lit16 v5, v1, 0x200

    if-eqz v5, :cond_4b

    iget-object v5, v0, Lo/l4;->j:Ljava/lang/String;

    move-object v11, v5

    goto :goto_4d

    :cond_4b
    move-object/from16 v11, p7

    :goto_4d
    and-int/lit16 v1, v1, 0x400

    if-eqz v1, :cond_55

    iget-object v1, v0, Lo/l4;->k:Ljava/lang/String;

    move-object v12, v1

    goto :goto_57

    :cond_55
    move-object/from16 v12, p8

    :goto_57
    const-string v1, "updateRedirectUrl"

    invoke-static {v1, v7}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "getKeyUrl"

    invoke-static {v1, v8}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "howToGetKeyUrl"

    invoke-static {v1, v9}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "howToUseAppUrl"

    invoke-static {v1, v10}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "tgChannelUrl"

    invoke-static {v1, v11}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "tgChannelLabel"

    invoke-static {v1, v12}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "tgContact1"

    iget-object v5, v0, Lo/l4;->l:Ljava/lang/String;

    move-object v13, v5

    invoke-static {v1, v5}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "tgContact1Label"

    iget-object v5, v0, Lo/l4;->m:Ljava/lang/String;

    move-object v14, v5

    invoke-static {v1, v5}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "tgContact2"

    iget-object v5, v0, Lo/l4;->n:Ljava/lang/String;

    move-object v15, v5

    invoke-static {v1, v5}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "tgContact2Label"

    iget-object v5, v0, Lo/l4;->o:Ljava/lang/String;

    move-object/from16 v16, v5

    invoke-static {v1, v5}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "blockedHosts"

    iget-object v5, v0, Lo/l4;->p:Ljava/util/List;

    move-object/from16 v17, v5

    invoke-static {v1, v5}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v18, Lo/l4;

    move-object/from16 v1, v18

    iget v5, v0, Lo/l4;->d:I

    invoke-direct/range {v1 .. v17}, Lo/l4;-><init>(Ljava/lang/String;Ljava/lang/String;IIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    return-object v18
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lo/l4;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lo/l4;

    iget-object v1, p1, Lo/l4;->a:Ljava/lang/String;

    iget-object v3, p0, Lo/l4;->a:Ljava/lang/String;

    invoke-static {v3, v1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lo/l4;->b:Ljava/lang/String;

    iget-object v3, p1, Lo/l4;->b:Ljava/lang/String;

    invoke-static {v1, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget v1, p0, Lo/l4;->c:I

    iget v3, p1, Lo/l4;->c:I

    if-eq v1, v3, :cond_29

    return v2

    :cond_29
    iget v1, p0, Lo/l4;->d:I

    iget v3, p1, Lo/l4;->d:I

    if-eq v1, v3, :cond_30

    return v2

    :cond_30
    iget-boolean v1, p0, Lo/l4;->e:Z

    iget-boolean v3, p1, Lo/l4;->e:Z

    if-eq v1, v3, :cond_37

    return v2

    :cond_37
    iget-object v1, p0, Lo/l4;->f:Ljava/lang/String;

    iget-object v3, p1, Lo/l4;->f:Ljava/lang/String;

    invoke-static {v1, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_42

    return v2

    :cond_42
    iget-object v1, p0, Lo/l4;->g:Ljava/lang/String;

    iget-object v3, p1, Lo/l4;->g:Ljava/lang/String;

    invoke-static {v1, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4d

    return v2

    :cond_4d
    iget-object v1, p0, Lo/l4;->h:Ljava/lang/String;

    iget-object v3, p1, Lo/l4;->h:Ljava/lang/String;

    invoke-static {v1, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_58

    return v2

    :cond_58
    iget-object v1, p0, Lo/l4;->i:Ljava/lang/String;

    iget-object v3, p1, Lo/l4;->i:Ljava/lang/String;

    invoke-static {v1, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_63

    return v2

    :cond_63
    iget-object v1, p0, Lo/l4;->j:Ljava/lang/String;

    iget-object v3, p1, Lo/l4;->j:Ljava/lang/String;

    invoke-static {v1, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6e

    return v2

    :cond_6e
    iget-object v1, p0, Lo/l4;->k:Ljava/lang/String;

    iget-object v3, p1, Lo/l4;->k:Ljava/lang/String;

    invoke-static {v1, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_79

    return v2

    :cond_79
    iget-object v1, p0, Lo/l4;->l:Ljava/lang/String;

    iget-object v3, p1, Lo/l4;->l:Ljava/lang/String;

    invoke-static {v1, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_84

    return v2

    :cond_84
    iget-object v1, p0, Lo/l4;->m:Ljava/lang/String;

    iget-object v3, p1, Lo/l4;->m:Ljava/lang/String;

    invoke-static {v1, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8f

    return v2

    :cond_8f
    iget-object v1, p0, Lo/l4;->n:Ljava/lang/String;

    iget-object v3, p1, Lo/l4;->n:Ljava/lang/String;

    invoke-static {v1, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9a

    return v2

    :cond_9a
    iget-object v1, p0, Lo/l4;->o:Ljava/lang/String;

    iget-object v3, p1, Lo/l4;->o:Ljava/lang/String;

    invoke-static {v1, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a5

    return v2

    :cond_a5
    iget-object v1, p0, Lo/l4;->p:Ljava/util/List;

    iget-object p1, p1, Lo/l4;->p:Ljava/util/List;

    invoke-static {v1, p1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b0

    return v2

    :cond_b0
    return v0
.end method

.method public final hashCode()I
    .registers 4

    iget-object v0, p0, Lo/l4;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x1f

    mul-int/2addr v0, v1

    iget-object v2, p0, Lo/l4;->b:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lo/m0;->a(Ljava/lang/String;II)I

    move-result v0

    iget v2, p0, Lo/l4;->c:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v2, v0

    mul-int/2addr v2, v1

    iget v0, p0, Lo/l4;->d:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    iget-boolean v2, p0, Lo/l4;->e:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v2, v0

    mul-int/2addr v2, v1

    iget-object v0, p0, Lo/l4;->f:Ljava/lang/String;

    invoke-static {v0, v2, v1}, Lo/m0;->a(Ljava/lang/String;II)I

    move-result v0

    iget-object v2, p0, Lo/l4;->g:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lo/m0;->a(Ljava/lang/String;II)I

    move-result v0

    iget-object v2, p0, Lo/l4;->h:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lo/m0;->a(Ljava/lang/String;II)I

    move-result v0

    iget-object v2, p0, Lo/l4;->i:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lo/m0;->a(Ljava/lang/String;II)I

    move-result v0

    iget-object v2, p0, Lo/l4;->j:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lo/m0;->a(Ljava/lang/String;II)I

    move-result v0

    iget-object v2, p0, Lo/l4;->k:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lo/m0;->a(Ljava/lang/String;II)I

    move-result v0

    iget-object v2, p0, Lo/l4;->l:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lo/m0;->a(Ljava/lang/String;II)I

    move-result v0

    iget-object v2, p0, Lo/l4;->m:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lo/m0;->a(Ljava/lang/String;II)I

    move-result v0

    iget-object v2, p0, Lo/l4;->n:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lo/m0;->a(Ljava/lang/String;II)I

    move-result v0

    iget-object v2, p0, Lo/l4;->o:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lo/m0;->a(Ljava/lang/String;II)I

    move-result v0

    iget-object v1, p0, Lo/l4;->p:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Config(appTitle="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lo/l4;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", engineVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lo/l4;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", minAppVersionCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lo/l4;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxAppVersionCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lo/l4;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", appExpired="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lo/l4;->e:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", updateRedirectUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lo/l4;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", getKeyUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lo/l4;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", howToGetKeyUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lo/l4;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", howToUseAppUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lo/l4;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", tgChannelUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lo/l4;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", tgChannelLabel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lo/l4;->k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", tgContact1="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lo/l4;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", tgContact1Label="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lo/l4;->m:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", tgContact2="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lo/l4;->n:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", tgContact2Label="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lo/l4;->o:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", blockedHosts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lo/l4;->p:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
