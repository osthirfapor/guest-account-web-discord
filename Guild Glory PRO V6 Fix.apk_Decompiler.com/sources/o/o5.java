package o;

/* JADX INFO: loaded from: classes.dex */
public final class o5 extends q5 {
    public final String a;
    public final String b;

    public o5(String str, String str2) {
        this.a = str;
        this.b = str2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof o5)) {
            return false;
        }
        o5 o5Var = (o5) obj;
        return a1.b(this.a, o5Var.a) && a1.b(this.b, o5Var.b);
    }

    public final int hashCode() {
        return this.b.hashCode() + (this.a.hashCode() * 31);
    }

    public final String toString() {
        return "Rejected(message=" + this.a + ", code=" + this.b + ")";
    }
}
