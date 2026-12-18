package o;

import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class m extends a1 {
    public static List t(Object... objArr) {
        if (objArr.length <= 0) {
            return v.a;
        }
        List listAsList = Arrays.asList(objArr);
        a1.f("asList(...)", listAsList);
        return listAsList;
    }
}
