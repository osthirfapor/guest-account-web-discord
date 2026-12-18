package o;

/* JADX INFO: loaded from: classes.dex */
public final class a6 extends b6 {
    public final int a;
    public final String b;
    public final boolean c;

    public a6(int i, String str, boolean z) {
        a1.g("updateUrl", str);
        this.a = i;
        this.b = str;
        this.c = z;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof a6)) {
            return false;
        }
        a6 a6Var = (a6) obj;
        return this.a == a6Var.a && a1.b(this.b, a6Var.b) && this.c == a6Var.c;
    }

    public final int hashCode() {
        return Boolean.hashCode(this.c) + m0.a(this.b, Integer.hashCode(this.a) * 31, 31);
    }

    public final String toString() {
        return "UpdateRequired(minVersion=" + this.a + ", updateUrl=" + this.b + ", expired=" + this.c + ")";
    }
}
