package o;

/* JADX INFO: loaded from: classes.dex */
public final class z0 extends x0 {
    public static final z0 d = new z0(1, 0, 1);

    public final boolean equals(Object obj) {
        if (obj instanceof z0) {
            if (!isEmpty() || !((z0) obj).isEmpty()) {
                z0 z0Var = (z0) obj;
                if (this.a == z0Var.a) {
                    if (this.b == z0Var.b) {
                    }
                }
            }
            return true;
        }
        return false;
    }

    public final int hashCode() {
        if (isEmpty()) {
            return -1;
        }
        return (this.a * 31) + this.b;
    }

    public final boolean isEmpty() {
        return this.a > this.b;
    }

    public final String toString() {
        return this.a + ".." + this.b;
    }
}
