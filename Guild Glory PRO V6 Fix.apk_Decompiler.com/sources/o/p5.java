package o;

/* JADX INFO: loaded from: classes.dex */
public final class p5 extends q5 {
    public final String a;
    public final String b;

    public p5(String str, String str2) {
        a1.g("keyPreview", str);
        this.a = str;
        this.b = str2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof p5)) {
            return false;
        }
        p5 p5Var = (p5) obj;
        return a1.b(this.a, p5Var.a) && a1.b(this.b, p5Var.b);
    }

    public final int hashCode() {
        return this.b.hashCode() + (this.a.hashCode() * 31);
    }

    public final String toString() {
        return "Valid(keyPreview=" + this.a + ", expiresAt=" + this.b + ")";
    }
}
