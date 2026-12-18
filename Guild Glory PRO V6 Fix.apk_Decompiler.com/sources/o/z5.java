package o;

/* JADX INFO: loaded from: classes.dex */
public final class z5 extends b6 {
    public final int a;
    public final String b;

    public z5(int i, String str) {
        a1.g("reason", str);
        this.a = i;
        this.b = str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof z5)) {
            return false;
        }
        z5 z5Var = (z5) obj;
        return this.a == z5Var.a && a1.b(this.b, z5Var.b);
    }

    public final int hashCode() {
        return this.b.hashCode() + (Integer.hashCode(this.a) * 31);
    }

    public final String toString() {
        return "Tampered(mask=" + this.a + ", reason=" + this.b + ")";
    }
}
