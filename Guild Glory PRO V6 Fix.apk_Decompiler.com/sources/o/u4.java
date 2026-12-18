package o;

/* JADX INFO: loaded from: classes.dex */
public final class u4 extends a5 {
    public final String a;

    public u4(String str) {
        this.a = str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof u4)) {
            return false;
        }
        u4 u4Var = (u4) obj;
        u4Var.getClass();
        return this.a.equals(u4Var.a);
    }

    public final int hashCode() {
        return this.a.hashCode() + (Boolean.hashCode(false) * 31);
    }

    public final String toString() {
        return "Allowed(cached=false, expiresAt=" + this.a + ")";
    }
}
