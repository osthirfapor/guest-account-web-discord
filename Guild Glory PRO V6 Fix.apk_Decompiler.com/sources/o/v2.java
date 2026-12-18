package o;

import android.text.InputFilter;
import android.text.Spanned;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class v2 implements InputFilter {
    public final /* synthetic */ int a;

    public /* synthetic */ v2(int i) {
        this.a = i;
    }

    @Override // android.text.InputFilter
    public final CharSequence filter(CharSequence charSequence, int i, int i2, Spanned spanned, int i3, int i4) {
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                StringBuilder sb = new StringBuilder();
                for (int i5 = i; i5 < i2; i5++) {
                    if (Character.isDigit(charSequence.charAt(i5))) {
                        sb.append(charSequence.charAt(i5));
                    }
                }
                if (sb.length() == i2 - i) {
                    return null;
                }
                return sb.toString();
            default:
                boolean z2 = MainActivity.z0;
                StringBuilder sb2 = new StringBuilder();
                for (int i6 = i; i6 < i2; i6++) {
                    char cCharAt = charSequence.charAt(i6);
                    if (('a' <= cCharAt && cCharAt < '{') || (('A' <= cCharAt && cCharAt < '[') || (('0' <= cCharAt && cCharAt < ':') || cCharAt == ' '))) {
                        sb2.append(cCharAt);
                    }
                }
                if (sb2.length() == i2 - i) {
                    return null;
                }
                return sb2.toString();
        }
    }
}
