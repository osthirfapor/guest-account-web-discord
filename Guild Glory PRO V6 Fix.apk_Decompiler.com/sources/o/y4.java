package o;

/* JADX INFO: loaded from: classes.dex */
public final class y4 extends a5 {
    public final int a;
    public final String b;

    public y4(int i, String str) {
        a1.g("reason", str);
        this.a = i;
        this.b = str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof y4)) {
            return false;
        }
        y4 y4Var = (y4) obj;
        return this.a == y4Var.a && a1.b(this.b, y4Var.b);
    }

    public final int hashCode() {
        return this.b.hashCode() + (Integer.hashCode(this.a) * 31);
    }

    public final String toString() {
        return "Tampered(mask=" + this.a + ", reason=" + this.b + ")";
    }
}
