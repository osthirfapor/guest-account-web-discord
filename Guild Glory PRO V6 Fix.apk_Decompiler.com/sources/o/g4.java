package o;

import java.util.Comparator;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class g4 implements Comparator {
    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        Integer numValueOf = Integer.valueOf(((JSONObject) obj).optInt("id", 0));
        Integer numValueOf2 = Integer.valueOf(((JSONObject) obj2).optInt("id", 0));
        if (numValueOf == numValueOf2) {
            return 0;
        }
        return numValueOf.compareTo(numValueOf2);
    }
}
