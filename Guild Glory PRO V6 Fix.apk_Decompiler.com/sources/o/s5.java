package o;

/* JADX INFO: loaded from: classes.dex */
public final class s5 extends w5 {
    public final String a;
    public final String b;

    public s5(String str, String str2) {
        a1.g("keyPreview", str);
        this.a = str;
        this.b = str2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof s5)) {
            return false;
        }
        s5 s5Var = (s5) obj;
        return a1.b(this.a, s5Var.a) && a1.b(this.b, s5Var.b);
    }

    public final int hashCode() {
        return this.b.hashCode() + (this.a.hashCode() * 31);
    }

    public final String toString() {
        return "Activated(keyPreview=" + this.a + ", expiresAt=" + this.b + ")";
    }
}
