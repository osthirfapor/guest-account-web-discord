package o;

import android.content.Context;
import android.content.SharedPreferences;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    public static final a a = new a();
    public static final List b = m.t(new c1("en", "English", "English", "EN", false), new c1("hi", "हिन्दी", "Hindi", "HI", false), new c1("bn", "বাংলা", "Bengali", "BN", false), new c1("id", "Bahasa Indonesia", "Indonesian", "ID", false), new c1("ms", "Bahasa Melayu", "Malay", "MS", false), new c1("th", "ไทย", "Thai", "TH", false), new c1("vi", "Tiếng Việt", "Vietnamese", "VI", false), new c1("tl", "Filipino", "Filipino", "TL", false), new c1("ur", "اردو", "Urdu", "UR", true), new c1("ar", "العربية", "Arabic", "AR", true), new c1("pt", "Português", "Portuguese", "PT", false), new c1("es", "Español", "Spanish", "ES", false), new c1("zh", "繁體中文", "Chinese", "ZH", false), new c1("ru", "Русский", "Russian", "RU", false));
    public static volatile String c = "en";
    public static volatile Object d;
    public static volatile Map e;

    static {
        w wVar = w.a;
        d = wVar;
        e = wVar;
    }

    public static c1 b(String str) {
        Object next;
        a1.g("code", str);
        String string = e6.F(str).toString();
        Locale locale = Locale.ROOT;
        a1.f("ROOT", locale);
        String lowerCase = string.toLowerCase(locale);
        a1.f("toLowerCase(...)", lowerCase);
        List list = b;
        Iterator it = list.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!a1.b(((c1) next).a, lowerCase));
        c1 c1Var = (c1) next;
        return c1Var == null ? (c1) l.v(list) : c1Var;
    }

    public static String c(Context context) {
        String lowerCase;
        String string;
        String string2;
        SharedPreferences sharedPreferences = context.getSharedPreferences("preview", 0);
        boolean z = sharedPreferences.getBoolean("manual_lang_selected", false);
        String string3 = sharedPreferences.getString("preferred_lang", "");
        String lowerCase2 = null;
        if (string3 == null || (string2 = e6.F(string3).toString()) == null) {
            lowerCase = null;
        } else {
            Locale locale = Locale.ROOT;
            a1.f("ROOT", locale);
            lowerCase = string2.toLowerCase(locale);
            a1.f("toLowerCase(...)", lowerCase);
        }
        if (lowerCase == null) {
            lowerCase = "";
        }
        List list = b;
        if (z && (list == null || !list.isEmpty())) {
            Iterator it = list.iterator();
            while (it.hasNext()) {
                if (a1.b(((c1) it.next()).a, lowerCase)) {
                    return lowerCase;
                }
            }
        }
        String string4 = sharedPreferences.getString("detected_lang", "");
        if (string4 != null && (string = e6.F(string4).toString()) != null) {
            Locale locale2 = Locale.ROOT;
            a1.f("ROOT", locale2);
            lowerCase2 = string.toLowerCase(locale2);
            a1.f("toLowerCase(...)", lowerCase2);
        }
        String str = lowerCase2 != null ? lowerCase2 : "";
        if (list == null || !list.isEmpty()) {
            Iterator it2 = list.iterator();
            while (it2.hasNext()) {
                if (a1.b(((c1) it2.next()).a, str)) {
                    return str;
                }
            }
        }
        if (list != null && list.isEmpty()) {
            return "en";
        }
        Iterator it3 = list.iterator();
        while (it3.hasNext()) {
            if (a1.b(((c1) it3.next()).a, lowerCase)) {
                return lowerCase;
            }
        }
        return "en";
    }

    public static Map d(Context context, String str) {
        try {
            InputStream inputStreamOpen = context.getAssets().open("lang/" + str + ".json");
            a1.f("open(...)", inputStreamOpen);
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStreamOpen, k.a), 8192);
            try {
                String strK = a1.k(bufferedReader);
                a1.h(bufferedReader, null);
                JSONObject jSONObject = new JSONObject(strK);
                HashMap map = new HashMap(jSONObject.length());
                Iterator<String> itKeys = jSONObject.keys();
                while (itKeys.hasNext()) {
                    String next = itKeys.next();
                    map.put(next, jSONObject.optString(next, ""));
                }
                return map;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    a1.h(bufferedReader, th);
                    throw th2;
                }
            }
        } catch (Throwable unused) {
            return w.a;
        }
    }

    /* JADX WARN: Code duplicated, block: B:117:0x01a1 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:159:0x0226 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:163:0x0232 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:167:0x023e A[ORIG_RETURN, RETURN] */
    public static String e(String str) {
        String string = e6.F(str).toString();
        Locale locale = Locale.ROOT;
        a1.f("ROOT", locale);
        String upperCase = string.toUpperCase(locale);
        a1.f("toUpperCase(...)", upperCase);
        switch (upperCase.hashCode()) {
            case 2084:
                if (upperCase.equals("AE")) {
                    return "ar";
                }
                return "en";
            case 2092:
                if (upperCase.equals("AM")) {
                    return "ru";
                }
                return "en";
            case 2097:
                if (upperCase.equals("AR")) {
                    return "es";
                }
                return "en";
            case 2105:
                if (upperCase.equals("AZ")) {
                    return "ru";
                }
                return "en";
            case 2114:
                return !upperCase.equals("BD") ? "en" : "bn";
            case 2118:
                if (upperCase.equals("BH")) {
                    return "ar";
                }
                return "en";
            case 2125:
                if (upperCase.equals("BO")) {
                    return "es";
                }
                return "en";
            case 2128:
                return !upperCase.equals("BR") ? "en" : "pt";
            case 2135:
                if (upperCase.equals("BY")) {
                    return "ru";
                }
                return "en";
            case 2153:
                if (upperCase.equals("CL")) {
                    return "es";
                }
                return "en";
            case 2156:
                if (upperCase.equals("CO")) {
                    return "es";
                }
                return "en";
            case 2198:
                if (upperCase.equals("DZ")) {
                    return "ar";
                }
                return "en";
            case 2206:
                if (upperCase.equals("EC")) {
                    return "es";
                }
                return "en";
            case 2210:
                if (upperCase.equals("EG")) {
                    return "ar";
                }
                return "en";
            case 2270:
                if (upperCase.equals("GE")) {
                    return "ru";
                }
                return "en";
            case 2307:
                if (upperCase.equals("HK")) {
                    return "zh";
                }
                return "en";
            case 2331:
                return !upperCase.equals("ID") ? "en" : "id";
            case 2341:
                upperCase.equals("IN");
                return "en";
            case 2344:
                if (upperCase.equals("IQ")) {
                    return "ar";
                }
                return "en";
            case 2373:
                if (upperCase.equals("JO")) {
                    return "ar";
                }
                return "en";
            case 2396:
                if (upperCase.equals("KG")) {
                    return "ru";
                }
                return "en";
            case 2412:
                if (upperCase.equals("KW")) {
                    return "ar";
                }
                return "en";
            case 2415:
                if (upperCase.equals("KZ")) {
                    return "ru";
                }
                return "en";
            case 2422:
                if (upperCase.equals("LB")) {
                    return "ar";
                }
                return "en";
            case 2445:
                if (upperCase.equals("LY")) {
                    return "ar";
                }
                return "en";
            case 2452:
                if (upperCase.equals("MA")) {
                    return "ar";
                }
                return "en";
            case 2455:
                if (upperCase.equals("MD")) {
                    return "ru";
                }
                return "en";
            case 2466:
                if (upperCase.equals("MO")) {
                    return "zh";
                }
                return "en";
            case 2475:
                if (upperCase.equals("MX")) {
                    return "es";
                }
                return "en";
            case 2476:
                return !upperCase.equals("MY") ? "en" : "ms";
            case 2526:
                if (upperCase.equals("OM")) {
                    return "ar";
                }
                return "en";
            case 2549:
                if (upperCase.equals("PE")) {
                    return "es";
                }
                return "en";
            case 2552:
                return !upperCase.equals("PH") ? "en" : "tl";
            case 2555:
                return !upperCase.equals("PK") ? "en" : "ur";
            case 2563:
                if (upperCase.equals("PS")) {
                    return "ar";
                }
                return "en";
            case 2569:
                if (upperCase.equals("PY")) {
                    return "es";
                }
                return "en";
            case 2576:
                if (upperCase.equals("QA")) {
                    return "ar";
                }
                return "en";
            case 2627:
                if (upperCase.equals("RU")) {
                    return "ru";
                }
                return "en";
            case 2638:
                if (upperCase.equals("SA")) {
                    return "ar";
                }
                return "en";
            case 2662:
                if (upperCase.equals("SY")) {
                    return "ar";
                }
                return "en";
            case 2676:
                return !upperCase.equals("TH") ? "en" : "th";
            case 2678:
                if (upperCase.equals("TJ")) {
                    return "ru";
                }
                return "en";
            case 2681:
                if (upperCase.equals("TM")) {
                    return "ru";
                }
                return "en";
            case 2682:
                if (upperCase.equals("TN")) {
                    return "ar";
                }
                return "en";
            case 2691:
                if (upperCase.equals("TW")) {
                    return "zh";
                }
                return "en";
            case 2700:
                if (upperCase.equals("UA")) {
                    return "ru";
                }
                return "en";
            case 2724:
                if (upperCase.equals("UY")) {
                    return "es";
                }
                return "en";
            case 2725:
                if (upperCase.equals("UZ")) {
                    return "ru";
                }
                return "en";
            case 2735:
                if (upperCase.equals("VE")) {
                    return "es";
                }
                return "en";
            case 2744:
                return !upperCase.equals("VN") ? "en" : "vi";
            case 2828:
                if (upperCase.equals("YE")) {
                    return "ar";
                }
                return "en";
            default:
                return "en";
        }
    }

    /* JADX WARN: Type inference failed for: r0v5, types: [java.lang.Object, java.util.Map] */
    public static String f(String str, String str2) {
        a1.g("key", str);
        a1.g("fallback", str2);
        String str3 = (String) e.get(str);
        String str4 = null;
        if (str3 != null) {
            if (str3.length() <= 0) {
                str3 = null;
            }
            if (str3 != null) {
                return str3;
            }
        }
        String str5 = (String) d.get(str);
        if (str5 != null && str5.length() > 0) {
            str4 = str5;
        }
        return str4 == null ? str2 : str4;
    }

    public static String g(String str, Object... objArr) {
        String string;
        String strF = f(str, str);
        int length = objArr.length;
        int i = 0;
        int i2 = 0;
        while (i < length) {
            Object obj = objArr[i];
            int i3 = i2 + 1;
            String str2 = "{" + i2 + "}";
            if (obj == null || (string = obj.toString()) == null) {
                string = "";
            }
            strF = m6.u(strF, str2, string);
            i++;
            i2 = i3;
        }
        return strF;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0, types: [java.lang.Object, java.util.Map] */
    /* JADX WARN: Type inference failed for: r3v3, types: [java.util.Map] */
    /* JADX WARN: Type inference failed for: r3v6 */
    /* JADX WARN: Type inference failed for: r3v7 */
    public final synchronized String a(Context context) {
        try {
            if (d.isEmpty()) {
                d = d(context, "en");
            }
            String strC = c(context);
            if (!strC.equals(c) || e.isEmpty()) {
                e = strC.equals("en") ? d : d(context, strC);
                c = strC;
            }
        } catch (Throwable th) {
            throw th;
        }
        return c;
    }

    public final synchronized boolean h(Context context, String str) {
        String str2;
        try {
            str2 = c;
            String strE = e(str);
            SharedPreferences sharedPreferences = context.getSharedPreferences("preview", 0);
            SharedPreferences.Editor editorPutString = sharedPreferences.edit().putString("detected_lang", strE);
            if (!sharedPreferences.getBoolean("manual_lang_selected", false)) {
                editorPutString.putString("preferred_lang", strE);
            }
            editorPutString.apply();
        } catch (Throwable th) {
            throw th;
        }
        return !a1.b(a(context), str2);
    }
}
