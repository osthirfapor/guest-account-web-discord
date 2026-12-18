package o;

import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public abstract class k4 {
    public static final Method a;

    static {
        Method method;
        Method[] methods = Throwable.class.getMethods();
        a1.d(methods);
        int length = methods.length;
        int i = 0;
        while (true) {
            method = null;
            if (i >= length) {
                break;
            }
            Method method2 = methods[i];
            if (a1.b(method2.getName(), "addSuppressed")) {
                Class<?>[] parameterTypes = method2.getParameterTypes();
                a1.f("getParameterTypes(...)", parameterTypes);
                if (a1.b(parameterTypes.length == 1 ? parameterTypes[0] : null, Throwable.class)) {
                    method = method2;
                    break;
                }
            }
            i++;
        }
        a = method;
        int length2 = methods.length;
        for (int i2 = 0; i2 < length2 && !a1.b(methods[i2].getName(), "getSuppressed"); i2++) {
        }
    }
}
