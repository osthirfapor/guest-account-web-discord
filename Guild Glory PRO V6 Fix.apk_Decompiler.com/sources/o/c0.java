package o;

import java.util.function.BiConsumer;
import kotlin.jvm.functions.Function2;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class c0 implements BiConsumer {
    public final /* synthetic */ int a;
    public final /* synthetic */ Function2 b;

    public /* synthetic */ c0(Function2 function2, int i) {
        this.a = i;
        this.b = function2;
    }

    @Override // java.util.function.BiConsumer
    public final void accept(Object obj, Object obj2) {
        switch (this.a) {
            case 0:
                ((b0) this.b).invoke(obj, obj2);
                break;
            case 1:
                ((b0) this.b).invoke(obj, obj2);
                break;
            default:
                ((b0) this.b).invoke(obj, obj2);
                break;
        }
    }
}
