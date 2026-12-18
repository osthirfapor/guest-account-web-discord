package o;

import java.io.Serializable;

/* JADX INFO: loaded from: classes.dex */
public final class p6 implements Serializable {
    public final Serializable a;
    public final String b;
    public final Object c;

    public p6(Serializable serializable, String str, Object obj) {
        this.a = serializable;
        this.b = str;
        this.c = obj;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof p6)) {
            return false;
        }
        p6 p6Var = (p6) obj;
        return this.a.equals(p6Var.a) && a1.b(this.b, p6Var.b) && a1.b(this.c, p6Var.c);
    }

    public final int hashCode() {
        int iHashCode = this.a.hashCode() * 31;
        String str = this.b;
        int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
        Object obj = this.c;
        return iHashCode2 + (obj != null ? obj.hashCode() : 0);
    }

    public final String toString() {
        return "(" + this.a + ", " + ((Object) this.b) + ", " + this.c + ')';
    }
}
