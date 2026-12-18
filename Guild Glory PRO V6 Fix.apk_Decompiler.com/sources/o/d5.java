package o;

/* JADX INFO: loaded from: classes.dex */
public final class d5 extends f5 {
    public final String a;

    public d5(String str) {
        this.a = str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof d5) && a1.b(this.a, ((d5) obj).a);
    }

    public final int hashCode() {
        return this.a.hashCode();
    }

    public final String toString() {
        return "Ok(redirectUrl=" + this.a + ")";
    }
}
