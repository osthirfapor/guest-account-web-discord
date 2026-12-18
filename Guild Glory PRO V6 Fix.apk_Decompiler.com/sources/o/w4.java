package o;

/* JADX INFO: loaded from: classes.dex */
public final class w4 extends a5 {
    public final String a;
    public final String b;

    public w4(String str, String str2) {
        this.a = str;
        this.b = str2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof w4)) {
            return false;
        }
        w4 w4Var = (w4) obj;
        return a1.b(this.a, w4Var.a) && a1.b(this.b, w4Var.b);
    }

    public final int hashCode() {
        return this.b.hashCode() + (this.a.hashCode() * 31);
    }

    public final String toString() {
        return "KeyInvalid(message=" + this.a + ", code=" + this.b + ")";
    }
}
