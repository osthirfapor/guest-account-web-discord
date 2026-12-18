package kotlin.jvm.functions;

import kotlin.jvm.internal.FunctionBase;

/* JADX INFO: loaded from: classes.dex */
public interface FunctionN<R> extends FunctionBase<R> {
    @Override // kotlin.jvm.internal.FunctionBase
    int getArity();

    R invoke(Object... objArr);
}
