package o;

import java.lang.reflect.Array;
import java.util.AbstractList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public final class b extends AbstractList implements List {
    public static final Object[] d = new Object[0];
    public int a;
    public Object[] b = d;
    public int c;

    public final void a(int i, Collection collection) {
        Iterator it = collection.iterator();
        int length = this.b.length;
        while (i < length && it.hasNext()) {
            this.b[i] = it.next();
            i++;
        }
        int i2 = this.a;
        for (int i3 = 0; i3 < i2 && it.hasNext(); i3++) {
            this.b[i3] = it.next();
        }
        this.c = collection.size() + this.c;
    }

    @Override // java.util.AbstractList, java.util.List
    public final void add(int i, Object obj) {
        int length;
        int i2 = this.c;
        if (i < 0 || i > i2) {
            throw new IndexOutOfBoundsException("index: " + i + ", size: " + i2);
        }
        if (i == i2) {
            addLast(obj);
            return;
        }
        if (i == 0) {
            addFirst(obj);
            return;
        }
        g();
        b(this.c + 1);
        int iF = f(this.a + i);
        int i3 = this.c;
        if (i < ((i3 + 1) >> 1)) {
            if (iF == 0) {
                Object[] objArr = this.b;
                a1.g("<this>", objArr);
                iF = objArr.length;
            }
            int i4 = iF - 1;
            int i5 = this.a;
            if (i5 == 0) {
                Object[] objArr2 = this.b;
                a1.g("<this>", objArr2);
                length = objArr2.length - 1;
            } else {
                length = i5 - 1;
            }
            int i6 = this.a;
            if (i4 >= i6) {
                Object[] objArr3 = this.b;
                objArr3[length] = objArr3[i6];
                c.t(objArr3, objArr3, i6, i6 + 1, i4 + 1);
            } else {
                Object[] objArr4 = this.b;
                c.t(objArr4, objArr4, i6 - 1, i6, objArr4.length);
                Object[] objArr5 = this.b;
                objArr5[objArr5.length - 1] = objArr5[0];
                c.t(objArr5, objArr5, 0, 1, i4 + 1);
            }
            this.b[i4] = obj;
            this.a = length;
        } else {
            int iF2 = f(this.a + i3);
            if (iF < iF2) {
                Object[] objArr6 = this.b;
                c.t(objArr6, objArr6, iF + 1, iF, iF2);
            } else {
                Object[] objArr7 = this.b;
                c.t(objArr7, objArr7, 1, 0, iF2);
                Object[] objArr8 = this.b;
                objArr8[0] = objArr8[objArr8.length - 1];
                c.t(objArr8, objArr8, iF + 1, iF, objArr8.length - 1);
            }
            this.b[iF] = obj;
        }
        this.c++;
    }

    @Override // java.util.AbstractList, java.util.List
    public final boolean addAll(int i, Collection collection) {
        a1.g("elements", collection);
        int i2 = this.c;
        if (i < 0 || i > i2) {
            throw new IndexOutOfBoundsException("index: " + i + ", size: " + i2);
        }
        if (collection.isEmpty()) {
            return false;
        }
        if (i == this.c) {
            return addAll(collection);
        }
        g();
        b(collection.size() + this.c);
        int iF = f(this.a + this.c);
        int iF2 = f(this.a + i);
        int size = collection.size();
        if (i < ((this.c + 1) >> 1)) {
            int i3 = this.a;
            int length = i3 - size;
            if (iF2 < i3) {
                Object[] objArr = this.b;
                c.t(objArr, objArr, length, i3, objArr.length);
                if (size >= iF2) {
                    Object[] objArr2 = this.b;
                    c.t(objArr2, objArr2, objArr2.length - size, 0, iF2);
                } else {
                    Object[] objArr3 = this.b;
                    c.t(objArr3, objArr3, objArr3.length - size, 0, size);
                    Object[] objArr4 = this.b;
                    c.t(objArr4, objArr4, 0, size, iF2);
                }
            } else if (length >= 0) {
                Object[] objArr5 = this.b;
                c.t(objArr5, objArr5, length, i3, iF2);
            } else {
                Object[] objArr6 = this.b;
                length += objArr6.length;
                int i4 = iF2 - i3;
                int length2 = objArr6.length - length;
                if (length2 >= i4) {
                    c.t(objArr6, objArr6, length, i3, iF2);
                } else {
                    c.t(objArr6, objArr6, length, i3, i3 + length2);
                    Object[] objArr7 = this.b;
                    c.t(objArr7, objArr7, 0, this.a + length2, iF2);
                }
            }
            this.a = length;
            a(d(iF2 - size), collection);
        } else {
            int i5 = iF2 + size;
            if (iF2 < iF) {
                int i6 = size + iF;
                Object[] objArr8 = this.b;
                if (i6 <= objArr8.length) {
                    c.t(objArr8, objArr8, i5, iF2, iF);
                } else if (i5 >= objArr8.length) {
                    c.t(objArr8, objArr8, i5 - objArr8.length, iF2, iF);
                } else {
                    int length3 = iF - (i6 - objArr8.length);
                    c.t(objArr8, objArr8, 0, length3, iF);
                    Object[] objArr9 = this.b;
                    c.t(objArr9, objArr9, i5, iF2, length3);
                }
            } else {
                Object[] objArr10 = this.b;
                c.t(objArr10, objArr10, size, 0, iF);
                Object[] objArr11 = this.b;
                if (i5 >= objArr11.length) {
                    c.t(objArr11, objArr11, i5 - objArr11.length, iF2, objArr11.length);
                } else {
                    c.t(objArr11, objArr11, 0, objArr11.length - size, objArr11.length);
                    Object[] objArr12 = this.b;
                    c.t(objArr12, objArr12, i5, iF2, objArr12.length - size);
                }
            }
            a(iF2, collection);
        }
        return true;
    }

    public final void addFirst(Object obj) {
        g();
        b(this.c + 1);
        int length = this.a;
        if (length == 0) {
            Object[] objArr = this.b;
            a1.g("<this>", objArr);
            length = objArr.length;
        }
        int i = length - 1;
        this.a = i;
        this.b[i] = obj;
        this.c++;
    }

    public final void addLast(Object obj) {
        g();
        b(this.c + 1);
        this.b[f(this.a + this.c)] = obj;
        this.c++;
    }

    public final void b(int i) {
        if (i < 0) {
            throw new IllegalStateException("Deque is too big.");
        }
        Object[] objArr = this.b;
        if (i <= objArr.length) {
            return;
        }
        if (objArr == d) {
            if (i < 10) {
                i = 10;
            }
            this.b = new Object[i];
            return;
        }
        int length = objArr.length;
        int i2 = length + (length >> 1);
        if (i2 - i < 0) {
            i2 = i;
        }
        if (i2 - 2147483639 > 0) {
            i2 = i > 2147483639 ? Integer.MAX_VALUE : 2147483639;
        }
        Object[] objArr2 = new Object[i2];
        c.t(objArr, objArr2, 0, this.a, objArr.length);
        Object[] objArr3 = this.b;
        int length2 = objArr3.length;
        int i3 = this.a;
        c.t(objArr3, objArr2, length2 - i3, 0, i3);
        this.a = 0;
        this.b = objArr2;
    }

    public final int c(int i) {
        Object[] objArr = this.b;
        a1.g("<this>", objArr);
        if (i == objArr.length - 1) {
            return 0;
        }
        return i + 1;
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final void clear() {
        if (!isEmpty()) {
            g();
            e(this.a, f(this.a + this.c));
        }
        this.a = 0;
        this.c = 0;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean contains(Object obj) {
        return indexOf(obj) != -1;
    }

    public final int d(int i) {
        return i < 0 ? i + this.b.length : i;
    }

    public final void e(int i, int i2) {
        if (i < i2) {
            Object[] objArr = this.b;
            a1.g("<this>", objArr);
            Arrays.fill(objArr, i, i2, (Object) null);
        } else {
            Object[] objArr2 = this.b;
            Arrays.fill(objArr2, i, objArr2.length, (Object) null);
            Object[] objArr3 = this.b;
            a1.g("<this>", objArr3);
            Arrays.fill(objArr3, 0, i2, (Object) null);
        }
    }

    public final int f(int i) {
        Object[] objArr = this.b;
        return i >= objArr.length ? i - objArr.length : i;
    }

    public final void g() {
        ((AbstractList) this).modCount++;
    }

    @Override // java.util.AbstractList, java.util.List
    public final Object get(int i) {
        int i2 = this.c;
        if (i >= 0 && i < i2) {
            return this.b[f(this.a + i)];
        }
        throw new IndexOutOfBoundsException("index: " + i + ", size: " + i2);
    }

    @Override // java.util.AbstractList, java.util.List
    public final int indexOf(Object obj) {
        int i;
        int iF = f(this.a + this.c);
        int length = this.a;
        if (length < iF) {
            while (length < iF) {
                if (a1.b(obj, this.b[length])) {
                    i = this.a;
                } else {
                    length++;
                }
            }
            return -1;
        }
        if (length < iF) {
            return -1;
        }
        int length2 = this.b.length;
        while (true) {
            if (length >= length2) {
                for (int i2 = 0; i2 < iF; i2++) {
                    if (a1.b(obj, this.b[i2])) {
                        length = i2 + this.b.length;
                        i = this.a;
                        break;
                    }
                }
                return -1;
            }
            if (a1.b(obj, this.b[length])) {
                i = this.a;
                break;
            }
            length++;
        }
        return length - i;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean isEmpty() {
        return this.c == 0;
    }

    @Override // java.util.AbstractList, java.util.List
    public final int lastIndexOf(Object obj) {
        int length;
        int i;
        int iF = f(this.a + this.c);
        int i2 = this.a;
        if (i2 < iF) {
            length = iF - 1;
            if (i2 <= length) {
                while (!a1.b(obj, this.b[length])) {
                    if (length != i2) {
                        length--;
                    }
                }
                i = this.a;
                return length - i;
            }
            return -1;
        }
        if (i2 > iF) {
            for (int i3 = iF - 1; -1 < i3; i3--) {
                if (a1.b(obj, this.b[i3])) {
                    length = i3 + this.b.length;
                    i = this.a;
                    return length - i;
                }
            }
            Object[] objArr = this.b;
            a1.g("<this>", objArr);
            length = objArr.length - 1;
            int i4 = this.a;
            if (i4 <= length) {
                while (!a1.b(obj, this.b[length])) {
                    if (length != i4) {
                        length--;
                    }
                }
                i = this.a;
                return length - i;
            }
        }
        return -1;
    }

    @Override // java.util.AbstractList, java.util.List
    public final Object remove(int i) {
        int i2 = this.c;
        if (i < 0 || i >= i2) {
            throw new IndexOutOfBoundsException("index: " + i + ", size: " + i2);
        }
        if (i == size() - 1) {
            return removeLast();
        }
        if (i == 0) {
            return removeFirst();
        }
        g();
        int iF = f(this.a + i);
        Object[] objArr = this.b;
        Object obj = objArr[iF];
        if (i < (this.c >> 1)) {
            int i3 = this.a;
            if (iF >= i3) {
                c.t(objArr, objArr, i3 + 1, i3, iF);
            } else {
                c.t(objArr, objArr, 1, 0, iF);
                Object[] objArr2 = this.b;
                objArr2[0] = objArr2[objArr2.length - 1];
                int i4 = this.a;
                c.t(objArr2, objArr2, i4 + 1, i4, objArr2.length - 1);
            }
            Object[] objArr3 = this.b;
            int i5 = this.a;
            objArr3[i5] = null;
            this.a = c(i5);
        } else {
            int iF2 = f((size() - 1) + this.a);
            if (iF <= iF2) {
                Object[] objArr4 = this.b;
                c.t(objArr4, objArr4, iF, iF + 1, iF2 + 1);
            } else {
                Object[] objArr5 = this.b;
                c.t(objArr5, objArr5, iF, iF + 1, objArr5.length);
                Object[] objArr6 = this.b;
                objArr6[objArr6.length - 1] = objArr6[0];
                c.t(objArr6, objArr6, 0, 1, iF2 + 1);
            }
            this.b[iF2] = null;
        }
        this.c--;
        return obj;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean removeAll(Collection collection) {
        int iF;
        a1.g("elements", collection);
        boolean z = false;
        z = false;
        z = false;
        if (!isEmpty() && this.b.length != 0) {
            int iF2 = f(this.a + this.c);
            int i = this.a;
            if (i < iF2) {
                iF = i;
                while (i < iF2) {
                    Object obj = this.b[i];
                    if (collection.contains(obj)) {
                        z = true;
                    } else {
                        this.b[iF] = obj;
                        iF++;
                    }
                    i++;
                }
                Object[] objArr = this.b;
                a1.g("<this>", objArr);
                Arrays.fill(objArr, iF, iF2, (Object) null);
            } else {
                int length = this.b.length;
                boolean z2 = false;
                int i2 = i;
                while (i < length) {
                    Object[] objArr2 = this.b;
                    Object obj2 = objArr2[i];
                    objArr2[i] = null;
                    if (collection.contains(obj2)) {
                        z2 = true;
                    } else {
                        this.b[i2] = obj2;
                        i2++;
                    }
                    i++;
                }
                iF = f(i2);
                for (int i3 = 0; i3 < iF2; i3++) {
                    Object[] objArr3 = this.b;
                    Object obj3 = objArr3[i3];
                    objArr3[i3] = null;
                    if (collection.contains(obj3)) {
                        z2 = true;
                    } else {
                        this.b[iF] = obj3;
                        iF = c(iF);
                    }
                }
                z = z2;
            }
            if (z) {
                g();
                this.c = d(iF - this.a);
            }
        }
        return z;
    }

    public final Object removeFirst() {
        if (isEmpty()) {
            throw new NoSuchElementException("ArrayDeque is empty.");
        }
        g();
        Object[] objArr = this.b;
        int i = this.a;
        Object obj = objArr[i];
        objArr[i] = null;
        this.a = c(i);
        this.c--;
        return obj;
    }

    public final Object removeLast() {
        if (isEmpty()) {
            throw new NoSuchElementException("ArrayDeque is empty.");
        }
        g();
        int iF = f((size() - 1) + this.a);
        Object[] objArr = this.b;
        Object obj = objArr[iF];
        objArr[iF] = null;
        this.c--;
        return obj;
    }

    @Override // java.util.AbstractList
    public final void removeRange(int i, int i2) {
        int i3 = this.c;
        if (i < 0 || i2 > i3) {
            throw new IndexOutOfBoundsException("fromIndex: " + i + ", toIndex: " + i2 + ", size: " + i3);
        }
        if (i > i2) {
            throw new IllegalArgumentException("fromIndex: " + i + " > toIndex: " + i2);
        }
        int i4 = i2 - i;
        if (i4 == 0) {
            return;
        }
        if (i4 == this.c) {
            clear();
            return;
        }
        if (i4 == 1) {
            remove(i);
            return;
        }
        g();
        if (i < this.c - i2) {
            int iF = f((i - 1) + this.a);
            int iF2 = f((i2 - 1) + this.a);
            while (i > 0) {
                int i5 = iF + 1;
                int iMin = Math.min(i, Math.min(i5, iF2 + 1));
                Object[] objArr = this.b;
                int i6 = iF2 - iMin;
                int i7 = iF - iMin;
                c.t(objArr, objArr, i6 + 1, i7 + 1, i5);
                iF = d(i7);
                iF2 = d(i6);
                i -= iMin;
            }
            int iF3 = f(this.a + i4);
            e(this.a, iF3);
            this.a = iF3;
        } else {
            int iF4 = f(this.a + i2);
            int iF5 = f(this.a + i);
            int i8 = this.c;
            while (true) {
                i8 -= i2;
                if (i8 <= 0) {
                    break;
                }
                Object[] objArr2 = this.b;
                i2 = Math.min(i8, Math.min(objArr2.length - iF4, objArr2.length - iF5));
                Object[] objArr3 = this.b;
                int i9 = iF4 + i2;
                c.t(objArr3, objArr3, iF5, iF4, i9);
                iF4 = f(i9);
                iF5 = f(iF5 + i2);
            }
            int iF6 = f(this.a + this.c);
            e(d(iF6 - i4), iF6);
        }
        this.c -= i4;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean retainAll(Collection collection) {
        int iF;
        a1.g("elements", collection);
        boolean z = false;
        z = false;
        z = false;
        if (!isEmpty() && this.b.length != 0) {
            int iF2 = f(this.a + this.c);
            int i = this.a;
            if (i < iF2) {
                iF = i;
                while (i < iF2) {
                    Object obj = this.b[i];
                    if (collection.contains(obj)) {
                        this.b[iF] = obj;
                        iF++;
                    } else {
                        z = true;
                    }
                    i++;
                }
                Object[] objArr = this.b;
                a1.g("<this>", objArr);
                Arrays.fill(objArr, iF, iF2, (Object) null);
            } else {
                int length = this.b.length;
                boolean z2 = false;
                int i2 = i;
                while (i < length) {
                    Object[] objArr2 = this.b;
                    Object obj2 = objArr2[i];
                    objArr2[i] = null;
                    if (collection.contains(obj2)) {
                        this.b[i2] = obj2;
                        i2++;
                    } else {
                        z2 = true;
                    }
                    i++;
                }
                iF = f(i2);
                for (int i3 = 0; i3 < iF2; i3++) {
                    Object[] objArr3 = this.b;
                    Object obj3 = objArr3[i3];
                    objArr3[i3] = null;
                    if (collection.contains(obj3)) {
                        this.b[iF] = obj3;
                        iF = c(iF);
                    } else {
                        z2 = true;
                    }
                }
                z = z2;
            }
            if (z) {
                g();
                this.c = d(iF - this.a);
            }
        }
        return z;
    }

    @Override // java.util.AbstractList, java.util.List
    public final Object set(int i, Object obj) {
        int i2 = this.c;
        if (i < 0 || i >= i2) {
            throw new IndexOutOfBoundsException("index: " + i + ", size: " + i2);
        }
        int iF = f(this.a + i);
        Object[] objArr = this.b;
        Object obj2 = objArr[iF];
        objArr[iF] = obj;
        return obj2;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.c;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final Object[] toArray() {
        return toArray(new Object[this.c]);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final Object[] toArray(Object[] objArr) {
        a1.g("array", objArr);
        int length = objArr.length;
        int i = this.c;
        if (length < i) {
            Object objNewInstance = Array.newInstance(objArr.getClass().getComponentType(), i);
            a1.e("null cannot be cast to non-null type kotlin.Array<T of kotlin.collections.ArraysKt__ArraysJVMKt.arrayOfNulls>", objNewInstance);
            objArr = (Object[]) objNewInstance;
        }
        int iF = f(this.a + this.c);
        int i2 = this.a;
        if (i2 < iF) {
            c.t(this.b, objArr, 0, i2, iF);
        } else if (!isEmpty()) {
            Object[] objArr2 = this.b;
            c.t(objArr2, objArr, 0, this.a, objArr2.length);
            Object[] objArr3 = this.b;
            c.t(objArr3, objArr, objArr3.length - this.a, 0, iF);
        }
        int i3 = this.c;
        if (i3 < objArr.length) {
            objArr[i3] = null;
        }
        return objArr;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean remove(Object obj) {
        int iIndexOf = indexOf(obj);
        if (iIndexOf == -1) {
            return false;
        }
        remove(iIndexOf);
        return true;
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean add(Object obj) {
        addLast(obj);
        return true;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean addAll(Collection collection) {
        a1.g("elements", collection);
        if (collection.isEmpty()) {
            return false;
        }
        g();
        b(collection.size() + this.c);
        a(f(this.a + this.c), collection);
        return true;
    }
}
