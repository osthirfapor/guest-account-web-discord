package o;

/* JADX INFO: loaded from: classes.dex */
public final class l5 extends m5 {
    public final int a;
    public final String b;
    public final boolean c;

    public l5(int i, String str, boolean z) {
        a1.g("updateUrl", str);
        this.a = i;
        this.b = str;
        this.c = z;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof l5)) {
            return false;
        }
        l5 l5Var = (l5) obj;
        return this.a == l5Var.a && a1.b(this.b, l5Var.b) && this.c == l5Var.c;
    }

    public final int hashCode() {
        return Boolean.hashCode(this.c) + m0.a(this.b, Integer.hashCode(this.a) * 31, 31);
    }

    public final String toString() {
        return "UpdateRequired(minVersion=" + this.a + ", updateUrl=" + this.b + ", expired=" + this.c + ")";
    }
}
