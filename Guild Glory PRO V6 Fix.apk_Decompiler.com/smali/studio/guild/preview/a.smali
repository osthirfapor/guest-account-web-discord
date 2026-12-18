###### Class studio.guild.preview.a (studio.guild.preview.a)
.class public final Lstudio/guild/preview/a;
.super Lo/b6;
.source "SourceFile"


# instance fields
.field public final a:Lstudio/guild/preview/SecureSessionStore$SessionState;


# direct methods
.method public constructor <init>(Lstudio/guild/preview/SecureSessionStore$SessionState;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/guild/preview/a;->a:Lstudio/guild/preview/SecureSessionStore$SessionState;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lstudio/guild/preview/a;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lstudio/guild/preview/a;

    iget-object v1, p0, Lstudio/guild/preview/a;->a:Lstudio/guild/preview/SecureSessionStore$SessionState;

    iget-object p1, p1, Lstudio/guild/preview/a;->a:Lstudio/guild/preview/SecureSessionStore$SessionState;

    invoke-static {v1, p1}, Lo/a1;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lstudio/guild/preview/a;->a:Lstudio/guild/preview/SecureSessionStore$SessionState;

    invoke-virtual {v0}, Lstudio/guild/preview/SecureSessionStore$SessionState;->hashCode()I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Active(session="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lstudio/guild/preview/a;->a:Lstudio/guild/preview/SecureSessionStore$SessionState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
