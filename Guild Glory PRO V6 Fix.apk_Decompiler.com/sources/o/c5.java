package o;

/* JADX INFO: loaded from: classes.dex */
public final class c5 extends f5 {
    public final String a;

    public c5(String str) {
        a1.g("message", str);
        this.a = str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof c5) && a1.b(this.a, ((c5) obj).a);
    }

    public final int hashCode() {
        return this.a.hashCode();
    }

    public final String toString() {
        return "NetworkError(message=" + this.a + ")";
    }
}
