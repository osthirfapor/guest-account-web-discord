package o;

/* JADX INFO: loaded from: classes.dex */
public final class n5 extends q5 {
    public final String a;

    public n5(String str) {
        a1.g("message", str);
        this.a = str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof n5) && a1.b(this.a, ((n5) obj).a);
    }

    public final int hashCode() {
        return this.a.hashCode();
    }

    public final String toString() {
        return "NetworkError(message=" + this.a + ")";
    }
}
