package o;

import android.content.Context;
import android.util.Base64;
import java.io.BufferedReader;
import java.io.Closeable;
import java.io.IOException;
import java.io.StringWriter;
import java.lang.reflect.Array;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.nio.charset.Charset;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.KeyFactory;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.PrivateKey;
import java.security.PublicKey;
import java.security.Signature;
import java.security.spec.MGF1ParameterSpec;
import java.security.spec.X509EncodedKeySpec;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import javax.crypto.BadPaddingException;
import javax.crypto.Cipher;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.spec.GCMParameterSpec;
import javax.crypto.spec.OAEPParameterSpec;
import javax.crypto.spec.PSource;
import javax.crypto.spec.SecretKeySpec;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import studio.guild.preview.HardwareIdentity;
import studio.guild.preview.NativeVault;
import studio.guild.preview.SecureRuntime;
import studio.guild.preview.SecureSessionStore;

/* JADX INFO: loaded from: classes.dex */
public abstract class a1 {
    public static final Object[] a = new Object[0];
    public static volatile l4 b;
    public static volatile boolean c;

    /* JADX WARN: Code duplicated, block: B:11:0x0018  */
    /* JADX WARN: Code duplicated, block: B:20:0x002a  */
    public static void a(Integer num, String str, String str2) {
        String str3;
        l4 l4VarC = c();
        int iIntValue = num.intValue();
        if (str == null) {
            str = l4VarC.f;
        } else {
            if (e6.z(str)) {
                str = null;
            }
            if (str == null) {
                str = l4VarC.f;
            }
        }
        String str4 = str;
        if (str2 == null) {
            str3 = l4VarC.g;
        } else {
            if (e6.z(str2)) {
                str2 = null;
            }
            if (str2 == null) {
                str3 = l4VarC.g;
            } else {
                str3 = str2;
            }
        }
        b = l4.a(l4VarC, iIntValue, false, str4, str3, null, null, null, null, 65435);
    }

    public static boolean b(Object obj, Object obj2) {
        if (obj == null) {
            return obj2 == null;
        }
        return obj.equals(obj2);
    }

    public static l4 c() {
        l4 l4Var = b;
        if (l4Var != null) {
            return l4Var;
        }
        l4 l4Var2 = new l4("Guild Glory Pro", "0.8.0", 8, 999, false, NativeVault.readSlot(8), NativeVault.readSlot(9), NativeVault.readSlot(4), NativeVault.readSlot(5), NativeVault.readSlot(6), NativeVault.readSlot(7), NativeVault.readSlot(2), NativeVault.readSlot(3), NativeVault.readSlot(0), NativeVault.readSlot(1), m.t("powerxmodzzz.site", "powerxmodezz.site"));
        b = l4Var2;
        return l4Var2;
    }

    public static void d(Object obj) {
        if (obj != null) {
            return;
        }
        NullPointerException nullPointerException = new NullPointerException();
        l(nullPointerException);
        throw nullPointerException;
    }

    public static void e(String str, Object obj) {
        if (obj != null) {
            return;
        }
        NullPointerException nullPointerException = new NullPointerException(str);
        l(nullPointerException);
        throw nullPointerException;
    }

    public static void f(String str, Object obj) {
        if (obj != null) {
            return;
        }
        NullPointerException nullPointerException = new NullPointerException(str.concat(" must not be null"));
        l(nullPointerException);
        throw nullPointerException;
    }

    public static void g(String str, Object obj) {
        if (obj == null) {
            StackTraceElement[] stackTrace = Thread.currentThread().getStackTrace();
            String name = a1.class.getName();
            int i = 0;
            while (!stackTrace[i].getClassName().equals(name)) {
                i++;
            }
            while (stackTrace[i].getClassName().equals(name)) {
                i++;
            }
            StackTraceElement stackTraceElement = stackTrace[i];
            NullPointerException nullPointerException = new NullPointerException("Parameter specified as non-null is null: method " + stackTraceElement.getClassName() + "." + stackTraceElement.getMethodName() + ", parameter " + str);
            l(nullPointerException);
            throw nullPointerException;
        }
    }

