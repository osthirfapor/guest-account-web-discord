package o;

/* JADX INFO: loaded from: classes.dex */
public final class x4 extends a5 {
    public final String a;

    public x4(String str) {
        a1.g("message", str);
        this.a = str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof x4) && a1.b(this.a, ((x4) obj).a);
    }

    public final int hashCode() {
        return this.a.hashCode();
    }

    public final String toString() {
        return "NetworkError(message=" + this.a + ")";
    }
}
