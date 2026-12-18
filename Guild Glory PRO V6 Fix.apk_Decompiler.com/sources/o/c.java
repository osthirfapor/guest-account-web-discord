package o;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public abstract class c extends a1 {
    public static final void t(Object[] objArr, Object[] objArr2, int i, int i2, int i3) {
        a1.g("<this>", objArr);
        a1.g("destination", objArr2);
        System.arraycopy(objArr, i2, objArr2, i, i3 - i2);
    }

    public static byte[] u(byte[] bArr, int i, int i2) {
        int length = bArr.length;
        if (i2 <= length) {
            byte[] bArrCopyOfRange = Arrays.copyOfRange(bArr, i, i2);
            a1.f("copyOfRange(...)", bArrCopyOfRange);
            return bArrCopyOfRange;
        }
        throw new IndexOutOfBoundsException("toIndex (" + i2 + ") is greater than size (" + length + ").");
    }
}
