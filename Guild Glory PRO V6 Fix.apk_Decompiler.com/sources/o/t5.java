package o;

/* JADX INFO: loaded from: classes.dex */
public final class t5 extends w5 {
    public final String a;

    public t5(String str) {
        a1.g("reason", str);
        this.a = str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof t5) && a1.b(this.a, ((t5) obj).a);
    }

    public final int hashCode() {
        return this.a.hashCode();
    }

    public final String toString() {
        return "Banned(reason=" + this.a + ")";
    }
}
