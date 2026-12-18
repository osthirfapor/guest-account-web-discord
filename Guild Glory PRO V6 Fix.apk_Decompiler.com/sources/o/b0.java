package o;

import kotlin.jvm.functions.Function2;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b0 implements Function2 {
    public final /* synthetic */ int a;
    public final /* synthetic */ long b;
    public final /* synthetic */ Function2 c;

    public /* synthetic */ b0(long j, Function2 function2, int i) {
        this.a = i;
        this.b = j;
        this.c = function2;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(Object obj, Object obj2) {
        String message;
        switch (this.a) {
            case 0:
                long j = this.b;
                Function2 function2 = this.c;
                Throwable th = (Throwable) obj2;
                boolean z = a1.b((Boolean) obj, Boolean.TRUE) && n0.f.get() == j;
                Boolean boolValueOf = Boolean.valueOf(z);
                String message2 = null;
                if (!z) {
                    String str = n0.k;
                    if (str != null) {
                        message2 = str;
                    } else if (th != null) {
                        message2 = th.getMessage();
                    }
                }
                function2.invoke(boolValueOf, message2);
                break;
            case 1:
                long j2 = this.b;
                Function2 function3 = this.c;
                Throwable th2 = (Throwable) obj2;
                boolean z2 = a1.b((Boolean) obj, Boolean.TRUE) && n0.f.get() == j2;
                Boolean boolValueOf2 = Boolean.valueOf(z2);
                String message3 = null;
                if (!z2) {
                    String str2 = n0.k;
                    if (str2 != null) {
                        message3 = str2;
                    } else if (th2 != null) {
                        message3 = th2.getMessage();
                    }
                }
                function3.invoke(boolValueOf2, message3);
                break;
            default:
                Function2 function4 = this.c;
                Throwable th3 = (Throwable) obj2;
                Boolean boolValueOf3 = Boolean.valueOf(a1.b((Boolean) obj, Boolean.TRUE) && n0.f.get() == this.b);
                if (th3 == null || (message = th3.getMessage()) == null) {
                    message = n0.k;
                }
                function4.invoke(boolValueOf3, message);
                break;
        }
        return q6.c;
    }

    public /* synthetic */ b0(Function2 function2, long j) {
        this.a = 2;
        this.c = function2;
        this.b = j;
    }
}
