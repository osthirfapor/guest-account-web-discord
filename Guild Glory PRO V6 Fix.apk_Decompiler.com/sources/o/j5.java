package o;

/* JADX INFO: loaded from: classes.dex */
public final class j5 extends m5 {
    public final String a;

    public j5(String str) {
        a1.g("releaseId", str);
        this.a = str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof j5) && a1.b(this.a, ((j5) obj).a);
    }

    public final int hashCode() {
        return this.a.hashCode();
    }

    public final String toString() {
        return "Ready(releaseId=" + this.a + ")";
    }
}