    public static final void h(Closeable closeable, Throwable th) throws IllegalAccessException, IOException, InvocationTargetException {
        if (closeable != null) {
            if (th == null) {
                closeable.close();
                return;
            }
            try {
                closeable.close();
            } catch (Throwable th2) {
                if (th != th2) {
                    Integer num = b1.a;
                    if (num == null || num.intValue() >= 19) {
                        th.addSuppressed(th2);
                        return;
                    }
                    Method method = k4.a;
                    if (method != null) {
                        method.invoke(th, th2);
                    }
                }
            }
        }
    }

    public static int i(int i, int i2, int i3) {
        if (i2 <= i3) {
            if (i < i2) {
                return i2;
            }
            return i > i3 ? i3 : i;
        }
        throw new IllegalArgumentException("Cannot coerce value to an empty range: maximum " + i3 + " is less than minimum " + i2 + '.');
    }

    public static l4 j(Context context) {
        g("ctx", context);
        if (!c) {
            c = true;
            j4 j4VarLoadSignedConfig = SecureSessionStore.loadSignedConfig(context);
            if (j4VarLoadSignedConfig != null) {
                q(null, (String) j4VarLoadSignedConfig.a, (String) j4VarLoadSignedConfig.b, SecureRuntime.INSTANCE.manifestPublicKey(context));
            }
            c6 c6VarLoadStaticLinks = SecureSessionStore.loadStaticLinks(context);
            if (c6VarLoadStaticLinks != null) {
                l4 l4VarC = c();
                String str = c6VarLoadStaticLinks.a;
                if (e6.z(str)) {
                    str = l4VarC.h;
                }
                String str2 = str;
                String str3 = c6VarLoadStaticLinks.b;
                if (e6.z(str3)) {
                    str3 = l4VarC.i;
                }
                String str4 = str3;
                String str5 = c6VarLoadStaticLinks.c;
                if (e6.z(str5)) {
                    str5 = l4VarC.j;
                }
                String str6 = str5;
                String str7 = c6VarLoadStaticLinks.d;
                if (e6.z(str7)) {
                    str7 = l4VarC.k;
                }
                b = l4.a(l4VarC, 0, false, null, null, str2, str4, str6, str7, 63615);
            }
        }
        return c();
    }

    public static final String k(BufferedReader bufferedReader) throws IOException {
        StringWriter stringWriter = new StringWriter();
        char[] cArr = new char[8192];
        int i = bufferedReader.read(cArr);
        while (i >= 0) {
            stringWriter.write(cArr, 0, i);
            i = bufferedReader.read(cArr);
        }
        String string = stringWriter.toString();
        f("toString(...)", string);
        return string;
    }

    public static void l(RuntimeException runtimeException) {
        String name = a1.class.getName();
        StackTraceElement[] stackTrace = runtimeException.getStackTrace();
        int length = stackTrace.length;
        int i = -1;
        for (int i2 = 0; i2 < length; i2++) {
            if (name.equals(stackTrace[i2].getClassName())) {
                i = i2;
            }
        }
        runtimeException.setStackTrace((StackTraceElement[]) Arrays.copyOfRange(stackTrace, i + 1, length));
    }

    public static void m(String str) {
        i4 i4Var = new i4("lateinit property " + str + " has not been initialized");
        l(i4Var);
        throw i4Var;
    }

