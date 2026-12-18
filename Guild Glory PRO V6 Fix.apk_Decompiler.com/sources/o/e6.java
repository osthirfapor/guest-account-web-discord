package o;

import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class e6 extends m6 {
    public static t A(String str, String[] strArr, boolean z, int i) {
        if (i >= 0) {
            List listAsList = Arrays.asList(strArr);
            a1.f("asList(...)", listAsList);
            return new t(str, 0, i, new n6(listAsList, z));
        }
        throw new IllegalArgumentException(("Limit must be non-negative, but was " + i).toString());
    }

    public static final boolean B(int i, int i2, CharSequence charSequence, String str, boolean z) {
        char upperCase;
        char upperCase2;
        a1.g("<this>", str);
        a1.g("other", charSequence);
        if (i < 0 || str.length() - i2 < 0 || i > charSequence.length() - i2) {
            return false;
        }
        for (int i3 = 0; i3 < i2; i3++) {
            char cCharAt = str.charAt(i3);
            char cCharAt2 = charSequence.charAt(i + i3);
            if (cCharAt != cCharAt2 && (!z || ((upperCase = Character.toUpperCase(cCharAt)) != (upperCase2 = Character.toUpperCase(cCharAt2)) && Character.toLowerCase(upperCase) != Character.toLowerCase(upperCase2)))) {
                return false;
            }
        }
        return true;
    }

    public static String C(String str, String str2) {
        a1.g("<this>", str);
        if (!str.startsWith(str2)) {
            return str;
        }
        String strSubstring = str.substring(str2.length());
        a1.f("substring(...)", strSubstring);
        return strSubstring;
    }

    public static String D(String str, String str2) {
        int iY = y(0, 6, str, str2, false);
        if (iY == -1) {
            return str;
        }
        String strSubstring = str.substring(0, iY);
        a1.f("substring(...)", strSubstring);
        return strSubstring;
    }

    public static String E(int i, String str) {
        a1.g("<this>", str);
        if (i < 0) {
            throw new IllegalArgumentException(("Requested character count " + i + " is less than zero.").toString());
        }
        int length = str.length();
        if (i > length) {
            i = length;
        }
        String strSubstring = str.substring(0, i);
        a1.f("substring(...)", strSubstring);
        return strSubstring;
    }

    public static CharSequence F(CharSequence charSequence) {
        a1.g("<this>", charSequence);
        int length = charSequence.length() - 1;
        int i = 0;
        boolean z = false;
        while (i <= length) {
            char cCharAt = charSequence.charAt(!z ? i : length);
            boolean z2 = Character.isWhitespace(cCharAt) || Character.isSpaceChar(cCharAt);
            if (z) {
                if (!z2) {
                    break;
                }
                length--;
            } else if (z2) {
                i++;
            } else {
                z = true;
            }
        }
        return charSequence.subSequence(i, length + 1);
    }

    public static boolean w(String str, String str2) {
        a1.g("<this>", str);
        return y(0, 2, str, str2, false) >= 0;
    }

    public static final int x(CharSequence charSequence, String str, int i, boolean z) {
        a1.g("<this>", charSequence);
        a1.g("string", str);
        if (!z && (charSequence instanceof String)) {
            return ((String) charSequence).indexOf(str, i);
        }
        int length = charSequence.length();
        if (i < 0) {
            i = 0;
        }
        int length2 = charSequence.length();
        if (length > length2) {
            length = length2;
        }
        z0 z0Var = new z0(i, length, 1);
        boolean z2 = charSequence instanceof String;
        int i2 = z0Var.b;
        if (!z2) {
            if (i <= i2) {
                while (!B(i, str.length(), charSequence, str, z)) {
                    if (i != i2) {
                        i++;
                    }
                }
                return i;
            }
            return -1;
        }
        if (i <= i2) {
            while (!m6.t(str, 0, (String) charSequence, i, str.length(), z)) {
                if (i != i2) {
                    i++;
                }
            }
            return i;
        }
        return -1;
    }

    public static /* synthetic */ int y(int i, int i2, CharSequence charSequence, String str, boolean z) {
        if ((i2 & 2) != 0) {
            i = 0;
        }
        if ((i2 & 4) != 0) {
            z = false;
        }
        return x(charSequence, str, i, z);
    }

    public static boolean z(CharSequence charSequence) {
        a1.g("<this>", charSequence);
        for (int i = 0; i < charSequence.length(); i++) {
            char cCharAt = charSequence.charAt(i);
            if (!Character.isWhitespace(cCharAt) && !Character.isSpaceChar(cCharAt)) {
                return false;
            }
        }
        return true;
    }
}
