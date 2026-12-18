package o;

/* JADX INFO: loaded from: classes.dex */
public abstract class m6 extends l6 {
    public static final boolean t(String str, int i, String str2, int i2, int i3, boolean z) {
        a1.g("<this>", str);
        a1.g("other", str2);
        return !z ? str.regionMatches(i, str2, i2, i3) : str.regionMatches(z, i, str2, i2, i3);
    }

    public static String u(String str, String str2, String str3) {
        a1.g("oldValue", str2);
        int iX = e6.x(str, str2, 0, false);
        if (iX < 0) {
            return str;
        }
        int length = str2.length();
        int i = length >= 1 ? length : 1;
        int length2 = str3.length() + (str.length() - length);
        if (length2 < 0) {
            throw new OutOfMemoryError();
        }
        StringBuilder sb = new StringBuilder(length2);
        int i2 = 0;
        do {
            sb.append((CharSequence) str, i2, iX);
            sb.append(str3);
            i2 = iX + length;
            if (iX >= str.length()) {
                break;
            }
            iX = e6.x(str, str2, iX + i, false);
        } while (iX > 0);
        sb.append((CharSequence) str, i2, str.length());
        String string = sb.toString();
        a1.f("toString(...)", string);
        return string;
    }

    public static boolean v(String str, String str2) {
        a1.g("<this>", str);
        return str.startsWith(str2);
    }
}
