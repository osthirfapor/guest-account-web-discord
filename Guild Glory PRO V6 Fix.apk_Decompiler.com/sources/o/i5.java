package o;

/* JADX INFO: loaded from: classes.dex */
public final class i5 extends m5 {
    public final String a;

    public i5(String str) {
        this.a = str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof i5) && a1.b(this.a, ((i5) obj).a);
    }

    public final int hashCode() {
        return this.a.hashCode();
    }

    public final String toString() {
        return "NeedsLicense(reason=" + this.a + ")";
    }
}
