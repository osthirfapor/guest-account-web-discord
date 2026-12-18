###### Class o.c6 (o.c6)
.class public final Lo/c6;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public final e:J


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .registers 8

    const-string v0, "howToGetKeyUrl"

    invoke-static {v0, p1}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "howToUseAppUrl"

    invoke-static {v0, p2}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "tgChannelUrl"

    invoke-static {v0, p3}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "tgChannelLabel"

    invoke-static {v0, p4}, Lo/a1;->g(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo/c6;->a:Ljava/lang/String;

    iput-object p2, p0, Lo/c6;->b:Ljava/lang/String;

    iput-object p3, p0, Lo/c6;->c:Ljava/lang/String;

    iput-object p4, p0, Lo/c6;->d:Ljava/lang/String;

    iput-wide p5, p0, Lo/c6;->e:J

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lo/c6;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lo/c6;

    iget-object v1, p1, Lo/c6;->a:Ljava/lang/String;

    iget-object v3, p0, Lo/c6;->a:Ljava/lang/String;

    invoke-static {v3, v1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lo/c6;->b:Ljava/lang/String;

    iget-object v3, p1, Lo/c6;->b:Ljava/lang/String;

    invoke-static {v1, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lo/c6;->c:Ljava/lang/String;

    iget-object v3, p1, Lo/c6;->c:Ljava/lang/String;

    invoke-static {v1, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lo/c6;->d:Ljava/lang/String;

    iget-object v3, p1, Lo/c6;->d:Ljava/lang/String;

    invoke-static {v1, v3}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-wide v3, p0, Lo/c6;->e:J

    iget-wide v5, p1, Lo/c6;->e:J

    cmp-long p1, v3, v5

    if-eqz p1, :cond_41

    return v2

    :cond_41
    return v0
.end method

.method public final hashCode()I
    .registers 4

    iget-object v0, p0, Lo/c6;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x1f

    mul-int/2addr v0, v1

    iget-object v2, p0, Lo/c6;->b:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lo/m0;->a(Ljava/lang/String;II)I

    move-result v0

    iget-object v2, p0, Lo/c6;->c:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lo/m0;->a(Ljava/lang/String;II)I

    move-result v0

    iget-object v2, p0, Lo/c6;->d:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lo/m0;->a(Ljava/lang/String;II)I

    move-result v0

    iget-wide v1, p0, Lo/c6;->e:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "StaticLinks(howToGetKeyUrl="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lo/c6;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", howToUseAppUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lo/c6;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", tgChannelUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lo/c6;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", tgChannelLabel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lo/c6;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", cachedAtMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lo/c6;->e:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
