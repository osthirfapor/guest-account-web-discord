package o;

import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class r5 {
    public final int a;
    public final String b;

    public r5(int i, String str) {
        this.a = i;
        this.b = str;
    }

    public final JSONObject a() {
        String str = this.b;
        try {
            if (e6.z(str)) {
                return null;
            }
            return new JSONObject(str);
        } catch (Throwable unused) {
            return null;
        }
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof r5)) {
            return false;
        }
        r5 r5Var = (r5) obj;
        return this.a == r5Var.a && a1.b(this.b, r5Var.b);
    }

    public final int hashCode() {
        return this.b.hashCode() + (Integer.hashCode(this.a) * 31);
    }

    public final String toString() {
        return "HttpResult(status=" + this.a + ", body=" + this.b + ")";
    }
}
