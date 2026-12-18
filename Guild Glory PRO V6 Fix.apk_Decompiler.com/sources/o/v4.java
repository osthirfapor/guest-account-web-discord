package o;

/* JADX INFO: loaded from: classes.dex */
public final class v4 extends a5 {
    public final String a;

    public v4(String str) {
        a1.g("reason", str);
        this.a = str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof v4) && a1.b(this.a, ((v4) obj).a);
    }

    public final int hashCode() {
        return this.a.hashCode();
    }

    public final String toString() {
        return "Banned(reason=" + this.a + ")";
    }
}
