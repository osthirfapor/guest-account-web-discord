package o;

/* JADX INFO: loaded from: classes.dex */
public final class z4 extends a5 {
    public final int a;
    public final String b;
    public final boolean c;

    public z4(int i, String str, boolean z) {
        this.a = i;
        this.b = str;
        this.c = z;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof z4)) {
            return false;
        }
        z4 z4Var = (z4) obj;
        return this.a == z4Var.a && a1.b(this.b, z4Var.b) && this.c == z4Var.c;
    }

    public final int hashCode() {
        return Boolean.hashCode(this.c) + m0.a(this.b, Integer.hashCode(this.a) * 31, 31);
    }

    public final String toString() {
        return "UpdateRequired(minVersion=" + this.a + ", updateUrl=" + this.b + ", expired=" + this.c + ")";
    }
}
