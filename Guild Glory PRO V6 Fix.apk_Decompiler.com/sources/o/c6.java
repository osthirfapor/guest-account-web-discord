package o;

/* JADX INFO: loaded from: classes.dex */
public final class c6 {
    public final String a;
    public final String b;
    public final String c;
    public final String d;
    public final long e;

    public c6(String str, String str2, String str3, String str4, long j) {
        a1.g("howToGetKeyUrl", str);
        a1.g("howToUseAppUrl", str2);
        a1.g("tgChannelUrl", str3);
        a1.g("tgChannelLabel", str4);
        this.a = str;
        this.b = str2;
        this.c = str3;
        this.d = str4;
        this.e = j;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c6)) {
            return false;
        }
        c6 c6Var = (c6) obj;
        return a1.b(this.a, c6Var.a) && a1.b(this.b, c6Var.b) && a1.b(this.c, c6Var.c) && a1.b(this.d, c6Var.d) && this.e == c6Var.e;
    }

    public final int hashCode() {
        return Long.hashCode(this.e) + m0.a(this.d, m0.a(this.c, m0.a(this.b, this.a.hashCode() * 31, 31), 31), 31);
    }

    public final String toString() {
        return "StaticLinks(howToGetKeyUrl=" + this.a + ", howToUseAppUrl=" + this.b + ", tgChannelUrl=" + this.c + ", tgChannelLabel=" + this.d + ", cachedAtMs=" + this.e + ")";
    }
}