    public static final Object[] n(Collection collection) {
        int size = collection.size();
        Object[] objArr = a;
        if (size == 0) {
            return objArr;
        }
        Iterator it = collection.iterator();
        if (!it.hasNext()) {
            return objArr;
        }
        Object[] objArrCopyOf = new Object[size];
        int i = 0;
        while (true) {
            int i2 = i + 1;
            objArrCopyOf[i] = it.next();
            if (i2 >= objArrCopyOf.length) {
                if (!it.hasNext()) {
                    return objArrCopyOf;
                }
                int i3 = ((i2 * 3) + 1) >>> 1;
                if (i3 <= i2) {
                    i3 = 2147483645;
                    if (i2 >= 2147483645) {
                        throw new OutOfMemoryError();
                    }
                }
                objArrCopyOf = Arrays.copyOf(objArrCopyOf, i3);
                f("copyOf(...)", objArrCopyOf);
            } else if (!it.hasNext()) {
                Object[] objArrCopyOf2 = Arrays.copyOf(objArrCopyOf, i2);
                f("copyOf(...)", objArrCopyOf2);
                return objArrCopyOf2;
            }
            i = i2;
        }
    }

    public static final Object[] o(Collection collection, Object[] objArr) {
        Object[] objArrCopyOf;
        objArr.getClass();
        int size = collection.size();
        int i = 0;
        if (size == 0) {
            if (objArr.length <= 0) {
                return objArr;
            }
            objArr[0] = null;
            return objArr;
        }
        Iterator it = collection.iterator();
        if (!it.hasNext()) {
            if (objArr.length <= 0) {
                return objArr;
            }
            objArr[0] = null;
            return objArr;
        }
        if (size <= objArr.length) {
            objArrCopyOf = objArr;
        } else {
            Object objNewInstance = Array.newInstance(objArr.getClass().getComponentType(), size);
            e("null cannot be cast to non-null type kotlin.Array<kotlin.Any?>", objNewInstance);
            objArrCopyOf = (Object[]) objNewInstance;
        }
        while (true) {
            int i2 = i + 1;
            objArrCopyOf[i] = it.next();
            if (i2 >= objArrCopyOf.length) {
                if (!it.hasNext()) {
                    return objArrCopyOf;
                }
                int i3 = ((i2 * 3) + 1) >>> 1;
                if (i3 <= i2) {
                    i3 = 2147483645;
                    if (i2 >= 2147483645) {
                        throw new OutOfMemoryError();
                    }
                }
                objArrCopyOf = Arrays.copyOf(objArrCopyOf, i3);
                f("copyOf(...)", objArrCopyOf);
            } else if (!it.hasNext()) {
                if (objArrCopyOf == objArr) {
                    objArr[i2] = null;
                    return objArr;
                }
                Object[] objArrCopyOf2 = Arrays.copyOf(objArrCopyOf, i2);
                f("copyOf(...)", objArrCopyOf2);
                return objArrCopyOf2;
            }
            i = i2;
        }
    }

    public static z0 p(int i, int i2) {
        if (i2 > Integer.MIN_VALUE) {
            return new z0(i, i2 - 1, 1);
        }
        z0 z0Var = z0.d;
        return z0.d;
    }

