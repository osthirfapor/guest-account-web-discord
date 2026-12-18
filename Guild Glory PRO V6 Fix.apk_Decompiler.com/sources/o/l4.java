package o;

import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class l4 {
    public final String a;
    public final String b;
    public final int c;
    public final int d;
    public final boolean e;
    public final String f;
    public final String g;
    public final String h;
    public final String i;
    public final String j;
    public final String k;
    public final String l;
    public final String m;
    public final String n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f0o;
    public final List p;

    public l4(String str, String str2, int i, int i2, boolean z, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, String str11, String str12, List list) {
        a1.g("updateRedirectUrl", str3);
        a1.g("getKeyUrl", str4);
        a1.g("howToGetKeyUrl", str5);
        a1.g("howToUseAppUrl", str6);
        a1.g("tgChannelUrl", str7);
        a1.g("tgChannelLabel", str8);
        a1.g("tgContact1", str9);
        a1.g("tgContact1Label", str10);
        a1.g("tgContact2", str11);
        a1.g("tgContact2Label", str12);
        a1.g("blockedHosts", list);
        this.a = str;
        this.b = str2;
        this.c = i;
        this.d = i2;
        this.e = z;
        this.f = str3;
        this.g = str4;
        this.h = str5;
        this.i = str6;
        this.j = str7;
        this.k = str8;
        this.l = str9;
        this.m = str10;
        this.n = str11;
        this.f0o = str12;
        this.p = list;
    }

    public static l4 a(l4 l4Var, int i, boolean z, String str, String str2, String str3, String str4, String str5, String str6, int i2) {
        String str7 = l4Var.a;
        String str8 = l4Var.b;
        int i3 = (i2 & 4) != 0 ? l4Var.c : i;
        boolean z2 = (i2 & 16) != 0 ? l4Var.e : z;
        String str9 = (i2 & 32) != 0 ? l4Var.f : str;
        String str10 = (i2 & 64) != 0 ? l4Var.g : str2;
        String str11 = (i2 & 128) != 0 ? l4Var.h : str3;
        String str12 = (i2 & 256) != 0 ? l4Var.i : str4;
        String str13 = (i2 & 512) != 0 ? l4Var.j : str5;
        String str14 = (i2 & 1024) != 0 ? l4Var.k : str6;
        a1.g("updateRedirectUrl", str9);
        a1.g("getKeyUrl", str10);
        a1.g("howToGetKeyUrl", str11);
        a1.g("howToUseAppUrl", str12);
        a1.g("tgChannelUrl", str13);
        a1.g("tgChannelLabel", str14);
        String str15 = l4Var.l;
        a1.g("tgContact1", str15);
        String str16 = l4Var.m;
        a1.g("tgContact1Label", str16);
        String str17 = l4Var.n;
        a1.g("tgContact2", str17);
        String str18 = l4Var.f0o;
        a1.g("tgContact2Label", str18);
        List list = l4Var.p;
        a1.g("blockedHosts", list);
        return new l4(str7, str8, i3, l4Var.d, z2, str9, str10, str11, str12, str13, str14, str15, str16, str17, str18, list);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof l4)) {
            return false;
        }
        l4 l4Var = (l4) obj;
        return a1.b(this.a, l4Var.a) && a1.b(this.b, l4Var.b) && this.c == l4Var.c && this.d == l4Var.d && this.e == l4Var.e && a1.b(this.f, l4Var.f) && a1.b(this.g, l4Var.g) && a1.b(this.h, l4Var.h) && a1.b(this.i, l4Var.i) && a1.b(this.j, l4Var.j) && a1.b(this.k, l4Var.k) && a1.b(this.l, l4Var.l) && a1.b(this.m, l4Var.m) && a1.b(this.n, l4Var.n) && a1.b(this.f0o, l4Var.f0o) && a1.b(this.p, l4Var.p);
    }

    public final int hashCode() {
        return this.p.hashCode() + m0.a(this.f0o, m0.a(this.n, m0.a(this.m, m0.a(this.l, m0.a(this.k, m0.a(this.j, m0.a(this.i, m0.a(this.h, m0.a(this.g, m0.a(this.f, (Boolean.hashCode(this.e) + ((Integer.hashCode(this.d) + ((Integer.hashCode(this.c) + m0.a(this.b, this.a.hashCode() * 31, 31)) * 31)) * 31)) * 31, 31), 31), 31), 31), 31), 31), 31), 31), 31), 31);
    }

    public final String toString() {
        return "Config(appTitle=" + this.a + ", engineVersion=" + this.b + ", minAppVersionCode=" + this.c + ", maxAppVersionCode=" + this.d + ", appExpired=" + this.e + ", updateRedirectUrl=" + this.f + ", getKeyUrl=" + this.g + ", howToGetKeyUrl=" + this.h + ", howToUseAppUrl=" + this.i + ", tgChannelUrl=" + this.j + ", tgChannelLabel=" + this.k + ", tgContact1=" + this.l + ", tgContact1Label=" + this.m + ", tgContact2=" + this.n + ", tgContact2Label=" + this.f0o + ", blockedHosts=" + this.p + ")";
    }
}
