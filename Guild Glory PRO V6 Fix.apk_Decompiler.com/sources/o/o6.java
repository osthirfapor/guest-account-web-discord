package o;

import java.io.Serializable;

/* JADX INFO: loaded from: classes.dex */
public final class o6 implements Serializable {
    public l1 a;
    public volatile Object b = q6.b;
    public final Object c = this;

    public o6(l1 l1Var) {
        this.a = l1Var;
    }

    public final Object a() {
        Object objInvoke;
        Object obj = this.b;
        q6 q6Var = q6.b;
        if (obj != q6Var) {
            return obj;
        }
        synchronized (this.c) {
            objInvoke = this.b;
            if (objInvoke == q6Var) {
                l1 l1Var = this.a;
                a1.d(l1Var);
                objInvoke = l1Var.invoke();
                this.b = objInvoke;
                this.a = null;
            }
        }
        return objInvoke;
    }

    public final String toString() {
        return this.b != q6.b ? String.valueOf(a()) : "Lazy value not initialized yet.";
    }
}
