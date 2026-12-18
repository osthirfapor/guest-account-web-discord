package o;

import java.util.AbstractCollection;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import kotlin.jvm.functions.Function1;

/* JADX INFO: loaded from: classes.dex */
public abstract class l extends r {
    public static Object v(List list) {
        a1.g("<this>", list);
        if (list.isEmpty()) {
            throw new NoSuchElementException("List is empty.");
        }
        return list.get(0);
    }

    public static String w(Collection collection, String str, String str2, String str3, Function1 function1, int i) {
        if ((i & 2) != 0) {
            str2 = "";
        }
        if ((i & 4) != 0) {
            str3 = "";
        }
        if ((i & 32) != 0) {
            function1 = null;
        }
        a1.g("<this>", collection);
        a1.g("prefix", str2);
        a1.g("postfix", str3);
        StringBuilder sb = new StringBuilder();
        sb.append((CharSequence) str2);
        Iterator it = collection.iterator();
        int i2 = 0;
        while (it.hasNext()) {
            Object next = it.next();
            i2++;
            if (i2 > 1) {
                sb.append((CharSequence) str);
            }
            if (function1 != null) {
                sb.append((CharSequence) function1.invoke(next));
            } else {
                if (next != null ? next instanceof CharSequence : true) {
                    sb.append((CharSequence) next);
                } else if (next instanceof Character) {
                    sb.append(((Character) next).charValue());
                } else {
                    sb.append((CharSequence) String.valueOf(next));
                }
            }
        }
        sb.append((CharSequence) str3);
        String string = sb.toString();
        a1.f("toString(...)", string);
        return string;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final List x(AbstractCollection abstractCollection) {
        v vVar = v.a;
        int size = abstractCollection.size();
        if (size == 0) {
            return vVar;
        }
        if (size != 1) {
            return new ArrayList(abstractCollection);
        }
        List listSingletonList = Collections.singletonList(abstractCollection instanceof List ? ((List) abstractCollection).get(0) : abstractCollection.iterator().next());
        a1.f("singletonList(...)", listSingletonList);
        return listSingletonList;
    }
}
