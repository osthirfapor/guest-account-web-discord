package o;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class s4 {
    public final String a;
    public final String b;
    public final byte[] c;
    public final String d;

    public s4(String str, String str2, byte[] bArr, String str3) {
        this.a = str;
        this.b = str2;
        this.c = bArr;
        this.d = str3;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof s4)) {
            return false;
        }
        s4 s4Var = (s4) obj;
        return a1.b(this.a, s4Var.a) && a1.b(this.b, s4Var.b) && a1.b(this.c, s4Var.c) && a1.b(this.d, s4Var.d);
    }

    public final int hashCode() {
        return this.d.hashCode() + ((Arrays.hashCode(this.c) + m0.a(this.b, this.a.hashCode() * 31, 31)) * 31);
    }

    public final String toString() {
        return "VerifiedPayload(releaseId=" + this.a + ", packageVersion=" + this.b + ", payloadBytes=" + Arrays.toString(this.c) + ", payloadHash=" + this.d + ")";
    }
}
