package o;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public final class s implements Iterator {
    public int a = -1;
    public int b;
    public int c;
    public z0 d;
    public int e;
    public final /* synthetic */ t f;

    public s(t tVar) {
        this.f = tVar;
        int i = a1.i(tVar.b, 0, tVar.a.length());
        this.b = i;
        this.c = i;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0025  */
    /* JADX WARN: Code duplicated, block: B:12:0x0039  */
    /* JADX WARN: Code duplicated, block: B:14:0x0049  */
    /* JADX WARN: Code duplicated, block: B:15:0x005d  */
    /* JADX WARN: Code duplicated, block: B:17:0x007a  */
    /* JADX WARN: Code duplicated, block: B:9:0x001f  */
    public final void a() {
        j4 j4Var;
        int i = this.c;
        if (i < 0) {
            this.a = 0;
            this.d = null;
            return;
        }
        t tVar = this.f;
        int i2 = tVar.c;
        String str = tVar.a;
        if (i2 > 0) {
            int i3 = this.e + 1;
            this.e = i3;
            if (i3 >= i2) {
                int i4 = this.b;
                a1.g("<this>", str);
                this.d = new z0(i4, str.length() - 1, 1);
                this.c = -1;
            } else if (i > str.length()) {
                int i5 = this.b;
                a1.g("<this>", str);
                this.d = new z0(i5, str.length() - 1, 1);
                this.c = -1;
            } else {
                j4Var = (j4) tVar.d.invoke(str, Integer.valueOf(this.c));
                if (j4Var == null) {
                    int i6 = this.b;
                    a1.g("<this>", str);
                    this.d = new z0(i6, str.length() - 1, 1);
                    this.c = -1;
                } else {
                    int iIntValue = ((Number) j4Var.a).intValue();
                    int iIntValue2 = ((Number) j4Var.b).intValue();
                    this.d = a1.p(this.b, iIntValue);
                    int i7 = iIntValue + iIntValue2;
                    this.b = i7;
                    this.c = i7 + (iIntValue2 == 0 ? 1 : 0);
                }
            }
        } else if (i > str.length()) {
            int i8 = this.b;
            a1.g("<this>", str);
            this.d = new z0(i8, str.length() - 1, 1);
            this.c = -1;
        } else {
            j4Var = (j4) tVar.d.invoke(str, Integer.valueOf(this.c));
            if (j4Var == null) {
                int i9 = this.b;
                a1.g("<this>", str);
                this.d = new z0(i9, str.length() - 1, 1);
                this.c = -1;
            } else {
                int iIntValue3 = ((Number) j4Var.a).intValue();
                int iIntValue4 = ((Number) j4Var.b).intValue();
                this.d = a1.p(this.b, iIntValue3);
                int i10 = iIntValue3 + iIntValue4;
                this.b = i10;
                this.c = i10 + (iIntValue4 == 0 ? 1 : 0);
            }
        }
        this.a = 1;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        if (this.a == -1) {
            a();
        }
        return this.a == 1;
    }

    @Override // java.util.Iterator
    public final Object next() {
        if (this.a == -1) {
            a();
        }
        if (this.a == 0) {
            throw new NoSuchElementException();
        }
        z0 z0Var = this.d;
        a1.e("null cannot be cast to non-null type kotlin.ranges.IntRange", z0Var);
        this.d = null;
        this.a = -1;
        return z0Var;
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }
}
