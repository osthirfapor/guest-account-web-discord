package o;

/* JADX INFO: loaded from: classes.dex */
public final class y5 extends b6 {
    public final String a;
    public final String b;

    public y5(String str, String str2) {
        a1.g("message", str);
        a1.g("code", str2);
        this.a = str;
        this.b = str2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof y5)) {
            return false;
        }
        y5 y5Var = (y5) obj;
        return a1.b(this.a, y5Var.a) && a1.b(this.b, y5Var.b);
    }

    public final int hashCode() {
        return this.b.hashCode() + (this.a.hashCode() * 31);
    }

    public final String toString() {
        return "Error(message=" + this.a + ", code=" + this.b + ")";
    }
}
