package o;

/* JADX INFO: loaded from: classes.dex */
public final class c1 {
    public final String a;
    public final String b;
    public final String c;
    public final String d;
    public final boolean e;

    public c1(String str, String str2, String str3, String str4, boolean z) {
        this.a = str;
        this.b = str2;
        this.c = str3;
        this.d = str4;
        this.e = z;
    }

    public final String a() {
        return this.d;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c1)) {
            return false;
        }
        c1 c1Var = (c1) obj;
        return a1.b(this.a, c1Var.a) && a1.b(this.b, c1Var.b) && a1.b(this.c, c1Var.c) && a1.b(this.d, c1Var.d) && this.e == c1Var.e;
    }

    public final int hashCode() {
        return Boolean.hashCode(this.e) + m0.a(this.d, m0.a(this.c, m0.a(this.b, this.a.hashCode() * 31, 31), 31), 31);
    }

    public final String toString() {
        return "LangOption(code=" + this.a + ", nativeName=" + this.b + ", englishName=" + this.c + ", shortBadge=" + this.d + ", isRtl=" + this.e + ")";
    }
}
