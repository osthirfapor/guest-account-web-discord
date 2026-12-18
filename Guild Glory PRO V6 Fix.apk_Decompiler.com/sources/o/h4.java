package o;

import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public abstract class h4 extends a1 {
    public static Map t(j4... j4VarArr) {
        if (j4VarArr.length <= 0) {
            return w.a;
        }
        int length = j4VarArr.length;
        if (length >= 0) {
            length = length < 3 ? length + 1 : length < 1073741824 ? (int) ((length / 0.75f) + 1.0f) : Integer.MAX_VALUE;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(length);
        for (j4 j4Var : j4VarArr) {
            linkedHashMap.put(j4Var.a, j4Var.b);
        }
        return linkedHashMap;
    }
}
