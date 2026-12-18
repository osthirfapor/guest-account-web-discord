package o;

/* JADX INFO: loaded from: classes.dex */
public final class h5 extends m5 {
    public final String a;

    public h5(String str) {
        a1.g("message", str);
        this.a = str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof h5) && a1.b(this.a, ((h5) obj).a);
    }

    public final int hashCode() {
        return this.a.hashCode();
    }

    public final String toString() {
        return "Error(message=" + this.a + ")";
    }
}
