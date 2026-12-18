package o;

/* JADX INFO: loaded from: classes.dex */
public final class u5 extends w5 {
    public final String a;
    public final String b;

    public u5(String str, String str2) {
        a1.g("message", str);
        a1.g("code", str2);
        this.a = str;
        this.b = str2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof u5)) {
            return false;
        }
        u5 u5Var = (u5) obj;
        return a1.b(this.a, u5Var.a) && a1.b(this.b, u5Var.b);
    }

    public final int hashCode() {
        return this.b.hashCode() + (this.a.hashCode() * 31);
    }

    public final String toString() {
        return "Failed(message=" + this.a + ", code=" + this.b + ")";
    }
}
