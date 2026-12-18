package o;

import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class d6 implements Iterable {
    public final /* synthetic */ t a;

    public d6(t tVar) {
        this.a = tVar;
    }

    @Override // java.lang.Iterable
    public final Iterator iterator() {
        return new s(this.a);
    }
}
