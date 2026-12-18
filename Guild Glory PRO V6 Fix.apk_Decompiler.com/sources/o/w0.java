package o;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class w0 {
    public final String a;
    public final String b;
    public final ArrayList c;
    public final ArrayList d;
    public final String e;

    public w0(String str, String str2, ArrayList arrayList, ArrayList arrayList2, String str3) {
        a1.g("wrapKeyId", str2);
        this.a = str;
        this.b = str2;
        this.c = arrayList;
        this.d = arrayList2;
        this.e = str3;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof w0)) {
            return false;
        }
        w0 w0Var = (w0) obj;
        return this.a.equals(w0Var.a) && a1.b(this.b, w0Var.b) && this.c.equals(w0Var.c) && this.d.equals(w0Var.d) && this.e.equals(w0Var.e);
    }

    public final int hashCode() {
        return this.e.hashCode() + ((this.d.hashCode() + ((this.c.hashCode() + m0.a(this.b, this.a.hashCode() * 31, 31)) * 31)) * 31);
    }

    public final String toString() {
        return "AttestedKeyBundle(deviceId=" + this.a + ", wrapKeyId=" + this.b + ", signChainB64=" + this.c + ", wrapChainB64=" + this.d + ", proofSignatureB64=" + this.e + ")";
    }
}
