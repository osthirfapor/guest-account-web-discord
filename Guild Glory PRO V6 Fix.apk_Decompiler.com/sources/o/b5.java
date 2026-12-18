package o;

/* JADX INFO: loaded from: classes.dex */
public final class b5 extends f5 {
    public final int a;
    public final String b;
    public final boolean c;

    public b5(int i, String str, boolean z) {
        this.a = i;
        this.b = str;
        this.c = z;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b5)) {
            return false;
        }
        b5 b5Var = (b5) obj;
        return this.a == b5Var.a && a1.b(this.b, b5Var.b) && this.c == b5Var.c;
    }

    public final int hashCode() {
        return Boolean.hashCode(this.c) + m0.a(this.b, Integer.hashCode(this.a) * 31, 31);
    }

    public final String toString() {
        return "Expired(minVersion=" + this.a + ", redirectUrl=" + this.b + ", appExpired=" + this.c + ")";
    }
}