    public static boolean q(Context context, String str, String str2, String str3) {
        boolean z;
        g("configJson", str);
        g("configSigB64", str2);
        g("manifestPubKeyB64", str3);
        if (!s(str, str2, str3)) {
            return false;
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            l4 l4VarC = c();
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("blockedHosts");
            if (jSONArrayOptJSONArray == null) {
                jSONArrayOptJSONArray = new JSONArray();
            }
            ArrayList arrayList = new ArrayList();
            int length = jSONArrayOptJSONArray.length();
            for (int i = 0; i < length; i++) {
                String strOptString = jSONArrayOptJSONArray.optString(i, "");
                f("optString(...)", strOptString);
                String lowerCase = e6.F(strOptString).toString().toLowerCase(Locale.ROOT);
                f("toLowerCase(...)", lowerCase);
                if (lowerCase.length() > 0) {
                    arrayList.add(lowerCase);
                }
            }
            String strOptString2 = jSONObject.optString("howToGetKeyUrl", "");
            f("optString(...)", strOptString2);
            String string = e6.F(strOptString2).toString();
            if (e6.z(string)) {
                string = l4VarC.h;
            }
            String strOptString3 = jSONObject.optString("howToUseAppUrl", "");
            f("optString(...)", strOptString3);
            String string2 = e6.F(strOptString3).toString();
            if (e6.z(string2)) {
                string2 = l4VarC.i;
            }
            String strOptString4 = jSONObject.optString("tgChannelUrl", "");
            f("optString(...)", strOptString4);
            String string3 = e6.F(strOptString4).toString();
            if (e6.z(string3)) {
                string3 = l4VarC.j;
            }
            String strOptString5 = jSONObject.optString("tgChannelLabel", "");
            f("optString(...)", strOptString5);
            String string4 = e6.F(strOptString5).toString();
            if (e6.z(string4)) {
                string4 = l4VarC.k;
            }
            try {
                String strOptString6 = jSONObject.optString("appTitle", l4VarC.a);
                f("optString(...)", strOptString6);
                String strOptString7 = jSONObject.optString("engineVersion", l4VarC.b);
                f("optString(...)", strOptString7);
                int iOptInt = jSONObject.optInt("minAppVersionCode", l4VarC.c);
                int iOptInt2 = jSONObject.optInt("maxAppVersionCode", l4VarC.d);
                boolean z2 = l4VarC.e;
                String strOptString8 = jSONObject.optString("updateRedirectUrl", l4VarC.f);
                f("optString(...)", strOptString8);
                String strOptString9 = jSONObject.optString("getKeyUrl", l4VarC.g);
                f("optString(...)", strOptString9);
                String slot = NativeVault.readSlot(2);
                String slot2 = NativeVault.readSlot(3);
                z = false;
                try {
                    String slot3 = NativeVault.readSlot(0);
                    String slot4 = NativeVault.readSlot(1);
                    boolean zIsEmpty = arrayList.isEmpty();
                    List list = arrayList;
                    if (zIsEmpty) {
                        list = l4VarC.p;
                    }
                    b = new l4(strOptString6, strOptString7, iOptInt, iOptInt2, z2, strOptString8, strOptString9, string, string2, string3, string4, slot, slot2, slot3, slot4, list);
                    c = true;
                    if (context != null) {
                        SecureSessionStore.saveSignedConfig(context, str, str2);
                        if (jSONObject.has("howToGetKeyUrl") || jSONObject.has("howToUseAppUrl") || jSONObject.has("tgChannelUrl")) {
                            SecureSessionStore.saveStaticLinks(context, string, string2, string3, string4);
                        }
                    }
                    return true;
                } catch (Throwable unused) {
                    return z;
                }
            } catch (Throwable unused2) {
                z = false;
            }
        } catch (Throwable unused3) {
            z = false;
        }
    }

