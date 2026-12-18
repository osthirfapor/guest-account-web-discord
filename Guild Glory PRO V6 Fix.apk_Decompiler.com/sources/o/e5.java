package o;

/* JADX INFO: loaded from: classes.dex */
public final class e5 extends f5 {
    public final int a;
    public final String b;

    public e5(int i, String str) {
        a1.g("reason", str);
        this.a = i;
        this.b = str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof e5)) {
            return false;
        }
        e5 e5Var = (e5) obj;
        return this.a == e5Var.a && a1.b(this.b, e5Var.b);
    }

    public final int hashCode() {
        return this.b.hashCode() + (Integer.hashCode(this.a) * 31);
    }

    public final String toString() {
        return "Tampered(mask=" + this.a + ", reason=" + this.b + ")";
    }
}
