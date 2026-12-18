package o;

/* JADX INFO: loaded from: classes.dex */
public abstract class q4 {
    public static final r4 a;

    static {
        r4 r4Var = null;
        try {
            r4Var = (r4) Class.forName("kotlin.reflect.jvm.internal.ReflectionFactoryImpl").newInstance();
        } catch (ClassCastException | ClassNotFoundException | IllegalAccessException | InstantiationException unused) {
        }
        if (r4Var == null) {
            r4Var = new r4();
        }
        a = r4Var;
    }
}
