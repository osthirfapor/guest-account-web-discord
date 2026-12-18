package o;

import java.io.Serializable;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.FunctionBase;

/* JADX INFO: loaded from: classes.dex */
public final class n6 implements Function2, FunctionBase, Serializable {
    public final int a = 2;
    public final /* synthetic */ List b;
    public final /* synthetic */ boolean c;

    public n6(List list, boolean z) {
        this.b = list;
        this.c = z;
    }

    @Override // kotlin.jvm.internal.FunctionBase
    public final int getArity() {
        return this.a;
    }

    /* JADX WARN: Code duplicated, block: B:50:0x00cd A[EDGE_INSN: B:50:0x00cd->B:51:0x00ce BREAK  A[LOOP:0: B:24:0x0064->B:35:0x0097]] */
    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(Object obj, Object obj2) {
        Object next;
        j4 j4Var;
        String str;
        Object next2;
        String str2;
        CharSequence charSequence = (CharSequence) obj;
        int iIntValue = ((Number) obj2).intValue();
        a1.g("$this$$receiver", charSequence);
        List list = this.b;
        boolean z = this.c;
        if (z || list.size() != 1) {
            if (iIntValue < 0) {
                iIntValue = 0;
            }
            boolean z2 = charSequence instanceof String;
            int i = new z0(iIntValue, charSequence.length(), 1).b;
            if (!z2) {
                if (iIntValue <= i) {
                    while (true) {
                        Iterator it = list.iterator();
                        do {
                            if (!it.hasNext()) {
                                next = null;
                                break;
                            }
                            next = it.next();
                            str = (String) next;
                        } while (!e6.B(iIntValue, str.length(), charSequence, str, z));
                        String str3 = (String) next;
                        if (str3 == null) {
                            if (iIntValue == i) {
                                j4Var = null;
                                break;
                            }
                            iIntValue++;
                        } else {
                            j4Var = new j4(Integer.valueOf(iIntValue), str3);
                            break;
                        }
                    }
                } else {
                    j4Var = null;
                    break;
                }
            } else if (iIntValue <= i) {
                while (true) {
                    Iterator it2 = list.iterator();
                    do {
                        if (!it2.hasNext()) {
                            next2 = null;
                            break;
                        }
                        next2 = it2.next();
                        str2 = (String) next2;
                    } while (!m6.t(str2, 0, (String) charSequence, iIntValue, str2.length(), z));
                    String str4 = (String) next2;
                    if (str4 == null) {
                        if (iIntValue == i) {
                            j4Var = null;
                            break;
                        }
                        iIntValue++;
                    } else {
                        j4Var = new j4(Integer.valueOf(iIntValue), str4);
                        break;
                    }
                }
            } else {
                j4Var = null;
                break;
            }
        } else {
            int size = list.size();
            if (size == 0) {
                throw new NoSuchElementException("List is empty.");
            }
            if (size != 1) {
                throw new IllegalArgumentException("List has more than one element.");
            }
            String str5 = (String) list.get(0);
            int iY = e6.y(iIntValue, 4, charSequence, str5, false);
            if (iY < 0) {
                j4Var = null;
                break;
            }
            j4Var = new j4(Integer.valueOf(iY), str5);
        }
        if (j4Var == null) {
            return null;
        }
        return new j4(j4Var.a, Integer.valueOf(((String) j4Var.b).length()));
    }

    public final String toString() {
        q4.a.getClass();
        String string = getClass().getGenericInterfaces()[0].toString();
        if (string.startsWith("kotlin.jvm.functions.")) {
            string = string.substring(21);
        }
        a1.f("renderLambdaToString(...)", string);
        return string;
    }
}