    public static s4 r(String str, String str2, String str3, String str4, String str5, int i) throws JSONException, BadPaddingException, NoSuchPaddingException, IllegalBlockSizeException, NoSuchAlgorithmException, InvalidKeyException, InvalidAlgorithmParameterException {
        byte[] bArrDoFinal;
        g("manifestPubKeyB64", str3);
        if (!s(str, str2, str3)) {
            throw new SecurityException("Release manifest ES256 signature invalid");
        }
        JSONObject jSONObject = new JSONObject(str);
        String string = jSONObject.getString("releaseId");
        String string2 = jSONObject.getString("packageVersion");
        int iOptInt = jSONObject.optInt("minAppVersionCode", 8);
        String string3 = jSONObject.getString("payloadHash");
        f("getString(...)", string3);
        Locale locale = Locale.ROOT;
        String lowerCase = string3.toLowerCase(locale);
        f("toLowerCase(...)", lowerCase);
        String string4 = jSONObject.getString("packageHash");
        f("getString(...)", string4);
        String lowerCase2 = string4.toLowerCase(locale);
        f("toLowerCase(...)", lowerCase2);
        if (i < iOptInt) {
            throw new SecurityException("App version " + i + " below release minimum " + iOptInt);
        }
        byte[] bArrDecode = Base64.decode(e6.F(str5).toString(), 0);
        if (bArrDecode.length < 29) {
            throw new SecurityException("Encrypted package malformed");
        }
        String strSha256Hex = HardwareIdentity.sha256Hex(bArrDecode);
        Charset charset = k.b;
        byte[] bytes = strSha256Hex.getBytes(charset);
        f("getBytes(...)", bytes);
        byte[] bytes2 = lowerCase2.getBytes(charset);
        f("getBytes(...)", bytes2);
        if (!MessageDigest.isEqual(bytes, bytes2)) {
            throw new SecurityException("Encrypted package hash mismatch");
        }
        PrivateKey wrapPrivateKey = HardwareIdentity.INSTANCE.getWrapPrivateKey();
        byte[] bArrDecode2 = Base64.decode(e6.F(str4).toString(), 0);
        OAEPParameterSpec oAEPParameterSpec = new OAEPParameterSpec("SHA-256", "MGF1", MGF1ParameterSpec.SHA1, PSource.PSpecified.DEFAULT);
        try {
            Cipher cipher = Cipher.getInstance("RSA/ECB/OAEPPadding");
            cipher.init(2, wrapPrivateKey, oAEPParameterSpec);
            bArrDoFinal = cipher.doFinal(bArrDecode2);
        } catch (Throwable unused) {
            Cipher cipher2 = Cipher.getInstance("RSA/ECB/OAEPWithSHA-256AndMGF1Padding");
            cipher2.init(2, wrapPrivateKey, oAEPParameterSpec);
            bArrDoFinal = cipher2.doFinal(bArrDecode2);
        }
        try {
            byte[] bArrU = c.u(bArrDecode, 0, 12);
            byte[] bArrU2 = c.u(bArrDecode, 12, bArrDecode.length);
            byte[] bytes3 = (string + "|" + string2 + "|" + lowerCase).getBytes(k.a);
            f("getBytes(...)", bytes3);
            Cipher cipher3 = Cipher.getInstance("AES/GCM/NoPadding");
            cipher3.init(2, new SecretKeySpec(bArrDoFinal, "AES"), new GCMParameterSpec(128, bArrU));
            cipher3.updateAAD(bytes3);
            byte[] bArrDoFinal2 = cipher3.doFinal(bArrU2);
            d(bArrDoFinal2);
            String strSha256Hex2 = HardwareIdentity.sha256Hex(bArrDoFinal2);
            Charset charset2 = k.b;
            byte[] bytes4 = strSha256Hex2.getBytes(charset2);
            f("getBytes(...)", bytes4);
            byte[] bytes5 = lowerCase.getBytes(charset2);
            f("getBytes(...)", bytes5);
            if (!MessageDigest.isEqual(bytes4, bytes5)) {
                throw new SecurityException("Decrypted payload SHA-256 mismatch");
            }
            d(string);
            d(string2);
            s4 s4Var = new s4(string, string2, bArrDoFinal2, strSha256Hex2);
            Arrays.fill(bArrDoFinal, 0, bArrDoFinal.length, (byte) 0);
            return s4Var;
        } catch (Throwable th) {
            Arrays.fill(bArrDoFinal, 0, bArrDoFinal.length, (byte) 0);
            throw th;
        }
    }

    public static boolean s(String str, String str2, String str3) {
        g("payloadJson", str);
        g("sigB64", str2);
        g("manifestPubKeyB64", str3);
        try {
            PublicKey publicKeyGeneratePublic = KeyFactory.getInstance("EC").generatePublic(new X509EncodedKeySpec(Base64.decode(e6.F(str3).toString(), 0)));
            Signature signature = Signature.getInstance("SHA256withECDSA");
            signature.initVerify(publicKeyGeneratePublic);
            byte[] bytes = str.getBytes(k.a);
            f("getBytes(...)", bytes);
            signature.update(bytes);
            return signature.verify(Base64.decode(e6.F(str2).toString(), 0));
        } catch (Throwable unused) {
            return false;
        }
    }
}
