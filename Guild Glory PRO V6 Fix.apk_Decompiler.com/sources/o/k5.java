package o;

/* JADX INFO: loaded from: classes.dex */
public final class k5 extends m5 {
    public final int a;
    public final String b;

    public k5(int i, String str) {
        a1.g("reason", str);
        this.a = i;
        this.b = str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof k5)) {
            return false;
        }
        k5 k5Var = (k5) obj;
        return this.a == k5Var.a && a1.b(this.b, k5Var.b);
    }

    public final int hashCode() {
        return this.b.hashCode() + (Integer.hashCode(this.a) * 31);
    }

    public final String toString() {
        return "Tampered(mask=" + this.a + ", reason=" + this.b + ")";
    }
}
